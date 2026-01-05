package com.school.market.controller;

import com.school.market.common.Result;
import com.school.market.entity.*;
import com.school.market.service.GoodsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import java.io.File;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * 商品Controller
 */
@Controller
@RequestMapping("/goods")
public class GoodsController {

    @Autowired
    private GoodsService goodsService;

    /**
     * 跳转到商品发布页面
     */
    @GetMapping("/publish")
    public String publishPage(Model model) {
        // 查询所有品类
        List<GoodsCategory> categories = goodsService.getAllCategories();
        model.addAttribute("categories", categories);
        return "goods/publish";
    }

    /**
     * 发布商品
     */
    @PostMapping("/doPublish")
    @ResponseBody
    public Result<String> doPublish(@RequestParam("goodsTitle") String goodsTitle,
                                    @RequestParam("price") BigDecimal price,
                                    @RequestParam(value = "originalPrice", required = false) BigDecimal originalPrice,
                                    @RequestParam("categoryId") Integer categoryId,
                                    @RequestParam("description") String description,
                                    @RequestParam(value = "images", required = false) MultipartFile[] images,
                                    HttpSession session) {
        // 1. 验证用户是否登录
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 2. 验证参数
        if (goodsTitle == null || goodsTitle.trim().isEmpty()) {
            return Result.error("商品标题不能为空");
        }
        if (price == null || price.compareTo(BigDecimal.ZERO) <= 0) {
            return Result.error("商品价格必须大于0");
        }
        if (categoryId == null) {
            return Result.error("请选择商品品类");
        }

        try {
            // 3. 处理图片上传
            List<String> imagePaths = new ArrayList<>();
            if (images != null && images.length > 0) {
                ServletContext servletContext = session.getServletContext();
                String uploadPath = servletContext.getRealPath("/static/goods/");

                // 确保目录存在
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                for (MultipartFile image : images) {
                    if (!image.isEmpty()) {
                        // 生成唯一文件名
                        String originalFilename = image.getOriginalFilename();
                        String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                        String newFileName = UUID.randomUUID().toString() + fileExtension;

                        // 保存文件
                        File destFile = new File(uploadPath + newFileName);
                        image.transferTo(destFile);

                        // 保存路径
                        imagePaths.add("/static/goods/" + newFileName);
                    }
                }
            }

            // 4. 创建商品对象
            Goods goods = new Goods();
            goods.setGoodsTitle(goodsTitle.trim());
            goods.setPrice(price);
            goods.setOriginalPrice(originalPrice != null ? originalPrice : BigDecimal.ZERO);
            goods.setCategoryId(categoryId);
            goods.setDescription(description != null ? description.trim() : "");
            goods.setSellerId(user.getId());

            // 5. 调用Service发布商品
            boolean success = goodsService.publishGoods(goods, imagePaths);
            if (success) {
                return Result.success("商品发布成功");
            } else {
                return Result.error("商品发布失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("商品发布失败：" + e.getMessage());
        }
    }

    /**
     * 商品详情页
     */
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable("id") Integer id, Model model, HttpSession session) {
        // 获取当前登录用户
        User currentUser = (User) session.getAttribute("currentUser");
        Integer currentUserId = currentUser != null ? currentUser.getId() : null;

        // 查询商品详情
        Goods goods = goodsService.getGoodsDetailById(id, currentUserId);
        if (goods == null) {
            return "error/404";
        }

        // 查询评论列表
        List<GoodsComment> commentList = goodsService.getCommentListByGoodsId(id);

        model.addAttribute("goods", goods);
        model.addAttribute("commentList", commentList);
        model.addAttribute("currentUser", currentUser);

        return "goods/detail";
    }

    /**
     * 跳转到编辑商品页面
     */
    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable("id") Integer id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return "redirect:/welcome";
        }

        // 查询商品详情
        Goods goods = goodsService.getGoodsDetailById(id, user.getId());
        if (goods == null || !goods.getSellerId().equals(user.getId())) {
            return "redirect:/home";
        }

        // 查询所有品类
        List<GoodsCategory> categories = goodsService.getAllCategories();

        model.addAttribute("goods", goods);
        model.addAttribute("categories", categories);
        return "goods/edit";
    }

    /**
     * 保存编辑的商品
     */
    @PostMapping("/doEdit")
    @ResponseBody
    public Result<String> doEdit(@RequestParam("id") Integer id,
                                 @RequestParam("goodsTitle") String goodsTitle,
                                 @RequestParam("price") BigDecimal price,
                                 @RequestParam(value = "originalPrice", required = false) BigDecimal originalPrice,
                                 @RequestParam("categoryId") Integer categoryId,
                                 @RequestParam("description") String description,
                                 HttpSession session) {
        // 验证用户是否登录
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 验证商品是否属于当前用户
        Goods existGoods = goodsService.getGoodsDetailById(id, user.getId());
        if (existGoods == null || !existGoods.getSellerId().equals(user.getId())) {
            return Result.error("无权操作");
        }

        // 验证参数
        if (goodsTitle == null || goodsTitle.trim().isEmpty()) {
            return Result.error("商品标题不能为空");
        }
        if (price == null || price.compareTo(BigDecimal.ZERO) <= 0) {
            return Result.error("商品价格必须大于0");
        }
        if (categoryId == null) {
            return Result.error("请选择商品品类");
        }

        // 更新商品信息
        Goods goods = new Goods();
        goods.setId(id);
        goods.setGoodsTitle(goodsTitle.trim());
        goods.setPrice(price);
        goods.setOriginalPrice(originalPrice != null ? originalPrice : BigDecimal.ZERO);
        goods.setCategoryId(categoryId);
        goods.setDescription(description != null ? description.trim() : "");

        boolean success = goodsService.updateGoods(goods);
        if (success) {
            return Result.success("保存成功");
        } else {
            return Result.error("保存失败");
        }
    }

    /**
     * 获取在售商品列表（JSON）
     */
    @GetMapping("/list")
    @ResponseBody
    public Result<List<Goods>> getGoodsList() {
        List<Goods> goodsList = goodsService.getOnSaleGoodsList();
        return Result.success(goodsList);
    }

    /**
     * 搜索商品（支持分类筛选和关键词搜索）
     */
    @GetMapping("/search")
    @ResponseBody
    public Result<List<Goods>> searchGoods(@RequestParam(value = "categoryId", required = false) Integer categoryId,
                                           @RequestParam(value = "keyword", required = false) String keyword) {
        List<Goods> goodsList = goodsService.searchGoods(categoryId, keyword);
        return Result.success(goodsList);
    }

    /**
     * 获取我的商品列表（按状态）
     */
    @GetMapping("/myList")
    @ResponseBody
    public Result<List<Goods>> getMyGoodsList(@RequestParam(value = "status", required = false) Integer status,
                                              HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        List<Goods> goodsList = goodsService.getGoodsBySellerIdAndStatus(user.getId(), status);
        return Result.success(goodsList);
    }

    /**
     * 下架商品
     */
    @PostMapping("/offShelf/{id}")
    @ResponseBody
    public Result<String> offShelf(@PathVariable("id") Integer id, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 验证商品是否属于当前用户
        Goods goods = goodsService.getGoodsDetailById(id, user.getId());
        if (goods == null || !goods.getSellerId().equals(user.getId())) {
            return Result.error("无权操作");
        }

        boolean success = goodsService.offShelfGoods(id);
        if (success) {
            return Result.success("下架成功");
        } else {
            return Result.error("下架失败");
        }
    }

    /**
     * 上架商品
     */
    @PostMapping("/onShelf/{id}")
    @ResponseBody
    public Result<String> onShelf(@PathVariable("id") Integer id, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 验证商品是否属于当前用户
        Goods goods = goodsService.getGoodsDetailById(id, user.getId());
        if (goods == null || !goods.getSellerId().equals(user.getId())) {
            return Result.error("无权操作");
        }

        boolean success = goodsService.onShelfGoods(id);
        if (success) {
            return Result.success("上架成功");
        } else {
            return Result.error("上架失败");
        }
    }

    /**
     * 删除商品
     */
    @PostMapping("/delete/{id}")
    @ResponseBody
    public Result<String> delete(@PathVariable("id") Integer id, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        // 验证商品是否属于当前用户
        Goods goods = goodsService.getGoodsDetailById(id, user.getId());
        if (goods == null || !goods.getSellerId().equals(user.getId())) {
            return Result.error("无权操作");
        }

        boolean success = goodsService.deleteGoods(id);
        if (success) {
            return Result.success("删除成功");
        } else {
            return Result.error("删除失败");
        }
    }

    /**
     * 收藏/取消收藏
     */
    @PostMapping("/toggleCollection/{id}")
    @ResponseBody
    public Result<String> toggleCollection(@PathVariable("id") Integer id, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        boolean success = goodsService.toggleCollection(user.getId(), id);
        if (success) {
            return Result.success("操作成功");
        } else {
            return Result.error("操作失败");
        }
    }

    /**
     * 添加评论
     */
    @PostMapping("/addComment")
    @ResponseBody
    public Result<String> addComment(@RequestParam("goodsId") Integer goodsId,
                                     @RequestParam("content") String content,
                                     @RequestParam(value = "parentId", defaultValue = "0") Integer parentId,
                                     HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        if (content == null || content.trim().isEmpty()) {
            return Result.error("评论内容不能为空");
        }

        GoodsComment comment = new GoodsComment();
        comment.setGoodsId(goodsId);
        comment.setUserId(user.getId());
        comment.setParentId(parentId);
        comment.setContent(content.trim());

        boolean success = goodsService.addComment(comment);
        if (success) {
            return Result.success("评论成功");
        } else {
            return Result.error("评论失败");
        }
    }

    /**
     * 获取用户收藏的商品列表
     */
    @GetMapping("/myCollections")
    @ResponseBody
    public Result<List<Goods>> getMyCollections(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return Result.error(401, "未登录");
        }

        List<Goods> goodsList = goodsService.getCollectedGoodsByUserId(user.getId());
        return Result.success(goodsList);
    }

}
