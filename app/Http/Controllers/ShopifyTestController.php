<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Services\ShopifyService;

class ShopifyTestController extends Controller
{
    public function test(ShopifyService $shopify)
    {
        $query = <<<'GRAPHQL'
        {
            shop {
                name
                email
                myshopifyDomain
            }
        }
        GRAPHQL;


        $result = $shopify->query($query);


        return response()->json($result);
    }

    public function products(ShopifyService $shopify)
    {
        $query = <<<'GRAPHQL'
        query($id: ID!) {
            collection(id: $id) {
                id
                title
                products(first: 10) {
                    edges {
                        node {
                            id
                            title
                            handle
                            status
                            variants(first: 5) {
                                edges {
                                    node {
                                        id
                                        sku
                                        price
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        GRAPHQL;


        $variables = [
            'id' => 'gid://shopify/Collection/464337174767'
        ];


        $result = $shopify->query($query, $variables);


        return response()->json($result);
    }

    public function singleProduct()
    {
         $id = 'gid://shopify/Product/8939955192047';
        $query = <<<'GRAPHQL'
        query($id: ID!) {

            product(id: $id) {

                id
                title
                handle
                descriptionHtml
                status
                vendor
                productType
                tags

                variants(first: 5) {

                nodes {

                    id

                    title

                    

                    sku

                    barcode

                    price

                    compareAtPrice

                    taxable

                    inventoryPolicy

                    inventoryQuantity

                    inventoryItem {

                    id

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

                }
                featuredMedia{
                    id

                    alt
                    status
                    mediaContentType
                    preview{
                    
                        image {
                        
                            url
                            

                        }
                    }
                }

                

            }

            }
        GRAPHQL;


        $variables = [
            'id' => $id
        ];


        $result = app(ShopifyService::class)
            ->query($query, $variables);


        return response()->json($result);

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
            "query" => "sku:MDL-001"
        ];


        $response = app(ShopifyService::class)->query($query, $variables);


        $variants = $response['data']['productVariants']['edges'] ?? [];

        $arr=[];
        if (count($variants) > 0) {

            $arr = [
                'exists' => true,
                'product_id' => $variants[0]['node']['product']['id'],
                'variant_id' => $variants[0]['node']['id']
            ];
        }

        if($arr['exists']){
            
            return response()->json($arr);
        }
        return [
            'exists' => false
        ];
    }
}
