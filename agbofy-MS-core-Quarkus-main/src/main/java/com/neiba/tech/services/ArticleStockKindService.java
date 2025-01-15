package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.ArticleStockKind;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class ArticleStockKindService extends BaseCrudService<ArticleStockKind> {

    public ArticleStockKindService() {
        super(ArticleStockKind.class);
    }
}