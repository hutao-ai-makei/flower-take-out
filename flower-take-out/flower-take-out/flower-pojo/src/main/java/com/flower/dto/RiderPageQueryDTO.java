package com.flower.dto;

import lombok.Data;
import java.io.Serializable;

@Data
public class RiderPageQueryDTO implements Serializable {
    private int page;
    private int pageSize;
    private Integer status; // 订单状态
    private Long riderId;   // 骑手ID
}