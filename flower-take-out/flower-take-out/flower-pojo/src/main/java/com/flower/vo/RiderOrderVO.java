package com.flower.vo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RiderOrderVO implements Serializable {
    private Long id;
    private String number; // 订单号
    private String address; // 收货地址
    private String phone; // 联系人手机号
    private String consignee; // 联系人姓名
    private LocalDateTime orderTime; // 下单时间
    private Double amount; // 订单金额
}