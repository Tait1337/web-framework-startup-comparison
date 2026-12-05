package com.example;

import org.springframework.aot.generate.Generated;
import org.springframework.beans.factory.config.BeanDefinition;
import org.springframework.beans.factory.support.RootBeanDefinition;

/**
 * Bean definitions for {@link App}.
 */
@Generated
public class App__BeanDefinitions {
  /**
   * Get the bean definition for 'app'.
   */
  public static BeanDefinition getAppBeanDefinition() {
    RootBeanDefinition beanDefinition = new RootBeanDefinition(App.class);
    beanDefinition.setInstanceSupplier(App::new);
    return beanDefinition;
  }
}
