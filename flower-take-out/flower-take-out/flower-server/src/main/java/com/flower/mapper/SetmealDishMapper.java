package com.flower.mapper;

import com.flower.entity.SetmealDish;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;


@Mapper
public interface SetmealDishMapper {
    /**
     * 根据商品id查询对应的套餐id
     * @param dishId
     * @return
     */
    //select setmeal_id from setmeal_dish where dish_id in (1,2,3,4)
    List<Long> getSetmealIdsByDishId(@Param("dishIds") List<Long> dishId);

    /**
     * 套餐关联商品
     * @param setmealDishes
     */
    void insertBatch(List<SetmealDish> setmealDishes);

    /**
     * 删除套餐的同时删除商品表中数据
     * @param ids
     */
    void deleteBySetmealIds(List<Long> ids);
}
