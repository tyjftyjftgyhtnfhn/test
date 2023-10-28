package com.hh.system.api.model;

import com.hh.system.api.domain.SysTenant;
import io.github.linpeilie.annotations.AutoMapper;
import lombok.Data;

/**
 * 租户列表
 *
 * @author hh
 */
@Data
@AutoMapper(target = SysTenant.class)
public class TenantListVo {

    private String tenantId;

    private String companyName;

    private String domain;

}
