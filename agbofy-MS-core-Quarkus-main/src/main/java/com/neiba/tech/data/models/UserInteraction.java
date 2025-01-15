package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

import java.util.List;
import java.util.Objects;

//### UserInteraction: BaseEntity
//	image: String[] (Les images reportant l'abus - Max Size 512Mb)
//	commentaire: LocalizedString | Null (Commentaire de l'utilisateur, peut etre null)
//	user: @_User (Le client)
//	link: @[*] (Lien vers l'objet noté/commenté)

@RethinkTable(tableName = "user_interactions")
public class UserInteraction extends BaseEntityModel {

    private String userId;
    private String link;
    private List<String> images;
    private LocalizedString commentaire;

    // Relations
    @ReqlSingleJoin(joinColumn = "userId")
    private User user;
    @ReqlSingleJoin(joinColumn = "link")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "link")
    private Article article;

    public List<String> getImages() {
        return images;
    }

    public void setImages(List<String> images) {
        this.images = images;
    }

    public LocalizedString getCommentaire() {
        return commentaire;
    }

    public void setCommentaire(LocalizedString commentaire) {
        this.commentaire = commentaire;
    }

    public UserInteraction() {
    }

    public UserInteraction(List<String> images, LocalizedString commentaire) {
        this.images = images;
        this.commentaire = commentaire;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getLink() {
        return link;
    }

    public void setLink(String link) {
        this.link = link;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public Article getArticle() {
        return article;
    }

    public void setArticle(Article article) {
        this.article = article;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("images", images)
                .with("commentaire", commentaire);
    }
}