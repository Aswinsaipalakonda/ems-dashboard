-- Migration: Add dynamic stipend column to offer_letters
-- Safe for Hostinger Production & Local XAMPP

ALTER TABLE `offer_letters`
ADD COLUMN IF NOT EXISTS `stipend` VARCHAR(100) DEFAULT 'Not disclosed' AFTER `location`;
