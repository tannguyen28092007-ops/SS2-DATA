ALTER TABLE users 
MODIFY COLUMN phone VARCHAR(15);

UPDATE users 
SET phone = LPAD(phone, 10, '0') 
WHERE LENGTH(phone) < 10;