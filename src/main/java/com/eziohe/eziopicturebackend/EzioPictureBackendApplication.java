package com.eziohe.eziopicturebackend;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.EnableAspectJAutoProxy;
import org.springframework.scheduling.annotation.EnableAsync;

@EnableAsync
@SpringBootApplication
@MapperScan("com.eziohe.eziopicturebackend.mapper")
@EnableAspectJAutoProxy(exposeProxy = true)
public class EzioPictureBackendApplication {

    public static void main(String[] args) {
        SpringApplication.run(EzioPictureBackendApplication.class, args);
    }

}
