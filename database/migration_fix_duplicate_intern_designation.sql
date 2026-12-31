-- Migration: Fix duplicate "Intern Intern" in employees.designation
-- Safe and idempotent for Hostinger Production & Local XAMPP

UPDATE `employees`
SET `designation` = REPLACE(`designation`, 'Intern Intern', 'Intern')
WHERE `designation` LIKE '%Intern Intern%';
