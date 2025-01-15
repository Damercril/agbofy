package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.models.ArticleCategory;
import com.rethinkdb.RethinkDB;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import jakarta.enterprise.context.ApplicationScoped;

import java.util.ArrayList;
import java.util.List;

@ApplicationScoped
public class ArticleCategoryService extends BaseCrudService<ArticleCategory> {

    public ArticleCategoryService() {
        super(ArticleCategory.class);
    }


    public List<ArticleCategory> getAllForShopId(String shopId, String filter, Integer limit, Integer page) {
        List<ArticleCategory> res = new ArrayList<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = RethinkDB.r.db(props.rethinkDb().name()).table(this.tableName)
                    .filter(doc -> doc.g("shopId").eq(shopId))
                    .filter(
                            doc ->
                                    doc.g("deleted")
                                            .eq(false)
                                            .default_(true)
                    ).optArg("default", false);
            Result cursor = addJoin(query)
                    .run(cn);

            res = extractItems(false, cursor);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;

    }


    public ApiResponse<Pagination<ArticleCategory>> getAllForShop(String shopId, String filter, int limit, int page, String orderBy, String orderType) {
        ApiResponse<Pagination<ArticleCategory>> res = new ApiResponse<>();
        try (Connection cn = connectionService.getConnection()) {

            boolean orderAply = false;
            Filter query = buildQuery(filter, "*", false);
            query = query.filter(row -> row.g("shopId").eq(shopId));
            if (filter != null && !filter.isEmpty()) {
                query = query
                        // .merge((doc) -> doc.merge(r.hashMap("filterColumn",
                        //         r.expr(filterFields)
                        //                 .map(field -> doc.g(field).default_(""))
                        //                 .reduce((a, b) -> a.add(" ").add(b))
                        // )))
                        .filter((el) -> el.g("name").g("fr").match("(?i)"+filter));
                // .filter((el) -> el.g("description").g("fr").match(filter));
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
            Pagination<ArticleCategory> pagination = extractPagination(orderAply, cursor, query, cn);


            res.setData(pagination);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

}