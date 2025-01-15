package com.neiba.tech.core.annotations;

import java.lang.annotation.Retention;
import java.lang.annotation.Target;

import static java.lang.annotation.ElementType.TYPE;
import static java.lang.annotation.RetentionPolicy.RUNTIME;

@Retention(RUNTIME)
@Target({TYPE})
public @interface RethinkTable {
    String tableName();

    String[] ids() default {"id"};

    String[] dropDownFieldsName() default {"name"};

    String singleMediaField() default "";

    String multiMediaFields() default "";
}
