package com.flower.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.flower.constant.MessageConstant;
import com.flower.constant.StatusConstant;
import com.flower.dto.SetmealDTO;
import com.flower.dto.SetmealPageQueryDTO;
import com.flower.entity.Setmeal;
import com.flower.entity.SetmealDish;
import com.flower.exception.DeletionNotAllowedException;
import com.flower.mapper.SetmealDishMapper;
import com.flower.mapper.SetmealMapper;
import com.flower.result.PageResult;
import com.flower.service.SetmealService;
import com.flower.vo.DishItemVO;
import com.flower.vo.SetmealVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Slf4j
public class SetmealServiceImpl implements SetmealService {

    @Autowired
    private SetmealMapper setmealMapper;
    @Autowired
    private SetmealDishMapper setmealDishMapper;

    /**
     * 新增套餐，同时需要保存套餐和商品的关联关系
     * @param setmealDTO
     */
    @Transactional // 重点1：开启事务，保证两步数据库操作要么同时成功，要么同时失败
    public void saveWithDish(SetmealDTO setmealDTO) {
        // 1. 保存套餐的基本信息
        Setmeal setmeal = new Setmeal();
        BeanUtils.copyProperties(setmealDTO, setmeal);

        // 向 setmeal 表插入数据
        setmealMapper.insert(setmeal);

        // 重点2：拿到上一步 MyBatis 自动回填的套餐 ID
        Long setmealId = setmeal.getId();

        // 2. 保存套餐和商品的关联关系
        List<SetmealDish> setmealDishes = setmealDTO.getSetmealDishes();
        if (setmealDishes != null && setmealDishes.size() > 0) {
            // 遍历商品列表，为每一个商品对象赋予套餐的 ID
            setmealDishes.forEach(setmealDish -> {
                setmealDish.setSetmealId(setmealId);
            });
            // 批量向 setmeal_dish 表插入数据
            setmealDishMapper.insertBatch(setmealDishes);
        }
    }

    /**
     * 套餐分页查询
     * @param setmealPageQueryDTO
     * @return
     */
    public PageResult pageQuery(SetmealPageQueryDTO setmealPageQueryDTO) {

        PageHelper.startPage(setmealPageQueryDTO.getPage(),setmealPageQueryDTO.getPageSize());
        Page<SetmealVO> page = setmealMapper.pageQuery(setmealPageQueryDTO);
        return new PageResult(page.getTotal(),page.getResult());
    }

    /**
     * 套餐批量删除
     * @param ids
     */
    @Transactional
    public void deleteBatch(List<Long> ids) {
        //判断ids是否为空
        if(ids == null || ids.size() == 0){
            throw new DeletionNotAllowedException(MessageConstant.SETMEAL_IDS_IS__NULL);
        }
        //判断套餐是否能够删除--是否存在起售中的套餐
        for (Long id : ids) {
            Setmeal setmeal = setmealMapper.getById(id);
            if(setmeal.getStatus() == StatusConstant.ENABLE){
                //当前套餐处于起售中，不能删除
                throw new DeletionNotAllowedException(MessageConstant.SETMEAL_ON_SALE);
            }
        }
        //根据套餐id集合批量删除套餐数据
        //sql:delete from setmeal where id in(?,?,?,?)
        setmealMapper.deleteByIds(ids);

        //同时删除套餐商品关系表中的关联数据
        setmealDishMapper.deleteBySetmealIds(ids);

    }

    /**
     * 根据id查询套餐
     * @param id
     * @return
     */
    public SetmealVO getBySetmealId(Long id) {
        //根据id查询套餐
        Setmeal setmeal = setmealMapper.getById(id);

        //将套餐数据封装到VO
        SetmealVO setmealVO = new SetmealVO();
        BeanUtils.copyProperties(setmeal,setmealVO);

        return setmealVO;
    }

    /**
     * 修改套餐
     * @param setmealDTO
     */
    public void update(SetmealDTO setmealDTO) {
        Setmeal setmeal = new Setmeal();
        BeanUtils.copyProperties(setmealDTO,setmeal);

        setmealMapper.update(setmeal);
    }

    /**
     * 套餐起售和停售
     * @param status
     * @param id
     */
    public void startOrStop(Integer status, Long id) {
        Setmeal setmeal = Setmeal.builder()
                .id(id)
                .status(status)
                .build();
        setmealMapper.update(setmeal);
    }

    /**
     * 条件查询
     * @param setmeal
     * @return
     */
    public List<Setmeal> list(Setmeal setmeal) {
        List<Setmeal> list = setmealMapper.list(setmeal);
        return list;
    }

    /**
     * 根据id查询商品选项
     * @param id
     * @return
     */
    public List<DishItemVO> getDishItemById(Long id) {
        return setmealMapper.getDishItemBySetmealId(id);
    }

}