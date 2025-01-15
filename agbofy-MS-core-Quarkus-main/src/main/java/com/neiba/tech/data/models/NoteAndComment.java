package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

import java.util.List;

/**
 * ### NoteAndComment: UserInteraction
 * *[i]**  Commentaire d'un utilisateur
 * <p>
 * note: Integer (Une note comprise entre [0-5])
 */

@RethinkTable(tableName = "notes_and_comments")
public class NoteAndComment extends UserInteraction {
    private Integer note;

    public NoteAndComment() {
    }

    public NoteAndComment(Integer note) {
        this.note = note;
    }

    public NoteAndComment(List<String> images, LocalizedString commentaire, Integer note) {
        super(images, commentaire);
        this.note = note;
    }

    public Integer getNote() {
        return note;
    }

    public void setNote(Integer note) {
        this.note = note;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof NoteAndComment)) return false;
        if (!super.equals(o)) return false;

        NoteAndComment that = (NoteAndComment) o;

        return getNote() != null ? getNote().equals(that.getNote()) : that.getNote() == null;
    }

    @Override
    public int hashCode() {
        int result = super.hashCode();
        result = 31 * result + (getNote() != null ? getNote().hashCode() : 0);
        return result;
    }

    @Override
    public String toString() {
        return "NoteAndComment{" +
                "note=" + note +
                '}';
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("note", note);
    }
}