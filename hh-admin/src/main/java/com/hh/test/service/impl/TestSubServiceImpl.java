package com.hh.test.service.impl;

import com.hh.mybatisflex.service.impl.BaseServiceImpl;
import com.hh.test.domain.TestSub;
import com.hh.test.mapper.TestSubMapper;
import com.hh.test.service.ITestSubService;
import org.springframework.stereotype.Service;

/**
 * 子Service业务层处理
 *
 * @author hh
 * @date 2023-05-17
 */
@Service
public class TestSubServiceImpl extends BaseServiceImpl<TestSubMapper, TestSub> implements ITestSubService {

}
