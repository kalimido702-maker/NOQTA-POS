-- Migration: Fix id column size for ALL syncable tables
-- Problem: Frontend generates compound IDs that can exceed VARCHAR(36)
-- Solution: Expand ALL syncable entity tables to VARCHAR(100)
-- NOTE: Must disable FK checks because some columns are referenced by foreign keys

SET FOREIGN_KEY_CHECKS=0;

-- Core products & inventory
ALTER TABLE `products` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `product_categories` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `warehouses` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- People
ALTER TABLE `customers` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `suppliers` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `employees` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Sales
ALTER TABLE `invoices` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `invoice_items` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `sales_returns` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Purchases
ALTER TABLE `purchases` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `purchase_items` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `purchase_returns` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Finance
ALTER TABLE `expenses` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `expense_categories` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `payment_methods` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Operations  
ALTER TABLE `shifts` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Settings
ALTER TABLE `settings` MODIFY COLUMN `id` varchar(100) NOT NULL;

-- Sync queue
ALTER TABLE `sync_queue` MODIFY COLUMN `entity_id` varchar(100) NOT NULL;

-- Foreign key reference columns must also be expanded
ALTER TABLE `invoice_items` MODIFY COLUMN `invoice_id` varchar(100) DEFAULT NULL;
ALTER TABLE `purchase_items` MODIFY COLUMN `purchase_id` varchar(100) DEFAULT NULL;

SET FOREIGN_KEY_CHECKS=1;
