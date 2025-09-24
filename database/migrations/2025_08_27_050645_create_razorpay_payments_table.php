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
        Schema::create('razorpay_payments', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('student_id');
            $table->unsignedBigInteger('center_id')->nullable();
            $table->unsignedBigInteger('course_id');
            $table->string('order_id')->unique();
            $table->string('payment_id')->nullable();
            $table->string('signature')->nullable();
            $table->integer('token_amount')->comment('in paise');
            $table->string('currency', 10)->default('INR');
            $table->enum('status', ['created', 'paid', 'failed'])->default('created');
            $table->string('method')->nullable();
            $table->json('raw')->nullable();

            $table->timestamps();
            $table->index(['student_id', 'course_id']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('razorpay_payments');
    }
};
