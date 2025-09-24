<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class testimonial_content extends Model
{
    use HasFactory;

    protected $fillable = [
        'testimonial_section_id',
        'title',
        'about',
        'rating',
        'rating_text',
        'name',
        'designation',
        'profile_image',
<<<<<<< HEAD
=======
        'review'
>>>>>>> 8464e592 (Initial commit)
    ];

    public function section()
    {
<<<<<<< HEAD
        return $this->hasMany(testimonial_section::class, 'testimonial_section_id', 'id');
=======
        return $this->belongsTo(testimonial_section::class, 'testimonial_section_id');
>>>>>>> 8464e592 (Initial commit)
    }
}
