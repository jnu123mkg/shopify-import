<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ShopifyTestController;
use App\Http\Controllers\UploadController;


Route::get('/', [UploadController::class, 'dashboard'])->name('dashboard');
Route::get('/shopify-test', [ShopifyTestController::class, 'test']);
Route::get('/shopify-products', [ShopifyTestController::class, 'products']);
Route::get('/shopify-product',[ShopifyTestController::class,'singleProduct']);

Route::get('/upload', [UploadController::class, 'index'])->name('upload');

Route::post('/upload', [UploadController::class, 'store']);
