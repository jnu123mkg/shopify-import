-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Jul 10, 2026 at 07:56 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopify_import`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `error_logs`
--

CREATE TABLE `error_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upload_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `error_type` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `import_records`
--

CREATE TABLE `import_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upload_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `shopify_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`shopify_response`)),
  `status` enum('success','failed') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `import_records`
--

INSERT INTO `import_records` (`id`, `upload_id`, `product_id`, `shopify_response`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939955192047\",\"title\":\"Modern Desk Lamp\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394292109551\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495264465135\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394292109551\",\"price\":\"39.99\",\"compareAtPrice\":\"49.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495264465135\",\"sku\":\"MDL-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":1.2,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491624501487\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:08:39', '2026-07-09 10:08:39'),
(2, 1, 2, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958599919\",\"title\":\"Ergonomic Office Chair\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318029039\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290384623\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318029039\",\"price\":\"189.99\",\"compareAtPrice\":\"229.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290384623\",\"sku\":\"EOC-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":15.5,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491624796399\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:08:45', '2026-07-09 10:08:45'),
(3, 1, 3, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958632687\",\"title\":\"Wireless Bluetooth Speaker\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318061807\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290417391\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318061807\",\"price\":\"79.99\",\"compareAtPrice\":\"99.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290417391\",\"sku\":\"WBS-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.5,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491625550063\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:08:52', '2026-07-09 10:08:52'),
(4, 1, 4, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958665455\",\"title\":\"Premium Yoga Mat\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318094575\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290450159\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318094575\",\"price\":\"45.99\",\"compareAtPrice\":\"59.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290450159\",\"sku\":\"PYM-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":1.8,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491625582831\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:08:57', '2026-07-09 10:08:57'),
(5, 1, 5, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958698223\",\"title\":\"Stainless Steel Water Bottle\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318127343\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290482927\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318127343\",\"price\":\"24.99\",\"compareAtPrice\":\"29.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290482927\",\"sku\":\"SSWB-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.35,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491625648367\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:02', '2026-07-09 10:09:02'),
(6, 1, 6, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958730991\",\"title\":\"Handcrafted Ceramic Mug\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318160111\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290515695\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318160111\",\"price\":\"18.99\",\"compareAtPrice\":\"24.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290515695\",\"sku\":\"HCM-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.4,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491625877743\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:08', '2026-07-09 10:09:08'),
(7, 1, 7, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958763759\",\"title\":\"Organic Cotton T-Shirt\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318192879\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290548463\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318192879\",\"price\":\"29.99\",\"compareAtPrice\":\"34.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290548463\",\"sku\":\"OCTS-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.2,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491625910511\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:13', '2026-07-09 10:09:13'),
(8, 1, 8, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958796527\",\"title\":\"Smart Fitness Tracker\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318225647\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290581231\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318225647\",\"price\":\"89.99\",\"compareAtPrice\":\"109.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290581231\",\"sku\":\"SFT-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.05,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491626303727\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:18', '2026-07-09 10:09:18'),
(9, 1, 9, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958829295\",\"title\":\"Premium Coffee Beans\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318258415\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290613999\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318258415\",\"price\":\"14.99\",\"compareAtPrice\":\"17.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290613999\",\"sku\":\"PCB-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.25,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491626336495\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:23', '2026-07-09 10:09:23'),
(10, 1, 10, '{\"product\":{\"id\":\"gid:\\/\\/shopify\\/Product\\/8939958862063\",\"title\":\"Minimalist Wall Clock\",\"variants\":{\"nodes\":[{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318291183\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290646767\"}}]}},\"updateVariant\":{\"id\":\"gid:\\/\\/shopify\\/ProductVariant\\/46394318291183\",\"price\":\"49.99\",\"compareAtPrice\":\"59.99\",\"taxable\":true,\"inventoryPolicy\":\"DENY\",\"inventoryItem\":{\"id\":\"gid:\\/\\/shopify\\/InventoryItem\\/48495290646767\",\"sku\":\"MWC-001\",\"tracked\":true,\"requiresShipping\":true,\"measurement\":{\"weight\":{\"value\":0.8,\"unit\":\"KILOGRAMS\"}}}},\"image\":{\"data\":{\"productCreateMedia\":{\"media\":[{\"id\":\"gid:\\/\\/shopify\\/MediaImage\\/39491626828015\"}],\"mediaUserErrors\":[]}},\"extensions\":{\"cost\":{\"requestedQueryCost\":20,\"actualQueryCost\":20,\"throttleStatus\":{\"maximumAvailable\":2000,\"currentlyAvailable\":1980,\"restoreRate\":100}}}}}', 'success', '2026-07-09 10:09:30', '2026-07-09 10:09:30');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_07_08_101817_create_imported_uploads_table', 1),
(5, '2026_07_08_102046_create_products_table', 1),
(6, '2026_07_08_102240_create_import_records_table', 1),
(7, '2026_07_08_102349_create_error_logs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upload_id` bigint(20) UNSIGNED NOT NULL,
  `handle` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `body_html` longtext DEFAULT NULL,
  `vendor` varchar(255) DEFAULT NULL,
  `product_type` varchar(255) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `published` tinyint(1) NOT NULL DEFAULT 0,
  `variant_sku` varchar(255) DEFAULT NULL,
  `variant_price` decimal(10,2) DEFAULT NULL,
  `variant_compare_at_price` decimal(10,2) DEFAULT NULL,
  `variant_requires_shipping` tinyint(1) NOT NULL DEFAULT 1,
  `variant_taxable` tinyint(1) NOT NULL DEFAULT 1,
  `variant_inventory_tracker` varchar(255) DEFAULT NULL,
  `variant_inventory_qty` int(11) NOT NULL DEFAULT 0,
  `variant_inventory_policy` varchar(255) DEFAULT NULL,
  `variant_fulfillment_service` varchar(255) DEFAULT NULL,
  `variant_weight` decimal(8,2) DEFAULT NULL,
  `variant_weight_unit` varchar(255) DEFAULT NULL,
  `image_src` text DEFAULT NULL,
  `image_position` int(11) DEFAULT NULL,
  `image_alt_text` text DEFAULT NULL,
  `shopify_product_id` varchar(255) DEFAULT NULL,
  `status` enum('pending','processing','success','failed') NOT NULL DEFAULT 'pending',
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `upload_id`, `handle`, `title`, `body_html`, `vendor`, `product_type`, `tags`, `published`, `variant_sku`, `variant_price`, `variant_compare_at_price`, `variant_requires_shipping`, `variant_taxable`, `variant_inventory_tracker`, `variant_inventory_qty`, `variant_inventory_policy`, `variant_fulfillment_service`, `variant_weight`, `variant_weight_unit`, `image_src`, `image_position`, `image_alt_text`, `shopify_product_id`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(1, 1, 'modern-desk-lamp', 'Modern Desk Lamp', '<p>A sleek and contemporary desk lamp with adjustable brightness settings. Perfect for your home office.</p>', 'LightCraft', 'Lighting', 'desk,lamp,office,modern', 1, 'MDL-001', 39.99, 49.99, 1, 1, 'shopify', 25, 'deny', 'manual', 1.20, 'KILOGRAMS', 'https://images.unsplash.com/photo-1589003077984-894e133dabab', 1, 'Modern desk lamp with adjustable arm', 'gid://shopify/Product/8939955192047', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:08:39'),
(2, 1, 'ergonomic-office-chair', 'Ergonomic Office Chair', '<p>Premium ergonomic office chair with lumbar support and adjustable height. Designed for maximum comfort during long work hours.</p>', 'ComfortSeating', 'Furniture', 'chair,office,ergonomic,furniture', 1, 'EOC-001', 189.99, 229.99, 1, 1, 'shopify', 12, 'deny', 'manual', 15.50, 'KILOGRAMS', 'https://images.unsplash.com/photo-1505797149-35ebcb016d74', 1, 'Ergonomic office chair with mesh back', 'gid://shopify/Product/8939958599919', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:08:45'),
(3, 1, 'wireless-bluetooth-speaker', 'Wireless Bluetooth Speaker', '<p>Portable Bluetooth speaker with superior sound quality and 12-hour battery life. Waterproof design makes it perfect for outdoor use.</p>', 'SoundWave', 'Electronics', 'speaker,bluetooth,wireless,audio', 1, 'WBS-001', 79.99, 99.99, 1, 1, 'shopify', 30, 'deny', 'manual', 0.50, 'KILOGRAMS', 'https://images.unsplash.com/photo-1589003077984-894e133dabab', 1, 'Portable Bluetooth speaker', 'gid://shopify/Product/8939958632687', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:08:51'),
(4, 1, 'premium-yoga-mat', 'Premium Yoga Mat', '<p>Extra thick yoga mat made from eco-friendly materials. Non-slip surface provides excellent grip during practice.</p>', 'ZenFitness', 'Fitness', 'yoga,mat,fitness,exercise', 1, 'PYM-001', 45.99, 59.99, 1, 1, 'shopify', 40, 'deny', 'manual', 1.80, 'KILOGRAMS', 'https://images.unsplash.com/photo-1518611012118-696072aa579a', 1, 'Premium yoga mat', 'gid://shopify/Product/8939958665455', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:08:57'),
(5, 1, 'stainless-steel-water-bottle', 'Stainless Steel Water Bottle', '<p>Double-walled insulated water bottle that keeps drinks cold for 24 hours or hot for 12 hours. BPA-free and environmentally friendly.</p>', 'EcoHydrate', 'Kitchen', 'water bottle,stainless steel,eco-friendly,hydration', 1, 'SSWB-001', 24.99, 29.99, 1, 1, 'shopify', 50, 'deny', 'manual', 0.35, 'KILOGRAMS', 'https://images.unsplash.com/photo-1602143407151-7111542de6e8', 1, 'Stainless steel water bottle', 'gid://shopify/Product/8939958698223', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:02'),
(6, 1, 'handcrafted-ceramic-mug', 'Handcrafted Ceramic Mug', '<p>Artisan-made ceramic mug, perfect for your morning coffee or tea. Each piece is unique with slight variations in the glaze.</p>', 'ArtisanWares', 'Kitchen', 'mug,ceramic,handcrafted,coffee', 1, 'HCM-001', 18.99, 24.99, 1, 1, 'shopify', 20, 'deny', 'manual', 0.40, 'KILOGRAMS', 'https://images.unsplash.com/photo-1577937927533-addefece22c3', 1, 'Handcrafted ceramic mug', 'gid://shopify/Product/8939958730991', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:08'),
(7, 1, 'organic-cotton-t-shirt', 'Organic Cotton T-Shirt', '<p>Ultra-soft organic cotton t-shirt. Ethically sourced and manufactured. Classic fit suitable for everyday wear.</p>', 'EcoClothing', 'Apparel', 't-shirt,organic,cotton,clothing', 1, 'OCTS-001', 29.99, 34.99, 1, 1, 'shopify', 30, 'deny', 'manual', 0.20, 'KILOGRAMS', 'https://images.unsplash.com/photo-1581655353564-df123a1eb820', 1, 'Organic cotton t-shirt', 'gid://shopify/Product/8939958763759', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:13'),
(8, 1, 'smart-fitness-tracker', 'Smart Fitness Tracker', '<p>Advanced fitness tracker with heart rate monitoring, sleep tracking, and smartphone notifications. Water-resistant design for all-day wear.</p>', 'TechFit', 'Electronics', 'fitness,tracker,smartwatch,health', 1, 'SFT-001', 89.99, 109.99, 1, 1, 'shopify', 15, 'deny', 'manual', 0.05, 'KILOGRAMS', 'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6', 1, 'Smart fitness tracker', 'gid://shopify/Product/8939958796527', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:18'),
(9, 1, 'premium-coffee-beans', 'Premium Coffee Beans', '<p>Freshly roasted specialty coffee beans sourced from sustainable farms. Rich flavor profile with notes of chocolate and caramel.</p>', 'BeanMaster', 'Food', 'coffee,beans,organic,gourmet', 1, 'PCB-001', 14.99, 17.99, 1, 1, 'shopify', 50, 'deny', 'manual', 0.25, 'KILOGRAMS', 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e', 1, 'Premium coffee beans package', 'gid://shopify/Product/8939958829295', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:23'),
(10, 1, 'minimalist-wall-clock', 'Minimalist Wall Clock', '<p>Elegant wall clock with a minimalist design. Silent movement ensures no ticking noise. Perfect for any modern interior.</p>', 'ModernDecor', 'Home Decor', 'clock,wall,minimalist,home decor', 1, 'MWC-001', 49.99, 59.99, 1, 1, 'shopify', 18, 'deny', 'manual', 0.80, 'KILOGRAMS', 'https://images.unsplash.com/photo-1507985622960-4ce3dce7c7a9', 1, 'Minimalist wall clock', 'gid://shopify/Product/8939958862063', 'success', NULL, '2026-07-09 10:08:00', '2026-07-09 10:09:30');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('1nxYYMCZctjLpEPIJ0wiEAyz0xOAlUoIjPinQe9Z', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36 Edg/150.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTFiRmNVd01peUVpQkZucjlZMlo3TlIybkdIQmNuQmRZOXV5VURHeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1783657182),
('U7Pjx90D8ODD8m2RHhfH6bA8K1tVyc75ktSTf9nI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36 Edg/150.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlRZZTkzM3F1ajFjcmE4N3lPT3lIeUx5aHhYYVUxdmw3Qk56c0xHMCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO319', 1783611979);

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `total_records` int(11) NOT NULL DEFAULT 0,
  `processed_records` int(11) NOT NULL DEFAULT 0,
  `success_records` int(11) NOT NULL DEFAULT 0,
  `failed_records` int(11) NOT NULL DEFAULT 0,
  `status` enum('pending','processing','completed','failed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `uploads`
--

INSERT INTO `uploads` (`id`, `file_name`, `file_path`, `total_records`, `processed_records`, `success_records`, `failed_records`, `status`, `created_at`, `updated_at`) VALUES
(1, 'shopify-products-csv.csv', 'imports/1783611480_shopify-products-csv.csv', 10, 0, 0, 0, 'processing', '2026-07-09 10:08:00', '2026-07-09 10:08:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2026-07-08 08:46:54', '$2y$12$hk7gC1cLHuMo80KTMw2tTuWMnMvkzoNC3AOdgvCUOzBsGA5Z6ww8a', 'dkyKQ4wRmA', '2026-07-08 08:46:54', '2026-07-08 08:46:54');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `error_logs`
--
ALTER TABLE `error_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `error_logs_upload_id_foreign` (`upload_id`),
  ADD KEY `error_logs_product_id_foreign` (`product_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `import_records`
--
ALTER TABLE `import_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `import_records_upload_id_foreign` (`upload_id`),
  ADD KEY `import_records_product_id_foreign` (`product_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_upload_id_foreign` (`upload_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `error_logs`
--
ALTER TABLE `error_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `import_records`
--
ALTER TABLE `import_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `error_logs`
--
ALTER TABLE `error_logs`
  ADD CONSTRAINT `error_logs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `error_logs_upload_id_foreign` FOREIGN KEY (`upload_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `import_records`
--
ALTER TABLE `import_records`
  ADD CONSTRAINT `import_records_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `import_records_upload_id_foreign` FOREIGN KEY (`upload_id`) REFERENCES `uploads` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_upload_id_foreign` FOREIGN KEY (`upload_id`) REFERENCES `uploads` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
