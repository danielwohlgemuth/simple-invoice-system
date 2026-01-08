CREATE PROCEDURE get_invoice_list()
BEGIN
    SELECT invoice_id, company_name, invoice_number, amount FROM invoice;
END;

CREATE PROCEDURE get_invoice(
    IN p_invoice_id INT
)
BEGIN
    SELECT invoice_id, company_name, invoice_number, amount FROM invoice WHERE invoice_id = p_invoice_id;
END;
