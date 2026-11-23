package com.example.PaperTrail.DTO.Response;



import com.example.PaperTrail.Model.User;

public record UserSummary(String id, String username, String role) {
    public static UserSummary from(User u) {
        return new UserSummary(u.getId(), u.getUsername(), String.valueOf(u.getRole()));
    }
}
