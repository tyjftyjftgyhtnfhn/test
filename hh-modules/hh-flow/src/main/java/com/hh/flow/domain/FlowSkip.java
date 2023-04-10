package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 结点跳转关联对象 flow_skip
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowSkip extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 流程id
     */
    private Long definitionId;

    /**
     * 结点id
     */
    private Long nodeId;

    /**
     * 当前流程结点的编码
     */
    private String nowNodeCode;

    /**
     * 角色编码(该结点能被哪些角色审核)
     */
    private String roleCode;

    /**
     * 角色名称
     */
    private String roleName;

    /**
     * 下一个流程结点的编码
     */
    private String nextNodeCode;

    /**
     * 跳转条件(非空情况下才做条件校验)
     */
    private String conditionValue;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

}
