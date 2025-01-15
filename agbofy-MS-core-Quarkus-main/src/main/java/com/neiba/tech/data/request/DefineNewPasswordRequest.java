package com.neiba.tech.data.request;

 import jakarta.validation.constraints.NotNull;

public class DefineNewPasswordRequest {

    @NotNull
    public String password;
    @NotNull
    public String otp;
    @NotNull
    public String line;

}
