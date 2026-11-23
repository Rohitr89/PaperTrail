package com.example.PaperTrail.DTO.Response;

import com.example.PaperTrail.Model.Document;
import java.time.LocalDateTime;

public record DocumentResponse(
        String id,
        UserSummary owner,
        String originalFileName,
        long fileSize,
        LocalDateTime createdAt) {

    public static DocumentResponse from(Document d) {
        return new DocumentResponse(
                d.getId(),
                UserSummary.from(d.getOwner()),
                d.getOriginalFileName(),
                d.getFileSize(),
                d.getCreatedAt());
    }
}
