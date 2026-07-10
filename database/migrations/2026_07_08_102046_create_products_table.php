<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('products', function (Blueprint $table) {

            $table->id();

            // Upload reference
            $table->foreignId('upload_id')
                  ->constrained();
                  

            // Shopify CSV Product Fields

            $table->string('handle')->nullable();

            $table->string('title');

            $table->longText('body_html')->nullable();

            $table->string('vendor')->nullable();

            $table->string('product_type')->nullable();

            $table->text('tags')->nullable();

            $table->boolean('published')
                  ->default(false);



            // Variant Fields

            $table->string('variant_sku')
                  ->nullable();

            $table->decimal('variant_price',10,2)
                  ->nullable();

            $table->decimal('variant_compare_at_price',10,2)
                  ->nullable();


            $table->boolean('variant_requires_shipping')
                  ->default(true);


            $table->boolean('variant_taxable')
                  ->default(true);


            $table->string('variant_inventory_tracker')
                  ->nullable();


            $table->integer('variant_inventory_qty')
                  ->default(0);


            $table->string('variant_inventory_policy')
                  ->nullable();


            $table->string('variant_fulfillment_service')
                  ->nullable();


            $table->decimal('variant_weight',8,2)
                  ->nullable();


            $table->string('variant_weight_unit')
                  ->nullable();



            // Image Fields

            $table->text('image_src')
                  ->nullable();


            $table->integer('image_position')
                  ->nullable();


            $table->text('image_alt_text')
                  ->nullable();



            // Shopify Response

            $table->string('shopify_product_id')
                  ->nullable();


            $table->enum('status',[
                'pending',
                'processing',
                'success',
                'failed'
            ])->default('pending');


            $table->text('error_message')
                  ->nullable();


            $table->timestamps();

        });
    }


    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};