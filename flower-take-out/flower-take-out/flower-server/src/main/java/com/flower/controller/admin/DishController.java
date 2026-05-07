package com.flower.controller.admin;

import com.flower.dto.DishDTO;
import com.flower.dto.DishPageQueryDTO;
import com.flower.result.PageResult;
import com.flower.result.Result;
import com.flower.service.DishService;
import com.flower.vo.DishVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Set;

/**
 * 商品管理
 */
@RestController
@RequestMapping("/admin/dish")
@Api(tags = "商品相关接口")
@Slf4j
public class DishController {

    @Autowired
    private DishService dishService;
    @Autowired
    private RedisTemplate redisTemplate;

    /**
     * 新增商品
     * @param dishDTO
     * @return
     */
    @PostMapping
    @ApiOperation("新增商品")
    public Result save(@RequestBody DishDTO dishDTO){
        log.info("新增商品：{}",dishDTO);
        dishService.save(dishDTO);

        //清理缓存数据
        String key = "dish_"+dishDTO.getCategoryId();
        cleanCache(key);
        return Result.success();
    }

    /**
     * 商品分页查询
     * @param dishPageQueryDTO
     * @return
     */
    @GetMapping("/page")
    @ApiOperation("商品分页查询")
    public Result<PageResult> page(DishPageQueryDTO dishPageQueryDTO){
        log.info("商品分页查询：{}",dishPageQueryDTO);
        PageResult pageResult=dishService.pageQuery(dishPageQueryDTO);
        return Result.success(pageResult);
    }

    /**
     * 商品批量删除
     * @param ids
     * @return
     */
    @DeleteMapping
    @ApiOperation("商品批量删除")
    public Result delete(@RequestParam List<Long> ids){
        log.info("商品批量删除：{}",ids);
        dishService.deleteBatch(ids);

        //将所有的商品缓存数据清理，所有一dish_开头的key
        cleanCache("dish_*");


        return Result.success();
    }

    /**
     * 根据id查询商品
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    @ApiOperation("根据id查询商品")
    public Result<DishVO> getById(@PathVariable Long id){
        log.info("根据id查询商品：{}",id);
        DishVO dishVO = dishService.getById(id);
        return Result.success(dishVO);
    }

    /**
     * 修改商品
     * @param dishDTO
     * @return
     */
    @PutMapping
    @ApiOperation("修改商品")
    public Result update(@RequestBody DishDTO dishDTO){
        log.info("修改商品：{}",dishDTO);
        dishService.update(dishDTO);

        //将所有的商品缓存数据清理，所有一dish_开头的key
        cleanCache("dish_*");

        return Result.success();
    }

    /**
     * 商品起售停售
     * @param status
     * @param id
     * @return
     */
    @PostMapping("/status/{status}") // 注意这里路径要匹配 /admin/dish/status/{status}
    @ApiOperation("商品起售停售")
    public Result<String> startOrStop(@PathVariable Integer status, Long id) {
        log.info("商品起售停售：{},{}", status, id);
        dishService.startOrStop(status, id);

        //将所有的商品缓存数据清理，所有一dish_开头的key
        cleanCache("dish_*");

        return Result.success();
    }

    /**
     * 根据分类id查询商品
     * @param categoryId
     * @return
     */
    @GetMapping("/list")
    @ApiOperation("根据分类id查询商品")
    public Result<List<DishVO>> list(Long categoryId) {
        log.info("根据分类id查询商品：{}", categoryId);
        // 这里调用 service 层的方法
        List<DishVO> list = dishService.list(categoryId);
        return Result.success(list);
    }

    /**
     * 清理缓存数据
     * @param pattern
     */
    private void cleanCache(String pattern){
        Set keys=redisTemplate.keys(pattern);
        log.info("正在清理缓存，匹配到的keys有：{}", keys);
        redisTemplate.delete(keys);
    }

}
