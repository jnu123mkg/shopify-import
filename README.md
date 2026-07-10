# Shopify Product Import System

## Overview

This project is a Laravel-based application that imports product data from CSV files and synchronizes products with Shopify using Shopify GraphQL API.

The application supports:

- CSV product import
- Product creation in Shopify
- Existing product detection using SKU
- Product update when SKU already exists
- Import history tracking
- Upload tracking
- Product listing with import details
- Error logging for failed imports


## Tech Stack

- PHP 8.2+
- Laravel 12
- MySQL / MariaDB
- Shopify GraphQL API
- Laravel Eloquent ORM
- PhpSpreadsheet (CSV processing)


# Setup Instructions

## 1. Clone Repository

bash
git clone https://github.com/your-username/shopify-import.git

cd shopify-import
2. Install Dependencies
composer install
<h3>3. Environment Configuration</h3>

Copy .env.example:

cp .env.example .env

Generate application key:

php artisan key:generate

Update database credentials in .env:

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=shopify_import
DB_USERNAME=root
DB_PASSWORD=

Add Shopify API configuration:

SHOPIFY_STORE_DOMAIN=your-store.myshopify.com
SHOPIFY_ACCESS_TOKEN=your-access-token
SHOPIFY_API_VERSION=2025-01
<h3>4. Database Setup</h3>

Create database:

shopify_import

Run migrations:

php artisan migrate
<h3>5. Start Application</h3>

Run Laravel server:

php artisan serve

Application will be available at:

http://127.0.0.1:8000
Implementation Overview
Product Import Flow
User uploads CSV file.
System stores upload information.
CSV rows are processed.
Before creating a Shopify product, SKU availability is checked.
If SKU exists:
Existing Shopify product is updated.
If SKU does not exist:
New Shopify product is created.
Import records are stored for tracking.


<h2>Design Decisions / Assumptions</h2>
<h3>SKU Based Product Matching</h3>

SKU is considered the unique identifier for products.

Before creating a new Shopify product:

System searches Shopify product variants using SKU.
Existing SKU returns update flow.
New SKU returns create flow.
<h3>Shopify API</h3>

Shopify GraphQL Admin API is used instead of REST API because it provides better support for product mutations and querying.

<h3>Error Handling</h3>

All Shopify API errors and failed imports are logged.

Failed records do not stop the complete import process.

<h3>Batch Processing</h3>

CSV records are processed in chunks to handle large files efficiently.c