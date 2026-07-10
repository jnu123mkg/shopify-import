<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

class ShopifyService
{
    public function query($query, $variables = null)
    {
        $url = config('app.store_url')
            . '/admin/api/'
            . config('app.api_version')
            . '/graphql.json';


        $body = [
            'query' => $query,
        ];


        if (!empty($variables)) {
            $body['variables'] = $variables;
        }


        $response = Http::withHeaders([
            'X-Shopify-Access-Token' => config('app.access_token'),
            'Content-Type' => 'application/json',
        ])->post($url, $body);


        return $response->json();
    }

    public function getLocationId()
    {
        $query = <<<'GRAPHQL'
            query getLocations {

                locations(first: 10) {

                    nodes {

                        id

                        name

                        isActive

                    }

                }

            }
            GRAPHQL;

        $response = $this->query($query);



        if (isset($response['errors'])) {

            throw new \Exception(
                json_encode($response['errors'])
            );
        }

        $locations = $response['data']['locations']['nodes'] ?? [];

        if (empty($locations)) {

            throw new \Exception(
                'No Shopify location found.'
            );
        }

        foreach ($locations as $location) {

            if (!empty($location['isActive'])) {

                return $location['id'];
            }
        }

        throw new \Exception(
            'No active Shopify location found.'
        );
    }

    public function checkProductBySku($sku)
    {
        $query = <<<'GRAPHQL'
        query($query:String!) {
            productVariants(first: 1, query:$query) {
                edges {
                    node {
                        id
                        sku
                        product {
                            id
                            title
                        }
                    }
                }
            }
        }
        GRAPHQL;


        $variables = [
            "query" => "sku:$sku"
        ];


        $response = $this->query($query, $variables);


        $variants = $response['data']['productVariants']['edges'] ?? [];


        if (count($variants) > 0) {

            return [
                'exists' => true,
                'product_id' => $variants[0]['node']['product']['id'],
                'variant_id' => $variants[0]['node']['id']
            ];
        }


        return [
            'exists' => false
        ];
    }

    public function createProduct($product)
    {

        $query = <<<'GRAPHQL'
    mutation productCreate($input: ProductInput!) {

        productCreate(input:$input){

            product{
                id
                title
                variants(first:1){

                    nodes{

                        id

                        inventoryItem{

                            id

                        }

                    }

                }
            }

            userErrors{
                field
                message
            }
        }
    }
    GRAPHQL;


        $variables = [

            "input" => [

                "title" => $product->title,

                "handle" => $product->handle,

                "descriptionHtml" => $product->body_html,

                "vendor" => $product->vendor,

                "productType" => $product->product_type,


                "tags" => $product->tags
                    ? explode(',', $product->tags)
                    : [],


                "status" => $product->published
                    ? "ACTIVE"
                    : "DRAFT"

            ]

        ];


        $response = $this->query(
            $query,
            $variables
        );

        $errors =
            $response['data']['productCreate']['userErrors'] ?? [];


        if (count($errors)) {

            throw new \Exception(
                json_encode($errors)
            );
        }


        return $response['data']['productCreate']['product'] ?? null;
    }

    public function updateProduct($productId, $data)
    {


        $query = <<<'GRAPHQL'
        mutation productUpdate($input: ProductInput!) {

            productUpdate(input:$input) {

                product{
                    id
                    title
                    variants(first:1){

                        nodes{

                            id

                            inventoryItem{

                                id

                            }

                        }

                    }
                }

                userErrors {
                    field
                    message
                }
            }
        }
        GRAPHQL;


        $variables = [

            "input" => [

                "id" => $productId,

                "title" => $data['title'],

                "descriptionHtml" => $data['description'] ?? '',

                "vendor" => $data['vendor'] ?? '',

                "productType" => $data['product_type'] ?? ''

            ]

        ];


        $response = $this->query(
            $query,
            $variables
        );


        $errors = $response['data']['productUpdate']['userErrors'] ?? [];


        if (count($errors)) {

            throw new \Exception(
                json_encode($errors)
            );
        }


        return $response['data']['productUpdate']['product'];
    }

    public function createVariant($shopifyProductId, $product)
    {

        $query = <<<'GRAPHQL'
            mutation productVariantsBulkCreate(
              $productId: ID!,
              $variants: [ProductVariantsBulkInput!]!
            ) {
              productVariantsBulkCreate(
                productId: $productId,
                variants: $variants
              ) {

                productVariants {

                  id

                  price

                  compareAtPrice

                  inventoryItem {
                    id
                    sku
                    tracked
                    requiresShipping
                  }

                }

                userErrors {
                  field
                  message
                }

              }
            }

            GRAPHQL;



        $variables = [


            "productId" => $shopifyProductId,


            "variants" => [

                [

                    "sku" => $product->variant_sku,


                    "price" => (string)$product->variant_price,


                    "compareAtPrice" =>

                    $product->variant_compare_at_price
                        ?
                        (string)$product->variant_compare_at_price
                        :
                        null,


                    "inventoryPolicy" =>

                    $product->variant_inventory_policy
                        ?
                        strtoupper($product->variant_inventory_policy)
                        :
                        "DENY"

                ]

            ]

        ];



        $response = $this->query(
            $query,
            $variables
        );



        $errors =
            $response['data']['productVariantsBulkCreate']['userErrors'] ?? [];



        if (count($errors)) {

            throw new \Exception(
                json_encode($errors)
            );
        }



        return $response;
    }

    public function updateVariant($shopifyProductId, $variantId, $product)
    {
        $query = <<<'GRAPHQL'
            mutation productVariantsBulkUpdate(
                $productId: ID!,
                $variants: [ProductVariantsBulkInput!]!
            ) {
                productVariantsBulkUpdate(
                    productId: $productId,
                    variants: $variants
                ) {

                    productVariants {

                        id

                        price

                        compareAtPrice

                        taxable

                        inventoryPolicy

                        inventoryItem {

                            id

                            sku

                            tracked

                            requiresShipping

                            measurement {

                                weight {

                                    value

                                    unit

                                }

                            }

                        }

                    }

                    userErrors {

                        field

                        message

                    }

                }
            }
            GRAPHQL;
        if (strtolower($product->variant_weight_unit) == 'kg') {
            $product->variant_weight_unit = 'KILOGRAMS';
        }

        $variables = [

            "productId" => $shopifyProductId,

            "variants" => [

                [

                    "id" => $variantId,

                    "price" => (string) $product->variant_price,

                    "published" => (bool) $product->published,

                    "compareAtPrice" => $product->variant_compare_at_price
                        ? (string) $product->variant_compare_at_price
                        : null,

                    "taxable" => (bool) $product->variant_taxable,

                    "inventoryPolicy" => $product->variant_inventory_policy
                        ? strtoupper($product->variant_inventory_policy)
                        : "DENY",

                    "inventoryItem" => [

                        "sku" => $product->variant_sku,

                        "tracked" => strtolower($product->variant_inventory_tracker) === "shopify",

                        "requiresShipping" => (bool) $product->variant_requires_shipping,

                        "measurement" => [

                            "weight" => [

                                "value" => (float) $product->variant_weight,

                                "unit" => strtoupper($product->variant_weight_unit)

                            ]

                        ]

                    ]
                ]

            ]

        ];

        $response = $this->query($query, $variables);



        if (isset($response['errors'])) {
            throw new \Exception(json_encode($response['errors']));
        }

        $errors = $response['data']['productVariantsBulkUpdate']['userErrors'] ?? [];

        if (!empty($errors)) {
            throw new \Exception(json_encode($errors));
        }

        return $response['data']['productVariantsBulkUpdate']['productVariants'][0];
    }

    public function setInventory($inventoryItemId, $locationId, $quantity)
    {
        $query = <<<'GRAPHQL'
            mutation inventoryAdjustQuantities(
                $input: InventoryAdjustQuantitiesInput!,
                $idempotencyKey: String!
            ) {

                inventoryAdjustQuantities(input: $input)
                @idempotent(key: $idempotencyKey) {

                    inventoryAdjustmentGroup {

                        createdAt

                        reason

                        referenceDocumentUri

                        changes {

                            name

                            delta

                        }

                    }

                    userErrors {

                        field

                        message

                    }

                }

            }
            GRAPHQL;



        $variables = [

            "idempotencyKey" => (string) Str::uuid(),

            "input" => [

                "name" => "available",

                "reason" => "correction",

                "referenceDocumentUri" => "gid://laravel-import/inventory/" . $inventoryItemId,

                "changes" => [

                    [

                        "inventoryItemId" => $inventoryItemId,

                        "locationId" => $locationId,

                        "delta" => (int)$quantity,

                        "changeFromQuantity" => null

                    ]

                ]

            ]

        ];

        $response = $this->query($query, $variables);



        if (isset($response['errors'])) {

            throw new \Exception(
                json_encode($response['errors'])
            );
        }

        $errors = $response['data']['inventoryAdjustQuantities']['userErrors'] ?? [];

        if (!empty($errors)) {

            throw new \Exception(
                json_encode($errors)
            );
        }

        return $response['data']['inventoryAdjustQuantities'];
    }
    public function createImage($shopifyProductId, $product)
    {

        if (!$product->image_src) {

            return null;
        }


        $query = <<<'GRAPHQL'

    mutation productCreateMedia(
        $productId:ID!,
        $media:[CreateMediaInput!]!
    ){

        productCreateMedia(
            productId:$productId,
            media:$media
        ){

            media{
                id
            }

            mediaUserErrors{
                message
            }

        }

    }

    GRAPHQL;



        $variables = [


            "productId" => $shopifyProductId,


            "media" => [

                [

                    "originalSource" => $product->image_src,


                    "alt" => $product->image_alt_text,


                    "mediaContentType" => "IMAGE"

                ]

            ]

        ];



        $response = $this->query(
            $query,
            $variables
        );



        $errors =
            $response['data']['productCreateMedia']['mediaUserErrors'] ?? [];



        if (count($errors)) {

            throw new \Exception(
                json_encode($errors)
            );
        }



        return $response;
    }
}
