package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Device;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class DeviceService extends BaseCrudService<Device> {
    public DeviceService() {
        super(Device.class);
    }
}
