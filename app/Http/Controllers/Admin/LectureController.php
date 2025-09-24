<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\batch;
use App\Models\classroom;
use App\Models\Lecture;
use App\Models\Course;
use App\Models\instructor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class LectureController extends Controller
{
    // Show all lectures
    public function index()
    {
        $courses = Course::all();
        $batches = batch::all();
        $lectures = Lecture::with(['course', 'instructor', 'batch', 'classroom'])->paginate(10);


        return view('admin.lectures.index', compact('lectures', 'courses', 'batches'));
    }

    // Show the form to create a new lecture
    public function create()
    {
        $courses = Course::all();
        $instructors = instructor::all();
        $batches = batch::all();
        $classrooms = classroom::all();
        return view('admin.lectures.create', compact('courses', 'instructors', 'batches', 'classrooms'));
    }




    // Store a new lecture
    public function store(Request $request)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'course_id' => 'required|exists:courses,id',
            'instructor_id' => 'required|exists:instructors,id',
            'batch_id' => 'required|exists:batches,id',
            'classroom_id' => 'nullable|exists:classrooms,id',
            'date' => 'required|date',
            'start_time' => 'required',
            'end_time' => 'required',
            'location' => 'nullable|string|max:255',
            'link' => 'nullable|url|max:500',
            'recording_link' => 'nullable|url|max:500',
            'attachment_link' => 'nullable|url|max:500',
            'status' => 'required|in:Scheduled,Completed,Cancelled,Postponed',
            'visibility' => 'required|in:Public,Private,Restricted',
            'max_participants' => 'nullable|integer',
            'notes' => 'nullable|string',
            'attendance_required' => 'required|boolean',
            'feedback_link' => 'nullable|url|max:500',
            'duration_minutes' => 'nullable|integer',
            'timezone' => 'required|string|max:50',
            'is_recorded' => 'required|boolean',
            'platform' => 'nullable|in:Google Meet,Zoom,Teams,Webex,Other',
            'recurrence_rule' => 'nullable|string|max:255',
            'mode' => 'required|boolean'
        ]);

        Lecture::create($data);

        return redirect()->route('admin.lectures.index')->with('success', 'Lecture created successfully.');
    }

    // Show a single lecture
    public function show(Lecture $lecture)
    {
        $lecture->load(['course', 'instructor', 'batch', 'classroom']);

        return view('admin.lectures.show', compact('lecture'));
    }
    // inside LectureController
    public function data(Request $request)
    {
        $draw = $request->get('draw');
        $start = $request->get('start', 0);
        $length = $request->get('length', 10);
        $searchValue = $request->input('search.value') ?? null;

        $query = Lecture::with(['course', 'instructor', 'batch', 'classroom']);

        // SEARCH FILTER
        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('title', 'like', "%{$searchValue}%")
                    ->orWhere('description', 'like', "%{$searchValue}%")
                    ->orWhereHas('course', function ($cq) use ($searchValue) {
                        $cq->where('name', 'like', "%{$searchValue}%");
                    })
                    ->orWhereHas('instructor', function ($iq) use ($searchValue) {
                        $iq->where('name', 'like', "%{$searchValue}%");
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
            $row['instructor'] = $lecture->instructor->name ?? '-';
            $row['date'] = $lecture->date ?? '-';
            $row['status'] = $lecture->status;

            // Action buttons
            $editUrl = route('admin.lectures.edit', $lecture->id);
            $deleteUrl = route('admin.lectures.destroy', $lecture->id);

            $action = '<a href="' . $editUrl . '" class="btn btn-sm btn-primary">Edit</a>
                   <form action="' . $deleteUrl . '" method="POST" style="display:inline;">'
                . csrf_field() . method_field('DELETE') . '
                   <button type="submit" class="btn btn-sm btn-danger">Delete</button>
                   </form>';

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


    // Show the form to edit a lecture
    public function edit(Lecture $lecture)
    {
        $courses = Course::all();
        $instructors = instructor::all();
        $batches = batch::all();
        $classrooms = classroom::all();

        return view('admin.lectures.edit', compact('lecture', 'courses', 'instructors', 'batches', 'classrooms'));
    }

    // Update a lecture
    public function update(Request $request, Lecture $lecture)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'course_id' => 'required|exists:courses,id',
            'instructor_id' => 'required|exists:instructors,id',
            'batch_id' => 'required|exists:batches,id',
            'classroom_id' => 'nullable|exists:classrooms,id',
            'date' => 'required|date',
            'start_time' => 'required',
            'end_time' => 'required',
            'location' => 'nullable|string|max:255',
            'link' => 'nullable|url|max:500',
            'recording_link' => 'nullable|url|max:500',
            'attachment_link' => 'nullable|url|max:500',
            'status' => 'required|in:Scheduled,Completed,Cancelled,Postponed',
            'visibility' => 'required|in:Public,Private,Restricted',
            'max_participants' => 'nullable|integer',
            'notes' => 'nullable|string',
            'attendance_required' => 'required|boolean',
            'feedback_link' => 'nullable|url|max:500',
            'duration_minutes' => 'nullable|integer',
            'timezone' => 'required|string|max:50',
            'is_recorded' => 'required|boolean',
            'platform' => 'nullable|in:Google Meet,Zoom,Teams,Webex,Other',
            'recurrence_rule' => 'nullable|string|max:255',
            'mode' => 'required|boolean'
        ]);

        $lecture->update($data);

        return redirect()->route('admin.lectures.index')->with('success', 'Lecture updated successfully.');
    }

    // Delete a lecture
    public function destroy(Lecture $lecture)
    {
        $lecture->delete();
        return redirect()->route('admin.lectures.index')->with('success', 'Lecture deleted successfully.');
    }
}
