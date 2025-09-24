<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class About extends Model
{
    use HasFactory;

<<<<<<< HEAD
    protected $table = 'about_us';

=======
>>>>>>> 8464e592 (Initial commit)
    protected $fillable = [
        'heading',
        'sub_heading',
        'description',
        'main_image',
        'cards',
<<<<<<< HEAD
    ]; 
=======
    ];

>>>>>>> 8464e592 (Initial commit)
    protected $casts = [
        'cards' => 'array', 
    ];
}
