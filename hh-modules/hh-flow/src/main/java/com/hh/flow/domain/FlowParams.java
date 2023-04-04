package com.hh.flow.domain;

import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.List;

/**
 * @description:  工作流内置参数
 * @author minliuhua
 * @date: 2023/3/31 17:18
 */
@Data
@EqualsAndHashCode
public class FlowParams
{
    private static final long serialVersionUID = 1L;

    /** 流程编码 */
    private String flowCode;

    /** 用户账号，唯一标识就行 */
    private String userName;

    /** 用户昵称 */
    private String nickName;


    /** 角色对象 */
    private List<FlowRole> roles;

}
