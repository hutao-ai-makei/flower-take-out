package com.flower.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.flower.constant.MessageConstant;
import com.flower.constant.StatusConstant;
import com.flower.dto.DishDTO;
import com.flower.dto.DishPageQueryDTO;
import com.flower.entity.Dish;
import com.flower.exception.DeletionNotAllowedException;
import com.flower.mapper.DishMapper;
import com.flower.mapper.SetmealDishMapper;
import com.flower.result.PageResult;
import com.flower.service.DishService;
import com.flower.vo.DishVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
@Slf4j
public class DishServiceimpl implements DishService{

    @Autowired
    private DishMapper dishMapper;
    @Autowired
    private SetmealDishMapper setmealDishMapper;
    /**
     * 新增商品（不包含口味）
     * @param dishDTO
     */
    @Transactional
    public void save(DishDTO dishDTO) {

        Dish dish = new Dish();

        BeanUtils.copyProperties(dishDTO,dish);

        //向商品表插入一条数据
        dishMapper.insert(dish);
    }

    /**
     * 商品分页查询
     * @param dishPageQueryDTO
     * @return
     */
    public PageResult pageQuery(DishPageQueryDTO dishPageQueryDTO) {
        PageHelper.startPage(dishPageQueryDTO.getPage(),dishPageQueryDTO.getPageSize());
        Page<DishVO> page = dishMapper.pageQuery(dishPageQueryDTO);
        return new PageResult(page.getTotal(),page.getResult());
    }

    /**
     * 商品批量删除
     * @param ids
     */
    @Transactional
    public void deleteBatch(List<Long> ids) {
        //判断商品是否能够删除--是否存在起售中的商品
        for (Long id : ids) {
            Dish dish = dishMapper.getById(id);
            if(dish.getStatus() == StatusConstant.ENABLE){
                //当前商品处于起售中，不能删除
                throw new DeletionNotAllowedException(MessageConstant.DISH_ON_SALE);
            }
        }

        //判断商品是否能够删除--是否被套餐关联
        List<Long> setmealIds = setmealDishMapper.getSetmealIdsByDishId(ids);
        if(setmealIds!=null&&setmealIds.size()>0){
            //当前商品被套餐关联，不能删除
            throw new DeletionNotAllowedException(MessageConstant.DISH_BE_RELATED_BY_SETMEAL);
        }

        //根据商品id集合批量删除商品数据
        //sql:delete from dish where id in(?,?,?,?)
        dishMapper.deleteByIds(ids);
    }

    /**
     * 根据id查询商品
     * @param id
     * @return
     */
    public DishVO getById(Long id) {
        //根据id查询商品数据
        Dish dish = dishMapper.getById(id);

        //将查询到的数据封装到VO
        DishVO dishVO = new DishVO();
        BeanUtils.copyProperties(dish,dishVO);

        return dishVO;
    }

    /**
     * 根据id修改商品基本信息
     * @param dishDTO
     */
    public void update(DishDTO dishDTO) {
        Dish dish = new Dish();
        BeanUtils.copyProperties(dishDTO,dish);

        //修改商品表基本信息
        dishMapper.update(dish);
    }

    /**
     * 商品起售停售
     * @param status
     * @param id
     */
    public void startOrStop(Integer status, Long id) {
        // 构造一个 Dish 对象，只设置 id 和 status 属性
        Dish dish = Dish.builder()
                .id(id)
                .status(status)
                .build();
        // 调用 Mapper 的通用 update 方法
        dishMapper.update(dish);
    }

    /**
     * 根据分类id查询商品
     * @param categoryId
     * @return
     */
    public List<DishVO> list(Long categoryId) {
        Dish dish = Dish.builder()
                .categoryId(categoryId)
                .status(StatusConstant.ENABLE)
                .build();
        List<Dish> dishList = dishMapper.list(dish);
        List<DishVO> dishVOList = new ArrayList<>();
        for (Dish dish1 : dishList) {
            DishVO dishVO = new DishVO();
            BeanUtils.copyProperties(dish1,dishVO);
            dishVOList.add(dishVO);
        }
        return dishVOList;
    }
}
