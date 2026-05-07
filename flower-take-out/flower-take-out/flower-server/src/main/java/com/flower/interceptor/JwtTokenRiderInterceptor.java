package com.flower.interceptor;

import com.flower.constant.JwtClaimsConstant;
import com.flower.properties.JwtProperties;
import com.flower.utils.JwtUtil;
import com.flower.context.BaseContext;
import io.jsonwebtoken.Claims;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.HandlerInterceptor;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * jwt令牌校验拦截器（骑手端）
 */
@Component
@Slf4j
public class JwtTokenRiderInterceptor implements HandlerInterceptor {

    @Autowired
    private JwtProperties jwtProperties;

    /**
     * 校验jwt
     */
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        // 判断当前拦截到的是Controller的方法还是其他资源
        if (!(handler instanceof HandlerMethod)) {
            // 当前拦截到的不是动态方法，直接放行
            return true;
        }

        // 1、从请求头中获取令牌
        String token = request.getHeader(jwtProperties.getRiderTokenName());

        // 2、校验令牌
        try {
            log.info("jwt校验:{}", token);
            Claims claims = JwtUtil.parseJWT(jwtProperties.getRiderSecretKey(), token);
            Long riderId = Long.valueOf(claims.get(JwtClaimsConstant.RIDER_ID).toString());
            log.info("当前骑手id：{}", riderId);

            // 3、将骑手ID存入ThreadLocal（非常重要！后续抢单全靠它）
            BaseContext.setCurrentId(riderId);

            // 4、通过校验，放行
            return true;
        } catch (Exception ex) {
            // 5、不通过，响应401状态码
            response.setStatus(401);
            return false;
        }
    }
}