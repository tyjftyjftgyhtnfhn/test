package com.hh.test.domain.tables;

import com.mybatisflex.core.query.QueryColumn;
import com.mybatisflex.core.table.TableDef;

/**
 * 常规演示表tableDef
 * default_columns中不能放ignore、isLarge、isLogicDelete
 *
 * @author hh
 * @date 2023-05-02
 */
public class TestCommonTableDef extends TableDef {

    public static final TestCommonTableDef test_common = new TestCommonTableDef("test_common");

    public QueryColumn id = new QueryColumn(this, "id");
    public QueryColumn create_by = new QueryColumn(this, "create_by");
    public QueryColumn create_time = new QueryColumn(this, "create_time");
    public QueryColumn update_by = new QueryColumn(this, "update_by");
    public QueryColumn update_time = new QueryColumn(this, "update_time");
    public QueryColumn del_flag = new QueryColumn(this, "del_flag");
    public QueryColumn title = new QueryColumn(this, "title");
    public QueryColumn level = new QueryColumn(this, "level");
    public QueryColumn send_doc_no = new QueryColumn(this, "send_doc_no");
    public QueryColumn send_doc_unit = new QueryColumn(this, "send_doc_unit");
    public QueryColumn publish_time = new QueryColumn(this, "publish_time");
    public QueryColumn deadline = new QueryColumn(this, "deadline");
    public QueryColumn label = new QueryColumn(this, "label");
    public QueryColumn content = new QueryColumn(this, "content");
    public QueryColumn money = new QueryColumn(this, "money");
    public QueryColumn views = new QueryColumn(this, "views");
    public QueryColumn newfileId = new QueryColumn(this, "newfileId");
    public QueryColumn imageId = new QueryColumn(this, "imageId");

    public QueryColumn[] default_columns = new QueryColumn[]{id, create_by, create_time, update_by, update_time, title, level, send_doc_no, send_doc_unit, publish_time, deadline, label, content, money, views, newfileId, imageId};
    public QueryColumn[] all_columns = new QueryColumn[]{id, create_by, create_time, update_by, update_time, del_flag, title, level, send_doc_no, send_doc_unit, publish_time, deadline, label, content, money, views, newfileId, imageId};

    public TestCommonTableDef(String tableName) {
        super(tableName);
    }
}
