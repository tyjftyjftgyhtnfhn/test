package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
 * 子表tableDef
 * default_columns中不能放ignore、isLarge、isLogicDelete
 *
 * @author hh
 * @date 2023-05-02
 */
public class TestSubTableDef extends TableDef {

    public static final TestSubTableDef test_sub = new TestSubTableDef("test_sub");

    public QueryColumn id = new QueryColumn(this, "id");
    public QueryColumn legal_id = new QueryColumn(this, "legal_id");
    public QueryColumn lawyer_name = new QueryColumn(this, "lawyer_name");
    public QueryColumn phone = new QueryColumn(this, "phone");
    public QueryColumn brief_introduction = new QueryColumn(this, "brief_introduction");
    public QueryColumn del_flag = new QueryColumn(this, "del_flag");
    public QueryColumn create_by = new QueryColumn(this, "create_by");
    public QueryColumn create_time = new QueryColumn(this, "create_time");
    public QueryColumn update_by = new QueryColumn(this, "update_by");
    public QueryColumn update_time = new QueryColumn(this, "update_time");

    public QueryColumn[] default_columns = new QueryColumn[]{id, legal_id, lawyer_name, phone, brief_introduction, create_by, create_time, update_by, update_time};
    public QueryColumn[] all_columns = new QueryColumn[]{id, legal_id, lawyer_name, phone, brief_introduction, del_flag, create_by, create_time, update_by, update_time};

    public TestSubTableDef(String tableName) {
        super(tableName);
    }
}
