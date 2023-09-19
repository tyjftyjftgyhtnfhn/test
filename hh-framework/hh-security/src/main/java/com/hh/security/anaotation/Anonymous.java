package com.hh.security.anaotation;

import java.lang.annotation.*;

/**
 * 匿名访问不鉴权注解
 *
 * @author hh
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface Anonymous {
}
