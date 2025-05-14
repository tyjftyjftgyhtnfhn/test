package com.ruoyi.system.mapper;

import com.ruoyi.system.domain.ContractProcess;

import java.util.List;

/**
 * 合同流程Mapper接口
 *
 * @author ruoyi
 * @date 2025-04-30
 */
public interface ContractProcessMapper
{
    /**
     * 查询合同流程
     *
     * @param id 合同流程主键
     * @return 合同流程
     */
    public ContractProcess selectContractProcessById(Long id);

    /**
     * 查询合同流程
     *
     * @param ids 合同流程主键s
     * @return 合同流程
     */
    public List<ContractProcess> selectContractProcessByIds(Long[] ids);

    /**
     * 查询合同流程列表
     *
     * @param contractProcess 合同流程
     * @return 合同流程集合
     */
    public List<ContractProcess> selectContractProcessList(ContractProcess contractProcess);

    /**
     * 新增合同流程
     *
     * @param contractProcess 合同流程
     * @return 结果
     */
    public int insertContractProcess(ContractProcess contractProcess);

    /**
     * 修改合同流程
     *
     * @param contractProcess 合同流程
     * @return 结果
     */
    public int updateContractProcess(ContractProcess contractProcess);

    /**
     * 删除合同流程
     *
     * @param id 合同流程主键
     * @return 结果
     */
    public int deleteContractProcessById(Long id);

    /**
     * 批量删除合同流程
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteContractProcessByIds(Long[] ids);
}
