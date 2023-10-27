// package com.hh.system.service.impl;
//
// import cn.hutool.core.collection.CollUtil;
// import cn.hutool.core.convert.Convert;
// import cn.hutool.core.util.ObjectUtil;
// import cn.hutool.core.util.RandomUtil;
// import cn.hutool.core.util.StrUtil;
// import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
// import com.baomidou.mybatisplus.core.toolkit.Wrappers;
// import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
// import com.hh.common.constant.TenantConstants;
// import com.hh.common.core.page.TableDataInfo;
// import com.hh.common.exception.ServiceException;
// import com.hh.common.utils.StringUtils;
// import com.hh.mybatis.domain.QueryParam;
// import com.hh.mybatis.service.impl.BaseServiceImpl;
// import com.hh.mybatis.utils.PageUtils;
// import com.hh.security.utils.SecurityUtils;
// import com.hh.system.api.domain.*;
// import com.hh.system.domain.*;
// import com.hh.system.mapper.*;
// import com.hh.system.service.ISysTenantService;
// import org.springframework.stereotype.Component;
//
// import javax.annotation.Resource;
// import java.util.ArrayList;
// import java.util.Arrays;
// import java.util.Collections;
// import java.util.List;
//
// /**
//  * 租户Service业务层处理
//  *
//  * @author hh
//  * @date 2023-10-27
//  */
// @Component
// public class SysTenantServiceImpl extends BaseServiceImpl<SysTenantMapper, SysTenant> implements ISysTenantService {
//
//     @Resource
//     private SysTenantMapper sysTenantMapper;
//     @Resource
//     private SysTenantPackageMapper tenantPackageMapper;
//     @Resource
//     private SysUserMapper userMapper;
//     @Resource
//     private SysDeptMapper deptMapper;
//     @Resource
//     private SysRoleMapper roleMapper;
//     @Resource
//     private SysRoleMenuMapper roleMenuMapper;
//     @Resource
//     private SysRoleDeptMapper roleDeptMapper;
//     @Resource
//     private SysUserRoleMapper userRoleMapper;
//     @Resource
//     private SysDictTypeMapper dictTypeMapper;
//     @Resource
//     private SysDictDataMapper dictDataMapper;
//     @Resource
//     private SysConfigMapper configMapper;
//
//     @Override
//     public SysTenant selectById(Long id) {
//         return sysTenantMapper.selectById(id);
//
//     }
//
//     @Override
//     public TableDataInfo<SysTenant> selectPage(QueryParam queryParam, SysTenant sysTenant) {
//         LambdaQueryWrapper<SysTenant> qw = buildQuery(sysTenant);
//         Page<SysTenant> page = sysTenantMapper.selectPage(QueryParam.getPage(queryParam, qw), qw);
//         if (CollUtil.isEmpty(page.getRecords())) {
//             page.setRecords(Collections.emptyList());
//         }
//         return PageUtils.build(page);
//     }
//
//     @Override
//     public List<SysTenant> selectList(SysTenant sysTenant) {
//         List<SysTenant> sysTenants = sysTenantMapper.selectList(buildQuery(sysTenant));
//         if (CollUtil.isEmpty(sysTenants)) {
//             return Collections.emptyList();
//         }
//         return sysTenants;
//     }
//
//     public LambdaQueryWrapper<SysTenant> buildQuery(SysTenant sysTenant) {
//         return Wrappers.lambdaQuery(SysTenant.class)
//                 .like(StringUtils.isNotBlank(sysTenant.getTenantId()), SysTenant::getTenantId, sysTenant.getTenantId())
//                 .like(StringUtils.isNotBlank(sysTenant.getContactUserName()), SysTenant::getContactUserName, sysTenant.getContactUserName())
//                 .like(StringUtils.isNotBlank(sysTenant.getContactPhone()), SysTenant::getContactPhone, sysTenant.getContactPhone())
//                 .like(StringUtils.isNotBlank(sysTenant.getCompanyName()), SysTenant::getCompanyName, sysTenant.getCompanyName())
//                 .orderByDesc(SysTenant::getCreateTime);
//     }
//
//     @Override
//     public boolean insert(SysTenant sysTenant) {
//         if (StrUtil.isAllNotEmpty(sysTenant.getUsername(), sysTenant.getPassword())) {
//             throw new ServiceException("租户账号密码不能为空");
//         }
//         // 获取所有租户编号
//         List<String> tenantIds = sysTenantMapper.selectObjs(
//                 new LambdaQueryWrapper<SysTenant>().select(SysTenant::getTenantId), x -> {return Convert.toStr(x);});
//         String tenantId = generateTenantId(tenantIds);
//         sysTenant.setTenantId(tenantId);
//         boolean flag = sysTenantMapper.insert(sysTenant) > 0;
//         if (!flag) {
//             throw new ServiceException("创建租户失败");
//         }
//         // 根据套餐创建角色
//         Long roleId = createTenantRole(tenantId, sysTenant.getPackageId());
//
//         // 创建部门: 公司名是部门名称
//         SysDept dept = new SysDept();
//         dept.setTenantId(tenantId);
//         dept.setDeptName(sysTenant.getCompanyName());
//         dept.setParentId(Constants.TOP_PARENT_ID);
//         dept.setAncestors(Constants.TOP_PARENT_ID.toString());
//         deptMapper.insert(dept);
//         Long deptId = dept.getDeptId();
//
//         // 角色和部门关联表
//         SysRoleDept roleDept = new SysRoleDept();
//         roleDept.setRoleId(roleId);
//         roleDept.setDeptId(deptId);
//         roleDeptMapper.insert(roleDept);
//
//         // 创建系统用户
//         SysUser user = new SysUser();
//         user.setTenantId(tenantId);
//         user.setUserName(sysTenant.getUsername());
//         user.setNickName(sysTenant.getUsername());
//         user.setPassword(SecurityUtils.encryptPassword(sysTenant.getPassword()));
//         user.setDeptId(deptId);
//         userMapper.insert(user);
//         //新增系统用户后，默认当前用户为部门的负责人
//         SysDept sd = new SysDept();
//         sd.setLeader(user.getUserId());
//         sd.setDeptId(deptId);
//         deptMapper.updateById(sd);
//
//         // 用户和角色关联表
//         SysUserRole userRole = new SysUserRole();
//         userRole.setUserId(user.getUserId());
//         userRole.setRoleId(roleId);
//         userRoleMapper.insert(userRole);
//
//         String defaultTenantId = TenantConstants.DEFAULT_TENANT_ID;
//         List<SysDictType> dictTypeList = dictTypeMapper.selectList(
//                 new LambdaQueryWrapper<SysDictType>().eq(SysDictType::getTenantId, defaultTenantId));
//         List<SysDictData> dictDataList = dictDataMapper.selectList(
//                 new LambdaQueryWrapper<SysDictData>().eq(SysDictData::getTenantId, defaultTenantId));
//         for (SysDictType dictType : dictTypeList) {
//             dictType.setDictId(null);
//             dictType.setTenantId(tenantId);
//         }
//         for (SysDictData dictData : dictDataList) {
//             dictData.setDictCode(null);
//             dictData.setTenantId(tenantId);
//         }
//         dictTypeMapper.insertBatch(dictTypeList);
//         dictDataMapper.insertBatch(dictDataList);
//
//         List<SysConfig> sysConfigList = configMapper.selectList(
//                 new LambdaQueryWrapper<SysConfig>().eq(SysConfig::getTenantId, defaultTenantId));
//         for (SysConfig config : sysConfigList) {
//             config.setConfigId(null);
//             config.setTenantId(tenantId);
//         }
//         configMapper.insertBatch(sysConfigList);
//         return true;
//     }
//
//     @Override
//     public boolean update(SysTenant sysTenant) {
//         return sysTenantMapper.updateById(sysTenant) > 0;
//     }
//
//     @Override
//     public boolean deleteByIds(Long[] ids) {
//         return sysTenantMapper.deleteBatchIds(Arrays.asList(ids)) > 0;
//     }
//
//     /**
//      * 生成租户id
//      *
//      * @param tenantIds 已有租户id列表
//      * @return 租户id
//      */
//     private String generateTenantId(List<String> tenantIds) {
//         // 随机生成6位
//         String numbers = RandomUtil.randomNumbers(6);
//         // 判断是否存在，如果存在则重新生成
//         if (tenantIds.contains(numbers)) {
//             generateTenantId(tenantIds);
//         }
//         return numbers;
//     }
//
//     /**
//      * 根据租户菜单创建租户角色
//      *
//      * @param tenantId  租户编号
//      * @param packageId 租户套餐id
//      * @return 角色id
//      */
//     private Long createTenantRole(String tenantId, Long packageId) {
//         // 获取租户套餐
//         SysTenantPackage tenantPackage = tenantPackageMapper.selectById(packageId);
//         if (ObjectUtil.isNull(tenantPackage)) {
//             throw new ServiceException("套餐不存在");
//         }
//         // 获取套餐菜单id
//         List<Long> menuIds = StringUtils.splitTo(tenantPackage.getMenuIds(), Convert::toLong);
//
//         // 创建角色
//         SysRole role = new SysRole();
//         role.setTenantId(tenantId);
//         role.setRoleName(TenantConstants.TENANT_ADMIN_ROLE_NAME);
//         role.setRoleKey(TenantConstants.TENANT_ADMIN_ROLE_KEY);
//         role.setRoleSort(1);
//         role.setStatus(TenantConstants.NORMAL);
//         roleMapper.insert(role);
//         Long roleId = role.getRoleId();
//
//         // 创建角色菜单
//         List<SysRoleMenu> roleMenus = new ArrayList<>(menuIds.size());
//         menuIds.forEach(menuId -> {
//             SysRoleMenu roleMenu = new SysRoleMenu();
//             roleMenu.setRoleId(roleId);
//             roleMenu.setMenuId(menuId);
//             roleMenus.add(roleMenu);
//         });
//         roleMenuMapper.insertBatch(roleMenus);
//
//         return roleId;
//     }
// }
