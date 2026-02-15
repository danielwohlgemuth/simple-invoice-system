DROP PROCEDURE IF EXISTS authenticate_user;

CREATE PROCEDURE authenticate_user(
    IN p_email VARCHAR(255),
    IN p_encrypted_password VARCHAR(255)
)
BEGIN
    SELECT user_id FROM user
    WHERE email = p_email AND encrypted_password = p_encrypted_password;
END;