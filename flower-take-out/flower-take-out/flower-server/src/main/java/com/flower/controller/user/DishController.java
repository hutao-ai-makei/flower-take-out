package com.flower.controller.user;

import com.flower.result.Result;
import com.flower.service.DishService;
import com.flower.vo.DishVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.serializer.SerializationException;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController("userDishController")
@RequestMapping("/user/dish")
@Slf4j
@Api(tags = "C端-商品浏览接口")
public class DishController {
    @Autowired
    private DishService dishService;
    @Autowired
    private RedisTemplate redisTemplate;

    /**
     * 根据分类id查询商品
     *
     * @param categoryId
     * @return
     */
    @GetMapping("/list")
    @ApiOperation("根据分类id查询商品")
    public Result<List<DishVO>> list(Long categoryId) {

        //构造redis中的key，规则：dish_分类id
        String key = "dish_" + categoryId;

        List<DishVO> list = null;
        // 查询redis中是否存在商品数据。若历史缓存结构不兼容则清除后回源数据库
        try {
            list = (List<DishVO>) redisTemplate.opsForValue().get(key);
        } catch (SerializationException e) {
            log.warn("商品缓存反序列化失败，已删除脏缓存 key={}", key, e);
            redisTemplate.delete(key);
        }
        if(list != null && list.size()>0){
            //如果存在，直接返回，无须查询数据库
            return Result.success(list);
        }

        //如果不存在，查询数据库，将查询到的数据存入redis
        list = dishService.list(categoryId);
        redisTemplate.opsForValue().set(key,list);

        return Result.success(list);
    }

}
