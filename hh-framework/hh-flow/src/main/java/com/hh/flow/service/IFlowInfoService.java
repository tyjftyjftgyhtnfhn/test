package com.hh.flow.service;

import com.hh.flow.domain.FlowInfo;
import com.hh.mybatis.service.IBaseService;

import java.util.List;

/**
 * 流程Service接口
 *
 * @author hh
 * @date 2023-03-29
 */
public interface IFlowInfoService extends IBaseService<FlowInfo> {
    List<FlowInfo> queryByCodeList(List<String> flowCodeList);

    void closeFlowByCodeList(List<String> flowCodeList);
}
