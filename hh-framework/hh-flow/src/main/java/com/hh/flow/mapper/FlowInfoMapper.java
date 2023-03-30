package com.hh.flow.mapper;

import com.hh.flow.domain.FlowInfo;
import com.hh.mybatis.mapper.BaseMapper;

import java.util.List;

/**
 * 流程Mapper接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface FlowInfoMapper extends BaseMapper<FlowInfo> {
    public List<FlowInfo> queryByCodeList(List<String> allFlow);

    public void closeFlowByCodeList(List<String> flowCodeList);
}
