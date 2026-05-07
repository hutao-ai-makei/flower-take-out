package com.flower.vo;

import com.flower.entity.OrderDetail;
import com.flower.entity.Orders;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.io.Serializable;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class OrderVO extends Orders implements Serializable {

    //订单商品信息
    private String orderDishes;

    //订单详情
    private List<OrderDetail> orderDetailList;

}
