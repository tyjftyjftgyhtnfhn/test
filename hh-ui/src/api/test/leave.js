import request from '@/utils/request'

// 查询OA 请假申请列表
export function listLeave(query) {
  return request({
    url: '/test/leave/list',
    method: 'get',
    params: query
  })
}

// 查询OA 请假申请详细
export function getLeave(id) {
  return request({
    url: '/test/leave/' + id,
    method: 'get'
  })
}

// 新增OA 请假申请
export function addLeave(data) {
  return request({
    url: '/test/leave',
    method: 'post',
    data: data
  })
}

// 修改OA 请假申请
export function updateLeave(data) {
  return request({
    url: '/test/leave',
    method: 'put',
    data: data
  })
}

// 提交审批OA 请假申请
export function approve(id) {
  return request({
    url: '/test/leave/approve/' + id,
    method: 'get'
  })
}

// 删除OA 请假申请
export function delLeave(id) {
  return request({
    url: '/test/leave/' + id,
    method: 'delete'
  })
}
