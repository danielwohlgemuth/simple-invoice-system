
CREATE UNIQUE INDEX IF NOT EXISTS idx_user_email ON user(email);

DROP PROCEDURE IF EXISTS signup_user;

CREATE PROCEDURE signup_user(
    IN p_email VARCHAR(255),
    IN p_encrypted_password VARCHAR(255)
)
BEGIN
    DECLARE user_count INT DEFAULT 0;
    SELECT COUNT(*) INTO user_count FROM user WHERE email = p_email;
    IF user_count = 0 THEN
        INSERT INTO user (email, encrypted_password) VALUES (p_email, p_encrypted_password);
        SELECT 1 AS success;
    ELSE
        SELECT 0 AS success;
    END IF;
END;