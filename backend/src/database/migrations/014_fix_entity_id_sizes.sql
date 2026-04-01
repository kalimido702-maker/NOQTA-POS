-- Migration: Fix id column size for additional entity tables

SET FOREIGN_KEY_CHECKS=0;

ALTER TABLE `sales_returns` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `purchase_returns` MODIFY COLUMN `id` varchar(100) NOT NULL;
ALTER TABLE `warehouses` MODIFY COLUMN `id` varchar(100) NOT NULL;

SET FOREIGN_KEY_CHECKS=1;
