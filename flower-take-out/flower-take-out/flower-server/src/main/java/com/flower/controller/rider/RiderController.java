package com.flower.controller.rider;

import com.flower.constant.JwtClaimsConstant;
import com.flower.context.BaseContext;
import com.flower.dto.RiderLoginDTO;
import com.flower.dto.RiderPageQueryDTO;
import com.flower.dto.RiderRegisterDTO;
import com.flower.entity.Orders;
import com.flower.entity.Rider;
import com.flower.properties.JwtProperties;
import com.flower.result.PageResult;
import com.flower.result.Result;
import com.flower.service.OrderService;
import com.flower.service.RiderService;
import com.flower.utils.JwtUtil;
import com.flower.vo.RiderLoginVO;
import com.flower.vo.RiderOrdersVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/rider")
@Api(tags = "骑手端相关接口")
@Slf4j
public class RiderController {

    @Autowired
    private RiderService riderService;
    @Autowired
    private JwtProperties jwtProperties;
    @Autowired
    private OrderService orderService;
    /**
     * 骑手注册
     * @param riderRegisterDTO
     * @return
     */
    @PostMapping("/common/register")
    @ApiOperation("骑手注册")
    public Result register(@RequestBody RiderRegisterDTO riderRegisterDTO) {
        log.info("骑手注册：{}", riderRegisterDTO);
        riderService.register(riderRegisterDTO);
        return Result.success();
    }
    /**
     * 骑手登录
     * @param riderLoginDTO
     * @return
     */
    @PostMapping("/common/login")
    @ApiOperation("骑手登录")
    public Result<RiderLoginVO> login(@RequestBody RiderLoginDTO riderLoginDTO) {
        log.info("骑手登录：{}", riderLoginDTO);

        Rider rider = riderService.login(riderLoginDTO);

        // 登录成功后，生成jwt令牌
        Map<String, Object> claims = new HashMap<>();
        claims.put(JwtClaimsConstant.RIDER_ID, rider.getId()); // 注意：需要在常量类里定义 RIDER_ID
        String token = JwtUtil.createJWT(
                jwtProperties.getRiderSecretKey(), // 注意：需要在配置里增加骑手的密钥
                jwtProperties.getRiderTtl(),
                claims);

        RiderLoginVO riderLoginVO = RiderLoginVO.builder()
                .id(rider.getId())
                .phone(rider.getPhone())
                .name(rider.getName())
                .token(token)
                .build();

        return Result.success(riderLoginVO);
    }

    /**
     * 订单大厅查询
     * @param riderPageQueryDTO
     * @return
     */
    @GetMapping("/common/order/list")
    @ApiOperation("订单大厅查询")
    public Result<PageResult> list(RiderPageQueryDTO riderPageQueryDTO) {
        log.info("骑手查询订单大厅：{}", riderPageQueryDTO);
        // 商户已接单、待骑手抢单：状态=已接单(3)，且未分配骑手
        riderPageQueryDTO.setStatus(Orders.CONFIRMED);
        PageResult pageResult = orderService.pageQueryRider(riderPageQueryDTO);
        return Result.success(pageResult);
    }

    /**
     * 骑手抢单
     * @param id
     * @return
     */
    @PutMapping("/order/grab/{id}")
    @ApiOperation("骑手抢单")
    public Result grab(@PathVariable("id") Long id) {
        log.info("骑手抢单，订单id：{}", id);

        // 获取当前登录骑手的ID (从BaseContext中获取，前提是你的拦截器已配好)
        Long riderId = BaseContext.getCurrentId();

        orderService.grab(id, riderId);
        return Result.success();
    }

    /**
     * 查询骑手当前配送中的订单
     * @return
     */
    @GetMapping("/common/order/current")
    @ApiOperation("查询配送中订单")
    public Result<List<Orders>> currentOrder() {
        // 1. 从 ThreadLocal 获取当前骑手 ID
        Long riderId = BaseContext.getCurrentId();
        log.info("骑手查询当前配送任务，骑手ID：{}", riderId);

        // 2. 调用 service 查询配送中的订单（状态为“派送中”，假设状态码为4）
        List<Orders> list = orderService.listRiderOrders(riderId, Orders.DELIVERY_IN_PROGRESS);

        return Result.success(list);

    }

    /**
     * 骑手历史订单查询
     * @param page
     * @param pageSize
     * @return
     */
    @GetMapping("/common/order/history")
    @ApiOperation("查询历史订单")
    public Result<PageResult> historyOrder(int page, int pageSize) {
        Long riderId = BaseContext.getCurrentId();
        log.info("骑手查询历史订单，骑手ID：{}，页码：{}，每页条数：{}", riderId, page, pageSize);

        // 构造 DTO
        RiderPageQueryDTO queryDTO = new RiderPageQueryDTO();
        queryDTO.setPage(page);
        queryDTO.setPageSize(pageSize);
        queryDTO.setStatus(Orders.COMPLETED); // 状态为 5：已完成

        // 调用 Service
        PageResult pageResult = orderService.pageQueryHistoryForRider(queryDTO, riderId);

        return Result.success(pageResult);
    }

    /**
     * 骑手结算中心数据统计
     * @return
     */
    @GetMapping("/common/order/statistics")
    @ApiOperation("结算中心数据统计")
    public Result<RiderOrdersVO> statistics() {
        Long riderId = BaseContext.getCurrentId();
        log.info("查询骑手结算中心数据，骑手ID：{}", riderId);

        RiderOrdersVO statisticsVO = orderService.getStatisticsByRiderId(riderId);
        return Result.success(statisticsVO);
    }

    /**
     * 骑手确认送达（把“配送中”订单置为“已完成”）
     */
    @PutMapping("/common/order/complete/{id}")
    @ApiOperation("骑手完成订单")
    public Result complete(@PathVariable("id") Long id) {
        Long riderId = BaseContext.getCurrentId();
        log.info("骑手确认送达，订单id：{}，骑手id：{}", id, riderId);
        orderService.riderComplete(id, riderId);
        return Result.success();
    }
}