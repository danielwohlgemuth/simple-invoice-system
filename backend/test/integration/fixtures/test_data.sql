-- Test users for authentication
INSERT INTO user (email, password) VALUES
('test@example.com', 'password123'),
('admin@example.com', 'password123'),
('inactive@example.com', 'password123');

-- Test invoices
INSERT INTO invoice (invoice_id, company_name, invoice_number, amount) VALUES
(1, 'Test Company A', '2024-001', 1500.50),
(2, 'Test Company B', '2024-002', 2500.75),
(3, 'Test Company C', '2024-003', 750.25),
(4, 'Test Company D', '2024-004', 3200.00),
(5, 'Test Company E', '2024-005', 999.99);
