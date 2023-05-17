package com.hh.flow.utils;

import org.springframework.beans.BeansException;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.config.BeanFactoryPostProcessor;
import org.springframework.beans.factory.config.ConfigurableListableBeanFactory;
import org.springframework.context.ApplicationContext;
import org.springframework.context.ApplicationContextAware;
import org.springframework.stereotype.Component;

import static org.springframework.core.ResolvableType.forRawClass;

/**
 * spring工具类 方便在非spring管理环境中获取bean
 *
 * @author hh
 */
@Component
public final class FlowSpringUtil implements BeanFactoryPostProcessor, ApplicationContextAware
{
    /** Spring应用上下文环境 */
    private static ConfigurableListableBeanFactory beanFactory;

    private static ApplicationContext applicationContext;

    @Override
    public void postProcessBeanFactory(ConfigurableListableBeanFactory beanFactory) throws BeansException
    {
        FlowSpringUtil.beanFactory = beanFactory;
    }

    @Override
    public void setApplicationContext(ApplicationContext applicationContext) throws BeansException
    {
        FlowSpringUtil.applicationContext = applicationContext;
    }

    /**
     * 获取类型为requiredType的对象
     *
     * @param clz
     * @return
     * @throws BeansException
     *
     */
    public static <T> T getBean(Class<T> clz) throws BeansException
    {
        T result = (T) beanFactory.getBean(clz);
        return result;
    }

    /**
     * 获取类型为requiredType的对象, 不抛异常
     *
     * @param clz
     * @return
     * @throws BeansException
     *
     */
    public static <T> T getBeanNoException(Class<T> clz)
    {
        ObjectProvider<T> objectProvider = beanFactory.getBeanProvider(forRawClass(clz), false);
        T result = objectProvider.getIfAvailable();
        return result;
    }

}
