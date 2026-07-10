<?php

namespace App\Jobs;

use App\Models\ErrorLog;
use App\Models\ImportRecord;
use App\Models\Product;
use App\Services\ShopifyService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;

class ImportProductsJob implements ShouldQueue
{
    use Queueable;

    /**
     * Create a new job instance.
     */
    public function __construct()
    {
        //
    }

    /**
     * Execute the job.
     */

    public function handle(ShopifyService $shopify)
    {
        $locationId = $shopify->getLocationId();
        Product::where('status', 'pending')
            ->orderBy('id')
            ->chunk(10, function ($products) use ($shopify, $locationId) {


                foreach ($products as $product) {

                    try {

                        $duplicate = $shopify->checkProductBySku($product->variant_sku);


                        if ($duplicate['exists']) {

Log::info('update new product:' . $duplicate['product_id']);
                            // Product already available
                            $shopifyProduct =$shopify->updateProduct(
                                $duplicate['product_id'],$product
                            );
                            
                        } else {

                            Log::info('Creating new product:' . $duplicate['product_id']);
                            // New Product
                            $shopifyProduct = $shopify->createProduct($product);
                        }
                        $product->update([
                            'status' => 'processing'
                        ]);



                        

                        $shopifyProductId =
                            $shopifyProduct['id'];

                        $variant = $shopifyProduct['variants']['nodes'][0];
                        $variantId = $variant['id'];
                        $inventoryItemId = $variant['inventoryItem']['id'];

                        $updateVariantResponse = $shopify->updateVariant($shopifyProductId, $variantId, $product);
                        $shopify->setInventory($inventoryItemId, $locationId, $product->variant_inventory_qty);

                        // Variant Create
                        /*
                        $variantResponse =
                            $shopify->createVariant(
                                $shopifyProductId,
                                $product
                            );
                        */


                        // Image Upload

                        $imageResponse =
                            $shopify->createImage(
                                $shopifyProductId,
                                $product
                            );




                        $product->update([

                            'shopify_product_id' => $shopifyProductId,

                            'status' => 'success'

                        ]);




                        ImportRecord::create([

                            'upload_id' => $product->upload_id,

                            'product_id' => $product->id,

                            'shopify_response' => [

                                'product' => $shopifyProduct,

                                'updateVariant' => $updateVariantResponse,

                                'image' => $imageResponse

                            ],

                            'status' => 'success'

                        ]);
                    } catch (\Exception $e) {

                        $message = $e->getMessage();
                        $data = json_decode($message, true);
                        $errorMessage = $data[0]['message'] ?? $message;
                        log::error('Error importing product: ' . $errorMessage, [
                            'product_id' => $product->id,
                            'exception' => $e
                        ]);
                        $product->update([

                            'status' => 'failed',

                            'error_message' => $errorMessage

                        ]);



                        ErrorLog::create([

                            'upload_id' => $product->upload_id,

                            'product_id' => $product->id,

                            'error_type' => 'SHOPIFY_IMPORT',

                            'message' => $e->getMessage(),

                            'payload' => $product->toArray()

                        ]);
                    }
                }
            });
    }
}
