package com.hh.flow.domain;

import com.hh.common.core.domain.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 结点跳转关联对象 flow_line
 *
 * @author hh
 * @date 2023-03-29
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class FlowLine extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 流程id
     */
    private Long infoId;

    /**
     * 结点id
     */
    private Long pointId;

    /**
     * 当前流程结点的编码
     */
    private String nowPointCode;

    /**
     * 角色编码(该节点能被哪些角色审核)
     */
    private String userCode;

    /**
     * 角色名称
     */
    private String userName;

    /**
     * 下一个流程结点的编码
     */
    private String nextPointCode;

    /**
     * 跳转条件(非空情况下才做条件校验)
     */
    private String conditionValue;

    /**
     * 删除标志（0代表存在 2代表删除）
     */
    private String delFlag;

}
