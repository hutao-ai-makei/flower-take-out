package com.flower.service;

import com.flower.dto.DishDTO;
import com.flower.dto.DishPageQueryDTO;
import com.flower.result.PageResult;
import com.flower.vo.DishVO;

import java.util.List;

public interface DishService {
    /**
     * 新增商品（不包含口味）
     * @param dishDTO
     */
    void save(DishDTO dishDTO);

    /**
     * 商品分页查询
     * @param dishPageQueryDTO
     * @return
     */
    PageResult pageQuery(DishPageQueryDTO dishPageQueryDTO);

    /**
     * 商品批量删除
     * @param ids
     */
    void deleteBatch(List<Long> ids);

    /***
     * 根据id查询商品
     * @param id
     * @return
     */
    DishVO getById(Long id);

    /**
     * 根据id修改商品基本信息（不包含口味）
     * @param dishDTO
     */
    void update(DishDTO dishDTO);

    /**
     * 商品启售和停售
     * @param status
     * @param id
     */
    void startOrStop(Integer status, Long id);

    /**
     * 根据分类id查询商品
     * @param categoryId
     * @return
     */
    List<DishVO> list(Long categoryId);
}
