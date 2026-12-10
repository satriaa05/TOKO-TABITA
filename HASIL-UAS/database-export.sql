-- Tabita Modiste database export (CSA/UAS)
-- Generated 2026-12-11T00:30:16+07:00
-- Data sensitif di-redact. Tidak untuk restore produksi.
SET FOREIGN_KEY_CHECKS=0;

-- TABLE: audit_logs
CREATE TABLE `audit_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_id` bigint unsigned DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `audit_logs_user_id_foreign` (`user_id`),
  KEY `audit_logs_model_type_model_id_index` (`model_type`,`model_id`),
  KEY `audit_logs_action_index` (`action`),
  CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('1', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36', '2026-11-12 22:12:29', '2026-11-12 22:12:29');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('2', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-16 09:34:08', '2026-11-16 09:34:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('3', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-16 09:53:14', '2026-11-16 09:53:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('4', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-16 10:00:16', '2026-11-16 10:00:16');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('5', '2', 'sale.complete', 'App\\Models\\Sale', '1', 'Pesanan INV-20261116-0001 dikonfirmasi selesai.', 'null', 'null', 'null', 'null', '2026-11-16 10:10:23', '2026-11-16 10:10:23');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('6', '2', 'product.create', 'App\\Models\\Product', '7', 'Produk "Baju anak" ditambahkan.', 'null', '{"name": "Baju anak", "unit": "pcs", "stock": "0", "barcode": "TB-000001", "is_active": true, "min_stock": "10", "cost_price": "50000", "sale_price": "75000", "category_id": "2"}', 'null', 'null', '2026-11-16 10:12:57', '2026-11-16 10:12:57');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('7', '2', 'media.upload', 'App\\Models\\Product', '7', '1 foto produk "Baju anak" diunggah.', 'null', 'null', 'null', 'null', '2026-11-16 10:16:55', '2026-11-16 10:16:55');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('8', '2', 'product.variant.create', 'App\\Models\\Product', '7', 'Varian (Hitam, Biru, Pink / S, M, L, XL) ditambahkan untuk produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:19:10', '2026-11-16 10:19:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('9', '2', 'product.variant.delete', 'App\\Models\\Product', '7', 'Varian (Hitam, Biru, Pink / S, M, L, XL) dihapus dari produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:22:15', '2026-11-16 10:22:15');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('10', '2', 'product.variant.create', 'App\\Models\\Product', '7', 'Varian (Hitam, Biru, Pink / S) ditambahkan untuk produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:22:34', '2026-11-16 10:22:34');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('11', '2', 'product.variant.create', 'App\\Models\\Product', '7', 'Varian (Biru / M) ditambahkan untuk produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:23:14', '2026-11-16 10:23:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('12', '2', 'product.variant.create', 'App\\Models\\Product', '7', 'Varian (Pink / M) ditambahkan untuk produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:23:35', '2026-11-16 10:23:35');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('13', '2', 'product.variant.create', 'App\\Models\\Product', '7', 'Varian (Hitam / S) ditambahkan untuk produk "Baju anak".', 'null', 'null', 'null', 'null', '2026-11-16 10:23:52', '2026-11-16 10:23:52');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('14', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-17 08:20:04', '2026-11-17 08:20:04');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('15', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-17 08:20:24', '2026-11-17 08:20:24');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('16', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 10:51:08', '2026-11-17 10:51:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('17', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 10:53:18', '2026-11-17 10:53:18');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('18', '3', 'auth.login', 'App\\Models\\User', '3', 'Owner Toko Tabita berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 10:55:03', '2026-11-17 10:55:03');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('19', '3', 'setting.business_update', 'App\\Models\\Setting', 'null', 'Pengaturan bisnis (identitas toko, WhatsApp, Instagram, pembayaran) diperbarui Owner.', '[]', '{"store_name": "Tabita Modiste", "store_address": null, "store_tagline": "Fashion for Every You", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "+62 831-2881-4776", "payment_methods": ["transfer", "qris", "visa", "mastercard"], "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('20', '3', 'setting.business_update', 'App\\Models\\Setting', 'null', 'Pengaturan bisnis (identitas toko, WhatsApp, Instagram, pembayaran) diperbarui Owner.', '{"store_name": "Tabita Modiste", "store_address": null, "store_tagline": "Fashion for Every You", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "+62 831-2881-4776", "payment_methods": "[\\"transfer\\",\\"qris\\",\\"visa\\",\\"mastercard\\"]", "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '{"store_name": "Tabita Modiste", "store_address": null, "store_tagline": "Fashion for Every You", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": ["transfer", "qris", "visa", "mastercard"], "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 11:01:34', '2026-11-17 11:01:34');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('21', '3', 'auth.logout', 'App\\Models\\User', '3', 'Owner Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 11:07:19', '2026-11-17 11:07:19');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('22', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 11:22:05', '2026-11-17 11:22:05');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('23', '2', 'sale.complete', 'App\\Models\\Sale', '3', 'Pesanan INV-20261117-0002 dikonfirmasi selesai.', 'null', 'null', 'null', 'null', '2026-11-17 11:25:17', '2026-11-17 11:25:17');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('24', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 11:48:07', '2026-11-17 11:48:07');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('25', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 11:51:30', '2026-11-17 11:51:30');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('26', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 12:01:51', '2026-11-17 12:01:51');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('27', '3', 'auth.login', 'App\\Models\\User', '3', 'Owner Toko Tabita berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 12:02:14', '2026-11-17 12:02:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('28', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 13:39:45', '2026-11-17 13:39:45');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('29', '2', 'payment.mark_paid', 'App\\Models\\PaymentTransaction', '1', 'Pembayaran INV-20261117-0004 ditandai LUNAS via admin_manual.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-17 14:10:28', '2026-11-17 14:10:28');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('30', '2', 'sale.complete', 'App\\Models\\Sale', '4', 'Pesanan INV-20261117-0003 dikonfirmasi selesai.', 'null', 'null', 'null', 'null', '2026-11-17 14:11:04', '2026-11-17 14:11:04');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('31', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 20:22:10', '2026-11-18 20:22:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('32', '2', 'sale.complete', 'App\\Models\\Sale', '6', 'Pesanan INV-20261118-0001 dikonfirmasi selesai.', 'null', 'null', 'null', 'null', '2026-11-18 20:32:20', '2026-11-18 20:32:20');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('33', '2', 'payment.mark_paid', 'App\\Models\\PaymentTransaction', '2', 'Pembayaran INV-20261118-0001 ditandai LUNAS via admin_manual.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 20:34:00', '2026-11-18 20:34:00');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('34', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 20:46:08', '2026-11-18 20:46:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('35', '3', 'auth.login', 'App\\Models\\User', '3', 'Owner Toko Tabita berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 21:36:25', '2026-11-18 21:36:25');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('36', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-18 21:53:25', '2026-11-18 21:53:25');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('37', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-18 21:55:15', '2026-11-18 21:55:15');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('38', 'null', 'auth.login', 'App\\Models\\User', '5', 'Owner Audit berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-18 21:58:41', '2026-11-18 21:58:41');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('39', '3', 'auth.logout', 'App\\Models\\User', '3', 'Retno Adwianti logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 21:59:14', '2026-11-18 21:59:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('40', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-18 22:00:04', '2026-11-18 22:00:04');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('41', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-11-19 14:43:29', '2026-11-19 14:43:29');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('42', '2', 'payment.mark_paid', 'App\\Models\\PaymentTransaction', '3', 'Pembayaran INV-20261119-0001 ditandai LUNAS via admin_manual.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-11-19 14:45:01', '2026-11-19 14:45:01');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('43', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 15:29:41', '2026-11-19 15:29:41');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('44', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 16:31:05', '2026-11-19 16:31:05');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('45', 'null', 'auth.login', 'App\\Models\\User', '6', 'Pembeli Peta berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 16:31:09', '2026-11-19 16:31:09');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('46', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-11-19 17:11:54', '2026-11-19 17:11:54');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('47', '7', 'auth.login', 'App\\Models\\User', '7', 'Pembeli Simulasi berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 17:29:46', '2026-11-19 17:29:46');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('48', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-19 17:59:54', '2026-11-19 17:59:54');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('49', '7', 'auth.logout', 'App\\Models\\User', '7', 'Pembeli Simulasi logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:00:08', '2026-11-19 18:00:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('50', 'null', 'auth.login', 'App\\Models\\User', '8', 'Owner Visual berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:00:12', '2026-11-19 18:00:12');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('51', '2', 'product.variant.create', 'App\\Models\\Product', '5', 'Varian (Biru / M) ditambahkan untuk produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 18:00:58', '2026-11-19 18:00:58');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('52', '2', 'product.variant.create', 'App\\Models\\Product', '5', 'Varian (Navy / L) ditambahkan untuk produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 18:01:22', '2026-11-19 18:01:22');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('53', '2', 'product.variant.create', 'App\\Models\\Product', '5', 'Varian (Pink / XL) ditambahkan untuk produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 18:01:39', '2026-11-19 18:01:39');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('54', 'null', 'auth.logout', 'App\\Models\\User', '8', 'Owner Visual logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:04:07', '2026-11-19 18:04:07');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('55', '7', 'auth.login', 'App\\Models\\User', '7', 'Pembeli Simulasi berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:04:12', '2026-11-19 18:04:12');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('56', '2', 'media.upload', 'App\\Models\\Product', '5', '1 foto produk "Celana Formal Slim Fit" diunggah.', 'null', 'null', 'null', 'null', '2026-11-19 18:15:41', '2026-11-19 18:15:41');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('57', '2', 'media.upload', 'App\\Models\\Product', '5', '1 foto produk "Celana Formal Slim Fit" diunggah.', 'null', 'null', 'null', 'null', '2026-11-19 18:16:34', '2026-11-19 18:16:34');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('58', '7', 'auth.logout', 'App\\Models\\User', '7', 'Pembeli Simulasi logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:58:10', '2026-11-19 18:58:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('59', 'null', 'auth.login', 'App\\Models\\User', '9', 'Admin Visual berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:58:14', '2026-11-19 18:58:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('60', 'null', 'auth.logout', 'App\\Models\\User', '9', 'Admin Visual logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:58:18', '2026-11-19 18:58:18');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('61', 'null', 'auth.login', 'App\\Models\\User', '10', 'Owner Visual berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', '2026-11-19 18:58:22', '2026-11-19 18:58:22');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('62', '2', 'media.delete', 'null', 'null', 'Gambar dihapus (media/product/5/gallery/38052bbd-81e6-4214-bd70-66a506b81364.jpg).', 'null', 'null', 'null', 'null', '2026-11-19 18:58:31', '2026-11-19 18:58:31');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('63', '2', 'media.delete', 'null', 'null', 'Gambar dihapus (media/product/5/gallery/4ac28bcb-b852-4b4d-a965-26f2ac29b94f.jpg).', 'null', 'null', 'null', 'null', '2026-11-19 18:58:41', '2026-11-19 18:58:41');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('64', '2', 'media.upload', 'App\\Models\\Product', '5', '1 foto produk "Celana Formal Slim Fit" diunggah.', 'null', 'null', 'null', 'null', '2026-11-19 19:07:44', '2026-11-19 19:07:44');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('65', '2', 'media.color', 'null', 'null', 'Label warna gambar diubah dari "-" menjadi "merah".', '{"color": null}', '{"color": "merah"}', 'null', 'null', '2026-11-19 19:07:57', '2026-11-19 19:07:57');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('66', '2', 'media.upload', 'App\\Models\\Product', '5', '1 foto produk "Celana Formal Slim Fit" diunggah.', 'null', 'null', 'null', 'null', '2026-11-19 19:08:13', '2026-11-19 19:08:13');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('67', '2', 'product.variant.toggle', 'App\\Models\\Product', '5', 'Status varian Warna Biru · Ukuran M diubah. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:11:51', '2026-11-19 19:11:51');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('68', '2', 'product.variant.toggle', 'App\\Models\\Product', '5', 'Status varian Warna Pink · Ukuran XL diubah. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:11:57', '2026-11-19 19:11:57');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('69', '2', 'product.variant.toggle', 'App\\Models\\Product', '5', 'Status varian Warna Navy · Ukuran L diubah. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:12:03', '2026-11-19 19:12:03');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('70', '2', 'product.variant.create', 'App\\Models\\Product', '5', 'Varian (Navy / M) ditambahkan untuk produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:13:04', '2026-11-19 19:13:04');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('71', '2', 'product.variant.update', 'App\\Models\\Product', '5', 'Varian Warna Navy · Ukuran L diperbarui. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:13:31', '2026-11-19 19:13:31');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('72', '2', 'product.variant.update', 'App\\Models\\Product', '5', 'Varian Warna Biru · Ukuran M diperbarui. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:13:51', '2026-11-19 19:13:51');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('73', '2', 'product.variant.toggle', 'App\\Models\\Product', '5', 'Status varian Warna Navy · Ukuran L diubah. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:13:55', '2026-11-19 19:13:55');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('74', '2', 'product.variant.toggle', 'App\\Models\\Product', '5', 'Status varian Warna Biru · Ukuran M diubah. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:13:58', '2026-11-19 19:13:58');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('75', '2', 'product.variant.update', 'App\\Models\\Product', '5', 'Varian Warna Navy · Ukuran M diperbarui. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:14:06', '2026-11-19 19:14:06');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('76', '2', 'product.variant.update', 'App\\Models\\Product', '5', 'Varian Warna Pink · Ukuran XL diperbarui. Produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:14:14', '2026-11-19 19:14:14');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('77', '2', 'product.variant.create', 'App\\Models\\Product', '5', 'Varian (Biru / L) ditambahkan untuk produk "Celana Formal Slim Fit".', 'null', 'null', 'null', 'null', '2026-11-19 19:15:20', '2026-11-19 19:15:20');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('78', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-19 19:23:41', '2026-11-19 19:23:41');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('79', '11', 'auth.login', 'App\\Models\\User', '11', 'Cart Verify berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-19 19:30:13', '2026-11-19 19:30:13');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('80', 'null', 'auth.login', 'App\\Models\\User', '13', 'Pembeli Conc 1 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:39:00', '2026-11-19 19:39:00');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('81', 'null', 'auth.login', 'App\\Models\\User', '14', 'Pembeli Conc 2 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:39:01', '2026-11-19 19:39:01');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('82', 'null', 'auth.login', 'App\\Models\\User', '15', 'Pembeli Conc 3 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:39:02', '2026-11-19 19:39:02');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('83', 'null', 'auth.login', 'App\\Models\\User', '16', 'Pembeli Conc 4 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:39:03', '2026-11-19 19:39:03');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('84', 'null', 'auth.login', 'App\\Models\\User', '17', 'Pembeli Conc 5 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:39:04', '2026-11-19 19:39:04');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('85', 'null', 'auth.login', 'App\\Models\\User', '18', 'Pembeli Conc 1 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:40:07', '2026-11-19 19:40:07');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('86', 'null', 'auth.login', 'App\\Models\\User', '19', 'Pembeli Conc 2 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:40:08', '2026-11-19 19:40:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('87', 'null', 'auth.login', 'App\\Models\\User', '20', 'Pembeli Conc 3 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:40:08', '2026-11-19 19:40:08');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('88', 'null', 'auth.login', 'App\\Models\\User', '21', 'Pembeli Conc 4 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:40:10', '2026-11-19 19:40:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('89', 'null', 'auth.login', 'App\\Models\\User', '22', 'Pembeli Conc 5 berhasil login sebagai Pelanggan', 'null', 'null', '127.0.0.1', '', '2026-11-19 19:40:11', '2026-11-19 19:40:11');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('90', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-11-19 21:37:22', '2026-11-19 21:37:22');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('91', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-11-19 21:50:46', '2026-11-19 21:50:46');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('92', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-19 22:30:21', '2026-11-19 22:30:21');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('93', '3', 'user.deleted', 'null', 'null', 'Akun ardiawanbima@gmail.com dihapus Owner.', 'null', 'null', 'null', 'null', '2026-11-19 22:32:01', '2026-11-19 22:32:01');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('94', '3', 'media.delete', 'null', 'null', 'Gambar dihapus (media/product/5/gallery/9b2c7ed4-ff8b-41be-8279-15b0bfadf204.jpg).', 'null', 'null', 'null', 'null', '2026-11-19 22:34:09', '2026-11-19 22:34:09');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('95', '3', 'setting.business_update', 'App\\Models\\Setting', 'null', 'Pengaturan bisnis (identitas toko, WhatsApp, Instagram, pembayaran) diperbarui Owner.', '{"store_name": "Tabita Modiste", "store_address": null, "store_tagline": "Fashion for Every You", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": "[\\"transfer\\",\\"qris\\",\\"visa\\",\\"mastercard\\"]", "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '{"store_name": "Tabita Modiste", "about_intro": null, "about_story": null, "about_title": "Tentang Tabita Modiste", "about_closure": null, "about_eyebrow": "Sejak 1999", "store_address": null, "store_tagline": "Fashion for Every You", "about_features": null, "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": ["transfer", "qris", "visa", "mastercard"], "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "about_features_title": "Mengapa Tabita Modiste?", "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('96', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', '2026-11-20 09:08:27', '2026-11-20 09:08:27');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('97', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-11-20 10:03:00', '2026-11-20 10:03:00');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('98', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:04:34', '2026-11-20 10:04:34');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('99', '3', 'promotion.create', 'App\\Models\\Promotion', '2', 'Promo "11SALE2026" dibuat.', 'null', '{"name": "11SALE2026", "type": "percent", "value": "10.0", "end_date": "2026-11-30", "products": ["7", "5", "3", "4", "1", "2", "6"], "is_active": true, "start_date": "2026-11-20", "description": null, "min_purchase": "82"}', 'null', 'null', '2026-11-20 10:06:30', '2026-11-20 10:06:30');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('100', '3', 'promotion.update', 'App\\Models\\Promotion', '2', 'Promo "11SALE2026" diperbarui.', '{"name": "11SALE2026", "type": "percent", "value": "10.00", "end_date": "2026-11-29T17:00:00.000000Z", "is_active": true, "start_date": "2026-11-19T17:00:00.000000Z", "min_purchase": "82.00"}', '{"name": "11SALE2026", "type": "percent", "value": "10.00", "end_date": "2026-11-30", "products": ["7", "5", "3", "4", "1", "2", "6"], "is_active": true, "start_date": "2026-11-20", "description": null, "min_purchase": "1000"}', 'null', 'null', '2026-11-20 10:06:53', '2026-11-20 10:06:53');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('101', '3', 'promotion.update', 'App\\Models\\Promotion', '2', 'Promo "11SALE2026" diperbarui.', '{"name": "11SALE2026", "type": "percent", "value": "10.00", "end_date": "2026-11-29T17:00:00.000000Z", "is_active": true, "start_date": "2026-11-19T17:00:00.000000Z", "min_purchase": "1000.00"}', '{"name": "11SALE2026", "type": "percent", "value": "10.00", "end_date": "2026-11-30", "products": ["7", "5", "3", "4", "1", "2", "6"], "is_active": true, "start_date": "2026-11-20", "description": null, "min_purchase": "100000"}', 'null', 'null', '2026-11-20 10:07:10', '2026-11-20 10:07:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('102', '3', 'setting.business_update', 'App\\Models\\Setting', 'null', 'Pengaturan bisnis (identitas toko, WhatsApp, Instagram, pembayaran) diperbarui Owner.', '{"store_name": "Tabita Modiste", "about_intro": null, "about_story": null, "about_title": "Tentang Tabita Modiste", "about_closure": null, "about_eyebrow": "Sejak 1999", "store_address": null, "store_tagline": "Fashion for Every You", "about_features": null, "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": "[\\"transfer\\",\\"qris\\",\\"visa\\",\\"mastercard\\"]", "store_description": "Garment premium, harga terjangkau sejak 1999.", "store_instagram_url": null, "about_features_title": "Mengapa Tabita Modiste?", "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB"}', '{"store_name": "Tabita Modiste", "about_intro": null, "about_story": null, "about_title": "Tentang Tabita Modiste", "about_closure": null, "about_eyebrow": "Sejak 1999", "store_address": null, "store_tagline": "Fashion for Every You", "about_features": null, "shipping_zones": "{\\"jakarta\\":15000,\\"jawa_barat\\":20000,\\"jawa_tengah\\":25000,\\"jawa_timur\\":25000,\\"luar_jawa\\":35000}", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": ["transfer", "qris", "visa", "mastercard"], "shipping_max_cost": "20000", "store_description": "Garment premium, harga terjangkau sejak 1999.", "shipping_eta_zones": "{\\"jakarta\\":\\"1-2 hari\\",\\"jawa_barat\\":\\"2-3 hari\\",\\"jawa_tengah\\":\\"3-5 hari\\",\\"jawa_timur\\":\\"4-6 hari\\",\\"luar_jawa\\":\\"5-7 hari\\",\\"default\\":\\"5-7 hari\\"}", "store_instagram_url": null, "about_features_title": "Mengapa Tabita Modiste?", "shipping_eta_instant": "1-3 jam", "shipping_default_cost": "17000", "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB", "shipping_free_threshold": "300000"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('103', '3', 'auth.logout', 'App\\Models\\User', '3', 'Retno Adwianti logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:11:30', '2026-11-20 10:11:30');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('104', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:11:47', '2026-11-20 10:11:47');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('105', '2', 'auth.logout', 'App\\Models\\User', '2', 'Admin Toko Tabita logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:12:10', '2026-11-20 10:12:10');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('106', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:12:30', '2026-11-20 10:12:30');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('107', '3', 'user.updated', 'App\\Models\\User', '2', 'Akun admin@tokotabita.test diperbarui Owner.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:13:24', '2026-11-20 10:13:24');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('108', '3', 'auth.logout', 'App\\Models\\User', '3', 'Retno Adwianti logout', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:13:35', '2026-11-20 10:13:35');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('109', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:13:58', '2026-11-20 10:13:58');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('110', '2', 'payment.mark_paid', 'App\\Models\\PaymentTransaction', '6', 'Pembayaran INV-20261120-0001 ditandai LUNAS via admin_manual.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 10:21:50', '2026-11-20 10:21:50');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('111', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 11:56:13', '2026-12-01 11:56:13');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('112', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) OpenCode/2.0.30 Chrome/152.0.7977.130 Electron/44.4.5 Safari/537.36', '2026-12-01 12:00:42', '2026-12-01 12:00:42');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('113', '3', 'security.target.create', 'App\\Models\\SecurityScan', 'null', 'Target unika.ac.id didaftarkan.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 12:05:16', '2026-12-01 12:05:16');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('114', '3', 'security.target.create', 'App\\Models\\SecurityScan', 'null', 'Target drinks-ages-utils-enable.trycloudflare.com didaftarkan.', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-01 12:07:29', '2026-12-01 12:07:29');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('115', '3', 'security.target.verify', 'App\\Models\\SecurityScan', 'null', 'Target drinks-ages-utils-enable.trycloudflare.com terverifikasi.', 'null', 'null', '127.0.0.1', 'Symfony', '2026-12-01 12:20:26', '2026-12-01 12:20:26');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('116', '2', 'auth.login', 'App\\Models\\User', '2', 'Admin Toko Tabita berhasil login sebagai Administrator', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-12-08 00:48:12', '2026-12-08 00:48:12');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('117', '2', 'promotion.update', 'App\\Models\\Promotion', '2', 'Promo "12.12" diperbarui.', '{"name": "11SALE2026", "type": "percent", "value": "10.00", "end_date": "2026-11-29T17:00:00.000000Z", "is_active": true, "start_date": "2026-11-19T17:00:00.000000Z", "min_purchase": "100000.00"}', '{"name": "12.12", "type": "percent", "value": "30.00", "end_date": "2026-12-31", "products": ["7", "5", "3", "4", "1", "2", "6"], "is_active": true, "start_date": "2026-12-01", "description": null, "min_purchase": "100000.00"}', 'null', 'null', '2026-12-08 01:18:16', '2026-12-08 01:18:16');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('118', '3', 'auth.login', 'App\\Models\\User', '3', 'Retno Adwianti berhasil login sebagai Owner', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-12-10 22:24:25', '2026-12-10 22:24:25');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('119', '3', 'setting.business_update', 'App\\Models\\Setting', 'null', 'Pengaturan bisnis (identitas toko, WhatsApp, Instagram, pembayaran) diperbarui Owner.', '{"store_name": "Tabita Modiste", "about_intro": null, "about_story": null, "about_title": "Tentang Tabita Modiste", "about_closure": null, "about_eyebrow": "Sejak 1999", "store_address": null, "store_tagline": "Fashion for Every You", "about_features": null, "shipping_zones": "{\\"jakarta\\":15000,\\"jawa_barat\\":20000,\\"jawa_tengah\\":25000,\\"jawa_timur\\":25000,\\"luar_jawa\\":35000}", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "payment_methods": "[\\"transfer\\",\\"qris\\",\\"visa\\",\\"mastercard\\"]", "shipping_max_cost": "20000", "store_description": "Garment premium, harga terjangkau sejak 1999.", "shipping_eta_zones": "{\\"jakarta\\":\\"1-2 hari\\",\\"jawa_barat\\":\\"2-3 hari\\",\\"jawa_tengah\\":\\"3-5 hari\\",\\"jawa_timur\\":\\"4-6 hari\\",\\"luar_jawa\\":\\"5-7 hari\\",\\"default\\":\\"5-7 hari\\"}", "store_instagram_url": null, "about_features_title": "Mengapa Tabita Modiste?", "shipping_eta_instant": "1-3 jam", "shipping_default_cost": "17000", "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB", "shipping_free_threshold": "300000"}', '{"store_name": "Tabita Modiste", "about_intro": null, "about_story": null, "about_title": "Tentang Tabita Modiste", "about_closure": null, "about_eyebrow": "Sejak 1999", "store_address": null, "store_tagline": "Fashion for Every You", "about_features": null, "shipping_zones": "{\\"jakarta\\":15000,\\"jawa_barat\\":20000,\\"jawa_tengah\\":25000,\\"jawa_timur\\":25000,\\"luar_jawa\\":35000}", "store_latitude": "-6.9656495", "store_location": "Semarang, Jawa Tengah, Indonesia", "store_whatsapp": "628122518436", "csa_course_name": "Code Semantics and Algoritma", "csa_student_nim": "25.K1.0046", "payment_methods": ["transfer", "qris", "visa", "mastercard"], "store_longitude": "110.4271369", "csa_student_name": "Satria Purnama Aji", "shipping_max_cost": "20000", "store_description": "Garment premium, harga terjangkau sejak 1999.", "shipping_eta_zones": "{\\"jakarta\\":\\"1-2 hari\\",\\"jawa_barat\\":\\"2-3 hari\\",\\"jawa_tengah\\":\\"3-5 hari\\",\\"jawa_timur\\":\\"4-6 hari\\",\\"luar_jawa\\":\\"5-7 hari\\",\\"default\\":\\"5-7 hari\\"}", "store_instagram_url": null, "about_features_title": "Mengapa Tabita Modiste?", "shipping_eta_instant": "1-3 jam", "shipping_default_cost": "17000", "store_operating_hours": "Senin - Sabtu, 09.00 - 18.00 WIB", "shipping_free_threshold": "300000"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', '2026-12-10 22:38:26', '2026-12-10 22:38:26');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('120', '3', 'security.target.create', 'App\\Models\\SecurityScan', 'null', 'Target deferred-needs-identifying-guy.trycloudflare.com didaftarkan.', 'null', 'null', '127.0.0.1', 'Symfony', '2026-12-11 00:29:19', '2026-12-11 00:29:19');
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES ('121', '3', 'security.scan.complete', 'App\\Models\\SecurityScan', 'null', 'Scan #1 selesai dengan score 89.', 'null', 'null', '127.0.0.1', 'Symfony', '2026-12-11 00:29:47', '2026-12-11 00:29:47');

-- TABLE: cache
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: cache_locks
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: categories
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`),
  KEY `categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `categories` (`id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'Kemeja', 'Kemeja Pria dan Wanita', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47');
INSERT INTO `categories` (`id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'Gamis', 'Gamis dan Kebaya', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47');
INSERT INTO `categories` (`id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'Celana', 'Celana formalized', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47');
INSERT INTO `categories` (`id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'Aksesoris', 'Aksesoris dan pelengkap', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47');

-- TABLE: customer_addresses
CREATE TABLE `customer_addresses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `label` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Rumah',
  `recipient_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_line` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `customer_addresses_user_id_is_default_index` (`user_id`,`is_default`),
  CONSTRAINT `customer_addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `customer_addresses` (`id`, `user_id`, `label`, `recipient_name`, `phone`, `address_line`, `city`, `province`, `postal_code`, `latitude`, `longitude`, `is_default`, `created_at`, `updated_at`) VALUES ('2', '2', 'Rumah', 'cherly', '0812***789', 'Jl. Pawiyatan Luhur Sel. IV No.1, Bendan Duwur, Kec. Gajahmungkur, Kota Semarang', 'Semarang', 'Jawa Tengah', '50234', 'null', 'null', '1', '2026-11-20 09:11:27', '2026-11-20 09:11:27');

-- TABLE: customer_notifications
CREATE TABLE `customer_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `sale_id` bigint unsigned DEFAULT NULL,
  `event_key` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` json DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_notifications_event_key_unique` (`event_key`),
  KEY `customer_notifications_sale_id_foreign` (`sale_id`),
  KEY `customer_notifications_user_id_read_at_index` (`user_id`,`read_at`),
  KEY `customer_notifications_type_index` (`type`),
  CONSTRAINT `customer_notifications_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  CONSTRAINT `customer_notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `customer_notifications` (`id`, `user_id`, `sale_id`, `event_key`, `type`, `title`, `message`, `icon`, `data`, `read_at`, `created_at`, `updated_at`) VALUES ('1', '2', '5', 'order_created-5', 'order_created', 'Pesanan Dibuat', 'Pesanan INV-20261117-0004 berhasil dibuat. Selesaikan pembayaran Anda.', 'bi-cart-check', '{"total": 215000, "invoice_number": "INV-20261117-0004"}', 'null', '2026-11-17 13:49:31', '2026-11-17 13:49:31');
INSERT INTO `customer_notifications` (`id`, `user_id`, `sale_id`, `event_key`, `type`, `title`, `message`, `icon`, `data`, `read_at`, `created_at`, `updated_at`) VALUES ('2', '2', '5', 'payment_success-5', 'payment_success', 'Pembayaran Berhasil', 'Pembayaran INV-20261117-0004 berhasil dikonfirmasi. Pesanan Anda akan segera diproses.', 'bi-check2-circle', 'null', 'null', '2026-11-17 14:10:27', '2026-11-17 14:10:27');
INSERT INTO `customer_notifications` (`id`, `user_id`, `sale_id`, `event_key`, `type`, `title`, `message`, `icon`, `data`, `read_at`, `created_at`, `updated_at`) VALUES ('8', '7', '9', 'order_packed-shipment-5', 'order_packed', 'Pesanan Dikemas', 'Paket pesanan INV-SIM-NBARR7 sudah diambil kurir.', 'bi-box', '{"source": "biteship", "courier": "jne", "invoice_number": "INV-SIM-NBARR7", "tracking_number": "SIM-RESI-9"}', 'null', '2026-11-19 17:22:42', '2026-11-19 17:22:42');
INSERT INTO `customer_notifications` (`id`, `user_id`, `sale_id`, `event_key`, `type`, `title`, `message`, `icon`, `data`, `read_at`, `created_at`, `updated_at`) VALUES ('15', '2', '17', 'order_created-17', 'order_created', 'Pesanan Dibuat', 'Pesanan INV-20261120-0001 berhasil dibuat. Selesaikan pembayaran Anda.', 'bi-cart-check', '{"total": 267500, "invoice_number": "INV-20261120-0001"}', 'null', '2026-11-20 10:20:15', '2026-11-20 10:20:15');
INSERT INTO `customer_notifications` (`id`, `user_id`, `sale_id`, `event_key`, `type`, `title`, `message`, `icon`, `data`, `read_at`, `created_at`, `updated_at`) VALUES ('16', '2', '17', 'payment_success-17', 'payment_success', 'Pembayaran Berhasil', 'Pembayaran INV-20261120-0001 berhasil dikonfirmasi. Pesanan Anda akan segera diproses.', 'bi-check2-circle', 'null', 'null', '2026-11-20 10:21:49', '2026-11-20 10:21:49');

-- TABLE: failed_jobs
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: job_batches
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: jobs
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: media
CREATE TABLE `media` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `mediable_type` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mediable_id` bigint unsigned DEFAULT NULL,
  `role` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'gallery',
  `color` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_id` bigint unsigned DEFAULT NULL,
  `disk` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint unsigned DEFAULT NULL,
  `width` int unsigned DEFAULT NULL,
  `height` int unsigned DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `is_color_primary` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_mediable_type_mediable_id_role_index` (`mediable_type`,`mediable_id`,`role`),
  KEY `media_mediable_type_index` (`mediable_type`),
  KEY `media_mediable_id_index` (`mediable_id`),
  KEY `media_role_index` (`role`),
  KEY `media_is_primary_index` (`is_primary`),
  KEY `media_sort_order_index` (`sort_order`),
  KEY `media_color_id_foreign` (`color_id`),
  KEY `media_mediable_type_mediable_id_role_color_id_index` (`mediable_type`,`mediable_id`,`role`,`color_id`),
  CONSTRAINT `media_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `product_colors` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `media` (`id`, `mediable_type`, `mediable_id`, `role`, `color`, `color_id`, `disk`, `path`, `original_name`, `mime`, `size`, `width`, `height`, `is_primary`, `is_color_primary`, `sort_order`, `created_at`, `updated_at`) VALUES ('1', 'product', '7', 'gallery', 'null', 'null', 'public', 'media/product/7/gallery/902ba7f7-ee28-4fef-82c1-0acde1f826f6.jpg', 'istockphoto-1472115466-170667a.jpg', 'image/jpeg', '127788', '509', '339', '1', '0', '1', '2026-11-16 10:16:55', '2026-11-16 10:16:55');
INSERT INTO `media` (`id`, `mediable_type`, `mediable_id`, `role`, `color`, `color_id`, `disk`, `path`, `original_name`, `mime`, `size`, `width`, `height`, `is_primary`, `is_color_primary`, `sort_order`, `created_at`, `updated_at`) VALUES ('13', 'product', '5', 'gallery', 'Pink', '3', 'public', 'media/product/5/gallery/475a8f64-bc4e-402b-a011-0afb7d0031f7.jpg', 'istockphoto-1472115466-170667a.jpg', 'image/jpeg', '127788', '509', '339', '1', '1', '2', '2026-11-19 19:08:13', '2026-11-19 22:34:09');

-- TABLE: migrations
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('1', '0001_01_01_000000_create_users_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('2', '0001_01_01_000001_create_cache_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('3', '0001_01_01_000002_create_jobs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('4', '2026_01_01_000001_create_categories_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('5', '2026_01_01_000002_create_suppliers_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('6', '2026_01_01_000003_create_products_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('7', '2026_01_01_000004_create_settings_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('8', '2026_01_01_000006_create_purchases_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('9', '2026_01_01_000007_create_purchase_items_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('10', '2026_01_01_000008_create_sales_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('11', '2026_01_01_000009_create_sale_items_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('12', '2026_01_01_000010_create_payments_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('13', '2026_01_01_000011_create_stock_movements_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('14', '2026_01_01_000012_create_promotions_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('15', '2026_01_01_000013_create_promotion_products_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('16', '2026_01_01_000014_create_audit_logs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('17', '2026_11_11_000001_create_media_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('18', '2026_11_11_000003_add_buyer_fields_to_sales_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('19', '2026_11_11_000004_create_payment_proofs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('20', '2026_11_11_000005_create_subscribers_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('21', '2026_11_11_000006_create_wishlists_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('22', '2026_11_11_000007_create_product_variants_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('23', '2026_11_11_000008_add_variant_columns_to_sale_items_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('24', '2026_11_11_000009_add_shipping_to_sales_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('25', '2026_11_11_000010_add_google_fields_to_users_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('26', '2026_11_12_000001_change_users_role_default_to_customer', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('27', '2026_11_16_022624_add_deleted_at_to_products_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('28', '2026_11_17_000001_add_transaction_statuses_to_sales_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('29', '2026_11_17_000002_add_verification_to_payment_proofs_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('30', '2026_11_17_000003_create_payment_methods_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('31', '2026_11_17_000004_create_payment_transactions_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('32', '2026_11_17_000005_create_payment_webhook_logs_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('33', '2026_11_17_000006_create_customer_addresses_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('34', '2026_11_17_000007_create_vouchers_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('35', '2026_11_17_000008_create_shipments_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('36', '2026_11_17_000009_create_shipment_tracking_events_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('37', '2026_11_17_000010_create_shipment_locations_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('38', '2026_11_17_000011_create_order_status_histories_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('39', '2026_11_17_000012_create_customer_notifications_table', '2');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('40', '2026_11_18_000001_create_permissions_tables', '3');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('41', '2026_11_18_000002_shift_legacy_timestamps_to_wib', '4');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('42', '2026_11_19_000001_add_buyer_postal_code_to_sales_table', '5');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('43', '2026_11_19_000002_add_shipping_eta_to_sales_and_shipments', '6');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('44', '2026_11_20_000001_add_stock_released_at_to_sales_table', '7');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('45', '2026_11_20_000002_create_product_colors_and_gallery_links', '7');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('46', '2026_11_21_000001_enhance_payment_methods', '8');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('47', '2026_12_01_000001_create_security_scan_targets_table', '9');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('48', '2026_12_01_000002_create_security_scans_table', '9');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('49', '2026_12_01_000003_create_security_scan_findings_table', '9');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('50', '2026_12_01_000004_create_security_scan_logs_table', '9');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('51', '2026_12_09_000001_create_system_error_logs_table', '10');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('52', '2026_12_10_000001_remove_csa_identity_settings', '10');

-- TABLE: order_status_histories
CREATE TABLE `order_status_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `old_payment_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_payment_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_fulfillment_status` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_fulfillment_status` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `changed_by` bigint unsigned DEFAULT NULL,
  `source` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_status_histories_sale_id_foreign` (`sale_id`),
  KEY `order_status_histories_changed_by_foreign` (`changed_by`),
  KEY `order_status_histories_created_at_index` (`created_at`),
  CONSTRAINT `order_status_histories_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `order_status_histories_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('1', '5', 'null', 'unpaid', 'null', 'pending', '2', 'system', 'Pesanan dibuat dari checkout toko.', '2026-11-17 20:49:31');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('2', '5', 'unpaid', 'paid', 'null', 'null', 'null', 'admin_manual', 'Pembayaran terverifikasi (admin_manual).', '2026-11-17 21:10:27');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('3', '5', 'null', 'null', 'pending', 'processing', '2', 'admin', 'Admin membuat data pengiriman.', '2026-11-17 21:11:47');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('4', '6', 'null', 'unpaid', 'null', 'pending', 'null', 'system', 'Pesanan dibuat dari checkout toko.', '2026-11-19 02:08:19');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('5', '6', 'unpaid', 'paid', 'null', 'null', 'null', 'admin_manual', 'Pembayaran terverifikasi (admin_manual).', '2026-11-19 03:33:58');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('6', '6', 'null', 'null', 'pending', 'processing', '2', 'admin', 'Admin membuat data pengiriman.', '2026-11-19 03:37:43');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('7', '6', 'null', 'null', 'processing', 'processing', '2', 'admin', 'Baju', '2026-11-19 03:40:26');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('8', '7', 'null', 'unpaid', 'null', 'pending', 'null', 'system', 'Pesanan dibuat dari checkout toko.', '2026-11-19 14:40:24');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('9', '7', 'unpaid', 'paid', 'null', 'null', 'null', 'admin_manual', 'Pembayaran terverifikasi (admin_manual).', '2026-11-19 14:45:00');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('10', '7', 'null', 'null', 'pending', 'processing', '2', 'admin', 'Admin membuat data pengiriman.', '2026-11-19 14:46:26');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('11', '7', 'null', 'null', 'processing', 'processing', '2', 'admin', 'Status pengiriman: Pesanan Dikonfirmasi', '2026-11-19 17:12:57');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('14', '17', 'null', 'unpaid', 'null', 'pending', '2', 'system', 'Pesanan dibuat dari checkout toko.', '2026-11-20 10:20:15');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('15', '17', 'unpaid', 'paid', 'null', 'null', 'null', 'admin_manual', 'Pembayaran terverifikasi (admin_manual).', '2026-11-20 10:21:49');
INSERT INTO `order_status_histories` (`id`, `sale_id`, `old_payment_status`, `new_payment_status`, `old_fulfillment_status`, `new_fulfillment_status`, `changed_by`, `source`, `note`, `created_at`) VALUES ('16', '17', 'null', 'null', 'pending', 'processing', '2', 'admin', 'Admin membuat data pengiriman.', '2026-11-20 10:30:31');

-- TABLE: password_reset_tokens
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: payment_methods
CREATE TABLE `payment_methods` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_holder` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `logo_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `is_visible` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `status_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_methods_code_unique` (`code`),
  KEY `payment_methods_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('1', 'transfer', 'Transfer Bank', 'null', 'BCA', 'RETNO ADWIANTI', '7963069288', 'manual', 'assets/images/payments/bank-transfer.svg', 'Transfer ke rekening toko, bukti pembayaran diverifikasi Admin.', '1', '1', 'available', 'null', '1', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('2', 'qris', 'QRIS', 'midtrans', 'null', 'null', 'null', 'automatic', 'assets/images/payments/qris.svg', 'QRIS dinamis per transaksi melalui Midtrans.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '2', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('3', 'gopay', 'GoPay', 'midtrans', 'null', 'null', 'null', 'automatic', 'null', 'Pembayaran otomatis via GoPay / QRIS GoPay.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '3', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('4', 'ovo', 'OVO', 'midtrans', 'null', 'null', 'null', 'automatic', 'null', 'Pembayaran otomatis via OVO.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '4', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('5', 'dana', 'DANA', 'midtrans', 'null', 'null', 'null', 'automatic', 'null', 'Pembayaran otomatis via DANA.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '5', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('6', 'shopeepay', 'ShopeePay', 'midtrans', 'null', 'null', 'null', 'automatic', 'null', 'Pembayaran otomatis via ShopeePay.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '6', '2026-11-17 13:15:56', '2026-11-17 13:15:56');
INSERT INTO `payment_methods` (`id`, `code`, `name`, `provider`, `bank_name`, `account_holder`, `account_number`, `mode`, `logo_path`, `description`, `is_active`, `is_visible`, `status`, `status_note`, `sort_order`, `created_at`, `updated_at`) VALUES ('7', 'va', 'Virtual Account Bank', 'midtrans', 'null', 'null', 'null', 'automatic', 'assets/images/payments/bank-transfer.svg', 'Virtual account bank melalui Midtrans.', '0', '1', 'coming_soon', 'Menunggu kredensial Midtrans dari Admin.', '7', '2026-11-17 13:15:56', '2026-11-17 13:15:56');

-- TABLE: payment_proofs
CREATE TABLE `payment_proofs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `disk` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `path` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` int unsigned NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `uploaded_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `payment_proofs_uploaded_by_foreign` (`uploaded_by`),
  KEY `payment_proofs_sale_id_index` (`sale_id`),
  KEY `payment_proofs_verified_by_foreign` (`verified_by`),
  KEY `payment_proofs_sale_id_status_index` (`sale_id`,`status`),
  CONSTRAINT `payment_proofs_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payment_proofs_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `payment_proofs_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('1', '1', 'public', 'payment-proofs/db5dec1a-56a2-43b0-9109-8bcb12222c8e.jpg', '1763271314691.jpeg', 'image/jpeg', '26421', 'pending', '2', '2026-11-16 10:09:49', '2026-11-16 10:09:49', 'null', 'null', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('2', '3', 'public', 'payment-proofs/24136bbf-7f3e-4330-81df-a94944d314ea.jpg', '1763271314691.jpeg', 'image/jpeg', '26421', 'pending', '2', '2026-11-17 11:24:12', '2026-11-17 11:24:12', 'null', 'null', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('3', '3', 'public', 'payment-proofs/a8baf379-9c13-4471-981b-567896256b53.jpg', '1763271314691.jpeg', 'image/jpeg', '26421', 'pending', '2', '2026-11-17 11:24:24', '2026-11-17 11:24:24', 'null', 'null', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('4', '4', 'public', 'payment-proofs/1cdd1378-1b33-4269-97d0-1287ad563e16.jpg', '1763271314691.jpeg', 'image/jpeg', '26421', 'pending', '2', '2026-11-17 13:40:12', '2026-11-17 13:40:12', 'null', 'null', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('5', '5', 'public', 'payment-proofs/7e26d942-5e6d-4d4e-b953-f2bf652f433d.jpg', 'pngtree-retail-warehouse-operatives-donning-safety-hardhats-while-handling-fully-stocked-boxes-and-merchandise-photo-image_49159732.jpg', 'image/jpeg', '106024', 'approved', '2', '2026-11-17 13:50:05', '2026-11-17 14:10:28', '2', '2026-11-17 14:10:28', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('6', '6', 'public', 'payment-proofs/25e89f48-e891-4512-9bb8-7b31847f1cec.jpg', '1763271314691.jpeg', 'image/jpeg', '26421', 'approved', 'null', '2026-11-18 19:08:43', '2026-11-18 20:34:00', '2', '2026-11-18 20:34:00', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('7', '7', 'public', 'payment-proofs/1aa31498-58a9-48ea-bbf7-4ef3ecc6354c.jpg', 'istockphoto-1472115466-170667a.jpg', 'image/jpeg', '127788', 'approved', 'null', '2026-11-19 14:41:02', '2026-11-19 14:45:01', '2', '2026-11-19 14:45:01', 'null');
INSERT INTO `payment_proofs` (`id`, `sale_id`, `disk`, `path`, `original_name`, `mime`, `size`, `status`, `uploaded_by`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES ('8', '17', 'public', 'payment-proofs/fa13e296-3725-499f-b949-edf54fdab928.jpg', 'pngtree-retail-warehouse-operatives-donning-safety-hardhats-while-handling-fully-stocked-boxes-and-merchandise-photo-image_49159732.jpg', 'image/jpeg', '106024', 'approved', '2', '2026-11-20 10:20:58', '2026-11-20 10:21:50', '2', '2026-11-20 10:21:50', 'null');

-- TABLE: payment_transactions
CREATE TABLE `payment_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `payment_method_id` bigint unsigned NOT NULL,
  `transaction_reference` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_reference` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idempotency_key` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `payment_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qr_code_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deeplink_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `acquirer` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expired_at` timestamp NULL DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `failure_detail` json DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_transactions_transaction_reference_unique` (`transaction_reference`),
  UNIQUE KEY `payment_transactions_idempotency_key_unique` (`idempotency_key`),
  UNIQUE KEY `payment_transactions_provider_reference_unique` (`provider_reference`),
  KEY `payment_transactions_payment_method_id_foreign` (`payment_method_id`),
  KEY `payment_transactions_sale_id_status_index` (`sale_id`,`status`),
  KEY `payment_transactions_status_index` (`status`),
  KEY `payment_transactions_expired_at_index` (`expired_at`),
  CONSTRAINT `payment_transactions_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `payment_transactions_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `payment_transactions` (`id`, `sale_id`, `payment_method_id`, `transaction_reference`, `provider_reference`, `idempotency_key`, `amount`, `status`, `payment_url`, `qr_code_url`, `deeplink_url`, `acquirer`, `expired_at`, `paid_at`, `failure_detail`, `metadata`, `created_at`, `updated_at`) VALUES ('1', '5', '1', 'TRX-INV-20261117-0004', 'INV-20261117-0004', '7c9H6BtRRoNEW3omiDEXHSAVddlPuAk6LJRCO1zIFUoxPyXkpWXZywUYtP2C', '212000.00', 'paid', 'null', 'null', 'null', 'null', 'null', '2026-11-17 14:10:27', 'null', '{"mode": "manual", "courier": "jne", "service": "YES", "voucher": null, "provider": null, "address_id": null, "verified_proof_id": 5}', '2026-11-17 13:49:31', '2026-11-19 15:31:41');
INSERT INTO `payment_transactions` (`id`, `sale_id`, `payment_method_id`, `transaction_reference`, `provider_reference`, `idempotency_key`, `amount`, `status`, `payment_url`, `qr_code_url`, `deeplink_url`, `acquirer`, `expired_at`, `paid_at`, `failure_detail`, `metadata`, `created_at`, `updated_at`) VALUES ('2', '6', '1', 'TRX-INV-20261118-0001', 'INV-20261118-0001', 'hQKs7K53wqiq48G0frAT6mrMV2Pq5hJOBxMunvUuxYPgDBfXGZ65dCqa27yA', '445000.00', 'paid', 'null', 'null', 'null', 'null', 'null', '2026-11-18 20:33:58', 'null', '{"mode": "manual", "courier": "jne", "service": "REG", "voucher": null, "provider": null, "address_id": 1, "verified_proof_id": 6}', '2026-11-18 19:08:19', '2026-11-18 20:33:58');
INSERT INTO `payment_transactions` (`id`, `sale_id`, `payment_method_id`, `transaction_reference`, `provider_reference`, `idempotency_key`, `amount`, `status`, `payment_url`, `qr_code_url`, `deeplink_url`, `acquirer`, `expired_at`, `paid_at`, `failure_detail`, `metadata`, `created_at`, `updated_at`) VALUES ('3', '7', '1', 'TRX-INV-20261119-0001', 'MANUAL-INV-20261119-0001', 'Xxv9TL3HtVfuBnV2ZbtRjsF7tGUmQyLteTc9hRDgcp4678jBgUs14H2MX6Zu', '272000.00', 'paid', 'null', 'null', 'null', 'null', 'null', '2026-11-19 14:45:00', 'null', '{"mode": "manual", "courier": "jne", "service": "reg", "voucher": null, "provider": null, "address_id": 1, "verified_from": "admin.orders.complete"}', '2026-11-19 14:40:24', '2026-11-19 15:31:41');
INSERT INTO `payment_transactions` (`id`, `sale_id`, `payment_method_id`, `transaction_reference`, `provider_reference`, `idempotency_key`, `amount`, `status`, `payment_url`, `qr_code_url`, `deeplink_url`, `acquirer`, `expired_at`, `paid_at`, `failure_detail`, `metadata`, `created_at`, `updated_at`) VALUES ('6', '17', '1', 'TRX-INV-20261120-0001', 'MANUAL-INV-20261120-0001', 'adLul9PPnIlPb1HyTe6w3c6frjQk4X0NzYZDePykTmnPhY3JBhHEmqJ7L3Z2', '267500.00', 'paid', 'null', 'null', 'null', 'null', 'null', '2026-11-20 10:21:49', 'null', '{"mode": "manual", "courier": "grab", "service": "instant", "voucher": null, "provider": null, "address_id": 2, "verified_from": "admin.orders.complete"}', '2026-11-20 10:20:15', '2026-11-20 10:21:49');

-- TABLE: payment_webhook_logs
CREATE TABLE `payment_webhook_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `provider` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_id` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sanitized_payload` json NOT NULL,
  `signature_valid` tinyint(1) NOT NULL DEFAULT '0',
  `processing_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'received',
  `error_message` text COLLATE utf8mb4_unicode_ci,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_webhook_logs_event_id_unique` (`event_id`),
  KEY `payment_webhook_logs_provider_processing_status_index` (`provider`,`processing_status`),
  KEY `payment_webhook_logs_provider_index` (`provider`),
  KEY `payment_webhook_logs_transaction_reference_index` (`transaction_reference`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: payments
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `method` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_sale_id_method_index` (`sale_id`,`method`),
  KEY `payments_method_index` (`method`),
  CONSTRAINT `payments_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('1', '1', 'transfer', '405000.00', 'WA', '2026-11-16 10:10:23', '2026-11-16 10:10:23', '2026-11-16 10:10:23');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('2', '3', 'transfer', '270000.00', 'WA', '2026-11-17 11:25:17', '2026-11-17 11:25:17', '2026-11-17 11:25:17');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('3', '5', 'transfer', '212000.00', 'INV-20261117-0004', '2026-11-17 14:10:27', '2026-11-17 14:10:27', '2026-11-19 15:31:41');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('4', '4', 'transfer', '165000.00', 'WA', '2026-11-17 14:11:04', '2026-11-17 14:11:04', '2026-11-17 14:11:04');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('5', '6', 'transfer', '445000.00', 'WA', '2026-11-18 20:32:20', '2026-11-18 20:32:20', '2026-11-18 20:32:20');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('6', '6', 'transfer', '445000.00', 'INV-20261118-0001', '2026-11-18 20:33:58', '2026-11-18 20:33:58', '2026-11-18 20:33:58');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('7', '7', 'transfer', '272000.00', 'MANUAL-INV-20261119-0001', '2026-11-19 14:45:00', '2026-11-19 14:45:00', '2026-11-19 15:31:41');
INSERT INTO `payments` (`id`, `sale_id`, `method`, `amount`, `reference`, `paid_at`, `created_at`, `updated_at`) VALUES ('8', '17', 'transfer', '267500.00', 'MANUAL-INV-20261120-0001', '2026-11-20 10:21:49', '2026-11-20 10:21:49', '2026-11-20 10:21:49');

-- TABLE: permissions
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('1', 'orders.view', 'Lihat Pesanan', 'Melihat daftar dan detail pesanan', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('2', 'orders.manage', 'Kelola Pesanan', 'Menyetujui pembayaran dan membatalkan pesanan', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('3', 'payments.verify', 'Verifikasi Pembayaran', 'Memeriksa bukti dan status pembayaran', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('4', 'shipments.manage', 'Kelola Pengiriman', 'Input resi dan memperbarui status pengiriman', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('5', 'products.manage', 'Kelola Produk', 'Menambah, mengubah, dan menghapus produk', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('6', 'categories.manage', 'Kelola Kategori', 'Menambah, mengubah, dan menghapus kategori', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('7', 'media.manage', 'Kelola Media Toko', 'Mengatur banner, logo, dan foto toko', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('8', 'reports.view', 'Lihat Laporan', 'Melihat laporan penjualan dan monitoring', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('9', 'users.manage', 'Kelola Akun', 'Menambah, mengubah, dan menonaktifkan akun Admin', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('10', 'settings.manage', 'Pengaturan Sistem', 'Mengatur identitas dan konfigurasi toko', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('11', 'promotions.manage', 'Kelola Promo', 'Membuat dan mengubah promo otomatis produk', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `permissions` (`id`, `key`, `name`, `description`, `created_at`, `updated_at`) VALUES ('12', 'security.scan', 'Web Security Audit', 'Menjalankan security scan & melihat laporan', '2026-12-01 11:59:53', '2026-12-01 11:59:53');

-- TABLE: product_colors
CREATE TABLE `product_colors` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hex` varchar(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `thumbnail_media_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_colors_product_id_name_unique` (`product_id`,`name`),
  KEY `product_colors_product_id_is_active_sort_order_index` (`product_id`,`is_active`,`sort_order`),
  CONSTRAINT `product_colors_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('1', '5', 'Navy', 'navy', 'null', '1', '0', '3', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('2', '5', 'Biru', 'biru', 'null', '1', '1', 'null', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('3', '5', 'Pink', 'pink', 'null', '1', '2', '2', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('4', '7', 'Biru', 'biru', 'null', '1', '3', 'null', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('5', '7', 'Pink', 'pink', 'null', '1', '4', 'null', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('6', '7', 'Hitam', 'hitam', 'null', '1', '5', 'null', '2026-11-19 18:55:50', '2026-11-19 18:55:50');
INSERT INTO `product_colors` (`id`, `product_id`, `name`, `slug`, `hex`, `is_active`, `sort_order`, `thumbnail_media_id`, `created_at`, `updated_at`) VALUES ('7', '7', 'Hitam, Biru, Pink', 'hitam-biru-pink', 'null', '1', '6', 'null', '2026-11-19 18:55:50', '2026-11-19 18:55:50');

-- TABLE: product_variants
CREATE TABLE `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `size` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_id` bigint unsigned DEFAULT NULL,
  `stock` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_variants_product_id_size_color_unique` (`product_id`,`size`,`color`),
  KEY `product_variants_product_id_index` (`product_id`),
  KEY `product_variants_color_id_foreign` (`color_id`),
  KEY `product_variants_product_id_is_active_sort_order_index` (`product_id`,`is_active`,`sort_order`),
  CONSTRAINT `product_variants_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `product_colors` (`id`) ON DELETE SET NULL,
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('2', '7', 'S', 'Hitam, Biru, Pink', '7', '5', '1', '0', '2026-11-16 10:22:34', '2026-11-16 10:22:34');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('3', '7', 'M', 'Biru', '4', '4', '1', '0', '2026-11-16 10:23:14', '2026-11-17 11:56:35');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('4', '7', 'M', 'Pink', '5', '4', '1', '0', '2026-11-16 10:23:35', '2026-11-17 11:56:35');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('5', '7', 'S', 'Hitam', '6', '5', '1', '0', '2026-11-16 10:23:52', '2026-11-16 10:23:52');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('6', '5', 'M', 'Biru', '2', '5', '1', '2', '2026-11-19 18:00:58', '2026-11-19 19:13:58');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('7', '5', 'L', 'Navy', '1', '5', '1', '1', '2026-11-19 18:01:22', '2026-11-19 19:13:55');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('8', '5', 'XL', 'Pink', '3', '5', '0', '4', '2026-11-19 18:01:39', '2026-11-19 19:14:14');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('15', '5', 'M', 'Navy', '1', '2', '1', '3', '2026-11-19 19:13:04', '2026-11-19 19:14:06');
INSERT INTO `product_variants` (`id`, `product_id`, `size`, `color`, `color_id`, `stock`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES ('16', '5', 'L', 'Biru', '2', '10', '1', '0', '2026-11-19 19:15:20', '2026-11-19 19:15:20');

-- TABLE: products
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `barcode` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `unit` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pcs',
  `cost_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `sale_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `stock` int NOT NULL DEFAULT '0',
  `min_stock` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_barcode_unique` (`barcode`),
  KEY `products_is_active_stock_index` (`is_active`,`stock`),
  KEY `products_category_id_is_active_index` (`category_id`,`is_active`),
  KEY `products_name_index` (`name`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('1', '899100010001', 'Kemeja Flanel Lengan Panjang', '1', 'pcs', '145000.00', '195000.00', '21', '5', '1', '2026-11-12 22:11:47', '2026-11-17 13:49:31', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('2', '899100010002', 'Kemeja Linen Lengan Pendek', '1', 'pcs', '135000.00', '185000.00', '18', '5', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('3', '899100010003', 'Gamis Katun Motif Bunga', '2', 'pcs', '210000.00', '275000.00', '11', '4', '1', '2026-11-12 22:11:47', '2026-11-20 10:20:15', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('4', '899100010004', 'Gamis Katun Polos Elegan', '2', 'pcs', '195000.00', '255000.00', '5', '4', '1', '2026-11-12 22:11:47', '2026-11-19 14:40:24', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('5', '899100010005', 'Celana Formal Slim Fit', '3', 'pcs', '165000.00', '215000.00', '22', '5', '1', '2026-11-12 22:11:47', '2026-11-19 19:15:20', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('6', '899100010006', 'Sash Ikat Kain Motif', '4', 'pcs', '45000.00', '75000.00', '30', '8', '1', '2026-11-12 22:11:47', '2026-11-12 22:11:47', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('7', 'TB-000001', 'Baju anak', '2', 'pcs', '50000.00', '75000.00', '18', '10', '1', '2026-11-16 10:12:57', '2026-11-17 11:56:35', 'null');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('10', 'TB-CONC-ZIWXLC', 'Produk Uji Konkurensi TB-CONC-ZIWXLC', '1', 'pcs', '50000.00', '100000.00', '0', '1', '1', '2026-11-19 19:38:59', '2026-11-19 19:39:08', '2026-11-19 19:39:08');
INSERT INTO `products` (`id`, `barcode`, `name`, `category_id`, `unit`, `cost_price`, `sale_price`, `stock`, `min_stock`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES ('11', 'TB-CONC-SWGXKT', 'Produk Uji Konkurensi TB-CONC-SWGXKT', '1', 'pcs', '50000.00', '100000.00', '0', '1', '1', '2026-11-19 19:40:05', '2026-11-19 19:40:11', '2026-11-19 19:40:11');

-- TABLE: promotion_products
CREATE TABLE `promotion_products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `promotion_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promotion_products_promotion_id_product_id_unique` (`promotion_id`,`product_id`),
  KEY `promotion_products_product_id_foreign` (`product_id`),
  CONSTRAINT `promotion_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `promotion_products_promotion_id_foreign` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('2', '2', '7', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('3', '2', '5', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('4', '2', '3', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('5', '2', '4', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('6', '2', '1', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('7', '2', '2', 'null', 'null');
INSERT INTO `promotion_products` (`id`, `promotion_id`, `product_id`, `created_at`, `updated_at`) VALUES ('8', '2', '6', 'null', 'null');

-- TABLE: promotions
CREATE TABLE `promotions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(15,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `min_purchase` decimal(15,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `promotions_is_active_start_date_end_date_index` (`is_active`,`start_date`,`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `promotions` (`id`, `name`, `type`, `value`, `start_date`, `end_date`, `min_purchase`, `is_active`, `description`, `created_at`, `updated_at`) VALUES ('2', '12.12', 'percent', '30.00', '2026-12-01', '2026-12-31', '100000.00', '1', 'null', '2026-11-20 10:06:30', '2026-12-08 01:18:16');

-- TABLE: purchase_items
CREATE TABLE `purchase_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `qty` int NOT NULL,
  `cost_price` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_items_purchase_id_foreign` (`purchase_id`),
  KEY `purchase_items_product_id_foreign` (`product_id`),
  CONSTRAINT `purchase_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `purchase_items_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: purchases
CREATE TABLE `purchases` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `purchase_date` date NOT NULL,
  `total` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `user_id` bigint unsigned DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `purchases_purchase_number_unique` (`purchase_number`),
  KEY `purchases_supplier_id_foreign` (`supplier_id`),
  KEY `purchases_user_id_foreign` (`user_id`),
  KEY `purchases_status_purchase_date_index` (`status`,`purchase_date`),
  CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `purchases_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: role_permissions
CREATE TABLE `role_permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permission_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `role_permissions_role_permission_id_unique` (`role`,`permission_id`),
  KEY `role_permissions_permission_id_foreign` (`permission_id`),
  KEY `role_permissions_role_index` (`role`),
  CONSTRAINT `role_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('36', 'admin', '1', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('37', 'admin', '2', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('38', 'admin', '3', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('39', 'admin', '4', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('40', 'admin', '5', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('41', 'admin', '6', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('42', 'admin', '7', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('43', 'admin', '8', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('44', 'admin', '11', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('45', 'admin', '10', '2026-12-01 11:59:53', '2026-12-01 11:59:53');
INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `created_at`, `updated_at`) VALUES ('46', 'admin', '12', '2026-12-01 11:59:53', '2026-12-01 11:59:53');

-- TABLE: sale_items
CREATE TABLE `sale_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `product_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `color_id` bigint unsigned DEFAULT NULL,
  `media_id` bigint unsigned DEFAULT NULL,
  `barcode` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `cost_price` decimal(15,2) NOT NULL,
  `discount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sale_items_sale_id_foreign` (`sale_id`),
  KEY `sale_items_product_id_index` (`product_id`),
  KEY `sale_items_product_variant_id_foreign` (`product_variant_id`),
  KEY `sale_items_color_id_foreign` (`color_id`),
  CONSTRAINT `sale_items_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `product_colors` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sale_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sale_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sale_items_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('1', '1', '1', 'Kemeja Flanel Lengan Panjang', 'null', 'null', 'null', 'null', 'null', '899100010001', '2', '195000.00', '145000.00', '0.00', '390000.00', '390000.00', '2026-11-16 10:03:49', '2026-11-16 10:03:49');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('2', '2', '4', 'Gamis Katun Polos Elegan', 'null', 'null', 'null', 'null', 'null', '899100010004', '1', '255000.00', '195000.00', '0.00', '255000.00', '255000.00', '2026-11-17 11:03:44', '2026-11-17 11:03:44');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('3', '2', '4', 'Gamis Katun Polos Elegan', 'null', 'null', 'null', 'null', 'null', '899100010004', '1', '255000.00', '195000.00', '0.00', '255000.00', '255000.00', '2026-11-17 11:03:45', '2026-11-17 11:03:45');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('4', '3', '4', 'Gamis Katun Polos Elegan', 'null', 'null', 'null', 'null', 'null', '899100010004', '1', '255000.00', '195000.00', '0.00', '255000.00', '255000.00', '2026-11-17 11:22:53', '2026-11-17 11:22:53');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('5', '4', '7', 'Baju anak', 'M', 'Biru', 'null', 'null', 'null', 'TB-000001', '1', '75000.00', '50000.00', '0.00', '75000.00', '75000.00', '2026-11-17 11:56:35', '2026-11-17 11:56:35');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('6', '4', '7', 'Baju anak', 'M', 'Pink', 'null', 'null', 'null', 'TB-000001', '1', '75000.00', '50000.00', '0.00', '75000.00', '75000.00', '2026-11-17 11:56:35', '2026-11-17 11:56:35');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('7', '5', '1', 'Kemeja Flanel Lengan Panjang', 'null', 'null', 'null', 'null', 'null', '899100010001', '1', '195000.00', '145000.00', '0.00', '195000.00', '195000.00', '2026-11-17 13:49:31', '2026-11-17 13:49:31');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('8', '6', '5', 'Celana Formal Slim Fit', 'null', 'null', 'null', 'null', 'null', '899100010005', '2', '215000.00', '165000.00', '0.00', '430000.00', '430000.00', '2026-11-18 19:08:19', '2026-11-18 19:08:19');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('9', '7', '4', 'Gamis Katun Polos Elegan', 'null', 'null', 'null', 'null', 'null', '899100010004', '1', '255000.00', '195000.00', '0.00', '255000.00', '255000.00', '2026-11-19 14:40:24', '2026-11-19 14:40:24');
INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `product_name`, `size`, `color`, `product_variant_id`, `color_id`, `media_id`, `barcode`, `qty`, `price`, `cost_price`, `discount`, `subtotal`, `total`, `created_at`, `updated_at`) VALUES ('14', '17', '3', 'Gamis Katun Motif Bunga', 'null', 'null', 'null', 'null', 'null', '899100010003', '1', '275000.00', '210000.00', '0.00', '275000.00', '275000.00', '2026-11-20 10:20:15', '2026-11-20 10:20:15');

-- TABLE: sales
CREATE TABLE `sales` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `invoice_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `buyer_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_address` text COLLATE utf8mb4_unicode_ci,
  `buyer_postal_code` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` decimal(15,2) NOT NULL DEFAULT '0.00',
  `discount_total` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total` decimal(15,2) NOT NULL DEFAULT '0.00',
  `shipping_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `shipping_eta` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_zone` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_provider` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `change_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completed',
  `payment_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `fulfillment_status` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `refunded_at` timestamp NULL DEFAULT NULL,
  `refunded_by` bigint unsigned DEFAULT NULL,
  `refund_reason` text COLLATE utf8mb4_unicode_ci,
  `idempotency_key` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_released_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sales_invoice_number_unique` (`invoice_number`),
  UNIQUE KEY `sales_idempotency_key_unique` (`idempotency_key`),
  KEY `sales_refunded_by_foreign` (`refunded_by`),
  KEY `sales_created_at_index` (`created_at`),
  KEY `sales_status_created_at_index` (`status`,`created_at`),
  KEY `sales_user_id_index` (`user_id`),
  KEY `sales_status_index` (`status`),
  KEY `sales_payment_status_fulfillment_status_index` (`payment_status`,`fulfillment_status`),
  KEY `sales_payment_status_index` (`payment_status`),
  KEY `sales_fulfillment_status_index` (`fulfillment_status`),
  CONSTRAINT `sales_refunded_by_foreign` FOREIGN KEY (`refunded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sales_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('1', 'INV-20261116-0001', '2', 'retno', '0856***354', 'Jalan Rasamala Utara Dalam 123', 'null', 'null', '390000.00', '0.00', '405000.00', '15000.00', 'null', 'jakarta', 'null', '405000.00', '0.00', 'completed', 'unpaid', 'pending', 'null', 'null', 'null', 'null', 'null', 'null', 'tmV7GNK1pTByNe705ZbFkaM68pXLnArAKyVbkCGh', 'null', '2026-11-16 10:03:49', '2026-11-16 10:10:23');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('2', 'INV-20261117-0001', '3', 'tabita', '0891***527', 'dsuyydsdsj', 'null', 'null', '510000.00', '0.00', '510000.00', '0.00', 'null', 'jakarta', 'JNE', '0.00', '0.00', 'pending_payment', 'unpaid', 'pending', 'null', 'null', 'null', 'null', 'null', 'null', '20zK8lsYCyPTtDp7Yxno3IE3Zu5fpaYr8F0ESB3A', 'null', '2026-11-17 11:03:44', '2026-11-17 11:03:44');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('3', 'INV-20261117-0002', '2', 'tes', '0897***612', 'ahhahhahsia', 'null', 'null', '255000.00', '0.00', '270000.00', '15000.00', 'null', 'jakarta', 'J&T', '270000.00', '0.00', 'completed', 'unpaid', 'pending', 'null', 'null', 'null', 'null', 'null', 'null', 'nCHxZafLh2kpvwk8LDxbXDX4wEqRcErbvHW3lzTm', 'null', '2026-11-17 11:22:53', '2026-11-17 11:25:17');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('4', 'INV-20261117-0003', '2', 'tabita', '0896***637', 'hdhsjshh', 'null', 'null', '150000.00', '0.00', '165000.00', '15000.00', 'null', 'jakarta', 'JNE', '165000.00', '0.00', 'completed', 'unpaid', 'pending', 'null', 'null', 'null', 'null', 'null', 'null', 'haZiDdCi4I6pcdUeJBsNGU9I0mTAeDfZpNOyTwID', 'null', '2026-11-17 11:56:35', '2026-11-17 14:11:04');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('5', 'INV-20261117-0004', '2', 'Admin Toko Tabita', '0897***263', 'jakarta', 'null', 'null', '195000.00', '0.00', '212000.00', '17000.00', '5-7 hari', 'jawa_barat', 'JNE (Yakin Esok Sampai)', '212000.00', '0.00', 'completed', 'paid', 'processing', '2026-11-17 14:10:27', 'null', '2026-11-17 14:10:27', 'null', 'null', 'null', 'DQFg7mJVrGRSvC98I1fEk4zoWvJtAFLyBM4dB1K3', 'null', '2026-11-17 13:49:31', '2026-11-19 15:31:41');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('6', 'INV-20261118-0001', 'null', 'satria', '0812***789', 'bsd jakarta, jakarta, Jakarta, 26368', 'null', 'null', '430000.00', '0.00', '445000.00', '15000.00', 'null', 'jakarta', 'JNE (Reguler)', '445000.00', '0.00', 'completed', 'paid', 'processing', '2026-11-18 20:33:58', 'null', '2026-11-18 20:33:58', 'null', 'null', 'null', 'oLS4NazLSRjseUp5kBjiOWof6mhpQEfTl6lrHkkj', 'null', '2026-11-18 19:08:18', '2026-11-18 20:37:43');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('7', 'INV-20261119-0001', 'null', 'satria', '0812***789', 'bsd jakarta, jakarta, Jakarta, 26368', 'null', 'null', '255000.00', '0.00', '272000.00', '17000.00', '5-7 hari', 'jawa_tengah', 'JNE · reg · Estimasi 5-7 hari', '272000.00', '0.00', 'completed', 'paid', 'processing', '2026-11-19 14:45:00', 'null', '2026-11-19 14:45:00', 'null', 'null', 'null', '00s0ucbd1ZAcOgKrXTQpuSXvu6WmdbalpPb3Gemc', 'null', '2026-11-19 14:40:24', '2026-11-19 15:31:41');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('9', 'INV-SIM-NBARR7', '7', 'Pembeli Simulasi', '0812***789', 'Jl. Simulasi No. 1, Semarang', '50111', 'null', '200000.00', '0.00', '217000.00', '17000.00', '1-2 hari', 'null', 'null', '0.00', '0.00', 'completed', 'paid', 'processing', '2026-11-19 17:21:39', 'null', 'null', 'null', 'null', 'null', 'null', 'null', '2026-11-19 17:21:38', '2026-11-19 17:21:39');
INSERT INTO `sales` (`id`, `invoice_number`, `user_id`, `buyer_name`, `buyer_phone`, `buyer_address`, `buyer_postal_code`, `buyer_note`, `subtotal`, `discount_total`, `total`, `shipping_cost`, `shipping_eta`, `shipping_zone`, `shipping_provider`, `paid_amount`, `change_amount`, `status`, `payment_status`, `fulfillment_status`, `paid_at`, `cancelled_at`, `completed_at`, `refunded_at`, `refunded_by`, `refund_reason`, `idempotency_key`, `stock_released_at`, `created_at`, `updated_at`) VALUES ('17', 'INV-20261120-0001', '2', 'cherly', '0812***789', 'Jl. Pawiyatan Luhur Sel. IV No.1, Bendan Duwur, Kec. Gajahmungkur, Kota Semarang, Semarang, Jawa Tengah, 50234', '50234', 'null', '275000.00', '27500.00', '267500.00', '20000.00', '1-3 jam', 'jawa_tengah', 'Grab (Instan)', '267500.00', '0.00', 'completed', 'paid', 'processing', '2026-11-20 10:21:49', 'null', '2026-11-20 10:21:49', 'null', 'null', 'null', 'I1N0s9FezGofodtewe3nW3mp2rktDidARus5HFwe', 'null', '2026-11-20 10:20:15', '2026-11-20 10:30:31');

-- TABLE: security_scan_findings
CREATE TABLE `security_scan_findings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `scan_id` bigint unsigned NOT NULL,
  `first_seen_scan_id` bigint unsigned DEFAULT NULL,
  `code` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `endpoint` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `impact` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `recommendation` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `evidence` json DEFAULT NULL,
  `owasp` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `security_scan_findings_first_seen_scan_id_foreign` (`first_seen_scan_id`),
  KEY `security_scan_findings_scan_id_severity_index` (`scan_id`,`severity`),
  KEY `security_scan_findings_severity_index` (`severity`),
  KEY `security_scan_findings_status_index` (`status`),
  CONSTRAINT `security_scan_findings_first_seen_scan_id_foreign` FOREIGN KEY (`first_seen_scan_id`) REFERENCES `security_scans` (`id`) ON DELETE SET NULL,
  CONSTRAINT `security_scan_findings_scan_id_foreign` FOREIGN KEY (`scan_id`) REFERENCES `security_scans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: security_scan_logs
CREATE TABLE `security_scan_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `scan_id` bigint unsigned NOT NULL,
  `level` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `message` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `context` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `security_scan_logs_scan_id_id_index` (`scan_id`,`id`),
  CONSTRAINT `security_scan_logs_scan_id_foreign` FOREIGN KEY (`scan_id`) REFERENCES `security_scans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: security_scan_targets
CREATE TABLE `security_scan_targets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `host` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verification_token` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `security_scan_targets_verification_token_unique` (`verification_token`),
  KEY `security_scan_targets_user_id_is_active_index` (`user_id`,`is_active`),
  KEY `security_scan_targets_host_index` (`host`),
  CONSTRAINT `security_scan_targets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `security_scan_targets` (`id`, `user_id`, `name`, `url`, `host`, `verification_token`, `verified_at`, `is_active`, `created_at`, `updated_at`) VALUES ('1', '3', 'unika', 'https://unika.ac.id', 'unika.ac.id', '[REDACTED]', 'null', '1', '2026-12-01 12:05:15', '2026-12-01 12:05:15');
INSERT INTO `security_scan_targets` (`id`, `user_id`, `name`, `url`, `host`, `verification_token`, `verified_at`, `is_active`, `created_at`, `updated_at`) VALUES ('2', '3', 'Tabita Production', 'https://drinks-ages-utils-enable.trycloudflare.com', 'drinks-ages-utils-enable.trycloudflare.com', '[REDACTED]', '2026-12-01 12:20:25', '1', '2026-12-01 12:07:29', '2026-12-01 12:20:25');
INSERT INTO `security_scan_targets` (`id`, `user_id`, `name`, `url`, `host`, `verification_token`, `verified_at`, `is_active`, `created_at`, `updated_at`) VALUES ('3', '3', 'Tabita Tunnel UAS', 'https://deferred-needs-identifying-guy.trycloudflare.com', 'deferred-needs-identifying-guy.trycloudflare.com', '[REDACTED]', '2026-12-11 00:29:19', '1', '2026-12-11 00:29:19', '2026-12-11 00:29:19');

-- TABLE: security_scans
CREATE TABLE `security_scans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `target_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `parent_scan_id` bigint unsigned DEFAULT NULL,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'queued',
  `progress` tinyint unsigned NOT NULL DEFAULT '0',
  `score` tinyint unsigned DEFAULT NULL,
  `summary` json DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  `stop_requested_at` timestamp NULL DEFAULT NULL,
  `error_message` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `security_scans_target_id_foreign` (`target_id`),
  KEY `security_scans_user_id_foreign` (`user_id`),
  KEY `security_scans_parent_scan_id_foreign` (`parent_scan_id`),
  KEY `security_scans_status_created_at_index` (`status`,`created_at`),
  KEY `security_scans_status_index` (`status`),
  CONSTRAINT `security_scans_parent_scan_id_foreign` FOREIGN KEY (`parent_scan_id`) REFERENCES `security_scans` (`id`) ON DELETE SET NULL,
  CONSTRAINT `security_scans_target_id_foreign` FOREIGN KEY (`target_id`) REFERENCES `security_scan_targets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `security_scans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `security_scans` (`id`, `target_id`, `user_id`, `parent_scan_id`, `type`, `status`, `progress`, `score`, `summary`, `started_at`, `finished_at`, `stop_requested_at`, `error_message`, `created_at`, `updated_at`) VALUES ('1', '3', '3', 'null', 'full', 'completed', '100', '89', '{"tests": 11, "total": 3, "counts": {"low": 2, "high": 0, "info": 0, "medium": 1, "critical": 0}, "finished_at": "2026-12-11T00:29:47+07:00"}', '2026-12-11 00:29:19', '2026-12-11 00:29:47', 'null', 'null', '2026-12-11 00:29:19', '2026-12-11 00:29:47');

-- TABLE: sessions
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data dilewati (sensitif/sementara).

-- TABLE: settings
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('1', 'store_name', 'Tabita Modiste', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('2', 'store_tagline', 'Fashion for Every You', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('3', 'store_description', 'Garment premium, harga terjangkau sejak 1999.', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('4', 'store_whatsapp', '628122518436', 'null', '2026-11-17 10:57:35', '2026-11-17 11:01:34');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('5', 'store_instagram_url', 'null', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('6', 'store_location', 'Semarang, Jawa Tengah, Indonesia', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('7', 'store_address', 'null', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('8', 'store_operating_hours', 'Senin - Sabtu, 09.00 - 18.00 WIB', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('9', 'payment_methods', '["transfer","qris","visa","mastercard"]', 'null', '2026-11-17 10:57:35', '2026-11-17 10:57:35');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('10', 'timezone_shifted_to_wib_v1', '1', 'null', '2026-11-18 21:49:50', '2026-11-18 21:49:50');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('14', 'about_eyebrow', 'Sejak 1999', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('15', 'about_title', 'Tentang Tabita Modiste', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('16', 'about_intro', 'null', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('17', 'about_story', 'null', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('18', 'about_closure', 'null', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('19', 'about_features_title', 'Mengapa Tabita Modiste?', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('20', 'about_features', 'null', 'null', '2026-11-19 22:35:55', '2026-11-19 22:35:55');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('21', 'shipping_default_cost', '17000', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('22', 'shipping_max_cost', '20000', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('23', 'shipping_free_threshold', '300000', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('24', 'shipping_zones', '{"jakarta":15000,"jawa_barat":20000,"jawa_tengah":25000,"jawa_timur":25000,"luar_jawa":35000}', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('25', 'shipping_eta_zones', '{"jakarta":"1-2 hari","jawa_barat":"2-3 hari","jawa_tengah":"3-5 hari","jawa_timur":"4-6 hari","luar_jawa":"5-7 hari","default":"5-7 hari"}', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('26', 'shipping_eta_instant', '1-3 jam', 'null', '2026-11-20 10:11:16', '2026-11-20 10:11:16');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('27', 'store_latitude', '-6.9656495', 'null', '2026-12-10 22:38:26', '2026-12-10 22:38:26');
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES ('28', 'store_longitude', '110.4271369', 'null', '2026-12-10 22:38:26', '2026-12-10 22:38:26');

-- TABLE: shipment_locations
CREATE TABLE `shipment_locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `shipment_id` bigint unsigned NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `location_description` text COLLATE utf8mb4_unicode_ci,
  `recorded_at` timestamp NOT NULL,
  `source` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'provider',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shipment_locations_shipment_id_recorded_at_index` (`shipment_id`,`recorded_at`),
  CONSTRAINT `shipment_locations_shipment_id_foreign` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `shipment_locations` (`id`, `shipment_id`, `latitude`, `longitude`, `location_description`, `recorded_at`, `source`, `created_at`, `updated_at`) VALUES ('1', '5', '-6.9656495', '110.4271369', 'Lokasi asal pengiriman', '2026-11-19 17:21:39', 'biteship', '2026-11-19 17:22:42', '2026-11-19 17:22:42');
INSERT INTO `shipment_locations` (`id`, `shipment_id`, `latitude`, `longitude`, `location_description`, `recorded_at`, `source`, `created_at`, `updated_at`) VALUES ('2', '5', '-6.2088000', '106.8456000', 'Lokasi tujuan pengiriman', '2026-11-19 17:21:39', 'biteship', '2026-11-19 17:22:42', '2026-11-19 17:22:42');

-- TABLE: shipment_tracking_events
CREATE TABLE `shipment_tracking_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `shipment_id` bigint unsigned NOT NULL,
  `raw_status` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `normalized_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `event_time` timestamp NOT NULL,
  `source` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'provider',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ship_tracking_unique` (`shipment_id`,`raw_status`,`event_time`,`source`),
  KEY `shipment_tracking_events_normalized_status_index` (`normalized_status`),
  CONSTRAINT `shipment_tracking_events_shipment_id_foreign` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('1', '2', 'admin_pending', 'pending', 'Baju', 'Gudang JNE Semarang', '0.0000009', '0.0000014', '2026-11-18 20:40:26', 'admin', '2026-11-18 20:40:26', '2026-11-18 20:40:26');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('2', '3', 'confirmed', 'confirmed', 'Courier order is confirmed. jne has been notified to pick up. Pickup Number: WYB-1795076470803', 'null', 'null', 'null', '2026-11-19 15:21:10', 'provider', '2026-11-19 15:21:40', '2026-11-19 15:21:40');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('4', '3', 'admin_confirmed', 'confirmed', 'Status diperbarui Admin: Pesanan Dikonfirmasi', 'null', 'null', 'null', '2026-11-19 17:12:57', 'admin', '2026-11-19 17:12:57', '2026-11-19 17:12:57');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('5', '5', 'confirmed', 'confirmed', 'Courier order is confirmed. jne has been notified to pick up.', 'null', 'null', 'null', '2026-11-19 16:22:40', 'provider', '2026-11-19 17:22:41', '2026-11-19 17:22:41');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('6', '5', 'picked', 'picked', 'Paket sudah diambil kurir di Gudang JNE Semarang', 'Gudang JNE Semarang', '-6.9656495', '110.4271369', '2026-11-19 17:22:40', 'provider', '2026-11-19 17:22:41', '2026-11-19 17:22:41');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('9', '3', 'allocated', 'allocated', 'Courier is allocated and ready to pick up', 'null', 'null', 'null', '2026-11-19 21:43:18', 'provider', '2026-11-19 21:43:21', '2026-11-19 21:43:21');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('10', '3', 'picking_up', 'picking_up', 'Courier is on the way to pick up location', 'null', 'null', 'null', '2026-11-19 21:44:17', 'provider', '2026-11-19 21:44:19', '2026-11-19 21:44:19');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('11', '3', 'picked', 'picked', 'Item has been picked by courier', 'null', 'null', 'null', '2026-11-19 21:44:32', 'provider', '2026-11-19 21:44:34', '2026-11-19 21:44:34');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('12', '3', 'in_transit', 'in_transit', 'Item is on the way to destination', 'null', 'null', 'null', '2026-11-19 21:46:09', 'provider', '2026-11-19 21:46:11', '2026-11-19 21:46:11');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('13', '3', 'dropping_off', 'dropping_off', 'Courier is dropping off item to destination', 'null', 'null', 'null', '2026-11-19 22:05:54', 'provider', '2026-11-19 22:05:57', '2026-11-19 22:05:57');
INSERT INTO `shipment_tracking_events` (`id`, `shipment_id`, `raw_status`, `normalized_status`, `description`, `location`, `latitude`, `longitude`, `event_time`, `source`, `created_at`, `updated_at`) VALUES ('14', '3', 'delivered', 'delivered', 'Order has been delivered', 'null', 'null', 'null', '2026-11-19 22:06:43', 'provider', '2026-11-19 22:06:46', '2026-11-19 22:06:46');

-- TABLE: shipments
CREATE TABLE `shipments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `courier` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biteship_order_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biteship_tracking_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `shipping_eta` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipment_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `tracking_mode` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scan',
  `live_tracking_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_plate` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimated_delivery_start` datetime DEFAULT NULL,
  `estimated_delivery_end` datetime DEFAULT NULL,
  `last_scan_latitude` decimal(10,7) DEFAULT NULL,
  `last_scan_longitude` decimal(10,7) DEFAULT NULL,
  `last_scan_location` text COLLATE utf8mb4_unicode_ci,
  `last_scan_at` timestamp NULL DEFAULT NULL,
  `last_synced_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `shipments_biteship_order_id_unique` (`biteship_order_id`),
  UNIQUE KEY `shipments_biteship_tracking_id_unique` (`biteship_tracking_id`),
  KEY `shipments_sale_id_shipment_status_index` (`sale_id`,`shipment_status`),
  KEY `shipments_shipment_status_index` (`shipment_status`),
  CONSTRAINT `shipments_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `shipments` (`id`, `sale_id`, `courier`, `service`, `tracking_number`, `biteship_order_id`, `biteship_tracking_id`, `shipping_cost`, `shipping_eta`, `shipment_status`, `tracking_mode`, `live_tracking_url`, `driver_name`, `driver_plate`, `estimated_delivery_start`, `estimated_delivery_end`, `last_scan_latitude`, `last_scan_longitude`, `last_scan_location`, `last_scan_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES ('1', '5', 'jne', 'reg', '5612556372', 'null', 'null', '17000.00', '5-7 hari', 'pending', 'scan', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', '2026-11-17 14:11:47', '2026-11-19 15:31:41');
INSERT INTO `shipments` (`id`, `sale_id`, `courier`, `service`, `tracking_number`, `biteship_order_id`, `biteship_tracking_id`, `shipping_cost`, `shipping_eta`, `shipment_status`, `tracking_mode`, `live_tracking_url`, `driver_name`, `driver_plate`, `estimated_delivery_start`, `estimated_delivery_end`, `last_scan_latitude`, `last_scan_longitude`, `last_scan_location`, `last_scan_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES ('2', '6', 'jne', 'reg', '232342455635', 'null', 'null', '15000.00', 'null', 'pending', 'scan', 'null', 'null', 'null', 'null', 'null', '0.0000009', '0.0000014', 'Gudang JNE Semarang', '2026-11-18 20:40:26', 'null', '2026-11-18 20:37:43', '2026-11-19 15:21:09');
INSERT INTO `shipments` (`id`, `sale_id`, `courier`, `service`, `tracking_number`, `biteship_order_id`, `biteship_tracking_id`, `shipping_cost`, `shipping_eta`, `shipment_status`, `tracking_mode`, `live_tracking_url`, `driver_name`, `driver_plate`, `estimated_delivery_start`, `estimated_delivery_end`, `last_scan_latitude`, `last_scan_longitude`, `last_scan_location`, `last_scan_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES ('3', '7', 'jne', 'reg', 'WYB-1795076470803', '6afeb1760fefed00f4ef5446', 'q4if39DI9rh3l7LK1rlSFNPQ', '17000.00', '5-7 hari', 'delivered', 'scan', 'https://track.biteship.com/q4if39DI9rh3l7LK1rlSFNPQ?environment=development', 'John Doe', 'B 12345 ABC', '2026-11-19 15:21:00', '2026-11-19 15:21:00', 'null', 'null', 'Order has been delivered', '2026-11-19 22:06:43', '2026-12-08 01:05:09', '2026-11-19 14:46:25', '2026-12-08 01:05:09');
INSERT INTO `shipments` (`id`, `sale_id`, `courier`, `service`, `tracking_number`, `biteship_order_id`, `biteship_tracking_id`, `shipping_cost`, `shipping_eta`, `shipment_status`, `tracking_mode`, `live_tracking_url`, `driver_name`, `driver_plate`, `estimated_delivery_start`, `estimated_delivery_end`, `last_scan_latitude`, `last_scan_longitude`, `last_scan_location`, `last_scan_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES ('5', '9', 'jne', 'reg', 'SIM-RESI-9', 'sim-order-9', 'sim-track-9', '17000.00', '1-2 hari', 'picked', 'scan', 'null', 'null', 'null', '2026-11-21 17:27:30', '2026-11-21 17:27:30', 'null', 'null', 'Paket sudah diambil kurir di Gudang JNE Semarang', '2026-11-19 17:27:30', '2026-11-19 17:27:30', '2026-11-19 17:21:39', '2026-11-19 17:27:30');
INSERT INTO `shipments` (`id`, `sale_id`, `courier`, `service`, `tracking_number`, `biteship_order_id`, `biteship_tracking_id`, `shipping_cost`, `shipping_eta`, `shipment_status`, `tracking_mode`, `live_tracking_url`, `driver_name`, `driver_plate`, `estimated_delivery_start`, `estimated_delivery_end`, `last_scan_latitude`, `last_scan_longitude`, `last_scan_location`, `last_scan_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES ('6', '17', 'grab', 'instant', '123456789', 'null', 'null', '20000.00', '1-3 jam', 'pending', 'scan', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', 'null', '2026-11-20 10:30:29', '2026-11-20 10:30:29');

-- TABLE: stock_movements
CREATE TABLE `stock_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `variant_id` bigint unsigned DEFAULT NULL,
  `color` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` int NOT NULL,
  `stock_before` int NOT NULL,
  `stock_after` int NOT NULL,
  `ref_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `stock_movements_user_id_foreign` (`user_id`),
  KEY `stock_movements_product_id_created_at_index` (`product_id`,`created_at`),
  KEY `stock_movements_ref_type_ref_id_index` (`ref_type`,`ref_id`),
  KEY `stock_movements_type_index` (`type`),
  KEY `stock_movements_variant_id_foreign` (`variant_id`),
  CONSTRAINT `stock_movements_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_movements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `stock_movements_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('1', '1', 'null', 'null', 'null', 'sale', '-2', '24', '22', 'sale', '1', 'null', 'Pesanan online INV-20261116-0001', '2026-11-16 10:03:49', '2026-11-16 10:03:49');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('2', '4', 'null', 'null', 'null', 'sale', '-1', '9', '8', 'sale', '2', 'null', 'Pesanan online INV-20261117-0001', '2026-11-17 11:03:45', '2026-11-17 11:03:45');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('3', '4', 'null', 'null', 'null', 'sale', '-1', '8', '7', 'sale', '2', 'null', 'Pesanan online INV-20261117-0001', '2026-11-17 11:03:45', '2026-11-17 11:03:45');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('4', '4', 'null', 'null', 'null', 'sale', '-1', '7', '6', 'sale', '3', 'null', 'Pesanan online INV-20261117-0002', '2026-11-17 11:22:53', '2026-11-17 11:22:53');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('5', '7', 'null', 'null', 'null', 'sale', '-1', '20', '19', 'sale', '4', 'null', 'Pesanan online INV-20261117-0003', '2026-11-17 11:56:35', '2026-11-17 11:56:35');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('6', '7', 'null', 'null', 'null', 'sale', '-1', '19', '18', 'sale', '4', 'null', 'Pesanan online INV-20261117-0003', '2026-11-17 11:56:35', '2026-11-17 11:56:35');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('7', '1', 'null', 'null', 'null', 'sale', '-1', '22', '21', 'sale', '5', 'null', 'Pesanan online INV-20261117-0004', '2026-11-17 13:49:31', '2026-11-17 13:49:31');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('8', '5', 'null', 'null', 'null', 'sale', '-2', '15', '13', 'sale', '6', 'null', 'Pesanan online INV-20261118-0001', '2026-11-18 19:08:19', '2026-11-18 19:08:19');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('9', '4', 'null', 'null', 'null', 'sale', '-1', '6', '5', 'sale', '7', 'null', 'Pesanan online INV-20261119-0001', '2026-11-19 14:40:24', '2026-11-19 14:40:24');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('10', '10', 'null', 'Hitam', 'S', 'sale', '-1', '1', '0', 'sale', '10', 'null', 'Pesanan online INV-20261119-0002', '2026-11-19 19:39:05', '2026-11-19 19:39:05');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('11', '11', 'null', 'Hitam', 'S', 'sale', '-1', '1', '0', 'sale', '12', 'null', 'Pesanan online INV-20261119-0002', '2026-11-19 19:40:11', '2026-11-19 19:40:11');
INSERT INTO `stock_movements` (`id`, `product_id`, `variant_id`, `color`, `size`, `type`, `qty`, `stock_before`, `stock_after`, `ref_type`, `ref_id`, `user_id`, `note`, `created_at`, `updated_at`) VALUES ('12', '3', 'null', 'null', 'null', 'sale', '-1', '12', '11', 'sale', '17', 'null', 'Pesanan online INV-20261120-0001', '2026-11-20 10:20:15', '2026-11-20 10:20:15');

-- TABLE: subscribers
CREATE TABLE `subscribers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'homepage',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subscribers_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `subscribers` (`id`, `email`, `source`, `created_at`, `updated_at`) VALUES ('1', 'a***@gmail.com', 'homepage', '2026-11-16 09:55:24', '2026-11-16 09:55:24');

-- TABLE: suppliers
CREATE TABLE `suppliers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `suppliers_name_index` (`name`),
  KEY `suppliers_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: system_error_logs
CREATE TABLE `system_error_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `level` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `context` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `system_error_logs_level_index` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: users
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_google_id_unique` (`google_id`),
  KEY `users_role_index` (`role`),
  KEY `users_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `role`, `is_active`, `phone`, `last_login_at`, `created_at`, `updated_at`) VALUES ('2', 'Admin Toko Tabita', 'a***@tokotabita.test', 'null', 'null', '2026-11-12 22:11:46', '[REDACTED]', '[REDACTED]', 'admin', '1', 'null', '2026-12-08 00:48:12', '2026-11-12 22:11:46', '2026-12-08 00:48:12');
INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `role`, `is_active`, `phone`, `last_login_at`, `created_at`, `updated_at`) VALUES ('3', 'Retno Adwianti', 'o***@tokotabita.test', 'null', 'null', '2026-11-19 19:29:36', '[REDACTED]', '[REDACTED]', 'owner', '1', '0896***305', '2026-12-10 22:24:25', '2026-11-12 22:11:47', '2026-12-10 22:24:25');
INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `role`, `is_active`, `phone`, `last_login_at`, `created_at`, `updated_at`) VALUES ('7', 'Pembeli Simulasi', 's***@tokotabita.test', 'null', 'null', 'null', '[REDACTED]', '[REDACTED]', 'customer', '1', 'null', '2026-11-19 18:04:12', '2026-11-19 17:21:38', '2026-11-19 18:04:12');
INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `role`, `is_active`, `phone`, `last_login_at`, `created_at`, `updated_at`) VALUES ('11', 'Cart Verify', 'c***@tokotabita.test', 'null', 'null', 'null', '[REDACTED]', '[REDACTED]', 'customer', '1', 'null', '2026-11-19 19:30:13', '2026-11-19 19:30:00', '2026-11-19 19:30:13');
INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `role`, `is_active`, `phone`, `last_login_at`, `created_at`, `updated_at`) VALUES ('12', 'Pembeli Conc 1', 'c***@tokotabita.test', 'null', 'null', 'null', '[REDACTED]', '[REDACTED]', 'customer', '1', 'null', 'null', '2026-11-19 19:37:31', '2026-11-19 19:37:31');

-- TABLE: voucher_usages
CREATE TABLE `voucher_usages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `voucher_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `sale_id` bigint unsigned NOT NULL,
  `discount_amount` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `voucher_usages_voucher_id_sale_id_unique` (`voucher_id`,`sale_id`),
  KEY `voucher_usages_user_id_foreign` (`user_id`),
  KEY `voucher_usages_sale_id_foreign` (`sale_id`),
  KEY `voucher_usages_voucher_id_user_id_index` (`voucher_id`,`user_id`),
  CONSTRAINT `voucher_usages_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  CONSTRAINT `voucher_usages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `voucher_usages_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: vouchers
CREATE TABLE `vouchers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(15,2) NOT NULL,
  `min_order` decimal(15,2) NOT NULL DEFAULT '0.00',
  `max_discount` decimal(15,2) DEFAULT NULL,
  `quota` int unsigned DEFAULT NULL,
  `used_count` int unsigned NOT NULL DEFAULT '0',
  `per_user_limit` int unsigned NOT NULL DEFAULT '1',
  `starts_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vouchers_code_unique` (`code`),
  KEY `vouchers_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- TABLE: wishlists
CREATE TABLE `wishlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wishlists_user_id_product_id_unique` (`user_id`,`product_id`),
  KEY `wishlists_product_id_foreign` (`product_id`),
  CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


SET FOREIGN_KEY_CHECKS=1;