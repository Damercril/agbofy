package com.neiba.tech.core.config;

import io.smallrye.config.ConfigMapping;
import io.smallrye.config.WithDefault;
import io.smallrye.config.WithName;

import java.util.List;
import java.util.Optional;

@ConfigMapping(prefix = "app")
public interface AppConfig {
    @WithName("name")
    @WithDefault("AGBOFY")
    String name();

    @WithName("version")
    @WithDefault("0.0.0")
    String version();

    @WithName("fire_base_config_file")
    @WithDefault("/root/agbofy/messenger-app-e8eac-firebase-adminsdk-iswkq-d93892a39f.json")
    String fire_base_config_file();

    @WithName("base_assets_folder")
    @WithDefault("/root/agbofy/")
    String base_assets_folder();

    @WithName("slack_token")
    @WithDefault("")
    String slackToken();

    Dashboard dashboard();

    interface Dashboard {
        @WithName("base_link")
        @WithDefault("https://dashboard.agbofy.fr")
        String base_link();

        @WithName("version")
        @WithDefault("0.0.0")
        String version();
    }

    Api api();

    interface Api {
        @WithName("base_link")
        @WithDefault("https://agbofy-api.poc-demo.com")
        String base_link();

        @WithName("version")
        @WithDefault("0.0.0")
        String version();
    }

    Cloudinary cloudinary();

    interface Cloudinary {
        @WithName("cloud_name")
        String cloudName();

        @WithName("api_key")
        String apiKey();

        @WithName("api_secret")
        String apiSecret();

        @WithName("folder")
        String folder();
    }

    //token
    Security security();

    interface Security {
        Token token();

        interface Token {
            @WithName("duration_auth")
            @WithDefault("620")
            String durationAuth();

            @WithName("duration_confirm")
            @WithDefault("620")
            String durationConfirm();
        }
    }


    RethinkDb rethinkDb();

    interface RethinkDb {

        @WithName("name")
        @WithDefault("ikuiz_messenger")
        String name();

        @WithName("address")
        @WithDefault("0.0.0.0")
        String address();

        @WithName("port")
        @WithDefault("2015")
        Integer port();

        @WithName("user")
        @WithDefault("admin")
        String user();

        @WithName("password")
        @WithDefault("")
        Optional<String> password();


    }

    ExternalApp externalApp();

    interface ExternalApp {
        @WithName("base_api_link")
        String baseApiLink();

        @WithName("version")
        String version();

        @WithName("token")
        String token();
    }


    ZipCodeStackConfig zipCodeStackConfig();

    interface ZipCodeStackConfig {
        @WithName("keys")
        List<String> keys();

        @WithName("link")
        String link();

    }

    PaymentGateway paymentGateway();

    interface PaymentGateway {

        @WithName("app-id")
        @WithDefault("503413")
        String siteId();

        @WithName("app-key")
        @WithDefault("949858467641034b23050f0.53658580")
        String apiKey();

        @WithName("secret")
        @WithDefault("503413")
        String secret();
        @WithName("base-url")
        @WithDefault("https://api.cinetpay.com/v1/")
        String baseUrl();
    }
}
