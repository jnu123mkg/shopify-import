<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ImportRecord extends Model
{

    protected $fillable = [
        'upload_id',
        'product_id',
        'shopify_response',
        'status'
    ];


    protected $casts = [
        'shopify_response'=>'array'
    ];


    public function upload()
    {
        return $this->belongsTo(Upload::class);
    }


    public function product()
    {
        return $this->belongsTo(Product::class);
    }

}
