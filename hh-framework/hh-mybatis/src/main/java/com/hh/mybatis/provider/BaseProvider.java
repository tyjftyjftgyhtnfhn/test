package com.hh.mybatis.provider;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.io.LineHandler;
import com.hh.mybatis.domain.R;
import io.mybatis.common.util.Assert;
import io.mybatis.mapper.example.ExampleProvider;
import io.mybatis.mapper.logical.LogicalColumn;
import io.mybatis.mapper.logical.LogicalProvider;
import io.mybatis.provider.EntityColumn;
import io.mybatis.provider.EntityTable;
import io.mybatis.provider.SqlScript;
import org.apache.ibatis.builder.annotation.ProviderContext;

import java.util.List;
import java.util.function.Function;
import java.util.stream.Collectors;

import static io.mybatis.mapper.example.ExampleProvider.EXAMPLE_WHERE_CLAUSE;

/**
 * @description:  基础provider
 * @author minliuhua
 * @date: 2023/4/27 0:11
 */
public class BaseProvider {

    private interface LogicalSqlScript extends SqlScript {
        default String logicalNotEqualCondition(EntityTable entity) {
            List<EntityColumn> logicalColumns = getLogicColumns(entity);
            if (CollUtil.isEmpty(logicalColumns)) {
                return "";
            }
            EntityColumn logicalColumn = logicalColumns.get(0);
            return " AND " + columnNotEqualsValueCondition(logicalColumn, deleteValue(logicalColumn)) + LF;
        }
    }

    /**
     * 根据主键查找未被逻辑删除的值
     *
     * @param providerContext 上下文
     * @return cacheKey
     */
    public static String selectById(ProviderContext providerContext) {
        return SqlScript.caching(providerContext, new LogicalSqlScript() {
            @Override
            public String getSql(EntityTable entity) {
                return "SELECT " + entity.baseColumnAsPropertyList()
                        + " FROM " + entity.table()
                        + where(() -> entity.idColumns().stream().map(EntityColumn::columnEqualsProperty).collect(Collectors.joining(" AND ")))
                        // 如果将条件拼接where()中，将会依赖idColumns()的实现，要求其必须返回非空值
                        + logicalNotEqualCondition(entity);
            }
        });
    }

    /**
     * 根据 Example 条件批量查询，根据 Example 条件查询总数，查询结果的数量由方法定义
     *
     * @param providerContext 上下文
     * @return cacheKey
     */
    public static String selectByExample(ProviderContext providerContext) {
        return SqlScript.caching(providerContext, new LogicalSqlScript() {
            @Override
            public String getSql(EntityTable entity) {
                return ifTest("startSql != null and startSql != ''", () -> "${startSql}")
                        + "SELECT "
                        + ifTest("distinct", () -> "distinct ")
                        + ifTest("selectColumns != null and selectColumns != ''", () -> "${selectColumns}")
                        + ifTest("selectColumns == null or selectColumns == ''", entity::baseColumnAsPropertyList)
                        + " FROM " + entity.table()
                        + trim("WHERE", "", "WHERE |OR |AND ", "", () -> ifParameterNotNull(() -> EXAMPLE_WHERE_CLAUSE) + logicalNotEqualCondition(entity))
                        + ifTest("orderByClause != null", () -> " ORDER BY ${orderByClause}")
                        + ifTest("orderByClause == null", () -> entity.orderByColumn().orElse(""))
                        + ifTest("endSql != null and endSql != ''", () -> "${endSql}");
            }
        });
    }

    /**
     * 根据主键更新实体中不为空的字段
     *
     * @param providerContext 上下文
     * @return cacheKey
     */
    public static String updateById(ProviderContext providerContext) {
        return SqlScript.caching(providerContext, new LogicalSqlScript() {
            @Override
            public String getSql(EntityTable entity) {
                return "UPDATE " + entity.table()
                        + set(() ->
                        entity.updateColumns().stream().map(column ->
                                ifTest(column.notEmptyTest(), () -> column.columnEqualsProperty() + ",")
                        ).collect(Collectors.joining(LF)))
                        + where(() -> entity.idColumns().stream().map(EntityColumn::columnEqualsProperty).collect(Collectors.joining(" AND ")))
                        + logicalNotEqualCondition(entity);
            }
        });
    }

    /**
     * 根据主键
     *
     * @param providerContext 上下文
     * @return cacheKey
     */
    public static String deleteById(ProviderContext providerContext) {
        Function<? super EntityColumn, ? extends String> mapper = EntityColumn::columnEqualsProperty;
        return deleteSql(providerContext, mapper);
    }

    /**
     * 根据主键集合
     *
     * @param providerContext 上下文
     * @return cacheKey
     */
    public static String deleteByIds(ProviderContext providerContext) {
        Function<? super EntityColumn, ? extends String> mapper = BaseProvider::deleteByIdsIn;
        return deleteSql(providerContext, mapper);
    }

    /**
     * 如果有逻辑主键，就软删除
     * @param providerContext
     * @param mapper
     * @return
     */
    private static String deleteSql(ProviderContext providerContext, Function<? super EntityColumn, ? extends String> mapper) {
        return SqlScript.caching(providerContext, new LogicalSqlScript() {
                    @Override
                    public String getSql(EntityTable entity) {
                        List<EntityColumn> logicalColumns = getLogicColumns(entity);
                        // 如果有逻辑主键，就软删除
                        if (CollUtil.isEmpty(logicalColumns)) {
                            return "DELETE FROM " + entity.tableName()
                                    + " WHERE " + entity.idColumns().stream().map(mapper).collect(Collectors.joining(" AND "));
                        }
                        EntityColumn logicColumn = getLogicalColumn(entity);
                        return "UPDATE " + entity.table()
                                + " SET " + columnEqualsValue(logicColumn, deleteValue(logicColumn))
                                + " WHERE " + entity.idColumns().stream().map(mapper).collect(Collectors.joining(" AND "))
                                + logicalNotEqualCondition(entity);
                    }
                }
        );
    }

    private static String deleteByIdsIn (EntityColumn column)
    {
        return String.format("%s in\n<foreach collection=\"%s\" item=\"%s\" open=\"%s\" separator=\"%s\" close=\"%s\">\n%s\n</foreach>\n  "
                , column.field().getName(), "list", column.field().getName(), "(", ",", ")", "#{" + column.field().getName() + "}");
    }

    private static String deleteValue(EntityColumn logicColumn) {
        return logicColumn.field().getAnnotation(LogicalColumn.class).delete();
    }

    private static String columnNotEqualsValueCondition(EntityColumn c, String value) {
        return " " + c.column() + choiceNotEqualsOperator(value) + value;
    }

    private static EntityColumn getLogicalColumn(EntityTable entity) {
        List<EntityColumn> logicColumns = getLogicColumns(entity);
        Assert.isTrue(logicColumns.size() == 1, "There are no or multiple fields marked with @LogicalColumn");
        return logicColumns.get(0);
    }

    private static List<EntityColumn> getLogicColumns(EntityTable entity) {
        List<EntityColumn> logicColumns = entity.columns().stream().filter(c -> c.field().isAnnotationPresent(LogicalColumn.class)).collect(Collectors.toList());
        return logicColumns;
    }

    private static String columnEqualsValue(EntityColumn c, String value) {
        return " " + c.column() + " = " + value + " ";
    }

    private static String choiceNotEqualsOperator(String value) {
        if ("null".compareToIgnoreCase(value) == 0) {
            return " IS NOT ";
        }
        return " != ";
    }
}
