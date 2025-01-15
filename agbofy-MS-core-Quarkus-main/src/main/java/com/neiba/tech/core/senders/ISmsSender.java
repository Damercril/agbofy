package com.neiba.tech.core.senders;

public interface ISmsSender {
    boolean send(String phone, String message) throws Exception;
}
