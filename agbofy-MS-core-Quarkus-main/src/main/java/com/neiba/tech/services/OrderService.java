package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.DeliveryMan;
import com.neiba.tech.data.models.Order;
import com.rethinkdb.RethinkDB;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.model.GroupedResult;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import jakarta.enterprise.context.ApplicationScoped;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@ApplicationScoped
public class OrderService extends BaseCrudService<Order> {

    public OrderService() {
        super(Order.class);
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
            entity = ((List<GroupedResult<Object, Order>>) t).stream().map(objectTGroupedResult -> {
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

    public Pagination<Order> filterForClient(String clientId, String shopId, Integer limit, Integer page, String startDate, String endDate, String orderBy, String orderType) {
        Pagination<Order> res = new Pagination<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery("", "*", false);
            query = query.filter(row -> row.g("shopId").eq(shopId));
            query = query.filter(row -> row.g("clientId").eq(clientId));
            if (startDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(startDate));
            }

            if (endDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(endDate));
            }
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
            res = extractPagination(orderAply, cursor, query, cn);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }


    public ApiResponse<Pagination<Order>> getAllForShop(String shopId, OffsetDateTime startDate, OffsetDateTime endDate,
                                                        String filter, String deliveryManId, String categoryId,
                                                        ORDER_STATUS status, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<Order>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery("", "*", false);
            query = query.filter(row -> row.g("shopId").eq(shopId));


            if (filter != null && !filter.isEmpty()) {
                query = query
                        // .merge((doc) -> doc.merge(r.hashMap("filterColumn",
                        //         r.expr(filterFields)
                        //                 .map(field -> doc.g(field).default_(""))
                        //                 .reduce((a, b) -> a.add(" ").add(b))
                        // )))
                        .filter((el) ->

                                el.g("telephone").match("(?i)" + filter)
                                        .or(
                                                el.g("cityName").g("fr").match("(?i)" + filter).default_(false)
                                                        .or(
                                                                el.g("address").g("fr").match("(?i)" + filter).default_(false)
                                                        )
                                        )
                        );
            }

            if (status != null) {
                query = query.filter((usr) -> usr.g("status").eq(status));
            }

            if (startDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(startDate));
            }

            if (endDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(endDate));
            }

            if (deliveryManId != null && !deliveryManId.isEmpty()) {
                query = query.filter(row -> row.g("deliveryManId").eq(deliveryManId));
            }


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
            Pagination<Order> pagination = extractPagination(orderAply, cursor, query, cn);


            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public Pagination<Order> getDeliveryManOrders(DeliveryMan user, Integer limit, Integer page, OffsetDateTime startDate, OffsetDateTime endDate, String filter, ORDER_STATUS status) {
        Pagination<Order> res = new Pagination<>();
        try (Connection cn = connectionService.getConnection()) {

            String orderBy = null;
            String orderType = "asc";
            boolean orderAply = false;

            Filter query = buildQuery("", "*", false);

            // query = query.filter(row -> row.g("shopId").eq(shopId));
            // query = query.filter(row -> row.g("clientId").eq(clientId));

            query = query.filter(row -> row.g("deliveryManId").eq(user.getId()));

            if (status != null) {
                query = query.filter((usr) -> usr.g("status").eq(status));
            }

            if (startDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").ge(startDate));
            }

            if (endDate != null) {
                query = query.filter((usr) -> usr.g("createdAt").le(endDate));
            }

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
            res = extractPagination(orderAply, cursor, query, cn);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }
}