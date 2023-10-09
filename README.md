## 平台简介

**这是基于ruoyi-vue改造的快速开发平台，对flex完整封装可以参考此项目， 欢迎pr**

**希望一键三连，你的⭐️ Star ⭐️是我持续开发的动力**



本项目分为三个版本：  
一、 **基于ruoyi-vue改造升级版本** ，也就是本项目，已经集成mybatis-flex。
> [hh-vue](https://gitee.com/min290/hh-vue.git)


二、 **基于ruoyi-vue原版完整集成mybatis-flex** ，做到最小改动，会同步更新ruoyi，可放心食用

    **代码生成已经提供flex版本** ，需要导入test.sql

> [springboot集成方式](https://gitee.com/min290/RuoYi-Vue.git)
> 
> [spring集成方式](https://gitee.com/min290/RuoYi-Vue/tree/ruoyi-spring-flex/)



三、 **重磅推出solon版本（去spring版本）** ，也已经集成mybatis-flex
参照ruoyi改造，jdk17+satoken+redisx/redisson+mybaits-flex+hutool+jackson+mapstruct+poi
> [warm](https://gitee.com/min290/warm)


 
**加入QQ群:778470567** 


## 流程组件：
| 功能         | 类型   | 描述                                                         | 提交时间   | 项目地址   |
| -------------- | -------- | -------------------------------------------------------------- | ------------ | ------------ |
|  自研工作流   | update | 自研的简单工作流                                           |  | [warm-flow](https://gitee.com/warm_4/warm-flow.git) |

https://gitee.com/min290/hh-vue/wikis/%E6%9B%B4%E6%96%B0%E6%97%A5%E5%BF%97


## 平台特色

1、页面table固定表头列、斑马纹，调整行高，内容过长隐藏

2、支持两列布局

3、页面table列表可选择排序

4、根据表结构，自动生成前后端唯一校验和字段基本校验，减少不必要工作

5、选择是否生成swagger注解

6、 配置是否生成导出代码


## 企业化模块开发，拆分结构

把ruoyi拆分到足够细，可以继续对每个模块增强改造，新增新组件
后期兼容ruoyi微服务，形成组件化
![输入图片说明](https://foruda.gitee.com/images/1683124257941253134/555a7541_2218307.png "屏幕截图")

## 工作流

### warm-flow

此项目是极其简单的工作流，没有太多设计，代码量少，并且只有6张表，一个小时就可以看完整个设计。使用起来方便

1. 支持简单的流程流转，比如跳转、回退、审批
2. 支持角色、部门和用户等权限配置
3. 官方提供简单流程封装很实用
4. 支持多租户，感谢【luoheyu】PR
5. 支持代办任务和已办任务，通过权限标识过滤数据  
6. 支持互斥网关，并行网关（会签、或签）



更新记录 ：https://gitee.com/warm_4/warm-flow/wikis/Home

流程规则 ：https://gitee.com/warm_4/warm-flow/wikis/%E6%B5%81%E7%A8%8B%E8%A7%84%E5%88%99

常见问题 ：https://gitee.com/warm_4/warm-flow/wikis/%E5%B8%B8%E8%A7%81%E9%97%AE%E9%A2%98


## 演示地址
- admin/admin123

演示地址：http://www.hhzai.top:81

### 演示图
<table>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1695188710491521077/57d6b8a4_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1695188762398536520/4730fe3b_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1695188769430380611/91b05a8d_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1695188776587670207/9a188f9f_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1695869289700125082/76a7e6ce_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1695869309561476266/faf196d9_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1696843582818811115/d90c75bb_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1696843604894928843/828a2493_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1695188998289095833/73611acd_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1695189024771234344/996d356d_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1681544763299393774/a25d33ab_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1685245304110972083/31a9105d_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1685418370349267839/f70e5589_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1685418217810487859/02883c8c_2218307.png"/></td>
    </tr>
    <tr>
        <td><img src="https://foruda.gitee.com/images/1685418386450207624/90327020_2218307.png"/></td>
        <td><img src="https://foruda.gitee.com/images/1695189066903331422/09213a2c_2218307.png"/></td>
    </tr>
</table>


## 集成mybaits-flex

提供基础方法，如果改表字段方便，通过idea可以一键改，还有可以代码检测，不会写错字段名，包括以后兼容其他数据库类型也方便

![输入图片说明](https://foruda.gitee.com/images/1683209886627978281/85b093d8_2218307.png "屏幕截图")
![输入图片说明](https://foruda.gitee.com/images/1683209841668921762/69a193f3_2218307.jpeg "QQ图片20230504221654.jpg")

## Velocity改为freemarker

![输入图片说明](https://foruda.gitee.com/images/1681102636817845267/3d0997ad_2218307.png "屏幕截图")

## 支持两列布局, 自动生成前后端唯一校验和字段基本限制,选择是否生成swagger注解，是否需要导出

![输入图片说明](https://foruda.gitee.com/images/1681225261917276567/d6fd942b_2218307.png "屏幕截图")
![输入图片说明](https://foruda.gitee.com/images/1681102859360937109/0465d830_2218307.png "屏幕截图")
![输入图片说明](https://foruda.gitee.com/images/1681102932043274496/34292667_2218307.png "屏幕截图")


# git提交规范

```
    [init] 初始化  
    [feat] 增加新功能  
    [fix] 修复问题/BUG  
    [style] 代码风格相关无影响运行结果的  
    [perf] 优化/性能提升  
    [refactor] 重构  
    [revert] 撤销修改  
    [test] 测试相关  
    [docs] 文档/注释  
    [chore] 依赖更新/脚手架配置修改等  
    [workflow] 工作流改进  
    [ci] 持续集成  
    [types] 类型定义文件更改  
    [wip] 开发中

```