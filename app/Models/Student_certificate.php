<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Student_certificate extends Model
{
    use HasFactory;

    protected $fillable = [
        'about',
        'description',
        'image',
        'user_id',
        'quiz_id',
        'result_id',
        'marks',
        'out_of'
    ];

    public function quiz()
    {
        return $this->belongsTo(Quiz::class, 'quiz_id');
    }

    public function result()
    {
        return $this->belongsTo(QuizResult::class, 'result_id');
    }


    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }
}
