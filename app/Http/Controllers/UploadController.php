<?php

namespace App\Http\Controllers;

use App\Jobs\ImportProductsJob;
use App\Models\ImportRecord;
use Illuminate\Http\Request;

use App\Models\Upload;
use App\Models\Product;

use PhpOffice\PhpSpreadsheet\IOFactory;



class UploadController extends Controller
{

    public function dashboard()
    {
        $products = Product::with('importRecord','upload')->latest()->paginate(10);
        $summary = [

            'total' => Product::count(),

            'pending' => Product::where('status','pending')->count(),

            'processing' => Product::where('status','processing')->count(),

            'success' => Product::where('status','success')->count(),

            'failed' => Product::where('status','failed')->count(),

        ];
        return view('dashboard', compact('products', 'summary'));
    }
    public function index()
    {
        
        return view('uploadForm');
    }



    public function store(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:csv,xlsx'
        ]);


        // Save CSV File

        $file = $request->file('file');

        $path = $file->storeAs(
            'imports',
            time().'_'.$file->getClientOriginalName()
        );


        // Create Upload Record

        $upload = Upload::create([

            'file_name' => $file->getClientOriginalName(),

            'file_path' => $path,

            'status' => 'processing'

        ]);



        // Read CSV / Excel

        $fullPath = storage_path('app/public/' . $path);


        $spreadsheet = IOFactory::load($fullPath);

        $sheet = $spreadsheet->getActiveSheet();


        $rows = $sheet->toArray();



        // First row = Header

        $headers = array_shift($rows);



        $total = count($rows);



        $upload->update([
            'total_records' => $total
        ]);



        foreach ($rows as $row) {

            // Header + Row Mapping

            $data = array_combine($headers, $row);



            Product::create([


                'upload_id' => $upload->id,


                // Product Fields

                'handle' => $data['Handle'] ?? null,

                'title' => $data['Title'] ?? null,

                'body_html' => $data['Body HTML'] ?? null,

                'vendor' => $data['Vendor'] ?? null,

                'product_type' => $data['Product Type'] ?? null,

                'tags' => $data['Tags'] ?? null,

                'published' => ($data['Published'] ?? '') == 'TRUE',



                // Variant Fields

                'variant_sku' =>
                $data['Variant SKU'] ?? null,


                'variant_price' =>
                $data['Variant Price'] ?? 0,


                'variant_compare_at_price' =>
                $data['Variant Compare At Price'] ?? null,


                'variant_requires_shipping' => ($data['Variant Requires Shipping'] ?? '') == 'TRUE',


                'variant_taxable' => ($data['Variant Taxable'] ?? '') == 'TRUE',


                'variant_inventory_tracker' =>
                $data['Variant Inventory Tracker'] ?? null,


                'variant_inventory_qty' =>
                $data['Variant Inventory Qty'] ?? 0,


                'variant_inventory_policy' =>
                $data['Variant Inventory Policy'] ?? null,


                'variant_fulfillment_service' =>
                $data['Variant Fulfillment Service'] ?? null,


                'variant_weight' =>
                $data['Variant Weight'] ?? null,


                'variant_weight_unit' =>
                $data['Variant Weight Unit'] ?? null,



                // Image Fields

                'image_src' =>
                $data['Image Src'] ?? null,


                'image_position' =>
                $data['Image Position'] ?? null,


                'image_alt_text' =>
                $data['Image Alt Text'] ?? null,


                'status' => 'pending'

            ]);
        }

        ImportProductsJob::dispatch();

        return redirect('/upload')->with('success', 'CSV imported successfully. Total Products: '.$total);
    }
}
