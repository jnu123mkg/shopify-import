<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('error_logs', function (Blueprint $table) {

            $table->id();


            $table->foreignId('upload_id')
                ->constrained()
                ->cascadeOnDelete();


            $table->foreignId('product_id')
                ->nullable()
                ->constrained()
                ->cascadeOnDelete();


            $table->string('error_type')
                ->nullable();


            $table->text('message');


            $table->json('payload')
                ->nullable();


            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('error_logs');
    }
};
