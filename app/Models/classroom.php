<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class classroom extends Model
{
    use HasFactory;

    protected $fillable = [
        'batch_id',
<<<<<<< HEAD
=======
        
>>>>>>> 8464e592 (Initial commit)
        'name',
        'code',
        'type',
        'no_of_seats',
        'description',
        'meeting_link',
        'meeting_password',
        'active',
        'created_by',
    ];

    // Relationships
    public function batch()
    {
<<<<<<< HEAD
        return $this->belongsTo(Batch::class, 'batch_id');
=======
        return $this->belongsTo(batch::class, 'batch_id');
    }

    public function lectures()
    {
        return $this->hasMany(Lecture::class);
>>>>>>> 8464e592 (Initial commit)
    }
}
