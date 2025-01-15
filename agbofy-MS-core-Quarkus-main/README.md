# AGBOFY core-ms

This project uses Quarkus, the Supersonic Subatomic Java Framework.

If you want to learn more about Quarkus, please visit its website: https://quarkus.io/ .

## Running the application in dev mode

You can run your application in dev mode that enables live coding using:

```shell script
./mvnw compile quarkus:dev
```

> **_NOTE:_**  Quarkus now ships with a Dev UI, which is available in dev mode only at http://localhost:8080/q/dev/.

## Packaging and running the application

The application can be packaged using:

```shell script
./mvnw package
```

It produces the `quarkus-run.jar` file in the `target/quarkus-app/` directory.
Be aware that it’s not an _über-jar_ as the dependencies are copied into the `target/quarkus-app/lib/` directory.

The application is now runnable using `java -jar target/quarkus-app/quarkus-run.jar`.

If you want to build an _über-jar_, execute the following command:

```shell script
./mvnw package -Dquarkus.package.type=uber-jar
```

The application, packaged as an _über-jar_, is now runnable using `java -jar target/*-runner.jar`.

## Creating a native executable

You can create a native executable using:

```shell script
./mvnw package -Dnative
```

Or, if you don't have GraalVM installed, you can run the native executable build in a container using:

```shell script
./mvnw package -Dnative -Dquarkus.native.container-build=true
```

You can then execute your native executable with: `./target/agbofy-core-ms-1.0-SNAPSHOT-runner`

If you want to learn more about building native executables, please consult https://quarkus.io/guides/maven-tooling.

## Related Guides

- Hibernate Validator ([guide](https://quarkus.io/guides/validation)): Validate object properties (field, getter) and
  method parameters for your beans (REST, CDI, Jakarta Persistence)
- SmallRye OpenAPI ([guide](https://quarkus.io/guides/openapi-swaggerui)): Document your REST APIs with OpenAPI - comes
  with Swagger UI
- YAML Configuration ([guide](https://quarkus.io/guides/config-yaml)): Use YAML to configure your Quarkus application
- WebSockets ([guide](https://quarkus.io/guides/websockets)): WebSocket communication channel support
- Mailer ([guide](https://quarkus.io/guides/mailer)): Send emails
- SmallRye JWT ([guide](https://quarkus.io/guides/security-jwt)): Secure your applications with JSON Web Token
- SmallRye JWT Build ([guide](https://quarkus.io/guides/security-jwt-build)): Create JSON Web Token with SmallRye JWT
  Build API

## Provided Code

### YAML Config

Configure your application with YAML

[Related guide section...](https://quarkus.io/guides/config-reference#configuration-examples)

The Quarkus application configuration is located in `src/main/resources/application.yml`.

### RESTEasy Reactive

Easily start your Reactive RESTful Web Services

[Related guide section...](https://quarkus.io/guides/getting-started-reactive#reactive-jax-rs-resources)

### RESTEasy Reactive Qute

Create your web page using Quarkus RESTEasy Reactive & Qute

[Related guide section...](https://quarkus.io/guides/qute#type-safe-templates)

### WebSockets

WebSocket communication channel starter code

[Related guide section...](https://quarkus.io/guides/websockets)


## Configurations privées

Certaines configurations sont privées et ne sont pas versionnées. 
On peut sité les fichiers suivants :
- agbofy-e97b0-firebase-adminsdk-qveoa-ebc3547381.json ( prendre le soin de mettre sur le serveur manuellement )


```shell
./mvnw clean package -Dquarkus.package.type=legacy-jar -Dmaven.test.skip=true -Dquarkus.profile=prod 
```

##TEST

```shell
./mvnw clean package -Dquarkus.package.type=legacy-jar -Dmaven.test.skip=true -Dquarkus.profile=test 
rm -rf target.zip 
zip -r target.zip target 
scp -rv  target.zip root@185.98.139.211:/root/agbofy/ 
```

<VirtualHost agbofy-api.poc-demo.com:80>
        define apps_ip 127.0.0.1:9087
        define domaine_name agbofy-api.poc-demo.com

        ServerName ${domaine_name}
        RewriteEngine On
        RewriteCond %{HTTP:Upgrade} =websocket [NC]
        RewriteRule /(.*) ws://${apps_ip}/$1 [P,L]
        RewriteCond %{HTTP:Upgrade} !=websocket [NC]
        RewriteRule /(.*) http://${apps_ip}/$1 [P,L]
        ProxyPass / http://${apps_ip}/
        ProxyPass / ws://${apps_ip}/
        ProxyPassReverse / http://${apps_ip}/
        ProxyRequests Off
</VirtualHost>



## Template 

https://github.com/abuanwar072/Flutter-Shop-UI-Kit