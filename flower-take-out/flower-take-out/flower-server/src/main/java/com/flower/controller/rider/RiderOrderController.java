package com.flower.controller.rider;


import com.flower.dto.RiderPageQueryDTO;
import com.flower.entity.Orders;
import com.flower.result.PageResult;
import com.flower.result.Result;
import com.flower.service.OrderService;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/rider/order")
@Slf4j
public class RiderOrderController {

    @Autowired
    private OrderService orderService;

    /**
     * 骑手查询订单
     * @param riderPageQueryDTO
     * @return
     */
    @GetMapping("/list")
    @ApiOperation("查询骑手待抢订单")
    public Result<PageResult> page(RiderPageQueryDTO riderPageQueryDTO) {
        log.info("骑手查询待抢订单: {}", riderPageQueryDTO);
        // 待抢单 = 商户已接单(3)，且 rider_id 为空（由 OrderMapper.pageQueryRider 保证）
        riderPageQueryDTO.setStatus(Orders.CONFIRMED);

        PageResult pageResult = orderService.pageQueryRider(riderPageQueryDTO);
        return Result.success(pageResult);
    }
}
