package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
 * OA 请假申请表tableDef
 * default_columns中不能放ignore、isLarge、isLogicDelete
 *
 * @author hh
 * @date 2023-05-02
 */
public class TestLeaveTableDef extends TableDef {

    public static final TestLeaveTableDef test_leave = new TestLeaveTableDef("test_leave");

    public QueryColumn id = new QueryColumn(this, "id");
    public QueryColumn type = new QueryColumn(this, "type");
    public QueryColumn reason = new QueryColumn(this, "reason");
    public QueryColumn start_time = new QueryColumn(this, "start_time");
    public QueryColumn end_time = new QueryColumn(this, "end_time");
    public QueryColumn day = new QueryColumn(this, "day");
    public QueryColumn instance_id = new QueryColumn(this, "instance_id");
    public QueryColumn flow_status = new QueryColumn(this, "flow_status");
    public QueryColumn node_type = new QueryColumn(this, "node_type");
    public QueryColumn create_by = new QueryColumn(this, "create_by");
    public QueryColumn create_time = new QueryColumn(this, "create_time");
    public QueryColumn update_by = new QueryColumn(this, "update_by");
    public QueryColumn update_time = new QueryColumn(this, "update_time");
    public QueryColumn del_flag = new QueryColumn(this, "del_flag");

    public QueryColumn[] default_columns = new QueryColumn[]{id, type, reason, start_time, end_time, day, instance_id, flow_status, create_by, create_time, update_by, update_time,};
    public QueryColumn[] all_columns = new QueryColumn[]{id, type, reason, start_time, end_time, day, instance_id, flow_status, create_by, create_time, update_by, update_time, del_flag};

    public TestLeaveTableDef(String tableName) {
        super(tableName);
    }
}
