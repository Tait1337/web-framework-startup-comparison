package com.example;

import org.springframework.aot.generate.Generated;
import org.springframework.beans.factory.config.BeanDefinition;
import org.springframework.beans.factory.support.RootBeanDefinition;

/**
 * Bean definitions for {@link Handler}.
 */
@Generated
public class Handler__BeanDefinitions {
  /**
   * Get the bean definition for 'handler'.
   */
  public static BeanDefinition getHandlerBeanDefinition() {
    RootBeanDefinition beanDefinition = new RootBeanDefinition(Handler.class);
    beanDefinition.setInstanceSupplier(Handler::new);
    return beanDefinition;
  }
}
