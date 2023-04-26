package com.hh.flow.domain;

import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.provider.Entity;
import io.mybatis.provider.Style;
import lombok.Data;
import lombok.EqualsAndHashCode;
import javax.validation.constraints.*;
import com.hh.common.core.domain.BaseEntity;

import java.util.List;

/**
 * 流程定义对象 flow_definition
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Entity.Table(value = "flow_definition")
public class FlowDefinition extends BaseEntity {
    private static final long serialVersionUID = 1L;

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
    @Size(max = 1, message = "删除标志（0代表存在 2代表删除）长度不能超过1")
    @LogicalColumn(delete = "2")
    @Entity.Column(updatable = false, insertable = false)
    private String delFlag;

    @Entity.Transient
    private List<FlowNode> nodeList;

}
