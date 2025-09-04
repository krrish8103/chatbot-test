-- Sample data for chatbot application (simplified)

-- Insert sample users
INSERT INTO users (username, email, password_hash, role) VALUES
('admin', 'admin@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.PmvlJO', 'admin'),
('agent1', 'agent1@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.PmvlJO', 'admin'),
('agent2', 'agent2@chatbot.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.PmvlJO', 'admin'),
('customer1', 'customer1@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.PmvlJO', 'user'),
('customer2', 'customer2@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.PmvlJO', 'user');

-- Insert sample categories
INSERT INTO categories (name, description) VALUES
('Electronics', 'Electronic devices and gadgets'),
('Clothing', 'Apparel and fashion items'),
('Books', 'Books and educational materials'),
('Home & Garden', 'Home improvement and gardening supplies'),
('Sports', 'Sports equipment and accessories');

-- Insert subcategories
INSERT INTO categories (name, description, parent_id) VALUES
('Mobile Phones', 'Smartphones and accessories', 1),
('Laptops', 'Laptop computers and accessories', 1),
('Mens Clothing', 'Clothing for men', 2),
('Womens Clothing', 'Clothing for women', 2),
('Fiction Books', 'Fiction and literature', 3),
('Technical Books', 'Programming and technical books', 3);

-- Insert sample products
INSERT INTO products (name, description, price, category_id, sku, stock_quantity) VALUES
('iPhone 15 Pro', 'Latest iPhone with advanced features', 999.99, 6, 'IPH15PRO001', 50),
('Samsung Galaxy S24', 'Premium Android smartphone', 899.99, 6, 'SGS24001', 30),
('MacBook Pro 16"', 'High-performance laptop for professionals', 2499.99, 7, 'MBP16001', 20),
('Dell XPS 13', 'Ultrabook with excellent display', 1299.99, 7, 'DXPS13001', 25),
('Nike Air Max', 'Comfortable running shoes', 129.99, 8, 'NAM001', 100),
('Adidas Ultraboost', 'Premium running shoes', 179.99, 8, 'AUB001', 75),
('Levi''s 501 Jeans', 'Classic denim jeans', 69.99, 8, 'L501001', 200),
('The Great Gatsby', 'Classic American novel', 12.99, 10, 'TGG001', 500),
('Clean Code', 'Programming best practices book', 39.99, 11, 'CC001', 150),
('JavaScript Guide', 'Complete JavaScript reference', 29.99, 11, 'JSG001', 120);

-- Insert sample conversation rules
INSERT INTO rules (name, trigger_pattern, conditions, priority) VALUES
('Greeting', 'hello|hi|hey|good morning|good afternoon', '{}', 10),
('Product Inquiry', 'product|item|buy|purchase|price', '{}', 8),
('Support Request', 'help|support|problem|issue|trouble', '{}', 9),
('Category Browse', 'category|categories|browse|show me', '{}', 7),
('Price Filter', 'under|below|less than|cheaper|budget', '{}', 6),
('Human Escalation', 'human|agent|person|speak to someone', '{}', 15);

-- Insert rule actions
INSERT INTO rule_actions (rule_id, action_type, action_data, order_index) VALUES
(1, 'response', '{"message": "Hello! Welcome to our store. How can I help you today?"}', 1),
(2, 'response', '{"message": "I''d be happy to help you find products. What are you looking for?"}', 1),
(2, 'query', '{"type": "product_search", "prompt": "What type of product are you interested in?"}', 2),
(3, 'response', '{"message": "I''m here to help! What kind of support do you need?"}', 1),
(4, 'query', '{"type": "category_list", "message": "Here are our available categories:"}', 1),
(5, 'response', '{"message": "What''s your budget? I can show you products within your price range."}', 1),
(5, 'query', '{"type": "price_filter", "prompt": "Please specify your maximum budget"}', 2),
(6, 'escalate', '{"reason": "customer_requested", "message": "I''ll connect you with a human agent right away."}', 1);

-- Insert sample sessions
INSERT INTO sessions (session_id, conversation_history, context) VALUES
('session_demo_001', '[{"sender": "user", "content": "Hello", "timestamp": "2024-01-01T10:00:00Z"}, {"sender": "bot", "content": "Hello! Welcome to our store. How can I help you today?", "timestamp": "2024-01-01T10:00:01Z"}]', '{"last_category": "electronics", "price_range": {"min": 0, "max": 1000}}'),
('session_demo_002', '[{"sender": "user", "content": "I need help", "timestamp": "2024-01-01T11:00:00Z"}, {"sender": "bot", "content": "I''m here to help! What kind of support do you need?", "timestamp": "2024-01-01T11:00:01Z"}]', '{"support_type": "general"}');

-- Insert sample tickets
INSERT INTO tickets (subject, description, status, priority, session_id, user_id) VALUES
('Product recommendation needed', 'Customer needs help choosing between iPhone and Samsung', 'open', 'medium', 1, 4),
('Payment issue', 'Customer unable to complete payment process', 'in_progress', 'high', 2, 5);

-- Insert sample conversations
INSERT INTO conversations (session_id, sender_type, content, metadata) VALUES
(1, 'user', 'Hello', '{}'),
(1, 'bot', 'Hello! Welcome to our store. How can I help you today?', '{"rule_matched": "greeting"}'),
(1, 'user', 'I''m looking for a phone under $500', '{}'),
(1, 'bot', 'I can help you find phones under $500. Let me search our inventory for you.', '{"rule_matched": "price_filter", "price_range": {"max": 500}}'),
(2, 'user', 'I need help with my order', '{}'),
(2, 'bot', 'I''m here to help! What kind of support do you need?', '{"rule_matched": "support_request"}'),
(2, 'user', 'I want to speak to a human', '{}'),
(2, 'bot', 'I''ll connect you with a human agent right away.', '{"rule_matched": "human_escalation", "escalated": true}');

-- Insert sample documents
INSERT INTO documents (filename, original_filename, file_type, file_size, content_text, is_processed, uploaded_by) VALUES
('product_catalog.txt', 'Product Catalog 2024.txt', 'text/plain', 15420, 'Our product catalog includes a wide range of electronics, clothing, books, and home goods. We offer competitive prices and excellent customer service.', true, 1),
('faq.txt', 'Frequently Asked Questions.txt', 'text/plain', 8950, 'Q: What is your return policy? A: We offer 30-day returns on most items. Q: Do you offer international shipping? A: Yes, we ship worldwide.', true, 1),
('support_guide.txt', 'Customer Support Guide.txt', 'text/plain', 12300, 'Our customer support team is available 24/7 to help with any questions or issues. Contact us via chat, email, or phone.', true, 1);

-- Insert document chunks
INSERT INTO document_chunks (document_id, chunk_text, chunk_index, metadata) VALUES
(1, 'Our product catalog includes a wide range of electronics, clothing, books, and home goods.', 1, '{"source": "product_catalog", "section": "overview"}'),
(1, 'We offer competitive prices and excellent customer service.', 2, '{"source": "product_catalog", "section": "overview"}'),
(2, 'Q: What is your return policy? A: We offer 30-day returns on most items.', 1, '{"source": "faq", "section": "returns"}'),
(2, 'Q: Do you offer international shipping? A: Yes, we ship worldwide.', 2, '{"source": "faq", "section": "shipping"}'),
(3, 'Our customer support team is available 24/7 to help with any questions or issues.', 1, '{"source": "support_guide", "section": "availability"}'),
(3, 'Contact us via chat, email, or phone.', 2, '{"source": "support_guide", "section": "contact_methods"}');

-- Update sequences to avoid conflicts
SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));
SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));
SELECT setval('products_id_seq', (SELECT MAX(id) FROM products));
SELECT setval('rules_id_seq', (SELECT MAX(id) FROM rules));
SELECT setval('rule_actions_id_seq', (SELECT MAX(id) FROM rule_actions));
SELECT setval('sessions_id_seq', (SELECT MAX(id) FROM sessions));
SELECT setval('tickets_id_seq', (SELECT MAX(id) FROM tickets));
SELECT setval('conversations_id_seq', (SELECT MAX(id) FROM conversations));
SELECT setval('documents_id_seq', (SELECT MAX(id) FROM documents));
SELECT setval('document_chunks_id_seq', (SELECT MAX(id) FROM document_chunks));

