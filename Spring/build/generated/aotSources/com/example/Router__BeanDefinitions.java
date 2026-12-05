package com.example;

import org.springframework.aot.generate.Generated;
import org.springframework.beans.factory.aot.BeanInstanceSupplier;
import org.springframework.beans.factory.config.BeanDefinition;
import org.springframework.beans.factory.support.RootBeanDefinition;
import org.springframework.context.annotation.ConfigurationClassUtils;
import org.springframework.core.ResolvableType;
import org.springframework.web.reactive.function.server.RouterFunction;
import org.springframework.web.reactive.function.server.ServerResponse;

/**
 * Bean definitions for {@link Router}.
 */
@Generated
public class Router__BeanDefinitions {
  /**
   * Get the bean definition for 'router'.
   */
  public static BeanDefinition getRouterBeanDefinition() {
    RootBeanDefinition beanDefinition = new RootBeanDefinition(Router.class);
    beanDefinition.setTargetType(Router.class);
    ConfigurationClassUtils.initializeConfigurationClass(Router.class);
    beanDefinition.setInstanceSupplier(Router$$SpringCGLIB$$0::new);
    return beanDefinition;
  }

  /**
   * Get the bean instance supplier for 'route'.
   */
  private static BeanInstanceSupplier<RouterFunction> getRouteInstanceSupplier() {
    return BeanInstanceSupplier.<RouterFunction>forFactoryMethod(Router$$SpringCGLIB$$0.class, "route", Handler.class)
            .withGenerator((registeredBean, args) -> registeredBean.getBeanFactory().getBean("router", Router.class).route(args.get(0)));
  }

  /**
   * Get the bean definition for 'route'.
   */
  public static BeanDefinition getRouteBeanDefinition() {
    RootBeanDefinition beanDefinition = new RootBeanDefinition(RouterFunction.class);
    beanDefinition.setTargetType(ResolvableType.forClassWithGenerics(RouterFunction.class, ServerResponse.class));
    beanDefinition.setFactoryBeanName("router");
    beanDefinition.setInstanceSupplier(getRouteInstanceSupplier());
    return beanDefinition;
  }
}
