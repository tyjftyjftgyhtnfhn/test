package com.ruoyi.system.service;

import org.dromara.warm.flow.core.entity.HisTask;
import org.dromara.warm.flow.core.entity.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * 票签通过率计算
 *
 * @author warm
 * @since 2025/11/7
 */
@Component("voteSignService")
public class VoteSignService {

    private static final Logger log = LoggerFactory.getLogger(VoteSignService.class);

    /**
     * 票签通过率计算
     *
     * @param skipType 跳过类型
     * @param passNum  通过数量
     * @param rejectNum 拒绝数量
     * @param todoNum  待处理数量
     * @param passList 通过历史任务列表
     * @param rejectList 拒绝历史任务列表
     * @param todoList 待处理用户列表
     * @return  boolean
     */
    public boolean eval(String skipType, Integer passNum, Integer rejectNum, Integer todoNum
            , List<HisTask> passList, List<HisTask> rejectList, List<User> todoList ) {

        log.info("跳过类型: {}", skipType);
        log.info("通过数量: {}", passNum);
        log.info("拒绝数量: {}", rejectNum);
        log.info("待处理数量: {}", todoNum);
        log.info("通过历史任务列表: {}", passList);
        log.info("拒绝历史任务列表: {}", rejectList);
        log.info("待处理用户列表: {}", todoList);
        log.info("开始票签通过率计算......");

        return true;
    }

}
