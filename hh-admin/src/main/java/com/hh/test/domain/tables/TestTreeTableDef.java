package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
 * 测试树表tableDef
 * default_columns中不能放ignore、isLarge、isLogicDelete
 *
 * @author hh
 * @date 2023-05-02
 */
public class TestTreeTableDef extends TableDef {

    public static final TestTreeTableDef test_tree = new TestTreeTableDef("test_tree");

    public QueryColumn id = new QueryColumn(this, "id");
    public QueryColumn parent_id = new QueryColumn(this, "parent_id");
    public QueryColumn tree_name = new QueryColumn(this, "tree_name");
    public QueryColumn version = new QueryColumn(this, "version");
    public QueryColumn create_time = new QueryColumn(this, "create_time");
    public QueryColumn create_by = new QueryColumn(this, "create_by");
    public QueryColumn update_time = new QueryColumn(this, "update_time");
    public QueryColumn update_by = new QueryColumn(this, "update_by");
    public QueryColumn del_flag = new QueryColumn(this, "del_flag");

    public QueryColumn[] default_columns = new QueryColumn[]{id, parent_id, tree_name, version, create_time, create_by, update_time, update_by,};
    public QueryColumn[] all_columns = new QueryColumn[]{id, parent_id, tree_name, version, create_time, create_by, update_time, update_by, del_flag};

    public TestTreeTableDef(String tableName) {
        super(tableName);
    }
}
