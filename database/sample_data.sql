-- Sample Data for Chatbot Application

-- Insert sample users
INSERT INTO users (id, username, email, password_hash, role) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'admin', 'admin@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/VJBzwxEyy', 'admin'),
('550e8400-e29b-41d4-a716-446655440002', 'executive1', 'executive1@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/VJBzwxEyy', 'executive'),
('550e8400-e29b-41d4-a716-446655440003', 'executive2', 'executive2@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/VJBzwxEyy', 'executive'),
('550e8400-e29b-41d4-a716-446655440004', 'testuser', 'user@test.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/VJBzwxEyy', 'user');

-- Insert sample categories
INSERT INTO categories (id, name, description, parent_id) VALUES
('650e8400-e29b-41d4-a716-446655440001', 'Electronics', 'Electronic devices and gadgets', NULL),
('650e8400-e29b-41d4-a716-446655440002', 'Clothing', 'Apparel and fashion items', NULL),
('650e8400-e29b-41d4-a716-446655440003', 'Home & Garden', 'Home improvement and garden supplies', NULL),
('650e8400-e29b-41d4-a716-446655440004', 'Mobile Phones', 'Smartphones and accessories', '650e8400-e29b-41d4-a716-446655440001'),
('650e8400-e29b-41d4-a716-446655440005', 'Laptops', 'Laptop computers and accessories', '650e8400-e29b-41d4-a716-446655440001'),
('650e8400-e29b-41d4-a716-446655440006', 'Headphones', 'Audio devices and headphones', '650e8400-e29b-41d4-a716-446655440001'),
('650e8400-e29b-41d4-a716-446655440007', 'Men\'s Clothing', 'Clothing for men', '650e8400-e29b-41d4-a716-446655440002'),
('650e8400-e29b-41d4-a716-446655440008', 'Women\'s Clothing', 'Clothing for women', '650e8400-e29b-41d4-a716-446655440002');

-- Insert sample products
INSERT INTO products (id, name, description, price, category_id, stock_quantity) VALUES
('750e8400-e29b-41d4-a716-446655440001', 'iPhone 15 Pro', 'Latest iPhone with advanced features', 999.99, '650e8400-e29b-41d4-a716-446655440004', 50),
('750e8400-e29b-41d4-a716-446655440002', 'Samsung Galaxy S24', 'Premium Android smartphone', 899.99, '650e8400-e29b-41d4-a716-446655440004', 30),
('750e8400-e29b-41d4-a716-446655440003', 'Google Pixel 8', 'Google flagship phone with AI features', 699.99, '650e8400-e29b-41d4-a716-446655440004', 25),
('750e8400-e29b-41d4-a716-446655440004', 'MacBook Pro 16"', 'Professional laptop for creators', 2499.99, '650e8400-e29b-41d4-a716-446655440005', 15),
('750e8400-e29b-41d4-a716-446655440005', 'Dell XPS 13', 'Ultrabook for professionals', 1299.99, '650e8400-e29b-41d4-a716-446655440005', 20),
('750e8400-e29b-41d4-a716-446655440006', 'ThinkPad X1 Carbon', 'Business laptop with durability', 1599.99, '650e8400-e29b-41d4-a716-446655440005', 18),
('750e8400-e29b-41d4-a716-446655440007', 'Sony WH-1000XM5', 'Noise-canceling headphones', 399.99, '650e8400-e29b-41d4-a716-446655440006', 40),
('750e8400-e29b-41d4-a716-446655440008', 'AirPods Pro 2', 'Apple wireless earbuds', 249.99, '650e8400-e29b-41d4-a716-446655440006', 60),
('750e8400-e29b-41d4-a716-446655440009', 'Bose QuietComfort 45', 'Premium noise-canceling headphones', 329.99, '650e8400-e29b-41d4-a716-446655440006', 35),
('750e8400-e29b-41d4-a716-446655440010', 'Men\'s Cotton T-Shirt', 'Comfortable cotton t-shirt', 29.99, '650e8400-e29b-41d4-a716-446655440007', 100),
('750e8400-e29b-41d4-a716-446655440011', 'Women\'s Summer Dress', 'Elegant summer dress', 79.99, '650e8400-e29b-41d4-a716-446655440008', 45);

-- Insert rule groups
INSERT INTO rule_groups (id, name, description, priority) VALUES
('850e8400-e29b-41d4-a716-446655440001', 'Product Inquiry', 'Rules for product-related questions', 1),
('850e8400-e29b-41d4-a716-446655440002', 'General Support', 'General customer support rules', 2),
('850e8400-e29b-41d4-a716-446655440003', 'Price Inquiry', 'Price-related questions and filters', 3);

-- Insert sample rules for conversational flow
INSERT INTO rules (id, rule_group_id, parent_rule_id, trigger_pattern, trigger_type, response_type, response_content, next_rules, priority) VALUES
-- Root level rules
('950e8400-e29b-41d4-a716-446655440001', '850e8400-e29b-41d4-a716-446655440001', NULL, 'products?|show.*products?|what.*products?', 'regex', 'options', 
 '{"message": "I can help you find products! What are you looking for?", "options": [{"text": "Products under $1000", "value": "price_under_1000"}, {"text": "Browse by category", "value": "browse_categories"}, {"text": "Search specific product", "value": "search_product"}]}', 
 '["950e8400-e29b-41d4-a716-446655440002", "950e8400-e29b-41d4-a716-446655440003", "950e8400-e29b-41d4-a716-446655440004"]', 1),

('950e8400-e29b-41d4-a716-446655440002', '850e8400-e29b-41d4-a716-446655440003', '950e8400-e29b-41d4-a716-446655440001', 'price_under_1000|under.*1000|below.*1000', 'regex', 'options',
 '{"message": "Great! Here are our product categories under $1000:", "options": [{"text": "Electronics", "value": "electronics_under_1000"}, {"text": "Clothing", "value": "clothing_under_1000"}, {"text": "Home & Garden", "value": "home_under_1000"}]}',
 '["950e8400-e29b-41d4-a716-446655440005", "950e8400-e29b-41d4-a716-446655440006", "950e8400-e29b-41d4-a716-446655440007"]', 1),

('950e8400-e29b-41d4-a716-446655440003', '850e8400-e29b-41d4-a716-446655440001', '950e8400-e29b-41d4-a716-446655440001', 'browse_categories|categories|category', 'regex', 'query',
 '{"message": "Please select a category:", "query": "SELECT id, name, description FROM categories WHERE parent_id IS NULL AND is_active = true ORDER BY name", "display_field": "name", "value_field": "id"}',
 '["950e8400-e29b-41d4-a716-446655440008"]', 1),

('950e8400-e29b-41d4-a716-446655440004', '850e8400-e29b-41d4-a716-446655440001', '950e8400-e29b-41d4-a716-446655440001', 'search_product|search|find', 'regex', 'text',
 '{"message": "Please tell me what specific product you are looking for, and I will search our inventory for you."}',
 '[]', 1),

-- Second level rules
('950e8400-e29b-41d4-a716-446655440005', '850e8400-e29b-41d4-a716-446655440003', '950e8400-e29b-41d4-a716-446655440002', 'electronics_under_1000|electronics', 'regex', 'query',
 '{"message": "Here are electronics under $1000:", "query": "SELECT p.id, p.name, p.description, p.price FROM products p JOIN categories c ON p.category_id = c.id WHERE c.name = ''Electronics'' AND p.price < 1000 AND p.is_active = true ORDER BY p.price", "display_template": "{name} - ${price}"}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440006', '850e8400-e29b-41d4-a716-446655440003', '950e8400-e29b-41d4-a716-446655440002', 'clothing_under_1000|clothing', 'regex', 'query',
 '{"message": "Here are clothing items under $1000:", "query": "SELECT p.id, p.name, p.description, p.price FROM products p JOIN categories c ON p.category_id = c.id WHERE c.name = ''Clothing'' AND p.price < 1000 AND p.is_active = true ORDER BY p.price", "display_template": "{name} - ${price}"}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440007', '850e8400-e29b-41d4-a716-446655440003', '950e8400-e29b-41d4-a716-446655440002', 'home_under_1000|home|garden', 'regex', 'query',
 '{"message": "Here are home & garden items under $1000:", "query": "SELECT p.id, p.name, p.description, p.price FROM products p JOIN categories c ON p.category_id = c.id WHERE c.name = ''Home & Garden'' AND p.price < 1000 AND p.is_active = true ORDER BY p.price", "display_template": "{name} - ${price}"}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440008', '850e8400-e29b-41d4-a716-446655440001', '950e8400-e29b-41d4-a716-446655440003', '.*', 'regex', 'query',
 '{"message": "Please select a subcategory:", "query": "SELECT id, name, description FROM categories WHERE parent_id = ''{user_selection}'' AND is_active = true ORDER BY name", "display_field": "name", "value_field": "id"}',
 '["950e8400-e29b-41d4-a716-446655440009"]', 1),

('950e8400-e29b-41d4-a716-446655440009', '850e8400-e29b-41d4-a716-446655440001', '950e8400-e29b-41d4-a716-446655440008', '.*', 'regex', 'query',
 '{"message": "Here are the products in this category:", "query": "SELECT p.id, p.name, p.description, p.price, p.stock_quantity FROM products p WHERE p.category_id = ''{user_selection}'' AND p.is_active = true ORDER BY p.name", "display_template": "{name} - ${price} (Stock: {stock_quantity})"}',
 '[]', 1),

-- General support rules
('950e8400-e29b-41d4-a716-446655440010', '850e8400-e29b-41d4-a716-446655440002', NULL, 'help|support|assistance', 'regex', 'options',
 '{"message": "How can I help you today?", "options": [{"text": "Product Information", "value": "product_info"}, {"text": "Order Status", "value": "order_status"}, {"text": "Technical Support", "value": "tech_support"}, {"text": "Talk to Human", "value": "human_escalation"}]}',
 '["950e8400-e29b-41d4-a716-446655440011", "950e8400-e29b-41d4-a716-446655440012", "950e8400-e29b-41d4-a716-446655440013", "950e8400-e29b-41d4-a716-446655440014"]', 1),

('950e8400-e29b-41d4-a716-446655440011', '850e8400-e29b-41d4-a716-446655440002', '950e8400-e29b-41d4-a716-446655440010', 'product_info', 'exact', 'text',
 '{"message": "I can help you with product information. Please ask me about any specific product or browse our categories."}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440012', '850e8400-e29b-41d4-a716-446655440002', '950e8400-e29b-41d4-a716-446655440010', 'order_status', 'exact', 'text',
 '{"message": "To check your order status, please provide your order number or email address."}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440013', '850e8400-e29b-41d4-a716-446655440002', '950e8400-e29b-41d4-a716-446655440010', 'tech_support', 'exact', 'text',
 '{"message": "I can help with basic technical questions. For complex issues, I can connect you with our technical team."}',
 '[]', 1),

('950e8400-e29b-41d4-a716-446655440014', '850e8400-e29b-41d4-a716-446655440002', '950e8400-e29b-41d4-a716-446655440010', 'human_escalation|talk.*human|speak.*person', 'regex', 'escalate',
 '{"message": "I''ll connect you with one of our human representatives. Please wait a moment while I create a support ticket for you.", "escalation_reason": "User requested human assistance"}',
 '[]', 1);

-- Insert sample tickets
INSERT INTO tickets (id, ticket_number, session_id, subject, description, status, priority) VALUES
('a50e8400-e29b-41d4-a716-446655440001', 'TKT-2024-001', NULL, 'Product inquiry assistance', 'User needs help with product selection', 'open', 'medium'),
('a50e8400-e29b-41d4-a716-446655440002', 'TKT-2024-002', NULL, 'Technical support request', 'User experiencing technical difficulties', 'in_progress', 'high');

-- Insert sample conversations
INSERT INTO conversations (session_id, sender_type, content, metadata) VALUES
(NULL, 'user', 'Hello, I need help finding a laptop under $1500', '{"timestamp": "2024-01-15T10:30:00Z"}'),
(NULL, 'bot', 'I can help you find laptops under $1500. Let me show you our available options.', '{"timestamp": "2024-01-15T10:30:05Z", "rule_triggered": "product_search"}'),
(NULL, 'user', 'I need something for programming and design work', '{"timestamp": "2024-01-15T10:30:30Z"}'),
(NULL, 'bot', 'For programming and design work, I recommend checking out our professional laptops. Would you like to see our MacBook Pro or ThinkPad options?', '{"timestamp": "2024-01-15T10:30:35Z"}')

