-- Add missing booking columns if they don't exist
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `name` VARCHAR(255) NULL AFTER `user_id`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `phone` VARCHAR(20) NULL AFTER `name`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `email` VARCHAR(255) NULL AFTER `phone`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `booking_date` DATE NULL AFTER `email`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `booking_time` TIME NULL AFTER `booking_date`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `pickup_date` DATE NULL AFTER `booking_time`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `pickup_time` TIME NULL AFTER `pickup_date`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `notes` TEXT NULL AFTER `pickup_time`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `status` ENUM('Menunggu Konfirmasi','Dikonfirmasi','Dibatalkan') DEFAULT 'Menunggu Konfirmasi' AFTER `notes`;
ALTER TABLE `bookings` ADD COLUMN IF NOT EXISTS `expires_at` TIMESTAMP NULL AFTER `status`;
