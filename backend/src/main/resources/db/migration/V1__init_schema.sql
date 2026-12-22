CREATE TABLE users (
    id VARCHAR(36) NOT NULL,
    username VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    created_at DATETIME(6) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_users_username UNIQUE (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE document (
    id VARCHAR(36) NOT NULL,
    owner_id VARCHAR(36) NOT NULL,
    original_file_name VARCHAR(255) NOT NULL,
    storage_alias VARCHAR(255) NOT NULL,
    encryption_iv VARCHAR(255) NOT NULL,
    file_size BIGINT NOT NULL,
    created_at DATETIME(6) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_document_storage_alias UNIQUE (storage_alias),
    CONSTRAINT fk_document_owner FOREIGN KEY (owner_id) REFERENCES users (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE document_share (
    id BIGINT NOT NULL AUTO_INCREMENT,
    document_id VARCHAR(36) NOT NULL,
    shared_with_user_id VARCHAR(36) NOT NULL,
    permission_level VARCHAR(10) NOT NULL,
    shared_at DATETIME(6) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_doc_share_document FOREIGN KEY (document_id) REFERENCES document (id),
    CONSTRAINT fk_doc_share_user FOREIGN KEY (shared_with_user_id) REFERENCES users (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE user_preferences (
    user_id VARCHAR(36) NOT NULL,
    push_notifications_enabled BIT(1) NOT NULL,
    is_public_profile BIT(1) NOT NULL,
    auto_renew_vault BIT(1) NOT NULL,
    PRIMARY KEY (user_id),
    CONSTRAINT fk_user_preferences_user FOREIGN KEY (user_id) REFERENCES users (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE audit_log (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id VARCHAR(255) NOT NULL,
    action VARCHAR(50) NOT NULL,
    document_id VARCHAR(255) NULL,
    details VARCHAR(500) NULL,
    timestamp DATETIME(6) NULL,
    PRIMARY KEY (id),
    KEY idx_audit_log_user_id (user_id),
    KEY idx_audit_log_document_id (document_id),
    KEY idx_audit_log_timestamp (timestamp)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;