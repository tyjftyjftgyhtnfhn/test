<template>
  <div>
    <el-form ref="form" :model="form" label-width="120px" size="small" :disabled="disabled">
      <slot name="form-item-task-nodeCode" :model="form" field="nodeCode">
        <el-form-item label="节点编码">
          <el-input v-model="form.nodeCode" :disabled="disabled"></el-input>
        </el-form-item>
      </slot>
      <slot name="form-item-task-nodeName" :model="form" field="nodeName">
        <el-form-item label="节点名称">
          <el-input v-model="form.nodeName" :disabled="disabled"></el-input>
        </el-form-item>
      </slot>
      <slot name="form-item-task-permissionFlag" :model="form" field="permissionFlag">
        <el-form-item label="权限标识">
          <el-select v-model="form.permissionFlag" multiple collapse-tags
                     :disabled="disabled" :clearable="!disabled" filterable>
            <el-option-group
              v-for="groupOption in groupOptions"
              :key="groupOption.label"
              :label="groupOption.label"
              :disabled="disabled">
              <el-option
                v-for="item in groupOption.options"
                :key="item.value"
                :label="item.label"
                :value="item.value">
              </el-option>
            </el-option-group>
          </el-select>
        </el-form-item>
      </slot>
      <slot name="form-item-task-skipAnyNode" :model="form" field="skipAnyNode">
        <el-form-item label="是否可以跳转任意节点">
          <el-radio-group v-model="form.skipAnyNode">
            <el-radio label="N" >否</el-radio>
            <el-radio label="Y">是</el-radio>
          </el-radio-group>
        </el-form-item>
      </slot>
      <slot name="form-item-task-listenerType" :model="form" field="listenerType">
        <el-form-item label="监听器类型">
          <el-select v-model="form.listenerType" multiple>
            <el-option label="任务创建" value="create"></el-option>
            <el-option label="任务开始办理" value="start"></el-option>
            <el-option label="在任务被分配给用户或组时触发" value="assignment"></el-option>
            <el-option label="权限认证" value="permission"></el-option>
            <el-option label="任务完成" value="finish"></el-option>
          </el-select>
        </el-form-item>
      </slot>
      <slot name="form-item-task-listenerPath" :model="form" field="listenerPath">
        <el-form-item label="监听器路径" description="输入监听器的路径，以@@分隔,顺序与监听器类型一致">
          <el-input type="textarea" v-model="form.listenerPath" rows="8"></el-input>
          <el-tooltip class="item" effect="dark" content="输入监听器的路径，以@@分隔，顺序与监听器类型一致">
            <i class="el-icon-question"></i>
          </el-tooltip>        </el-form-item>
      </slot>
    </el-form>
  </div>
</template>

<script>
import {listRole} from "@/api/system/role";
import {listUser} from "@/api/system/user";
import {listDept} from "@/api/system/dept";

export default {
  name: "Between",
  props: {
    value: {
      type: Object,
      default () {
        return {}
      }
    },
    disabled: { // 是否禁止
      type: Boolean,
      default: false
    },
  },
  data () {
    return {
      form: this.value,
      groupOptions: [],
    }
  },
  watch: {
    form: {
      handler (n) {
        this.$emit('change', n)
      },
      deep: true
    }
  },
  created() {
    if (this.form.permissionFlag) {
      this.form.permissionFlag = this.form.permissionFlag.split(",")
    }
    if (this.form.listenerType) {
      this.form.listenerType = this.form.listenerType.split(",")
    }
    this.getPermissionFlag();
  },
  methods: {
    /** 选择角色权限范围触发 */
    getPermissionFlag() {
      let groupOptionCreateBy = {
        label: '创建人',
        options: [{
          value: 'user:warmFlowInitiator',
          label: '流程发起人'
        }]
      }
      this.groupOptions.push(groupOptionCreateBy);
      listRole().then(response => {
      let groupOption = {
        label: '角色',
        options: response.rows.map(item =>{
            return {
              value: 'role:' + item.roleId,
              label: item.roleName
            }
          }
        )
      }
      this.groupOptions.push(groupOption);
      listUser().then(response => {
        let groupOption = {
          label: '用户',
          options: response.rows.map(item =>{
              return {
                value: 'user:'+ item.userId,
                label: item.nickName
              }
            }
          )
        }
        this.groupOptions.push(groupOption);
        listDept().then(response => {
          let groupOption = {
            label: '部门',
            options: response.data.map(item =>{
                return {
                  value: 'dept:' + item.deptId,
                  label: item.deptName
                }
              }
            )
          }
          this.groupOptions.push(groupOption);
        });
      });
      });
    },
  }
}
</script>

<style scoped>

</style>
