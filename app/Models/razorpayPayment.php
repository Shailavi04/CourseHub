<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class razorpayPayment extends Model
{
    use HasFactory;

    protected $table = 'razorpay_payments';

    protected $fillable = [
        'student_id',
        'center_id',
        'course_id',
        'order_id',
        'payment_id',
        'signature',
        'token_amount',
        'currency',
        'status',
        'method',
        'raw',
    ];

    protected $casts = [
        'raw' => 'array', // because it's a JSON column
        'course_id' => 'array',
    ];

    /**
     * Relationships
     */

    public function student()
    {
        return $this->belongsTo(Student::class);
    }

    public function center()
    {
        return $this->belongsTo(Center::class);
    }

    public function course()
    {
        return $this->belongsTo(Course::class);
    }
}
