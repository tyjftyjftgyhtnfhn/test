package com.hh.flow.dto;

import java.util.List;

/**
 * @description:  工作流内置参数
 * @author minliuhua
 * @date: 2023/3/31 17:18
 */
public class FlowParams
{
    private static final long serialVersionUID = 1L;

    /** 流程编码 */
    private String flowCode;

    /** 用户账号，唯一标识就行 */
    private String createBy;

    /** 用户昵称 */
    private String nickName;


    /** 角色对象 */
    private List<String> roles;

    public String getFlowCode() {
        return flowCode;
    }

    public void setFlowCode(String flowCode) {
        this.flowCode = flowCode;
    }

    public String getCreateBy() {
        return createBy;
    }

    public void setCreateBy(String createBy) {
        this.createBy = createBy;
    }

    public String getNickName() {
        return nickName;
    }

    public void setNickName(String nickName) {
        this.nickName = nickName;
    }

    public List<String> getRoles() {
        return roles;
    }

    public void setRoles(List<String> roles) {
        this.roles = roles;
    }
}
