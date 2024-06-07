import request from '@/utils/request'

// 查询待办任务列表
export function toDoPage(query) {
  return request({
    url: '/flow/execute/toDoPage',
    method: 'get',
    params: query
  })
}

// 查询已办任务列表
export function donePage(query) {
  return request({
    url: '/flow/execute/donePage',
    method: 'get',
    params: query
  })
}

// 查询已办任务列表
export function doneList(instanceId) {
  return request({
    url: '/flow/execute/doneList/' + instanceId,
    method: 'get'
  })
}

// 查询跳转任意节点列表
export function anyNodeList(instanceId, nodeCode) {
  return request({
    url: '/flow/execute/anyNodeList/' + instanceId + '/' + nodeCode,
    method: 'get'
  })
}

// 转办
export function transfer(taskId, assigneePermission) {
  return request({
    url: '/flow/execute/transfer/' + taskId + '/' + assigneePermission,
    method: 'get'
  })
}

// 加签
export function addSignature(taskId, assigneePermission) {
  return request({
    url: '/flow/execute/addSignature/' + taskId + '/' + assigneePermission,
    method: 'get'
  })
}

// 委派
export function depute(taskId, assigneePermission) {
  return request({
    url: '/flow/execute/depute/' + taskId + '/' + assigneePermission,
    method: 'get'
  })
}

// 减签
export function reductionSignature(taskId, assigneePermission) {
  return request({
    url: '/flow/execute/reductionSignature/' + taskId + '/' + assigneePermission,
    method: 'get'
  })
}

// 查询跳转任意节点列表
export function getTaskById(taskId) {
  return request({
    url: '/flow/execute/getTaskById/' + taskId,
    method: 'get'
  })
}
