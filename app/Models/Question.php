<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Question extends Model
{
    use HasFactory;

     protected $fillable = [
        'text',
        'type',                // <-- add type here
        'code_snippet',
        'answer_explanation',
        'more_info_link',
    ];

    public function options()
    {
<<<<<<< HEAD
        return $this->hasMany(Option::class);
=======
        return $this->hasMany(option::class);
>>>>>>> 8464e592 (Initial commit)
    }
    public function quizzes()
{
    return $this->belongsToMany(Quiz::class);
}

<<<<<<< HEAD
}
=======
}
>>>>>>> 8464e592 (Initial commit)
