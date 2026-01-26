DROP PROCEDURE IF EXISTS create_invoice;

CREATE PROCEDURE create_invoice(
    IN p_company_name VARCHAR(255),
    IN p_invoice_number VARCHAR(255),
    IN p_amount DECIMAL(10,2)
)
BEGIN
    INSERT INTO invoices (company_name, invoice_number, amount)
    VALUES (p_company_name, p_invoice_number, p_amount);
    SELECT LAST_INSERT_ID() as invoice_id;
END;
