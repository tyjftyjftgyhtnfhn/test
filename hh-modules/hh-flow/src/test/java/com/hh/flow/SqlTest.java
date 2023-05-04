package com.hh.flow;

import com.hh.flow.domain.tables.FlowDefinitionTableDef;
import com.hh.flow.domain.tables.FlowNodeTableDef;
import com.mybatisflex.core.dialect.IDialect;
import com.mybatisflex.core.dialect.KeywordWrap;
import com.mybatisflex.core.dialect.LimitOffsetProcesser;
import com.mybatisflex.core.dialect.impl.CommonsDialectImpl;
import com.mybatisflex.core.query.QueryWrapper;
import org.junit.jupiter.api.Test;

import java.util.Arrays;

import static com.hh.flow.domain.tables.FlowDefinitionTableDef.flow_definition;
import static com.hh.flow.domain.tables.FlowInstanceTableDef.flow_instance;
import static com.hh.flow.domain.tables.FlowNodeTableDef.flow_node;

public class SqlTest {

    @Test
    public void testSelect1ColumnsSql() {
        QueryWrapper queryWrapper = QueryWrapper.create()
                .where(flow_instance.id.in(Arrays.asList(1L)))
                .and("for update");

        printSql(queryWrapper);
    }

    @Test
    public void testGetList()
    {
        QueryWrapper queryWrapper = QueryWrapper.create()
                .select(flow_instance.all_columns)
                .select(flow_definition.flow_name)
                .from(flow_instance).as("t")
                .leftJoin(flow_definition).as("d")
                .on(flow_instance.definition_id.eq(flow_definition.id))
                .orderBy(flow_instance.create_time.desc());
        printSql(queryWrapper);
    }

    private void printSql(QueryWrapper queryWrapper) {
        IDialect dialect = new CommonsDialectImpl();
        String sql = dialect.forSelectListByQuery(queryWrapper);
        System.out.println(sql);
    }

    @Test
    public void queryNewVersionFlowNodeByFlowCode()
    {
        FlowNodeTableDef a = flow_node;
        FlowDefinitionTableDef b = flow_definition;
        QueryWrapper queryWrapper = QueryWrapper.create()
                .select(a.id,
                        a.definition_id,
                        a.node_name,
                        a.node_code,
                        a.update_time,
                        a.node_type,
                        b.version)
                .from(flow_node).as("a")
                .innerJoin(flow_definition).as("b")
                .on(b.flow_code.eq("aa")
                        .and(a.definition_id.eq(b.id))
                        .and(b.is_publish.eq(1L)));
        printSql(queryWrapper);
    }

}
