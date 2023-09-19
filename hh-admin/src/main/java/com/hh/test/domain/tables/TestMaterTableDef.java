package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
 * 主子演示表tableDef
 * default_columns中不能放ignore、isLarge、isLogicDelete
 *
 * @author hh
 * @date 2023-05-02
 */
public class TestMaterTableDef extends TableDef {

    public static final TestMaterTableDef test_mater = new TestMaterTableDef("test_mater");

    public QueryColumn id = new QueryColumn(this, "id");
    public QueryColumn law_firm_name = new QueryColumn(this, "law_firm_name");
    public QueryColumn address = new QueryColumn(this, "address");
    public QueryColumn file_id = new QueryColumn(this, "file_id");
    public QueryColumn del_flag = new QueryColumn(this, "del_flag");
    public QueryColumn state = new QueryColumn(this, "state");
    public QueryColumn publish_time = new QueryColumn(this, "publish_time");
    public QueryColumn create_by = new QueryColumn(this, "create_by");
    public QueryColumn create_time = new QueryColumn(this, "create_time");
    public QueryColumn update_by = new QueryColumn(this, "update_by");
    public QueryColumn update_time = new QueryColumn(this, "update_time");

    public QueryColumn[] default_columns = new QueryColumn[]{id, law_firm_name, address, file_id, state, publish_time, create_by, create_time, update_by, update_time};
    public QueryColumn[] all_columns = new QueryColumn[]{id, law_firm_name, address, file_id, del_flag, state, publish_time, create_by, create_time, update_by, update_time};

    public TestMaterTableDef(String tableName) {
        super(tableName);
    }
}
