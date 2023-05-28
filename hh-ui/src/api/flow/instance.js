import request from '@/utils/request'

// 查询代办任务列表
export function toDoPage(query) {
  return request({
    url: '/flow/instance/toDoPage',
    method: 'get',
    params: query
  })
}

// 查询已办任务列表
export function donePage(query) {
  return request({
    url: '/flow/instance/donePage',
    method: 'get',
    params: query
  })
}

// 办理
export function handle(id, conditionValue, message) {
  return request({
    url: '/flow/instance/handle?id=' + id + '&conditionValue=' + conditionValue + '&message=' + message,
    method: 'get'
  })
}
