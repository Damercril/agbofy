package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

@RethinkTable(tableName = "administrators")
public class UserAdmin extends User{
    private Boolean isRoot;
    private String profileId;

    public Boolean getIsRoot() {
        return isRoot;
    }

    public void setIsRoot(Boolean isRoot) {
        this.isRoot = isRoot;
    }

    public String getProfileId() {
        return profileId;
    }

    public void setProfileId(String profileId) {
        this.profileId = profileId;
    }

    @Override
    public String toString() {
        return "UserAdmin{" +
                "isRoot=" + isRoot +
                '}';
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof UserAdmin)) return false;
        if (!super.equals(o)) return false;

        UserAdmin userAdmin = (UserAdmin) o;

        return isRoot != null ? isRoot.equals(userAdmin.isRoot) : userAdmin.isRoot == null;
    }

    @Override
    public int hashCode() {
        int result = super.hashCode();
        result = 31 * result + (isRoot != null ? isRoot.hashCode() : 0);
        return result;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("isRoot", isRoot)
                .with("profileId", profileId);
    }
}
