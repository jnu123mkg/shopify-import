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

bash<br>
git clone https://github.com/jnu123mkg/shopify-import.git<br>

<code>cd shopify-import</code><br>
2. Install Dependencies<br>
<code>composer install</code>
<h3>3. Environment Configuration</h3>

Copy .env.example:<br>

cp .env.example .env<br>

Generate application key:<br>

<code>php artisan key:generate</code>

Update database credentials in .env:<br>

DB_CONNECTION=mysql<br>
DB_HOST=127.0.0.1<br>
DB_PORT=3306  Your ports (in this env set 3308)<br>
DB_DATABASE=shopify_import<br>
DB_USERNAME=root<br>
DB_PASSWORD=<br>

Add Shopify API configuration:<br>

SHOPIFY_STORE_DOMAIN=your-store.myshopify.com<br>
SHOPIFY_ACCESS_TOKEN=your-access-token<br>
SHOPIFY_API_VERSION=2026-07<br>
<h3>4. Database Setup</h3>

Create database:<br>

shopify_import<br>

Run migrations:<br>

<code>php artisan migrate</code>
<h3>5. Start Application</h3>

Run Laravel server:<br>

php artisan serve<br>

Application will be available at:<br>

http://127.0.0.1:8000<br>
Implementation Overview<br>
Product Import Flow<br>
User uploads CSV file.<br>
<b>Find CSV Formate with data  public/shopify-products-csv.csv </b><br>
https://github.com/jnu123mkg/shopify-import/tree/main/public/shopify-products-csv.csv <br>
Database Sql file   public/shopify_import.sql
https://github.com/jnu123mkg/shopify-import/tree/main/public/shopify_import.sql <br>
System stores upload information.<br>
CSV rows are processed.<br>
Before creating a Shopify product, SKU availability is checked.<br>
If SKU exists:<br>
Existing Shopify product is updated.<br>
If SKU does not exist:<br>
New Shopify product is created.<br>
Import records are stored for tracking.<br>


###  Queue Worker 
Jobs and Queues
● Implementd Laravel queue system for background processing

<code>php artisan queue:work</code>

<h2>Full laravel command use for run project</h2>

<code>
composer install<br>

cp .env.example .env<br>

php artisan key:generate<br>

php artisan migrate<br>

php artisan storage:link<br>

php artisan serve<br>
</code>

<h2>Design Decisions / Assumptions</h2>
<h3>SKU Based Product Matching</h3>

SKU is considered the unique identifier for products.<br>

Before creating a new Shopify product:<br>

System searches Shopify product variants using SKU.<br>
Existing SKU returns update flow.<br>
New SKU returns create flow.<br>
<h3>Shopify API</h3>

Shopify GraphQL Admin API is used instead of REST API because it provides better support for product mutations and querying.

<h3>Error Handling</h3>

All Shopify API errors and failed imports are logged.<br>

Failed records do not stop the complete import process.<br>

<h3>Batch Processing</h3>

CSV records are processed in chunks to handle large files efficiently.<br>