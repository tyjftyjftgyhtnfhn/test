package com.hh.flow.domain;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.hh.flow.dto.PageDto;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import java.util.Date;
import java.util.List;

/**
 * 流程定义对象 flow_definition
 *
 * @author hh
 * @date 2023-03-29
 */
public class FlowDefinition extends PageDto {
    private static final long serialVersionUID = 1L;

    /** 主键 */
    private Long id;

    /** 流程编码 */
    @NotBlank(message = "流程编码不能为空")
    @Size(max = 40, message = "流程编码长度不能超过40")
    private String flowCode;

    /** 流程名称 */
    @NotBlank(message = "流程名称不能为空")
    @Size(max = 100, message = "流程名称长度不能超过100")
    private String flowName;

    /** 流程版本 */
    @NotBlank(message = "流程版本不能为空")
    @Size(max = 20, message = "流程版本长度不能超过20")
    private String version;

    /** 是否发布（0未开启 1开启） */
    @NotNull(message = "是否发布（0未发布 1已发布 9失效）不能为空")
    private Integer isPublish;

    /** 审批表单是否自定义（Y是 2否） */
    @NotBlank(message = "审批表单是否自定义（Y是 2否）不能为空")
    @Size(max = 1, message = "审批表单是否自定义（Y是 2否）长度不能超过1")
    private String fromCustom;

    /** 审批表单是否自定义（Y是 2否） */
    @NotBlank(message = "审批表单是否自定义（Y是 2否）不能为空")
    @Size(max = 100, message = "审批表单是否自定义（Y是 2否）长度不能超过100")
    private String fromPath;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 创建者 */
    private String createBy;

    /** 创建时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    /** 更新者 */
    private String updateBy;

    /** 更新时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    private List<FlowNode> nodeList;


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFlowCode() {
        return flowCode;
    }

    public void setFlowCode(String flowCode) {
        this.flowCode = flowCode;
    }

    public String getFlowName() {
        return flowName;
    }

    public void setFlowName(String flowName) {
        this.flowName = flowName;
    }

    public String getVersion() {
        return version;
    }

    public void setVersion(String version) {
        this.version = version;
    }

    public Integer getIsPublish() {
        return isPublish;
    }

    public void setIsPublish(Integer isPublish) {
        this.isPublish = isPublish;
    }

    public String getFromCustom() {
        return fromCustom;
    }

    public void setFromCustom(String fromCustom) {
        this.fromCustom = fromCustom;
    }

    public String getFromPath() {
        return fromPath;
    }

    public void setFromPath(String fromPath) {
        this.fromPath = fromPath;
    }

    public String getDelFlag() {
        return delFlag;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    public String getCreateBy() {
        return createBy;
    }

    public void setCreateBy(String createBy) {
        this.createBy = createBy;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public String getUpdateBy() {
        return updateBy;
    }

    public void setUpdateBy(String updateBy) {
        this.updateBy = updateBy;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public List<FlowNode> getNodeList() {
        return nodeList;
    }

    public void setNodeList(List<FlowNode> nodeList) {
        this.nodeList = nodeList;
    }
}
