<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="标题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入标题"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="级别" prop="level">
        <el-input
          v-model="queryParams.level"
          placeholder="请输入级别"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="发文字号" prop="sendDocNo">
        <el-input
          v-model="queryParams.sendDocNo"
          placeholder="请输入发文字号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="发文单位" prop="sendDocUnit">
        <el-input
          v-model="queryParams.sendDocUnit"
          placeholder="请输入发文单位"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="发布时间" prop="publishTime">
        <el-date-picker clearable
                        v-model="queryParams.publishTime"
                        type="date"
                        value-format="yyyy-MM-dd"
                        placeholder="请选择发布时间">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="截至日期">
        <el-date-picker
          v-model="daterangeDeadline"
          style="width: 240px"
          value-format="yyyy-MM-dd"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
      </el-form-item>
      <el-form-item label="金额" prop="money">
        <el-input
          v-model="queryParams.money"
          placeholder="请输入金额"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="阅读次数" prop="views">
        <el-input
          v-model="queryParams.views"
          placeholder="请输入阅读次数"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['test:common:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['test:common:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['test:common:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['test:common:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="commonList"
              :row-style="iRowStyle"
              :cell-style="iCellStyle"
              :header-row-style="iHeaderRowStyle"
              :header-cell-style="iHeaderCellStyle"
              stripe max-height="560"
              @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" fixed />
      <el-table-column label="主键id" align="center" prop="id" :show-overflow-tooltip="true"/>
      <el-table-column label="标题" align="center" prop="title" :show-overflow-tooltip="true" />
      <el-table-column label="级别" align="center" prop="level" :show-overflow-tooltip="true" />
      <el-table-column label="发文字号" align="center" prop="sendDocNo" :show-overflow-tooltip="true" />
      <el-table-column label="发文单位" align="center" prop="sendDocUnit" :show-overflow-tooltip="true" />
      <el-table-column label="发布时间" align="center" prop="publishTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.publishTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="截至日期" align="center" prop="deadline" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.deadline, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="标签" align="center" prop="label"  :show-overflow-tooltip="true"/>
      <el-table-column label="文章内容" align="center" prop="content"  :show-overflow-tooltip="true"/>
      <el-table-column label="金额" align="center" prop="money"  :show-overflow-tooltip="true"/>
      <el-table-column label="阅读次数" align="center" prop="views"  :show-overflow-tooltip="true"/>
      <el-table-column label="附件" align="center" prop="newfileId"  :show-overflow-tooltip="true"/>
      <el-table-column label="图片" align="center" prop="imageId" width="100">
        <template slot-scope="scope">
          <image-preview :src="scope.row.imageId" :width="50" :height="50"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="110" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            @click="handleDetail(scope.row)"
            v-hasPermi="['test:common:detail']"
          >详情</el-button>
          <el-button
            size="mini"
            type="text"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['test:common:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            @click="handleDelete(scope.row)"
            v-hasPermi="['test:common:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改常规演示对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" v-if="open" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px"  :disabled="disabled">
        <el-row>
          <el-col :span="12">
            <el-form-item label="删除标志:" prop="delFlag">
              <el-input v-model="form.delFlag" placeholder="请输入删除标志" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="标题:" prop="title">
              <el-input v-model="form.title" placeholder="请输入标题" />
            </el-form-item>
          </el-col>
        </el-row>

        <el-col :span="12">
          <el-form-item label="级别" prop="level">
            <el-input v-model="form.level" placeholder="请输入级别" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="发文字号" prop="sendDocNo">
            <el-input v-model="form.sendDocNo" placeholder="请输入发文字号" />
          </el-form-item>
        </el-col>
        <el-form-item label="发文单位" prop="sendDocUnit">
          <el-input v-model="form.sendDocUnit" placeholder="请输入发文单位" />
        </el-form-item>
        <el-form-item label="发布时间" prop="publishTime">
          <el-date-picker clearable
                          v-model="form.publishTime"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择发布时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="截至日期" prop="deadline">
          <el-date-picker clearable
                          v-model="form.deadline"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择截至日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="标签" prop="label">
          <el-input v-model="form.label" type="textarea" placeholder="请输入内容" />
        </el-form-item>
        <el-form-item label="文章内容">
          <editor v-model="form.content" :min-height="192"/>
        </el-form-item>
        <el-form-item label="金额" prop="money">
          <el-input v-model="form.money" placeholder="请输入金额" />
        </el-form-item>
        <el-form-item label="阅读次数" prop="views">
          <el-input v-model="form.views" placeholder="请输入阅读次数" />
        </el-form-item>
        <el-form-item label="附件" prop="newfileId">
          <file-upload v-model="form.newfileId"/>
        </el-form-item>
        <el-form-item label="图片" prop="imageId">
          <image-upload v-model="form.imageId"/>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" v-if="!disabled" @click="submitForm">确 定</el-button>
        <el-button @click="cancel" v-if="!disabled">取 消</el-button>
        <el-button @click="cancel" v-if="disabled">关 闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listCommon, getCommon, delCommon, addCommon, updateCommon } from "@/api/test/common";

export default {
  name: "Common",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 是否禁用表单
      disabled: false,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 常规演示表格数据
      commonList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 图片时间范围
      daterangeDeadline: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        title: null,
        level: null,
        sendDocNo: null,
        sendDocUnit: null,
        publishTime: null,
        deadline: null,
        label: null,
        content: null,
        money: null,
        views: null,
        newfileId: null,
        imageId: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询常规演示列表 */
    getList() {
      this.loading = true;
      this.queryParams.params = {};
      if (null != this.daterangeDeadline && '' != this.daterangeDeadline) {
        this.queryParams.params["beginDeadline"] = this.daterangeDeadline[0];
        this.queryParams.params["endDeadline"] = this.daterangeDeadline[1];
      }
      listCommon(this.queryParams).then(response => {
        this.commonList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        delFlag: null,
        title: null,
        level: null,
        sendDocNo: null,
        sendDocUnit: null,
        publishTime: null,
        deadline: null,
        label: null,
        content: null,
        money: null,
        views: null,
        newfileId: null,
        imageId: null
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.daterangeDeadline = [];
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.disabled = false;
      this.title = "添加常规演示";
    },
    /** 详情按钮操作 */
    handleDetail(row) {
      this.reset();
      const id = row.id || this.ids
      getCommon(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.disabled = true;
        this.title = "修改常规演示";
      });
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getCommon(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.disabled = false;
        this.title = "修改常规演示";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateCommon(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addCommon(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal.confirm('是否确认删除常规演示编号为"' + ids + '"的数据项？').then(function() {
        return delCommon(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('test/common/export', {
        ...this.queryParams
      }, `common_${new Date().getTime()}.xlsx`)
    },
    iRowStyle() {
      return 'height:35px';
    },
    iHeaderRowStyle() {
      return 'height:35px';
    },
    iCellStyle() {
      return 'padding:0px'
    },
    iHeaderCellStyle() {
      return 'padding:0px'
    }
  }
};
</script>
