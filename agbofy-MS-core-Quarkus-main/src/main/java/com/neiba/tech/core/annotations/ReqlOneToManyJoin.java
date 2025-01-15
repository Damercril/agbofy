package com.neiba.tech.core.annotations;


import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.Target;

import static java.lang.annotation.RetentionPolicy.RUNTIME;

@Retention(RUNTIME)
@Target({ElementType.FIELD})
public @interface ReqlOneToManyJoin {
    Class joinEntity();

    String joinColumn();
    String ownColumn() default "id";

    int limit() default 100;
}
