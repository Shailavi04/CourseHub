<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('lectures', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->text('description')->nullable();
            $table->foreignId('course_id')->constrained()->onDelete('cascade');
            $table->foreignId('students_instructor_id')->constrained('students_instructors')->onDelete('cascade');
            $table->foreignId('batch_id')->constrained()->onDelete('cascade');
            $table->foreignId('classroom_id')->nullable()->constrained()->onDelete('set null');
            $table->foreignId('center_id')->nullable()->constrained()->onDelete('set null');
            $table->date('date');
            $table->time('start_time');
            $table->time('end_time');
            $table->string('location')->nullable();
            $table->string('link', 500)->nullable();
            $table->string('recording_link', 500)->nullable();
            $table->string('attachment_link', 500)->nullable();
            $table->enum('status', ['Scheduled', 'Completed', 'Cancelled', 'Postponed'])->default('Scheduled');
            $table->enum('visibility', ['Public', 'Private', 'Restricted'])->default('Public');
            $table->integer('max_participants')->nullable();
            $table->text('notes')->nullable();
            $table->boolean('attendance_required')->default(false);
            $table->string('feedback_link', 500)->nullable();
            $table->integer('duration_minutes')->nullable();
            $table->string('timezone', 50);
            $table->boolean('is_recorded')->default(false);
            $table->enum('platform', ['Google Meet', 'Zoom', 'Teams', 'Webex', 'Other'])->nullable();
            $table->string('recurrence_rule')->nullable();
            $table->boolean('mode')->default(true); // true = Online, false = Offline (example)
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('lectures');
    }
};
