<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ErrorLog extends Model
{

    protected $fillable = [
        'upload_id',
        'product_id',
        'error_type',
        'message',
        'payload'
    ];


    protected $casts = [
        'payload'=>'array'
    ];

}
