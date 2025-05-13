package com.ruoyi.system.mapper;

import com.ruoyi.system.domain.ProcurementSteps;

import java.util.List;

/**
 * 企业采购流程表Mapper接口
 *
 * @author ruoyi
 * @date 2025-05-08
 */
public interface ProcurementStepsMapper
{
    /**
     * 查询企业采购流程表
     *
     * @param id 企业采购流程表主键
     * @return 企业采购流程表
     */
    public ProcurementSteps selectProcurementStepsById(Long id);

    /**
     * 查询采购流程
     *
     * @param ids 采购流程主键s
     * @return 采购流程
     */
    public List<ProcurementSteps> selectProcurementStepsByIds(Long[] ids);

    /**
     * 查询企业采购流程表列表
     *
     * @param procurementSteps 企业采购流程表
     * @return 企业采购流程表集合
     */
    public List<ProcurementSteps> selectProcurementStepsList(ProcurementSteps procurementSteps);

    /**
     * 新增企业采购流程表
     *
     * @param procurementSteps 企业采购流程表
     * @return 结果
     */
    public int insertProcurementSteps(ProcurementSteps procurementSteps);

    /**
     * 修改企业采购流程表
     *
     * @param procurementSteps 企业采购流程表
     * @return 结果
     */
    public int updateProcurementSteps(ProcurementSteps procurementSteps);

    /**
     * 删除企业采购流程表
     *
     * @param id 企业采购流程表主键
     * @return 结果
     */
    public int deleteProcurementStepsById(Long id);

    /**
     * 批量删除企业采购流程表
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteProcurementStepsByIds(Long[] ids);
}
