package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.NoteAndComment;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class NoteAndCommentService extends BaseCrudService<NoteAndComment> {

    public NoteAndCommentService() {
        super(NoteAndComment.class);
    }
}