ALTER TABLE user ADD COLUMN encrypted_password VARCHAR(255);

DROP PROCEDURE IF EXISTS authenticate_user;

CREATE PROCEDURE authenticate_user(
    IN p_email VARCHAR(255),
    IN p_password VARCHAR(255),
    IN p_encrypted_password VARCHAR(255)
)
BEGIN
    SELECT user_id FROM user
    WHERE email = p_email AND (password = p_password OR encrypted_password = p_encrypted_password);
END;