package com.sky.controller.rider;


import com.sky.dto.RiderPageQueryDTO;
import com.sky.result.PageResult;
import com.sky.result.Result;
import com.sky.service.OrderService;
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
        // 关键点：根据咱们之前的推测，待派送（待抢单）的状态码是 3
        riderPageQueryDTO.setStatus(3);

        PageResult pageResult = orderService.pageQueryRider(riderPageQueryDTO);
        return Result.success(pageResult);
    }
}
