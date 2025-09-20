<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Lecture extends Model
{
    use HasFactory;
    protected $fillable = [
        'title',
        'description',
        'course_id',
        'students_instructor_id',
        'batch_id',
        'classroom_id',
        'date',
        'start_time',
        'end_time',
        'location',
        'link',
        'recording_link',
        'attachment_link',
        'status',
        'visibility',
        'max_participants',
        'notes',
        'attendance_required',
        'feedback_link',
        'duration_minutes',
        'timezone',
        'is_recorded',
        'platform',
        'recurrence_rule',
        'mode'
    ];
    public function course()
    {
        return $this->belongsTo(Course::class);
    }

    public function instructor()
    {
        return $this->belongsTo(students_instructor::class);
    }

    public function batch()
    {
        return $this->belongsTo(batch::class);
    }

    public function classroom()
    {
        return $this->belongsTo(classroom::class);
    }
}
