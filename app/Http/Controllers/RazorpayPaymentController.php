<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Razorpay\Api\Api;
use App\Models\Student;
use App\Models\Course;
use App\Models\Enrollment;
use App\Models\razorpayPayment;
use App\Models\razorpayTransaction;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class RazorpayPaymentController extends Controller
{
    /**
     * Create Razorpay order for a single course
     */
    public function createOrder(Request $request)
    {
        $request->validate([
            'course_id' => 'required|exists:courses,id',
            'center_id' => 'nullable|integer',
        ]);

        $user = auth()->user();
        $student = Student::where('user_id', $user->id)->firstOrFail();
        $course = Course::findOrFail($request->course_id);

        $amountPaise = (int) round($course->token_amount * 100);
        if ($amountPaise <= 0) {
            return response()->json(['message' => 'Invalid token amount'], 422);
        }

        $api = new Api(config('services.razorpay.key_id'), config('services.razorpay.key_secret'));

        // Create Razorpay order
        $order = $api->order->create([
            'amount' => $amountPaise,
            'currency' => 'INR',
            'receipt' => 'stud_' . $student->id . '_crs_' . $course->id . '_' . time(),
            'payment_capture' => 1,
        ]);

        // Save payment record
        $razorPayment = razorpayPayment::create([
            'student_id'   => $student->id,
            'center_id'    => $request->center_id,
            'course_id'    => $course->id,
            'token_amount' => $amountPaise,
            'order_id'     => $order['id'],
            'currency'     => 'INR',
            'status'       => 'created',
            'raw'          => json_encode($order),
        ]);

        // Save transaction for order creation
        razorpayTransaction::create([
            'payment_id' => $razorPayment->id,
            'type'       => 'order_created',
            'payload'    => json_encode([
                'amount'          => $amountPaise,
                'currency'        => 'INR',
                'receipt'         => 'order_rcptid_' . $course->id,
                'payment_capture' => 1,
                'notes' => [
                    'student_id' => $student->id,
                    'course'     => $course->name
                ],
            ]),
        ]);

        return response()->json([
            'key'      => config('services.razorpay.key_id'),
            'order_id' => $order['id'],
            'amount'   => $amountPaise,
            'currency' => 'INR',
            'student'  => [
                'name' => $user->name,
            ],
        ]);
    }

    /**
     * Verify Razorpay payment and create enrollment
     */
    public function verify(Request $request)
    {
        $request->validate([
            'razorpay_payment_id' => 'required|string',
            'razorpay_order_id'   => 'required|string',
            'razorpay_signature'  => 'required|string',
        ]);

        $api = new Api(config('services.razorpay.key_id'), config('services.razorpay.key_secret'));

        try {
            // Verify signature
            $api->utility->verifyPaymentSignature([
                'razorpay_order_id'   => $request->razorpay_order_id,
                'razorpay_payment_id' => $request->razorpay_payment_id,
                'razorpay_signature'  => $request->razorpay_signature,
            ]);

            // Fetch payment record
            $payment = razorpayPayment::where('order_id', $request->razorpay_order_id)->firstOrFail();

            // Update payment record
            $payment->update([
                'payment_id' => $request->razorpay_payment_id,
                'signature'  => $request->razorpay_signature,
                'status'     => 'paid',
            ]);

            $student = $payment->student;

            // Prevent duplicate enrollment
            if (!Enrollment::where('student_id', $student->id)
                ->where('course_id', $payment->course_id)
                ->exists()) {

                $enrollmentCode = date('Ymd') . str_pad(rand(0, 9999), 4, '0', STR_PAD_LEFT);

                Enrollment::create([
                    'center_id'      => $payment->center_id,
                    'student_id'     => $student->id,
                    'course_id'      => $payment->course_id,
                    'enrollment_id'  => $enrollmentCode,
                    'student_icard'  => $student->icard ?? null,
                    'token_amount'   => $payment->token_amount / 100, // back to INR
                    'status'         => 2,
                    'payment_status' => 1,
                    'remarks'        => 'Token paid via Razorpay',
                ]);
            }

            return response()->json([
                'success' => true,
                'message' => 'Your payment has been verified successfully.',
                'receipt_url' => route('payments.receipt', $request->razorpay_payment_id)
            ]);
        } catch (\Exception $e) {
            Log::error('Razorpay Verify Error: ' . $e->getMessage());
            return response()->json(['error' => $e->getMessage()], 400);
        }
    }
}
