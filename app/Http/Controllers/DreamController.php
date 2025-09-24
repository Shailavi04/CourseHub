<?php

namespace App\Http\Controllers;

use App\Models\certificate;
use App\Models\Quiz;
use App\Models\QuizAnswer;
use App\Models\QuizResult;
use App\Models\Student_certificate;
use Illuminate\Http\Request;
use App\Models\Banner;
use App\Models\Vision;
use App\Models\category;
use App\Models\testimonial_section;
use App\Models\Course;
use App\Models\Student;
use App\Models\companies;
use App\Models\contact;

use App\Models\testimonial_content;
use App\Models\About;
use App\Models\User;
use App\Models\center;
use App\Models\Enrollment;
use App\Models\SendMessage;
use App\Http\Controllers\RazorpayPayment;
use App\Mail\SendMessageMail;
use App\Models\Payment;
use App\Models\razorpayPayment as RazorpayPaymentModel;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Auth;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\Hash;
use Razorpay\Api\Api;

use function Laravel\Prompts\table;

class DreamController extends Controller
{
    public function index(Request $request)
    {

        $banners = Banner::where('type', '1')->get();
        $visions = Vision::all();
        $categories = category::all();
        $trustTestimonials = testimonial_section::with('contents')
            ->where('type', 'trust')
            ->get();

        $leadingCompanies = companies::where('page', 'home')->get();



        if ($request->has('category_id')) {
            $courses = Course::where('category_id', $request->category_id)->get();
        } else {
            $courses = Course::all();
        }


        $testimonialContents = testimonial_content::all();
        $testimonialContents = testimonial_content::all();
        return view('frontend.layout.index', compact('banners', 'visions', 'categories', 'trustTestimonials', 'courses', 'leadingCompanies', 'testimonialContents'));
    }

    public function loadData(Request $request)
    {
        $courses = Course::query();

        // Filter by category
        if ($request->has('category_id')) {
            $courses->where('category_id', $request->category_id);
        }

        // Sorting
        if ($request->sort == 'new') {
            $courses->orderBy('created_at', 'desc');
        } elseif ($request->sort == 'trending') {
            $courses->withCount('enrollments')->orderBy('enrollments_count', 'desc');
        } elseif ($request->sort == 'top') {
            $courses->orderBy('rating', 'desc');
        } elseif ($request->sort == 'free') {
            $courses->where('total_fee', 0);
        }

        // Limit courses only for homepage
        if ($request->has('homepage') && $request->homepage == 1) {
            $courses->take(8);
        }

        return response()->json($courses->get());
    }

    public function getCourses(Request $request)
    {
        $query = Course::query();

        if ($request->filled('category_id') && $request->category_id != 0) {
            $query->where('category_id', $request->category_id);
        }

        if ($request->filled('search')) {
            $query->where('name', 'like', '%' . $request->search . '%');
        }

        return response()->json($query->get());
    }


    public function show()
    {
        return view('frontend.admin_layout.master');
    }


    public function web()
    {
        return view('frontend.web_layout.master');
    }
    public function course(Request $request)
    {
        $categories = category::all();
        if ($request->has('category_id')) {
            $courses = Course::where('category_id', $request->category_id)->get();
        } else {
            $courses = Course::all();
        }

        return view('frontend.layout.course_grid', compact('courses', 'categories'));
    }
    public function viewCourse($id)
    {
        if (!Auth::check()) {
            return redirect()->route('frontend.layout.login');
        }
        // Fetch categories
        $categories = Category::all();

        // Fetch course
        $course = Course::find($id);
        if (!$course) {
            return redirect()->back()->with('error', 'Course not found.');
        }

        // Fetch authenticated student (if logged in)
        $student = null;
        $centers = collect();

        if (Auth::check()) {
            $student = Student::where('user_id', auth()->id())->first();

            // Fetch centers only if student exists
            if ($student) {
                $centerIds = DB::table('center_course')
                    ->where('course_id', $id)
                    ->pluck('center_id');

                $centers = Center::whereIn('id', $centerIds)->get();
            }
        }

        return view('frontend.layout.view_course', compact('course', 'categories', 'student', 'centers'));
    }

    public function aboutus()
    {
        $about_us = About::all();
        $hiringCompanies = companies::where('page', 'course')->get();
        $visions = Vision::all();
        $successTestimonials = testimonial_section::with('contents')
            ->where('type', 'success')
            ->get();
        return view('frontend.layout.aboutUs', compact('visions', 'successTestimonials', 'hiringCompanies', 'about_us'));
    }

    public function success()
    {
        $successBanners = Banner::where('type', '2')->get();
        $successTestimonials = testimonial_section::with('contents')
            ->where('type', 'success')
            ->get();
        $categories = category::all();

        $hiringCompanies = companies::where('page', 'course')->get();
        return view('frontend.layout.success_story', compact('hiringCompanies', 'successTestimonials', 'successBanners', 'categories'));
    }

    public function contactus()
    {
        $contactUs = contact::all();
        $centers = center::where('active', 1)->get();
        $mapCenter = $centers->first();
        return view('frontend.layout.contactUs', compact('contactUs', 'centers', 'mapCenter'));
    }


    public function login()
    {
        return view('frontend.layout.login');
    }
    public function loginUser(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6',
        ]);

        if (Auth::attempt(['email' => $request->email, 'password' => $request->password])) {
            $request->session()->regenerate();

            if (Auth::check() && Auth::user()->role_id == 4) {
                // If role_id is 4, go to student dashboard
                return redirect()->route('frontend.dashboards.studentDashboard');
            } else {
                // If role_id is not 4, log out and redirect to login page
                Auth::logout();
                return redirect('/login'); // redirects to your login route
            }
        }

        return back()->withErrors([
            'email' => 'Invalid credentials.',
        ])->onlyInput('email');
    }

    public function register()
    {

        return view('frontend.layout.register');
    }
    public function storeUser(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'password' => 'required|confirmed|min:6',
        ]);

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role_id' => 4,
        ]);

        Auth::login($user);

        return redirect()->route('frontend.dashboards.studentDashboard')->with('success', 'Welcome to your dashboard!');
    }


    public function cart()
    {
        return view('frontend.layout.cart');
    }

    public function storeSendMessage(Request $request)
    {
        $validated = $request->validate([
            'name'    => 'required|string|max:255',
            'email'   => 'required|email',
            'phone'   => 'nullable|string',
            'subject' => 'required|string',
            'message' => 'required|string',
        ]);


        SendMessage::create($validated);

        Mail::to($validated['email'])->send(
            new SendMessageMail($validated)
        );



        return back()->with('success', 'Your message has been sent successfully!');
    }
    public function studentDashboard()
    {
        if (!Auth::check()) {
            return redirect()->route('frontend.layout.login')->with('error', 'Please login.');
        }

        $user = Auth::user();
        $student = Student::where('user_id', $user->id)->first();

        $enrollments = collect();
        $payments = collect();

        if ($student) {
            $enrollments = Enrollment::with('course')
                ->where('student_id', $student->id)
                ->orderBy('id', 'desc')
                ->take(3)
                ->get();

            $payments = RazorpayPaymentModel::where('student_id', $student->id)
                ->whereNotNull('payment_id')
                ->latest()
                ->take(5)
                ->get();
        }

        // Additional logic to fetch latest quiz results separately
        $quizResults = QuizResult::with(['quiz' => function ($query) {
            $query->withCount('questions'); // This will add 'questions_count'
        }])
            ->where('user_id', $user->id)
            ->orderBy('created_at', 'desc')
            ->take(5)
            ->get();

        return view('frontend.dashboards.studentDashboard', [
            'student' => $student,
            'user' => $user,
            'enrolledCount' => $enrollments->count(),
            'activeCount' => $enrollments->where('status', 2)->count(),
            'completedCount' => $enrollments->where('status', 3)->count(),
            'enrollments' => $enrollments,
            'payments' => $payments,
            'message' => $enrollments->isEmpty() ? "You haven’t enrolled in any course yet" : null,
            'quizResults' => $quizResults, // pass the quiz results separately
        ]);
    }

    public function enrolledCourses(Request $request)
    {
        $user = auth()->user();
        $student = Student::where('user_id', $user->id)->first();

        if (!$student) {
            return response()->json([
                'status' => 'empty',
                'message' => "You haven’t enrolled in any course yet",
                'courses' => [],
            ]);
        }

        $enrollments = Enrollment::with('course') // only course, no category
            ->where('student_id', $student->id)
            ->orderBy('id', 'desc')
            ->take(3)
            ->get();

        if ($enrollments->isEmpty()) {
            return response()->json([
                'status' => 'empty',
                'message' => "You haven’t enrolled in any course yet",
                'courses' => [],
            ]);
        }

        return response()->json([
            'status' => 'success',
            'courses' => $enrollments->map(function ($enroll) {
                return [
                    'id'    => $enroll->course->id,
                    'name'  => $enroll->course->name,
                    'image' => $enroll->course->image,
                    'total_fee' => $enroll->course->total_fee, // ← make sure this is sent
                    'rating' => $enroll->course->rating,
                ];
            }),
        ]);
    }



    public function studentProfile()
    {
        if (!Auth::check()) {
            return redirect()->route('frontend.layout.login')->with('error', 'Please login to view your profile.');
        }

        $user = Auth::user();
        $student = Student::where('user_id', $user->id)->first();

        return view('frontend.dashboards.studentProfile', compact('user', 'student', 'user'));
    }


    public function updateProfile(Request $request)
    {
        $request->validate([
            'phone_number' => 'nullable|string|max:15',
            'gender' => 'nullable|string',
            'dob' => 'nullable|date',
            'bio' => 'nullable|string|max:1000',
            'profile_image' => 'nullable|image|max:2048',
        ]);

        $user = Auth::user();
        $user->name = $request->name;
        $user->email = $request->email;
        $user->save();

        $student = Student::firstOrNew(['user_id' => $user->id]);
        $student->center_id = $request->center_id ?? 1;
        $student->alternate_contact_number = $request->phone_number;
        $student->gender = $request->gender;
        $student->dob = $request->dob ? \Carbon\Carbon::createFromFormat('d-m-Y', $request->dob)->format('Y-m-d') : null;
        $student->bio = $request->bio;

        if ($request->hasFile('profile_image')) {
            $path = $request->file('profile_image')->store('profile_images', 'public');
            $student->image = $path;
        }

        $student->save();

        return redirect()->back()->with('success', 'Profile updated successfully!');
    }

    public function studentCourses()
    {
        $user = Auth::user();
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {

            return view('frontend.dashboards.studentCourses', [
                'user' => $user,
                'enrolledCount' => 0,
                'activeCount' => 0,
                'completedCount' => 0
            ]);
        }

        $enrollments = Enrollment::where('student_id', $student->id)->get();

        $enrolledCount = $enrollments->count();
        $activeCount = $enrollments->where('status', 2)->count();
        $completedCount = $enrollments->where('status', 3)->count();

        return view('frontend.dashboards.studentCourses', compact(
            'enrolledCount',
            'activeCount',
            'completedCount',
            'user'
        ));
    }

    public function getStudentCourses()
    {
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return response()->json(['courses' => [], 'counts' => ['enrolled' => 0, 'active' => 0, 'completed' => 0]]);
        }

        $enrollments = Enrollment::with('course')
            ->where('student_id', $student->id)
            ->get();

        $counts = [
            'enrolled' => $enrollments->count(),
            'active' => $enrollments->where('status', 2)->count(),
            'completed' => $enrollments->where('status', 3)->count(),
        ];

        $courses = $enrollments->map(function ($enrollment) {
            return [
                'id' => $enrollment->course->id,
                'name' => $enrollment->course->name,
                'image' => $enrollment->course->image,
                'total_fee' => $enrollment->course->total_fee,
                'rating' => $enrollment->course->rating,
                'status' => $enrollment->status == 2 ? 'active' : ($enrollment->status == 3 ? 'completed' : 'pending'),
            ];
        });

        return response()->json(['courses' => $courses, 'counts' => $counts]);
    }

    // Certificate controller
    public function studentCertificates()
    {
        $user = Auth::user();

        $student = Student::where('user_id', $user->id)->first();

        if (!$student) {
            return view('frontend.dashboards.studentCertificates', compact('user', 'student'))
                ->withErrors(['msg' => 'No student found.']);
        }

        // fetch certificates + related quiz + result
        $certificates = Student_certificate::with(['quiz', 'result'])
            ->where('user_id', $user->id)
            ->get();


        return view('frontend.dashboards.studentCertificates', compact('user', 'student', 'certificates'));
    }




    public function studentReviews()
    {
        $user = Auth::user();
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return response()->json(['courses' => [], 'counts' => ['enrolled' => 0, 'active' => 0, 'completed' => 0]]);
        }
        return view('frontend.dashboards.studentReviews', compact('user', 'student'));
    }

    public function studentQuiz()
    {
        $user = Auth::user();

        if ($user->role_id != 4) {
            return redirect()->route('frontend.layout.index')
                ->withErrors(['msg' => 'You are not a student.']);
        }

        $quiz = Quiz::with(['questions.options'])->latest()->first();

        if (!$quiz) {
            return redirect()->back()->withErrors(['msg' => 'No quiz available.']);
        }

        $questions = $quiz->questions->shuffle()->map(function ($q) {
            return [
                'id' => $q->id,
                'text' => $q->text,
                'type' => $q->type,
                'options' => $q->options->shuffle()->map(fn($opt) => [
                    'id' => $opt->id,
                    'text' => $opt->text,
                ])->toArray(),
            ];
        })->toArray();

        return view('frontend.dashboards.studentQuiz', [
            'user' => $user,
            'quiz' => $quiz,
            'questions' => $questions,
            'isStudent' => true
        ]);
    }
    public function showQuiz($quizId)
    {
        $quiz = Quiz::with(['questions.options'])->find($quizId);

        if (!$quiz) {
            abort(404, 'Quiz not found');
        }

        // Prepare questions JSON for frontend
        $questionsJson = $quiz->questions->map(function ($q) {
            return [
                'id' => $q->id,
                'text' => $q->question_text, // make sure this matches your DB column
                'options' => $q->options->map(function ($opt) {
                    return [
                        'id' => $opt->id,
                        'text' => $opt->option_text, // match DB column
                    ];
                }),
            ];
        });

        return view('frontend.dashboards.myQuizAttempts', compact('quiz', 'questionsJson'))
            ->with('questionsJson', $questionsJson->toJson());
    }


    public function submitQuiz(Request $request)
    {
        $user = Auth::user();

        // Validate incoming request
        $request->validate([
            'quiz_id' => 'required|exists:quizzes,id',
            'answers' => 'required|array',
            'time_spent' => 'required|integer',
        ]);

        // Load quiz with questions and options
        $quiz = Quiz::with('questions.options')->findOrFail($request->quiz_id);

        // Calculate total score
        $score = 0;

        // Create a new quiz result
        $result = QuizResult::create([
            'user_id'    => $user->id,
            'quiz_id'    => $quiz->id,
            'score'      => 0, // will update later
            'time_spent' => $request->time_spent,
        ]);

        // Save each answer
        foreach ($quiz->questions as $question) {
            $questionId = $question->id;

            if (!isset($request->answers[$questionId])) {
                continue;
            }

            $selectedOptionId = $request->answers[$questionId];
            $correctOption = $question->options->where('is_correct', 1)->first();
            $isCorrect = $correctOption && $correctOption->id == $selectedOptionId ? 1 : 0;

            if ($isCorrect) {
                $score++;
            }

            QuizAnswer::create([
                'quiz_result_id' => $result->id,
                'question_id'    => $questionId,
                'option_id'      => $selectedOptionId,
                'correct'        => $isCorrect,
            ]);
        }

        // Update final score
        $result->update(['score' => $score]);


        // Certificate description (your HTML list)
        $certificateDescription = '<ol>
        <li>XPLabs Certificate of Appreciation</li>
        <li>Performance-based LoR</li>
        <li>Monthly Stipend</li>
        <li>Leadership Experience</li>
        <li>Professional Networking</li>
    </ol>';

        // Generate a simple certificate image (optional: you can generate actual image)
        $imageName = time() . '_certificate.png';
        $imagePath = public_path('uploads/certificate/' . $imageName);

        // Example: create a blank PNG with text (you can improve this with proper image generation)
        $img = imagecreatetruecolor(800, 600);
        $bg = imagecolorallocate($img, 255, 255, 255);
        $textColor = imagecolorallocate($img, 0, 0, 0);
        imagefilledrectangle($img, 0, 0, 800, 600, $bg);
        imagestring($img, 5, 100, 100, "Certificate of Completion", $textColor);
        imagestring($img, 5, 100, 150, $quiz->title, $textColor);
        imagestring($img, 5, 100, 200, "Score: $score / " . $quiz->questions->count(), $textColor);
        imagepng($img, $imagePath);
        imagedestroy($img);

        // Save in 'certificate' table
        $certificates = certificate::create([
            'user_id'    => $user->id,
            'about'      => $quiz->title,
            'description' => $certificateDescription,
            'image'      => $imageName,
            'quiz_id'    => $quiz->id,
            'result_id'  => $result->id,
            'title'      => "Certificate of Completion - " . $quiz->title,
            'marks'      => $score,
            'out_of'     => $quiz->questions->count(),
        ]);

        // Save in 'student_certificate' table
        Student_certificate::create([
            'user_id'     => $user->id,
            'quiz_id'     => $quiz->id,
            'result_id'   => $result->id,
            'about'       => $quiz->title,
            'description' => $certificateDescription,
            'image'       => $imageName,
        ]);

        // Return response
        return response()->json([
            'success'      => true,
            'redirect_url' => route('frontend.dashboards.quizResults', ['id' => $result->id]),
        ]);
    }
    public function showResult($quizId)
    {
        $quiz = Quiz::with('questions.options')->findOrFail($quizId);

        // Get latest result for this quiz
        $result = QuizResult::with('answers') // eager-load student's answers
            ->where('quiz_id', $quiz->id)
            ->where('user_id', Auth::id())
            ->latest()
            ->first();

        if (!$result) {
            return redirect()->back()->withErrors(['msg' => 'No result found.']);
        }

        return view('frontend.dashboards.quizResult', [
            'quiz'      => $quiz,
            'questions' => $quiz->questions,
            'score'     => $result->score,
            'timeSpent' => $result->time_spent,
            'result'    => $result, // this now includes the answers
        ]);
    }

    // 4. Show all results (latest by default)
    public function quizResults()
    {
        $user = Auth::user();
        $student = Student::where('user_id', $user->id)->first();

        $latestResult = QuizResult::where('user_id', $user->id)->latest()->first();

        $result = $latestResult ?? (object)['id' => 0];

        $quiz = $latestResult?->quiz ?? null; // <-- fetch the quiz

        return view('frontend.dashboards.quizResults', [
            'user'           => $user,
            'student'        => $student,
            'quiz'           => $quiz, // <-- pass quiz to view
            'questions'      => $quiz?->questions ?? [], // optional: keep as empty array if null
            'score'          => $latestResult->score ?? 0,
            'totalQuestions' => $quiz?->questions->count() ?? 0,
            'timeSpent'      => $latestResult->time_spent ?? '00:00',
            'result'         => $result
        ]);
    }

    public function studentOrder()
    {
        $user = Auth::user();

        // Find the corresponding student record
        $student = Student::where('user_id', $user->id)->first();

        if (!$student) {
            return view('frontend.dashboards.studentOrder', ['user' => $user, 'payments' => collect()]);
        }

        // Get payments for this student
        $payments = RazorpayPaymentModel::where('student_id', $student->id)
            ->orderBy('id', 'desc')
            ->get();

        return view('frontend.dashboards.studentOrder', compact('user', 'student', 'payments'));
    }

    public function studentOrderAjax(Request $request)
    {
        $user = Auth::user();
        $student = Student::where('user_id', $user->id)->first();

        if (!$student) {
            return response()->json(['payments' => []]);
        }

        $query = RazorpayPaymentModel::where('student_id', $student->id);

        if ($request->has('status') && in_array($request->status, ['paid', 'created'])) {
            $query->where('status', $request->status);
        }

        $payments = $query->orderBy('id', 'desc')->get();

        return response()->json(['payments' => $payments]);
    }


    public function studentReferrals()
    {
        $user = Auth::user();
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return response()->json(['courses' => [], 'counts' => ['enrolled' => 0, 'active' => 0, 'completed' => 0]]);
        }

        return view('frontend.dashboards.studentReferrals');
    }

    public function studentMessages()
    {
        $user = Auth::user();
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return response()->json(['courses' => [], 'counts' => ['enrolled' => 0, 'active' => 0, 'completed' => 0]]);
        }

        return view('frontend.dashboards.studentMessages');
    }

    public function studentTickets()
    {
        $user = Auth::user();
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return response()->json(['courses' => [], 'counts' => ['enrolled' => 0, 'active' => 0, 'completed' => 0]]);
        }

        return view('frontend.dashboards.studentTickets', compact('user', 'student'));
    }
    public function studentEnrollment(Request $request)
    {
        if (!Auth::check()) {
            return redirect()->route('frontend.layout.login')
                ->with('error', 'Please login to view your profile.');
        }

        $student = Student::where('user_id', auth()->id())->first();

        if (!$student) {
            return redirect()->route('frontend.dashboards.studentProfile')
                ->with('error', 'Please complete your profile before enrolling in courses.');
        }

        $selectedCourseId = $request->query('course_id');
        $course = null;
        $centers = collect();

        if ($selectedCourseId) {
            $course = Course::find($selectedCourseId);

            if ($course) {
                // Fetch only centers where this course is available
                $centerIds = DB::table('center_course')
                    ->where('course_id', $selectedCourseId)
                    ->pluck('center_id');

                $centers = Center::whereIn('id', $centerIds)->get();
            }
        }

        return view('frontend.dashboards.studentEnrollment', compact('student', 'course', 'centers'));
    }


    public function downloadReceipt($payment_id)
    {
        // Use correct model & column
        $payment = RazorpayPaymentModel::where('payment_id', $payment_id)->firstOrFail();

        $pdf = Pdf::loadView('frontend.layout.payment_receipt', compact('payment'));

        return $pdf->download('Invoice_' . $payment->payment_id . '.pdf');
    }

    public function viewCertificate($id)
    {
        // Fetch related student
        $student = auth()->user();
        $certificateDetail = certificate::findOrFail($id);
        // Fetch certificate by ID
        $certificate = Student_certificate::findOrFail($id);
        // Fetch related quiz with questions
        $quiz = Quiz::with('questions')->find($certificate->quiz_id);
        $result = QuizResult::find($certificate->result_id);

        // Pass all data to the view
        return view('frontend.dashboards.viewCertificate', compact('certificate', 'student', 'quiz', 'certificateDetail', 'result'));
    }
}
