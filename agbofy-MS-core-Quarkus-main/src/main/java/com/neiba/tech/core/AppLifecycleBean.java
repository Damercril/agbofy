package com.neiba.tech.core;

import io.quarkus.runtime.ShutdownEvent;
import io.quarkus.runtime.StartupEvent;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.event.Observes;


@ApplicationScoped
public class AppLifecycleBean {

    void onStart(@Observes StartupEvent ev) {

    }

    void onStop(@Observes ShutdownEvent ev) {
    }

}
