package com.flower.vo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RiderOrdersVO implements Serializable {

    private BigDecimal todayIncome;  // 今日收入
    private BigDecimal totalIncome;  // 累计收入
    private Integer orderCount;      // 累计完成订单数

}