<template>
  <div>
    <el-form ref="form" :model="form" label-width="120px" size="small" :disabled="disabled">
      <slot name="form-item-task-skipType" :model="form" field="skipType">
        <el-form-item label="跳转类型">
          <el-select v-model="form.skipType">
            <el-option sel label="审批通过" value="PASS"/>
            <el-option label="驳回" value="REJECT"/>
          </el-select>
        </el-form-item>
      </slot>
      <slot name="form-item-task-skipCondition" v-if="skipConditionShow" :model="form" field="skipCondition">
        <el-form-item label="跳转条件">
          <el-input v-model="form.skipCondition" placeholder="跳转条件"/>
        </el-form-item>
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
      },
    },
    disabled: { // 是否禁止
      type: Boolean,
      default: false
    },
    skipConditionShow: { // 是否显示跳转条件
      type: Boolean,
      default: true
    },
  },
  data () {
    return {
      form: this.value,
      attrKey: '',
      field: this.value.field || {},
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
  },
  methods: {
  }
}
</script>

<style scoped>

</style>
