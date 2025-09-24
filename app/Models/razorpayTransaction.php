<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class razorpayTransaction extends Model
{
    use HasFactory;

    protected $table = 'razorpay_transactions';

    protected $fillable = [
        'payment_id',
        'type',
        'payload',
    ];

    protected $casts = [
        'payload' => 'array', // automatically cast JSON to array
    ];

    /**
     * Relationships
     */
    public function payment()
    {
        return $this->belongsTo(RazorpayPayment::class, 'payment_id');
    }
}
