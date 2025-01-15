package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Otp;
import jakarta.enterprise.context.ApplicationScoped;


@ApplicationScoped
public class OtpService extends BaseCrudService<Otp> {

    public OtpService() {
        super(Otp.class);
    }
}