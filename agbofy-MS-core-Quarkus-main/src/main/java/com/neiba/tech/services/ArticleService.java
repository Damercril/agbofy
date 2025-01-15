package com.neiba.tech.services;

import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.models.Article;
import com.neiba.tech.data.request.ArticleFormRequest;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.jboss.resteasy.reactive.multipart.FileUpload;

import java.util.*;


@ApplicationScoped
public class ArticleService extends BaseCrudService<Article> {

    @Inject
    CloudFileService cloudFileService;


    public ArticleService() {
        super(Article.class);
    }

    public Pagination<Article> getAllForShop(String shopId, Integer limit, Integer page, Integer minAmount, Integer maxAmount, String categoryId, String filter, String orderBy, String orderType) {
        Pagination<Article> res = new Pagination<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = buildQuery(filter, "*", false);
            query = query.filter(doc -> doc.g("shopId").eq(shopId));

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

            if (categoryId != null && !categoryId.isEmpty()) {
                query = query.filter(doc -> doc.g("mainCategoryId").eq(categoryId).or(
                        doc.g("otherCategoryIds").contains(categoryId)
                ));
            }

            if (maxAmount != null && maxAmount > 0) {
                query = query.filter(doc -> doc.g("price").le(maxAmount));
            }

            if (minAmount != null && minAmount > 0) {
                query = query.filter(doc -> doc.g("price").ge(minAmount));
            }
            boolean orderAply = false;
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

            Result cursor = addJoin(query)
                    .run(cn);


            res = extractPagination(orderAply, cursor, query, cn);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public Pagination<Article> getAllForClient(String shopId, Integer limit, Integer page, Integer minAmount, Integer maxAmount, String categoryId, String filter, String orderBy, String orderType) {
        Pagination<Article> res = new Pagination<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = buildQuery(filter, "true", false);
            query = query.filter(doc -> doc.g("shopId").eq(shopId));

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

            if (categoryId != null && !categoryId.isEmpty()) {
                query = query.filter(doc -> doc.g("mainCategoryId").eq(categoryId).or(
                        doc.g("otherCategoryIds").contains(categoryId)
                ));
            }

            if (maxAmount != null && maxAmount > 0) {
                query = query.filter(doc -> doc.g("price").le(maxAmount));
            }

            if (minAmount != null && minAmount > 0) {
                query = query.filter(doc -> doc.g("price").ge(minAmount));
            }
            boolean orderAply = false;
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

            Result cursor = addJoin(query)
                    .run(cn);


            res = extractPagination(orderAply, cursor, query, cn);


        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;
    }

    public Article createEntity(Article article, ArticleFormRequest body) throws Exception {
        article.setName(new LocalizedString(LANGUAGE.FR, body.name));
        article.setDescription(new LocalizedString(LANGUAGE.FR, body.description));
        article.setPrice(body.price);
        article.setQuantity(body.quantity);

        if (body.images != null && body.images.length > 0) {
            List<String> images = article.getImages() != null ? article.getImages() : new ArrayList<>();
            for (FileUpload image : body.images) {
                try {
                    images.add(cloudFileService.extractImage(image, FOLDERS.ARTICLE));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            article.setImages(images);
        }
        if (body.category.length() > 127)
            throw new Exception("La catégorie principale n'est pas valide");

        article.setMainCategoryId(body.category);
        Set<String> otherCategories = new HashSet<>();
        if (body.otherCategories != null) {
            if (body.otherCategories != null) {
                // voir s'il existe un seul ID depassant les 127 caractère
                if (Arrays.stream(body.otherCategories).anyMatch(
                        it -> it.length() > 127
                )) {
                    throw new Exception("L'une des catégories sécondaire est  invalide");
                }
                otherCategories.addAll(List.of(body.otherCategories));
            }
            otherCategories.addAll(List.of(body.otherCategories));
        }
        article.setOtherCategoryIds(otherCategories);
        return article;
    }
}