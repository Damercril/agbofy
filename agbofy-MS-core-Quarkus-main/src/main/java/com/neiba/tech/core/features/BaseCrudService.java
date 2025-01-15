package com.neiba.tech.core.features;


import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.json.JsonMapper;
import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import com.fasterxml.jackson.databind.type.CollectionType;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import com.neiba.tech.core.annotations.*;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.mapper.IgnorePropertyFilter;
import com.neiba.tech.core.noSql.RethinkDbConfigurationService;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.models.BaseEntityModel;
import com.rethinkdb.RethinkDB;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.gen.ast.ReqlFunction1;
import com.rethinkdb.model.GroupedResult;
import com.rethinkdb.model.MapObject;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import jakarta.inject.Inject;
import org.jetbrains.annotations.NotNull;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.lang.reflect.Field;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.OffsetDateTime;
import java.util.*;
import java.util.stream.Collectors;

public abstract class BaseCrudService<T extends BaseEntityModel> {

    protected static final RethinkDB r = RethinkDB.r;
    protected final Logger log = LoggerFactory.getLogger(BaseCrudService.class);
    final Class<T> typeClass;
    @Inject
    protected RethinkDbConfigurationService connectionService;
    @Inject
    protected AppConfig props;
    protected String tableName;
    protected String[] filterFields;
    protected Field[] virtualFields;
    protected Field[] multiVirtualFields;
    protected Field[] oneToManyVirtualFields;

    public T instanceOfEntity() throws InstantiationException, IllegalAccessException {
        return typeClass.newInstance();
    }


    private RethinkTable tableDescriptor;

    public BaseCrudService(Class<T> typeParameterClass) {
        tableDescriptor = typeParameterClass.getAnnotation(RethinkTable.class);
        this.tableName = tableDescriptor.tableName();
        typeClass = typeParameterClass;
        extractFields();
    }

    public RethinkTable getTableDescriptor() {
        return tableDescriptor;
    }


    public String getTableName() {
        return tableName;
    }

    public void setTableName(String tableName) {
        this.tableName = tableName;
    }


    public T createOneOrUpdate(T entry) throws Exception {
        if (entry.getId() != null) {
            T entity = getEntity(entry.getId());
            if (entity != null) {
                return this.updateEntity(entry);
            }
        }
        return this.getEntity(this.createOne(entry));
    }

    public T getEntity(String id) {

        if (id.isBlank())
            return null;

        T entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result<Object> cursor = addJoin(RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).get(id)).run(cn);


            if (cursor.hasNext()) {

                entity = extratENtity(cursor, entity);
                //entity = (T) cursor.first();// mapper.fromJson(jsonString, typeClass);
            }
        } catch (Exception ex) {
            // ex.printStackTrace();
        }
        return entity;

    }


    public T getOneEntityByColumnProperty(String key, Object value) {
        T entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter((usr) -> usr.g(key).eq(value)).run(cn);

            if (cursor.hasNext()) {

                entity = extratENtity(cursor, entity);
                //entity = (T) cursor.first();// mapper.fromJson(jsonString, typeClass);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    private T extratENtity(Result cursor, T entity) {
        Object object = cursor.first();

        DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm a z");
        JsonMapper mapper = new JsonMapper();
        mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        mapper.configure(DeserializationFeature.FAIL_ON_IGNORED_PROPERTIES, false);
        mapper.setFilterProvider(new SimpleFilterProvider().addFilter("IgnorePropertyFilter", new IgnorePropertyFilter()));

        mapper.registerModule(new JavaTimeModule());
        mapper.setDateFormat(df);
        entity = mapper.convertValue(object, typeClass);
        return entity;
    }


    public Map<String, Object> getOne(String id) {
        Map<String, Object> entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = addJoin(RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).get(id)).run(cn);
            Object t = cursor.first();
            entity = (Map) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public List<Map<String, Object>> statsCountByDate() {
        List<Map<String, Object>> entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).group(it -> it.g("createdAt").date()).optArg("multi", true).count().ungroup().map(doc -> r.hashMap("date", doc.g("group")).with("total", doc.g("reduction"))).run(cn);
            Object t = cursor.first();
            entity = (List<Map<String, Object>>) t;
        } catch (Exception e) {
            //e.printStackTrace();
        }
        return entity;

    }


    public List<Map<String, Object>> statsCountByColumnName(String columnName) {
        List<Map<String, Object>> entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).group(it -> it.g(columnName)).optArg("multi", true).count().ungroup().map(doc -> r.hashMap(columnName, doc.g("group")).with("total", doc.g("reduction"))).run(cn);
            Object t = cursor.first();
            entity = (List<Map<String, Object>>) t;
        } catch (Exception e) {
            //e.printStackTrace();
        }
        return entity;

    }

    public long count() {
        long entity = 0;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).count().run(cn);
            Object t = cursor.first();
            entity = (long) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public long countBetweenDates(OffsetDateTime start, OffsetDateTime end) {
        long entity = 0;
        try (Connection cn = connectionService.getConnection()) {
            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName);
            if (start != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(start));
            }

            if (end != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(end));
            }
            Result cursor = query.count().run(cn);
            Object t = cursor.first();
            entity = (long) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public long countForProps(String prop, Object value) {
        long entity = 0;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter(doc -> doc.g(prop).eq(value).default_(false)).count().run(cn);
            Object t = cursor.first();
            entity = (long) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    // count for props between dates
    public List<T> allForPropsBetweenDates(OffsetDateTime start, OffsetDateTime end, String prop, Object value) {
        List<T> entities = null;
        try (Connection cn = connectionService.getConnection()) {

            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter(doc -> doc.g(prop).eq(value).default_(false));
            if (start != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(start));
            }

            if (end != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(end));
            }
            Result cursor = query.count().run(cn);

            entities = extractItems(false, query.run(cn));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;

    }
 public List<T> allForPropsBetweenDates(OffsetDateTime start, OffsetDateTime end, String[] columns, Object[] values) {
        List<T> entities = null;
        try (Connection cn = connectionService.getConnection()) {

            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName) ;
            if(columns!=null && values !=null&& columns.length > 0 && values.length > 0){
                for (int i = 0; i < columns.length; i++) {
                    String col = columns[i];
                    Object val = values[i];
                    query = query.filter((usr) -> usr.g(col).eq(val));
                }
            }

            if (start != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(start));
            }

            if (end != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(end));
            }
            Result cursor = query.count().run(cn);

            entities = extractItems(false, query.run(cn));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;

    }

    // count for props between dates
    public long countForPropsBetweenDates(OffsetDateTime start, OffsetDateTime end, String[] columns, Object[] values) {
        long entity = 0;
        try (Connection cn = connectionService.getConnection()) {

            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName) ;

            // add filter for columns and values
            if(columns!=null && values !=null&& columns.length > 0 && values.length > 0){
                for (int i = 0; i < columns.length; i++) {
                    String col = columns[i];
                    Object val = values[i];
                    query = query.filter((usr) -> usr.g(col).eq(val));
                }
            }

            if (start != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(start));
            }

            if (end != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(end));
            }
            Result cursor = query.count().run(cn);
            Object t = cursor.first();
            entity = (long) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public List<Map<String, Object>> countGroupingByCreatedDate(OffsetDateTime start, OffsetDateTime end) {

        return countGroupingByProp(start, end, "createdAt", null, null);

    }

    public List<Map<String, Object>> countGroupingByCreatedDate() {

        return countGroupingByProp("createdAt");

    }

    public List<Map<String, Object>> countGroupingByProp(OffsetDateTime start, OffsetDateTime end, String propName, String[] columns , Object[] values) {

        List<Map<String, Object>> entity = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {

            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName);
            if (start != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(start));
            }

            if (end != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(end));
            }

            // add filter for columns and values
            if(columns!=null && values !=null&& columns.length > 0 && values.length > 0){
                for (int i = 0; i < columns.length; i++) {
                    String col = columns[i];
                    Object val = values[i];
                    query = query.filter((usr) -> usr.g(col).eq(val));
                }
            }

            Result cursor = query
                    .group((record) -> (record.g(propName).date()).toIso8601())
                    //.count()
                    .run(cn);
            Object t = cursor.first();
            entity = ((List<GroupedResult<Object, T>>) t).stream().map(objectTGroupedResult -> {
                Map<String, Object> it = new HashMap<>();
                it.put("date", objectTGroupedResult.getGroup().toString());
                it.put("count", objectTGroupedResult.getValues().size());
                return it;
            }).collect(Collectors.toList());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public List<Map<String, Object>> countGroupingByProp(String propName) {

        List<Map<String, Object>> entity = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName)
                    .group((record) -> (record.g(propName).date()).toIso8601())
                    //.count()
                    .run(cn);
            Object t = cursor.first();
            entity = ((List<GroupedResult<Object, T>>) t).stream().map(objectTGroupedResult -> {
                Map<String, Object> it = new HashMap<>();
                it.put("date", objectTGroupedResult.getGroup().toString());
                it.put("count", objectTGroupedResult.getValues().size());
                return it;
            }).collect(Collectors.toList());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public List<Map<String, Object>> countGroupingByPropYear(String propName) {

        List<Map<String, Object>> entity = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName)
                    .group((record) -> (record.g(propName).date()).year())
                    //.count()
                    .run(cn);
            Object t = cursor.first();
            entity = ((List<GroupedResult<Object, T>>) t).stream().map(objectTGroupedResult -> {
                Map<String, Object> it = new HashMap<>();
                it.put("date", objectTGroupedResult.getGroup().toString());
                it.put("count", objectTGroupedResult.getValues().size());
                return it;
            }).collect(Collectors.toList());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }


    public boolean exitById(String id) {
        long count = 0;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName)
                    .filter((usr) -> usr.g("id").eq(id))
                    .count()
                    .run(cn);
            count = (long) cursor.first();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return count > 0;

    }


    public boolean exitByProperty(String key, String value) {
        long count = 0;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter((usr) -> usr.g(key).eq(value)).count().run(cn);
            count = (long) cursor.first();
        } catch (Exception ex) {

            ex.printStackTrace();
        }
        return count > 0;
    }

    public boolean exitByPropertyInsensibleCase(String key, String value) {
        long count = 0;
        try (Connection cn = connectionService.getConnection()) {
            String expression = "(?i)" + value;
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter((usr) -> usr.g(key).match(expression)).count().run(cn);

            count = (long) cursor.first();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return count > 0;

    }

    public List<GroupedResult<String, T>> groupingByColumnName(String columnName) {
        List<GroupedResult<String, T>> entities = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName)
                    .group(columnName)
                    .run(cn);
            Object t = cursor.first();
            entities = (List<GroupedResult<String, T>>) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }


    public Map<String, Object> getOneByColumnProperty(String key, String value) {
        Map<String, Object> entity = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter((usr) -> usr.g(key).eq(value)).run(cn);
            Object t = cursor.first();
            entity = (Map) t;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entity;

    }

    public Map<String, Object> getByPropertyInsensibleCase(String key, String value) {
        Map o = null;
        try (Connection cn = connectionService.getConnection()) {
            String expression = "(?i)" + value;
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).filter((usr) -> usr.g(key).match(expression)).run(cn);

            if (cursor.isFeed()) o = (Map) cursor.first();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return o;
    }

    public List<Object> dropDown(String filter, int limit, int page) {
        List<Object> entities = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter((el) -> el.g("deleted").eq(false).and(el.g("isActive").eq(true)))
                    .slice((page - 1) * limit, limit * page)
                    .merge((doc) -> doc.merge(r.hashMap("concatenatedField",
                            r.expr(tableDescriptor.dropDownFieldsName()).map(field -> doc.g(field).default_("")).reduce((a, b) -> a.add(" ").add(b))
                    )))
                    .pluck("id", "concatenatedField")
                    .filter((el) -> el.g("concatenatedField").match(filter))
                    .run(cn);
            entities = cursor.toList();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }

    public List<Object> dropDownForShopId(String shopId, String filter, int limit, int page) {
        List<Object> entities = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter((el) -> el.g("shopId").eq(shopId))
                    .filter((el) -> el.g("deleted").eq(false).and(el.g("isActive").eq(true)))
                    .slice((page - 1) * limit, limit * page)
                    .merge((doc) -> doc.merge(r.hashMap("concatenatedField",
                            r.expr(tableDescriptor.dropDownFieldsName()).map(field -> doc.g(field).default_("")).reduce((a, b) -> a.add(" ").add(b))
                    )))
                    .pluck("id", "concatenatedField")
                    .filter((el) -> el.g("concatenatedField").match(filter))
                    .run(cn);
            entities = cursor.toList();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }

    public Pagination<T> getAllActive(String filter, int limit, int page) {
        Pagination<T> entities = new Pagination<T>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = buildQuery(filter, "True", false);

            Result cursor = addRelationship(limit, page, cn, query);

            entities = extractPagination(false, cursor, query, cn);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }

    List<T> getAllDeleted(String filter, int limit, int page) {
        List<T> entities = null;
        try (Connection cn = connectionService.getConnection()) {
            Filter query = buildQuery(filter, "*", false);

            Result cursor = addRelationship(limit, page, cn, query);

            entities = extractItems(false, cursor);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return entities;
    }


    public ApiResponse<Pagination<T>> getAll(String filter, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<T>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery(filter, "*", false);

            ReqlExpr expr = query;
            if (orderBy != null && !orderBy.isEmpty()) {
                if (orderType != null && !orderType.isEmpty()) {
                    if (orderType.equals("asc")) {
                        expr = expr.orderBy(r.asc(orderBy));
                    } else {
                        expr = expr.orderBy(r.desc(orderBy));
                    }
                } else {
                    expr = expr.orderBy(orderBy);
                }

                orderAply = true;
            }
            expr = addJoin(expr.slice((page - 1) * limit, limit * page));
            // apply order by

            Result cursor = expr.run(cn);

            Pagination<T> pagination = extractPagination(orderAply, cursor, query, cn);


            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    @NotNull
    public Pagination<T> extractPagination(boolean orderAply, Result cursor, Filter query, Connection cn) {
        Pagination<T> pagination = new Pagination<>();

        List<T> items = extractItems(orderAply, cursor);
        pagination.setItems(items);

        Result cursorCount = query.count().run(cn);
        pagination.setTotal((long) cursorCount.first());
        return pagination;
    }

    public List<T> extractItems(boolean orderAply, Result cursor) {
        DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm a z");
        JsonMapper mapper = new JsonMapper();
        mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        mapper.configure(DeserializationFeature.FAIL_ON_IGNORED_PROPERTIES, false);
        mapper.setFilterProvider(new SimpleFilterProvider().addFilter("IgnorePropertyFilter", new IgnorePropertyFilter()));

        mapper.registerModule(new JavaTimeModule());
        mapper.setDateFormat(df);

        CollectionType collectionType = mapper.getTypeFactory().constructCollectionType(ArrayList.class, typeClass);
        List<T> items = mapper.convertValue(orderAply ? cursor.toList().get(0) : cursor.toList(), collectionType);
        return items;
    }


    public ApiResponse<Pagination<T>> getAllForShop(String shopId, String filter, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<T>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery(filter, "*", false);
            query = query.filter(row -> row.g("shopId").eq(shopId));
            ReqlExpr expr = query;
            if (orderBy != null && !orderBy.isEmpty()) {
                if (orderType != null && !orderType.isEmpty()) {
                    if (orderType.equals("asc")) {
                        expr = expr.orderBy(r.asc(orderBy));
                    } else {
                        expr = expr.orderBy(r.desc(orderBy));
                    }
                } else {
                    expr = expr.orderBy(orderBy);
                }

                orderAply = true;
            }
            expr = addJoin(expr.slice((page - 1) * limit, limit * page));
            // apply order by

            Result cursor = expr.run(cn);
            Pagination<T> pagination = extractPagination(orderAply, cursor, query, cn);


            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }


    public List<T> getAll(List<String> ids) {
        List<T> items = null;
        try (Connection cn = connectionService.getConnection()) {
            Result cursor = addJoin(RethinkDB.r.db(props.rethinkDb().name())
                    .table(this.tableName)
                    .getAll(r.args(ids))).run(cn);

            items = extractItems(false, cursor);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    protected Filter buildQuery(String filter, String active, Boolean deleted) {
        ReqlFunction1 predicate = active.equals("*") ?
                row -> row.g("deleted").eq(deleted).default_(false) :
                row -> row.g("deleted").eq(deleted).default_(false)
                        .and(row.g("isActive").eq(Boolean.parseBoolean(active)));

        Filter query = RethinkDB.r.db(props.rethinkDb().name())
                .table(this.tableName)
                .filter(predicate).optArg("default", true);

        if (filterFields.length > 0) {
            query = query
                    .merge((doc) -> doc.merge(r.hashMap("concatenatedField",
                            r.expr(filterFields)
                                    .map(field -> doc.g(field).default_(""))
                                    .reduce((a, b) -> a.add(" ").add(b))
                    )))
                    .filter((el) -> el.g("concatenatedField").match("(?i)"+filter));
        }
        return query;
    }

    protected Result<Object> addRelationship(int limit, int page, Connection cn, ReqlExpr query) {
        return addJoin(query.slice((page - 1) * limit, limit * page)).run(cn);
    }

    protected Result<Object> addRelationship(Connection cn, ReqlExpr query) {
        return addJoin(query).run(cn);
    }


    protected ReqlExpr addJoin(ReqlExpr expression) {
        for (int i = 0; i < virtualFields.length; i++) {
            Field f = virtualFields[i];
            ReqlSingleJoin fieldJoin = f.getAnnotation(ReqlSingleJoin.class);
            RethinkTable joinTable = (f.getType()).getAnnotation(RethinkTable.class);
            expression = expression.merge(it -> r.hashMap(f.getName(), r.branch(it.hasFields(fieldJoin.joinColumn()),
                    r.db(props.rethinkDb().name())
                            .table(joinTable.tableName())
                            .get(it.g(fieldJoin.joinColumn()))
                            .default_(new MapObject<>())
                            .coerceTo("object")
                    , null)));
        }

        for (int i = 0; i < multiVirtualFields.length; i++) {
            Field f = multiVirtualFields[i];
            ReqlMultipleJoin fieldJoin = f.getAnnotation(ReqlMultipleJoin.class);
            RethinkTable joinTable = (RethinkTable) (fieldJoin.joinEntity()).getAnnotation(RethinkTable.class);
            expression = expression
                    .merge(it -> r.hashMap(f.getName(),
                                    r.branch(
                                            it.hasFields(fieldJoin.joinColumn()),
                                            r.db(props.rethinkDb().name())
                                                    .table(joinTable.tableName())
                                                    .getAll(r.args(it.g(fieldJoin.joinColumn())))
                                                    .default_(new MapObject<>())
                                                    .coerceTo("array"), null
                                    )
                            )
                    );
        }
        for (int i = 0; i < oneToManyVirtualFields.length; i++) {
            Field f = oneToManyVirtualFields[i];
            ReqlOneToManyJoin fieldJoin = f.getAnnotation(ReqlOneToManyJoin.class);
            RethinkTable joinTable = (RethinkTable) (fieldJoin.joinEntity()).getAnnotation(RethinkTable.class);
            expression = expression
                    .merge(it -> r.hashMap(f.getName(),
                                    r.branch(
                                            it.hasFields(fieldJoin.joinColumn()),
                                            r.db(props.rethinkDb().name())
                                                    .table(joinTable.tableName())
                                                    .filter(arg1 -> arg1.g(fieldJoin.ownColumn()).eq(it.g(fieldJoin.joinColumn())))
                                                    .default_(new MapObject<>())
                                                    .orderBy(r.desc("createdAt"))
                                                    .limit(fieldJoin.limit())
                                                    .coerceTo("array"), null
                                    )
                            )
                    );
        }

        return expression;
    }


    public ApiResponse<Pagination<T>> paginateWithFilterColumn(String filterColumn, String filter, int limit, int page) {
        ApiResponse<Pagination<T>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter(
                            doc ->
                                    doc.g(filterColumn)
                                            .downcase()
                                            .match(
                                                    filter.toLowerCase()
                                            )
                                            .and(
                                                    doc.g("deleted")
                                                            .eq(false)
                                                            .default_(true)
                                            )
                    ).optArg("default", true);
            Result cursor = addRelationship(limit, page, cn, query);

            Pagination<T> pagination = extractPagination(false, cursor, query, cn);

            res.setData(pagination);
            res.setStatusCode(2000);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public List<T> getAllWithFilterColumnArray(String filterColumn, Object value) {
        List<T> res = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter(
                            doc ->
                                     doc.g(filterColumn)
                                            .contains(
                                                    value
                                            )
                                            .and(
                                                    doc.g("deleted")
                                                            .eq(false)
                                                            .default_(true)
                                            )
                    ).optArg("default", false);
            Result cursor = addJoin(query)
                    .run(cn);


            res = extractItems(false, cursor);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;

    }

    public List<T> getAllWithFilterColumn(String[] columns, Object[] values) {
        List<T> res = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {

            ReqlExpr query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName) ;
            if(columns!=null && values !=null&& columns.length > 0 && values.length > 0){
                for (int i = 0; i < columns.length; i++) {
                    String col = columns[i];
                    Object val = values[i];
                    query = query.filter((usr) -> usr.g(col).eq(val));
                }
            }

            Result cursor = addJoin(query)
                    .run(cn);


            res = extractItems(false, cursor);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;

    }

    public List<T> getAllWithFilterColumn(String filterColumn, Object filter) {
        List<T> res = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter(
                            doc ->
                                    doc.g(filterColumn)
                                            .eq(
                                                    filter
                                            )
                                            .and(
                                                    doc.g("deleted")
                                                            .eq(false)
                                                            .default_(true)
                                            )
                    ).optArg("default", false);
            Result cursor = addJoin(query)
                    .run(cn);


            res = extractItems(false, cursor);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;

    }


    public ApiResponse<Pagination<T>> getAllTrash(String filter, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<T>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery(filter, "*", true);

            ReqlExpr expr = query;
            if (orderBy != null && !orderBy.isEmpty()) {
                if (orderType != null && !orderType.isEmpty()) {
                    if (orderType.equals("asc")) {
                        expr = expr.orderBy(r.asc(orderBy));
                    } else {
                        expr = expr.orderBy(r.desc(orderBy));
                    }
                } else {
                    expr = expr.orderBy(orderBy);
                }

                orderAply = true;
            }
            expr = addJoin(expr.slice((page - 1) * limit, limit * page));
            // apply order by

            Result cursor = expr.run(cn);
            Pagination<T> pagination = extractPagination(orderAply, cursor, query, cn);

            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public ApiResponse<Pagination<T>> getAllTrashForShopId(String shopId, String filter, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<T>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery(filter, "*", true);
            query = query.filter(row -> row.g("shopId").eq(shopId));

            ReqlExpr expr = query;
            if (orderBy != null && !orderBy.isEmpty()) {
                if (orderType != null && !orderType.isEmpty()) {
                    if (orderType.equals("asc")) {
                        expr = expr.orderBy(r.asc(orderBy));
                    } else {
                        expr = expr.orderBy(r.desc(orderBy));
                    }
                } else {
                    expr = expr.orderBy(orderBy);
                }

                orderAply = true;
            }
            expr = addJoin(expr.slice((page - 1) * limit, limit * page));
            // apply order by

            Result cursor = expr.run(cn);
            Pagination<T> pagination = extractPagination(orderAply, cursor, query, cn);


            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public void deleteOne(String id) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();
            RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).get(id).update(r.hashMap("deletedAt", nowDateTime).with("deleted", true)).run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }


    public void restoreOne(String id) {
        try (Connection cn = connectionService.getConnection()) {
            Result result = RethinkDB.r
                    .db(props.rethinkDb().name())
                    .table(this.tableName)
                    .get(id)
                    .update(r.hashMap("deletedAt", null).with("deleted", false))
                    .run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }


    public void putOnline(String id) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();

            Result result = RethinkDB.r
                    .db(props.rethinkDb().name())
                    .table(this.tableName)
                    .get(id)
                    .update(r.hashMap("lastUpdated", nowDateTime).with("isActive", true))
                    .run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void putOffline(String id) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();
            Result result = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).get(id).update(r.hashMap("lastUpdated", nowDateTime).with("isActive", false)).run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void deleteAll(List<String> ids) {
        try (Connection cn = connectionService.getConnection()) {
            Result result = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).getAll(r.args(ids)).delete().run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void deleteSoftAll(List<String> ids) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();

            Result result = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName).getAll(r.args(ids))
                    .update(r.hashMap("deletedAt", nowDateTime).with("deleted", true)).delete().run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public String createOne(T entry) throws Exception {
        String id = null;
        try (Connection cn = connectionService.getConnection()) {
            Result result = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .insert(entry.getDataRepresentation().with("createdAt", OffsetDateTime.now()))
                    .run(cn);
            LinkedHashMap<String, Object> resultObject = (LinkedHashMap<String, Object>) result.first();
            if ((long) resultObject.get("errors") == 0) {
                id = ((ArrayList<String>) resultObject.get("generated_keys")).get(0);
            }
        } catch (Exception ex) {
            log.error("createOne", ex.getMessage());
            ex.printStackTrace();
        }
        return id;
    }

    public String createBulk(List<T> entries) {
        String id = null;
        try (Connection cn = connectionService.getConnection()) {
            Result result = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .insert(
                            r.array(
                                    entries.stream().map(t -> t.getDataRepresentation().with("createdAt", OffsetDateTime.now())).toArray()
                            )
                    )
                    .run(cn);
            LinkedHashMap<String, Object> resultObject = (LinkedHashMap<String, Object>) result.first();
            if ((long) resultObject.get("errors") == 0) {
                id = ((ArrayList<String>) resultObject.get("generated_keys")).get(0);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            ex.printStackTrace();
        }
        return id;
    }

    public Map<String, Object> updateOne(String id, Map<String, Object> entry) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();
            MapObject<Object, Object> rData = r.hashMap("lastUpdated", nowDateTime);
            entry.forEach(rData::with);
            Result result = RethinkDB.r
                    .db(props.rethinkDb().name())
                    .table(this.tableName)
                    .get(id)
                    .update(rData)
                    .run(cn);
            LinkedHashMap<String, Object> resultObject = (LinkedHashMap<String, Object>) result.first();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return entry;
    }

    public T updateEntity(T entry) {
        try (Connection cn = connectionService.getConnection()) {
            OffsetDateTime nowDateTime = OffsetDateTime.now();
            Result result = RethinkDB.r
                    .db(props.rethinkDb().name())
                    .table(this.tableName)
                    .get(entry.getId())
                    .update(entry.getDataRepresentation().with("lastUpdated", nowDateTime))
                    .run(cn);
            LinkedHashMap<String, Object> resultObject = (LinkedHashMap<String, Object>) result.first();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return entry;
    }

    private void extractFields() {
        Field[] fields = getAllFields(typeClass); // typeClass.getDeclaredFields();
        List<Field> _vField = new ArrayList<>();
        List<Field> _multiVField = new ArrayList<>();
        List<Field> _oneToManyVField = new ArrayList<>();
        List<String> _filterFieldsNames = new ArrayList<>();
        for (Field f : fields) {
            if (f.isAnnotationPresent(ReqlSingleJoin.class)) {
                _vField.add(f);
            }
            if (f.isAnnotationPresent(ReqlMultipleJoin.class)) {
                _multiVField.add(f);
            }
            if (f.isAnnotationPresent(FilterField.class)) {
                _filterFieldsNames.add(f.getName());
            }
            if (f.isAnnotationPresent(ReqlOneToManyJoin.class)) {
                _oneToManyVField.add(f);
            }
            virtualFields = _vField.toArray(new Field[0]);
            multiVirtualFields = _multiVField.toArray(new Field[0]);
            filterFields = _filterFieldsNames.toArray(new String[0]);
            oneToManyVirtualFields = _oneToManyVField.toArray(new Field[0]);
        }
    }


    public static Field[] getAllFields(Class<?> clazz) {
        // Récupération de tous les champs déclarés dans la classe
        Field[] declaredFields = clazz.getDeclaredFields();
        // Récupération de la classe parente
        Class<?> parentClass = clazz.getSuperclass();
        if (parentClass == null) {
            // Si la classe n'a pas de classe parente, retourne simplement les champs déclarés
            return declaredFields;
        } else {
            // Si la classe a une classe parente, récupère également tous les champs de la classe parente
            Field[] parentFields = getAllFields(parentClass);
            Field[] allFields = new Field[declaredFields.length + parentFields.length];

            // Copie les champs déclarés et les champs de la classe parente dans le tableau résultant
            System.arraycopy(declaredFields, 0, allFields, 0, declaredFields.length);
            System.arraycopy(parentFields, 0, allFields, declaredFields.length, parentFields.length);

            return allFields;
        }
    }

    public Field[] retrieveFields() {
        return getAllFields(typeClass);
    }

    public void updateOneColumnArray(String entryId, String key, Object addValue) {
        try (Connection cn = connectionService.getConnection()) {

            Map<String, Object> entity = getOne(entryId);

            List<Object> value = entity.get(key) == null ? new ArrayList<>() : (List<Object>) entity.get(key);
            value.add(addValue);
            Result result = RethinkDB.r
                    .db(props.rethinkDb().name())
                    .table(this.tableName)
                    .get(entryId)
                    .update(r.hashMap(
                            key, value
                    ))
                    .run(cn);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}
