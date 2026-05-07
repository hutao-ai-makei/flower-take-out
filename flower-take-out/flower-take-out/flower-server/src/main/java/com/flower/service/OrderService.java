package com.flower.service;

import com.flower.dto.*;
import com.flower.entity.Orders;
import com.flower.result.PageResult;
import com.flower.vo.*;

import java.util.List;

public interface OrderService {
    /**
     * 用户下单
     * @param ordersSubmitDTO
     * @return
     */
    OrderSubmitVO submitOrder(OrdersSubmitDTO ordersSubmitDTO);

    /**
     * 订单支付
     * @param ordersPaymentDTO
     * @return
     */
    OrderPaymentVO payment(OrdersPaymentDTO ordersPaymentDTO) throws Exception;

    /**
     * 支付成功，修改订单状态
     * @param outTradeNo
     */
    void paySuccess(String outTradeNo);

    /**
     * 订单搜索
     * @param ordersPageQueryDTO
     * @return
     */
    PageResult conditionSearch(OrdersPageQueryDTO ordersPageQueryDTO);

    /**
     * 用户端订单分页查询
     * @param page
     * @param pageSize
     * @param status
     * @return
     */
    PageResult pageQuery4User(int page, int pageSize, Integer status);

    /**
     * 查询订单详情
     * @param id
     * @return
     */
    OrderVO details(Long id);

    /**
     * 用户取消订单
     * @param id
     */
    void userCancelById(Long id) throws Exception;

    /**
     * 再来一单
     *
     * @param id
     */
    void repetition(Long id);

    /**
     * 各个状态的订单数量统计
     * @return
     */
    OrderStatisticsVO statistics();

    /**
     * 接单
     *
     * @param ordersConfirmDTO
     */
    void confirm(OrdersConfirmDTO ordersConfirmDTO);

    /**
     * 拒单
     *
     * @param ordersRejectionDTO
     */
    void rejection(OrdersRejectionDTO ordersRejectionDTO) throws Exception;

    /**
     * 商家取消订单
     *
     * @param ordersCancelDTO
     */
    void cancel(OrdersCancelDTO ordersCancelDTO) throws Exception;

    /**
     * 派送订单
     *
     * @param id
     */
    void delivery(Long id);

    /**
     * 完成订单
     *
     * @param id
     */
    void complete(Long id);

    /**
     * 骑手完成订单（仅允许处理“配送中”且属于当前骑手的订单）
     *
     * @param id 订单id
     * @param riderId 当前骑手id
     */
    void riderComplete(Long id, Long riderId);

    /**
     * 客户催单
     * @param id
     */
    void reminder(Long id);

    /**
     * 骑手分页查询订单
     * @param riderPageQueryDTO
     * @return
     */
    PageResult pageQueryRider(RiderPageQueryDTO riderPageQueryDTO);

    /**
     * 骑手抢单
     * @param id
     * @param riderId
     */
    void grab(Long id, Long riderId);

    /**
     * 骑手任务
     * @param riderId
     * @param status
     * @return
     */
    List<Orders> listRiderOrders(Long riderId, Integer status);

    /**
     * 骑手历史订单查询
     * @param queryDTO
     * @param riderId
     * @return
     */
    PageResult pageQueryHistoryForRider(RiderPageQueryDTO queryDTO, Long riderId);

    RiderOrdersVO getStatisticsByRiderId(Long riderId);
}
