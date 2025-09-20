<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\batch;
use App\Models\classroom;
use App\Models\Lecture;
use App\Models\Course;
use App\Models\students_instructor;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;


class LectureController extends Controller
{
    // Show all lectures
    public function index()
    {
        $courses = Course::all();
        $batches = batch::all();
        $instructors = students_instructor::with('user')->get();

        return view('admin.lectures.index', compact('courses', 'batches', 'instructors'));
    }

    // Show the form to create a new lecture
    public function create()
    {
        $courses = Course::all();
        $instructors = students_instructor::with('user')->get();
        $batches = batch::all();
        $classrooms = classroom::all();

        return view('lectures.create', compact('courses', 'instructors', 'batches', 'classrooms'));
    }

    // Store a new lecture
    public function store(Request $request)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'course_id' => 'required|exists:courses,id',
            'students_instructor_id' => 'required|exists:students_instructors,id',
            'batch_id' => 'required|exists:batches,id',
            'classroom_id' => 'nullable|exists:classrooms,id',
            'date' => 'required|date',
            'start_time' => 'required',
            'end_time' => 'required',
            'location' => 'nullable|string|max:255',
            'link' => 'nullable|url|max:500',
            'recording_link' => 'nullable|url|max:500',
            'attachment_link' => 'nullable|url|max:500',
            'max_participants' => 'nullable|integer',
            'notes' => 'nullable|string',
            'feedback_link' => 'nullable|url|max:500',
            'duration_minutes' => 'nullable|integer',
        ]);

        // ✅ Set defaults
        $data['status'] = $request->status ?? 1; // Active
        $data['visibility'] = $request->visibility ?? 'Public';
        $data['attendance_required'] = $request->input('attendance_required', 0);
        $data['timezone'] = $request->timezone ?? 'Asia/Kolkata';
        $data['is_recorded'] = $request->is_recorded ?? 0;
        $data['mode'] = $request->mode ?? 1; // Online

        Lecture::create($data);

        return redirect()->route('lectures.index')->with('success', 'Lecture created successfully.');
    }

    // Show a single lecture
    public function show(Lecture $lecture)
    {
        $lecture->load(['course', 'instructor.user', 'batch', 'classroom']);
        return view('lectures.show', compact('lecture'));
    }

    // Edit lecture
    public function edit(Lecture $lecture)
    {
        if (request()->ajax()) {
            return response()->json([
                'lecture' => $lecture
            ]);
        }

        $courses = Course::all();
        $instructors = students_instructor::with('user')->get();
        $batches = batch::all();
        $classrooms = classroom::all();

        return view('lectures.edit', compact('lecture', 'courses', 'instructors', 'batches', 'classrooms'));
    }

    // Update lecture
    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'course_id' => 'required|exists:courses,id',
            'batch_id' => 'required|exists:batches,id',
            'link' => 'nullable|url|max:500',
            'date' => 'required|date',
            'start_time' => 'required',
            'end_time' => 'required',
            'students_instructor_id' => 'required|exists:users,id',
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $lecture = Lecture::findOrFail($id);
        $lecture->update($request->all());

        return response()->json([
            'success' => true,
            'message' => 'Lecture updated successfully',
            'lecture' => $lecture
        ]);
    }


    // Delete lecture
    public function destroy(Lecture $lecture)
    {
        $lecture->delete();
        return redirect()->route('lectures.index')->with('success', 'Lecture deleted successfully.');
    }
    public function data(Request $request)
    {
        $draw = $request->get('draw');
        $start = $request->get('start', 0);
        $length = $request->get('length', 10);
        $searchValue = $request->input('search.value') ?? null;

        $user = auth()->user();
        $query = Lecture::with(['course', 'batch']);

        // ROLE-BASED FILTERS
        if ($user->role_id == 3) {
            // Instructor: only their lectures
            $query->where('students_instructor_id', $user->id);
        } elseif ($user->role_id == 4) {
            // Student: lectures in their enrolled batches
            $student = DB::table('students')->where('user_id', $user->id)->first();
            if ($student) {
                $batchIds = DB::table('enrollment')
                    ->where('student_id', $student->id)
                    ->where('status', 2) // active enrollment
                    ->pluck('batch_id');

                $query->whereIn('batch_id', $batchIds);
            } else {
                return response()->json([
                    'draw' => intval($draw),
                    'recordsTotal' => 0,
                    'recordsFiltered' => 0,
                    'data' => [],
                ]);
            }
        }

        // SEARCH FILTER
        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('title', 'like', "%{$searchValue}%")
                    ->orWhereHas('course', function ($q2) use ($searchValue) {
                        $q2->where('name', 'like', "%{$searchValue}%");
                    })
                    ->orWhereHas('batch', function ($q3) use ($searchValue) {
                        $q3->where('name', 'like', "%{$searchValue}%");
                    });
            });
        }

        $totalRecords = $query->count();
        $totalFiltered = (clone $query)->count();

        // PAGINATION
        if (is_numeric($length) && $length > 0) {
            $query->skip($start)->take($length);
        }

        $lectures = $query->orderBy('id', 'desc')->get();

        // BUILD DATATABLE DATA
        $data = [];
        $i = $start + 1;

        foreach ($lectures as $lecture) {
            $row = [];
            $row['DT_RowIndex'] = $i++;
            $row['title'] = $lecture->title;
            $row['course'] = $lecture->course->name ?? '-';
            $row['batch'] = $lecture->batch->name ?? '-';
            $row['date'] = $lecture->date;
            $row['start_time'] = $lecture->start_time;
            $row['end_time'] = $lecture->end_time;
            $row['status'] = $lecture->status ?? 'Active';

            // ACTION BUTTONS
            $editUrl = route('lectures.edit', $lecture->id);
            $deleteUrl = route('lectures.destroy', $lecture->id);

            $action = '<div class="btn-group">
            <button type="button" class="btn btn-sm btn-primary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                Actions
            </button>
            <ul class="dropdown-menu">';

            if (in_array($user->role_id, [1, 2, 3])) {
                $action .= '
            <li>
                <a href="javascript:void(0);" class="dropdown-item edit-lecture-btn" data-id="' . $lecture->id . '">
                    <i class="fas fa-edit text-primary me-1"></i> Edit
                </a>
            </li>
     <li>
    <form id="delete-form-' . $lecture->id . '" action="' . $deleteUrl . '" method="POST" style="margin:0;">
        ' . csrf_field() . '
        ' . method_field('DELETE') . '
        <button type="button" class="dropdown-item text-danger" onclick="confirmDelete(' . $lecture->id . ')">
            <i class="fas fa-trash-alt me-1"></i> Delete
        </button>
    </form>
</li>';
            }

            $action .= '</ul></div>';
            $row['action'] = $action;

            $data[] = $row;
        }

        return response()->json([
            'draw' => intval($draw),
            'recordsTotal' => $totalRecords,
            'recordsFiltered' => $totalFiltered,
            'data' => $data
        ]);
    }
}
