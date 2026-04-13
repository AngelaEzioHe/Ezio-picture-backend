package com.eziohe.eziopicturebackend.model.dto.user;

import lombok.Data;

import java.io.Serializable;

/**
 * @Author: AngelaEzioHe
 * @Date: 2026/3/29 19:38
 */

@Data
public class UserRegisterRequest implements Serializable {

    private static final long serialVersionUID = 616229456580167472L;

    /**
     * 账号
     */
    private String userAccount;

    /**
     * 密码
     */
    private String userPassword;

    /**
     * 确认密码
     */
    private String checkPassword;
}
