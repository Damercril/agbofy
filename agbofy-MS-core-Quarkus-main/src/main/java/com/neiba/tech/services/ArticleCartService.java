package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.ArticleCart;
import jakarta.enterprise.context.ApplicationScoped;


@ApplicationScoped
public class ArticleCartService extends BaseCrudService<ArticleCart> {



    public ArticleCartService() {
        super(ArticleCart.class);
    }

}