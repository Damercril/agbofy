package com.neiba.tech.core.commons;

public class HttpContextStatus {
    public static final int SUCCESS_OPERATION = 200;

    public static final int ERROR_RESOURCE_NOT_FOUND = 400;
    public static final int ERROR_DATA_NOT_VALID = 443;
    public static final int ERROR_SHOP_NOT_AVAILABLE = 743;

    public static final int SERVER_ERROR = 500;
    public static final int ERROR_FAIL_CREATION = 501;


    public static final int ERROR_ENTRY_ALREADY_EXIST = 4001;
    public static final int ERROR_ENTRY_NOT_FOUND = 4002;


    public static final int AUTH_FAIL_CLIENT_NOT_FOUND = 3001;
    public static final int AUTH_FAIL_PASSWORD_NOT_MATCHED = 3002;
    public static final int AUTH_FAIL_CLIENT_NOT_ACTIVE = 3003;


    // MOBILE OP
    public static final int MOBILE_SUCCESS_OPERATION = 2000;

    public static final int MOBILE_ERROR_RESOURCE_NOT_FOUND = 4000;
    public static final int MOBILE_ERROR_ACCESS_DENIED = 4001;
    public static final int MOBILE_ERROR_OTP_NOT_FOUND = 4020;
    public static final int MOBILE_ERROR_OTP_EXPIRED = 4021;
    public static final int MOBILE_ERROR_OTP_USED = 4022;
    public static final int MOBILE_PAYMENT_OPERATION_FAILED = 4023;
    public static final int MOBILE_ORDER_CONTAIN_ARTICLE_SOLD_OUT = 4024;
    public static final int MOBILE_ERROR_ACCOUNT_NOT_ACTIVATED = 4011;
    public static final int MOBILE_ERROR_DATA_NOT_VALID = 4430;
    public static final int MOBILE_ERROR_DATA_NOT_FOUND = 4431;
    public static final int MOBILE_ERROR_DATA_ALREADY_EXIST = 4432;
    public static final int MOBILE_ERROR_USER_PSEUDO_ALREADY_EXIST = 4433;
    public static final int MOBILE_ERROR_OPERATION_NOT_INITIALIZE = 4434;
    public static final int MOBILE_ERROR_PASSWORD_NOT_DEFINED = 4600;
    public static final int MOBILE_ERROR_PASSWORD_NOT_MATCH = 4601;
    public static final int MOBILE_OPERATION_NOT_AUTHORIZE = 7000;

    public static final int PAYMENT_INITIALIZED = 2020;
}
