package com.hh.flow.service.impl;

import cn.hutool.core.collection.CollUtil;
import com.hh.common.utils.AssertUtil;
import com.hh.common.utils.StringUtils;
import com.hh.flow.constant.FlowConstant;
import com.hh.flow.domain.FlowInstance;
import com.hh.flow.dto.FlowParams;
import com.hh.flow.enums.NodeType;
import com.hh.flow.facade.FlowManagerService;
import com.hh.flow.mapper.FlowInstanceMapper;
import com.hh.flow.service.IFlowInstanceService;
import com.hh.mybatis.domain.PageDomain;
import com.hh.mybatis.service.impl.BaseServiceImpl;
import com.hh.security.utils.SecurityUtils;
import com.hh.system.api.LoginUser;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryWrapper;
import org.apache.poi.ss.formula.functions.T;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

import static com.hh.flow.domain.tables.FlowDefinitionTableDef.flow_definition;
import static com.hh.flow.domain.tables.FlowInstanceTableDef.flow_instance;

/**
 * 流程实例Service业务层处理
 *
 * @author hh
 * @date 2023-03-29
 */
@Service
public class FlowInstanceServiceImpl extends BaseServiceImpl<FlowInstance> implements IFlowInstanceService {
    @Resource
    private FlowInstanceMapper instanceMapper;

    @Resource
    private FlowManagerService flowManagerService;

    @Override
    public FlowInstanceMapper getBaseMapper() {
        return instanceMapper;
    }

    @Override
    public QueryWrapper buildWrapper(FlowInstance flowInstance) {
        QueryWrapper queryWrapper = QueryWrapper.create()
                .select(flow_instance.all_columns)
                .select(flow_definition.flow_name)
                .from(flow_instance).as("t")
                .leftJoin(flow_definition).as("d")
                .on(flow_instance.definition_id.eq(flow_definition.id))
                .orderBy(flow_instance.create_time.desc());
        return queryWrapper;
    }

    @Override
    public List<FlowInstance> queryByidWithUpdateLock(List<Long> definitionIds) {
        AssertUtil.isFalse(definitionIds == null || definitionIds.size() == 0, FlowConstant.NOT_FOUNT_FLOW);
        for (int i = 0; i < definitionIds.size(); i++) {
            AssertUtil.isNull(definitionIds.get(i), "流程定义id不能为空!");
        }
        return instanceMapper.queryByidWithUpdateLock(definitionIds);
    }

    @Override
    public Object handle(Long id, String conditionValue, String message) {
        LoginUser user = SecurityUtils.getLoginUser();
        FlowParams flowParams = new FlowParams();
        flowParams.setCreateBy(user.getUser().getCreateBy());
        flowParams.setNickName(user.getUser().getNickName());
        Long[] roleIds = user.getUser().getRoleIds();
        if (Objects.nonNull(roleIds)) {
            List<String> roleList = Arrays.stream(roleIds).map(roleId -> String.valueOf(roleId)).collect(Collectors.toList());
            flowParams.setRoles(roleList);
        }
        flowManagerService.skipFlow(id, conditionValue, message, flowParams);
        return null;
    }

    @Override
    public Page<FlowInstance> toDoList(PageDomain pageDomain, FlowInstance flowInstance) {
        QueryWrapper query = buildWrapper(flowInstance);
        query.and(flow_instance.flow_status.eq(NodeType.start.getKey()));
        return taskList(pageDomain, query);
    }

    @Override
    public Page<FlowInstance> doneList(PageDomain pageDomain, FlowInstance flowInstance) {
        QueryWrapper query = buildWrapper(flowInstance);
        query.and(flow_instance.flow_status.ne(NodeType.start.getKey()));
        return taskList(pageDomain, query);
    }

    private Page<FlowInstance> taskList(PageDomain pageDomain, QueryWrapper query) {
        if (StringUtils.isNotBlank(pageDomain.getOrderBy())) {
            query.orderBy(pageDomain.getOrderBy());
        }
        Page<FlowInstance> page = new Page<>(pageDomain.getPageNum(), pageDomain.getPageSize());
        page = page(page, query);
        if (CollUtil.isEmpty(page.getRecords())) {
            page.setRecords(CollUtil.newArrayList());
        }
        return page;
    }
}
