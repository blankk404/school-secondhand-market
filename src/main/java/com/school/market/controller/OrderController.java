package com.school.market.controller;

import com.school.market.common.Result;
import com.school.market.entity.Goods;
import com.school.market.entity.OrderInfo;
import com.school.market.entity.User;
import com.school.market.service.GoodsService;
import com.school.market.service.OrderService;
import com.school.market.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 * 订单Controller
 */
@Controller
@RequestMapping("/order")
public class OrderController {

  @Autowired
  private OrderService orderService;

  @Autowired
  private GoodsService goodsService;

  @Autowired
  private UserService userService;

  /**
   * 创建订单
   */
  @PostMapping("/create")
  @ResponseBody
  public Result<OrderInfo> createOrder(@RequestParam("goodsId") Integer goodsId,
      @RequestParam(value = "address", required = false) String address,
      @RequestParam(value = "phone", required = false) String phone,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      OrderInfo order = orderService.createOrder(goodsId, user.getId(), address, phone);
      return Result.success(order);
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 确认送达（自配送订单）
   */
  @PostMapping("/confirmDelivered")
  @ResponseBody
  public Result<String> confirmDelivered(@RequestParam("orderId") Integer orderId, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.confirmDelivered(orderId, user.getId());
      if (success) {
        return Result.success("确认送达成功");
      } else {
        return Result.error("确认送达失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  @PostMapping("/updateReceiveInfo")
  @ResponseBody
  public Result<String> updateReceiveInfo(@RequestParam("orderId") Integer orderId,
      @RequestParam(value = "receiveAddress", required = false) String receiveAddress,
      @RequestParam(value = "receivePhone", required = false) String receivePhone,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.updateReceiveInfo(orderId, user.getId(), receiveAddress, receivePhone);
      return success ? Result.success("保存成功") : Result.error("保存失败");
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 跳转支付页面
   */
  @GetMapping("/pay/{orderId}")
  public String toPayPage(@PathVariable("orderId") Integer orderId, Model model, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return "redirect:/welcome";
    }

    OrderInfo order = orderService.getOrderById(orderId);
    if (order == null) {
      model.addAttribute("error", "订单不存在");
      return "error";
    }

    // 查询商品信息
    Goods goods = goodsService.getGoodsDetailById(order.getGoodsId(), user.getId());

    model.addAttribute("order", order);
    model.addAttribute("goods", goods);
    model.addAttribute("user", user);

    return "order/pay";
  }

  /**
   * 支付订单
   */
  @PostMapping("/pay")
  @ResponseBody
  public Result<String> payOrder(@RequestParam("orderId") Integer orderId,
      @RequestParam("paymentMethod") String paymentMethod,
      @RequestParam(value = "receiveAddress", required = false) String receiveAddress,
      @RequestParam(value = "receivePhone", required = false) String receivePhone,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.payOrder(orderId, receiveAddress, receivePhone);
      if (success) {
        return Result.success("支付成功");
      } else {
        return Result.error("支付失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 取消订单
   */
  @PostMapping("/cancel")
  @ResponseBody
  public Result<String> cancelOrder(@RequestParam("orderId") Integer orderId, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.cancelOrder(orderId);
      if (success) {
        return Result.success("取消成功");
      } else {
        return Result.error("取消失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 确认收货
   */
  @PostMapping("/receive")
  @ResponseBody
  public Result<String> confirmReceive(@RequestParam("orderId") Integer orderId, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.confirmReceive(orderId);
      if (success) {
        return Result.success("确认收货成功");
      } else {
        return Result.error("确认收货失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

  /**
   * 获取买家订单列表
   */
  @GetMapping("/buyer/list")
  @ResponseBody
  public Result<List<OrderInfo>> getBuyerOrders(@RequestParam(value = "status", required = false) Integer status,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    List<OrderInfo> orders = orderService.getBuyerOrders(user.getId(), status);
    return Result.success(orders);
  }

  /**
   * 获取卖家订单列表
   */
  @GetMapping("/seller/list")
  @ResponseBody
  public Result<List<OrderInfo>> getSellerOrders(@RequestParam(value = "status", required = false) Integer status,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    List<OrderInfo> orders = orderService.getSellerOrders(user.getId(), status);
    return Result.success(orders);
  }

  @GetMapping("/seller/logisticsList")
  @ResponseBody
  public Result<List<OrderInfo>> getSellerLogisticsList(HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    List<OrderInfo> all = orderService.getSellerOrders(user.getId(), null);
    List<OrderInfo> result = new ArrayList<>();
    if (all != null) {
      for (OrderInfo o : all) {
        if (o != null && (o.getStatus() == 1 || o.getStatus() == 2)) {
          result.add(o);
        }
      }
    }
    return Result.success(result);
  }

  @GetMapping("/buyer/shippedList")
  @ResponseBody
  public Result<List<OrderInfo>> getBuyerShippedList(HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    List<OrderInfo> orders = orderService.getBuyerOrders(user.getId(), 2);
    return Result.success(orders);
  }

  /**
   * 查看订单详情
   */
  @GetMapping("/detail/{orderId}")
  public String getOrderDetail(@PathVariable("orderId") Integer orderId, Model model, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return "redirect:/welcome";
    }

    OrderInfo order = orderService.getOrderById(orderId);
    if (order == null) {
      model.addAttribute("error", "订单不存在");
      return "error";
    }

    // 查询商品信息
    Goods goods = goodsService.getGoodsDetailById(order.getGoodsId(), user.getId());

    model.addAttribute("order", order);
    model.addAttribute("goods", goods);
    model.addAttribute("currentUser", user);

    return "order/detail";
  }

  /**
   * 获取待发货订单列表（物流通知）
   */
  @GetMapping("/pendingShipment")
  @ResponseBody
  public Result<List<OrderInfo>> getPendingShipmentOrders(HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    // 查询卖家的待发货订单（状态为1）
    List<OrderInfo> orders = orderService.getSellerOrders(user.getId(), 1);
    return Result.success(orders);
  }

  /**
   * 跳转到发货确认页面
   */
  @GetMapping("/shipConfirm/{orderId}")
  public String toShipConfirmPage(@PathVariable("orderId") Integer orderId, Model model, HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return "redirect:/welcome";
    }

    OrderInfo order = orderService.getOrderById(orderId);
    if (order == null) {
      model.addAttribute("error", "订单不存在");
      return "error";
    }

    // 验证是否是卖家
    if (!order.getSellerId().equals(user.getId())) {
      model.addAttribute("error", "无权操作");
      return "error";
    }

    // 验证订单状态
    if (order.getStatus() != 1) {
      model.addAttribute("error", "订单状态不正确");
      return "error";
    }

    // 查询商品信息
    Goods goods = goodsService.getGoodsDetailById(order.getGoodsId(), user.getId());

    // 查询买家信息
    User buyer = userService.getUserById(order.getBuyerId());

    model.addAttribute("order", order);
    model.addAttribute("goods", goods);
    model.addAttribute("buyer", buyer);
    model.addAttribute("seller", user);

    return "order/shipConfirm";
  }

  /**
   * 确认发货
   */
  @PostMapping("/ship")
  @ResponseBody
  public Result<String> shipOrder(@RequestParam("orderId") Integer orderId,
      @RequestParam("deliveryMethod") String deliveryMethod,
      @RequestParam("sellerPhone") String sellerPhone,
      @RequestParam("sellerAddress") String sellerAddress,
      @RequestParam(value = "expressCompany", required = false) String expressCompany,
      @RequestParam(value = "expressNo", required = false) String expressNo,
      HttpSession session) {
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
      return Result.error(401, "未登录");
    }

    try {
      boolean success = orderService.shipOrder(orderId, deliveryMethod, sellerPhone, sellerAddress,
          expressCompany, expressNo);
      if (success) {
        return Result.success("发货成功");
      } else {
        return Result.error("发货失败");
      }
    } catch (Exception e) {
      return Result.error(e.getMessage());
    }
  }

}
