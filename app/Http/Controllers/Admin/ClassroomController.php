<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
<<<<<<< HEAD
use Illuminate\Http\Request;
use App\Models\Classroom;
use App\Models\Batch;
use App\Models\center;
use Illuminate\Support\Facades\DB;

class ClassroomController extends Controller
=======
use App\Models\batch;
use Illuminate\Http\Request;
use App\Models\center;
use App\Models\classroom;
use Illuminate\Support\Facades\DB;

class classroomController extends Controller
>>>>>>> 8464e592 (Initial commit)
{
    public function index()
    {
        $user = auth()->user();

        if ($user->role_id == 1) {
<<<<<<< HEAD
            $batches = Batch::all();
=======
            $batches = batch::all();
>>>>>>> 8464e592 (Initial commit)
        } elseif ($user->role_id == 2) {
            $centerIds = DB::table('center_user')
                ->where('user_id', $user->id)
                ->pluck('center_id');

            $courseIds = DB::table('center_course')
                ->whereIn('center_id', $centerIds)
                ->pluck('course_id');

            $batchIds = DB::table('batches')
                ->whereIn('course_id', $courseIds)
                ->pluck('id');

<<<<<<< HEAD
            $batches = Batch::whereIn('id', $batchIds)->get();
=======
            $batches = batch::whereIn('id', $batchIds)->get();
>>>>>>> 8464e592 (Initial commit)
        } elseif ($user->role_id == 3) {
            $batchIds = DB::table('batches')
                ->where('instructor_id', $user->id)
                ->pluck('id');

<<<<<<< HEAD
            $batches = Batch::whereIn('id', $batchIds)->get();
=======
            $batches = batch::whereIn('id', $batchIds)->get();
>>>>>>> 8464e592 (Initial commit)
        } else {
            $batches = collect();
        }

        return view('admin.classroom.index', compact('batches'));
    }


    public function data(Request $request)
    {
        $draw = $request->get('draw');
        $start = $request->get('start', 0);
        $length = $request->get('length', 10);
        $searchValue = $request->input('search.value') ?? null;

        $user = auth()->user();
<<<<<<< HEAD
        $query = Classroom::with('batch');
=======
        $query = classroom::with('batch');
>>>>>>> 8464e592 (Initial commit)

        // ROLE BASED FILTERS
        if ($user->role_id == 2) {
            // Center Manager: classrooms in their centers
            $centerIds = DB::table('center_user')
                ->where('user_id', $user->id)
                ->pluck('center_id');

            $courseIds = DB::table('center_course')
                ->whereIn('center_id', $centerIds)
                ->pluck('course_id');

            $batchIds = DB::table('batches')
                ->whereIn('course_id', $courseIds)
                ->pluck('id');

<<<<<<< HEAD
=======


>>>>>>> 8464e592 (Initial commit)
            $query->whereIn('batch_id', $batchIds);
        } elseif ($user->role_id == 3) {
            $batchIds = DB::table('batches')
                ->where('instructor_id', $user->id)
                ->pluck('id');

            $query->whereIn('batch_id', $batchIds);
        } elseif ($user->role_id == 4) {
            $student = DB::table('students')->where('user_id', $user->id)->first();

            if (!$student) {
                return response()->json([
                    'draw' => intval($draw),
                    'recordsTotal' => 0,
                    'recordsFiltered' => 0,
                    'data' => [],
                ]);
            }

            $batchIds = DB::table('enrollment')
                ->where('student_id', $student->id)
                ->where('status', 2) // active enrollment
                ->pluck('batch_id');

            $query->whereIn('batch_id', $batchIds);
        }

        // SEARCH FILTER
        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('name', 'like', "%{$searchValue}%")
                    ->orWhere('type', 'like', "%{$searchValue}%")
                    ->orWhere('no_of_seats', 'like', "%{$searchValue}%");
            });
        }

        $totalRecords = $query->count();
        $totalFiltered = (clone $query)->count();

        // PAGINATION
        if (is_numeric($length) && $length > 0) {
            $query->skip($start)->take($length);
        }

        $classrooms = $query->orderBy('id', 'desc')->get();

        // BUILD DATATABLE DATA
        $data = [];
        $i = $start + 1;

        foreach ($classrooms as $classroom) {
            $row = [];
            $row['DT_RowIndex'] = $i++;
            $row['name'] = $classroom->name;
            $row['batch'] = $classroom->batch->name ?? '-';
            $row['type'] = ucfirst($classroom->type);
            $row['no_of_seats'] = $classroom->no_of_seats ?? '-';
            $row['meeting_link'] = strtolower($classroom->type) == 'online'
                ? ($classroom->meeting_link ?? '-')
                : '-';
            $row['status'] = $classroom->active ? 'Active' : 'Inactive';

            // ACTION BUTTONS
            $editUrl = route('classroom.edit', $classroom->id);
            $deleteUrl = route('classroom.destroy', $classroom->id);

            $action = '<div class="btn-group">
            <button type="button" class="btn btn-sm btn-primary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                Actions
            </button>
            <ul class="dropdown-menu">';

            if (in_array($user->role_id, [1, 2])) {
                $action .= '
                <li>
                    <a href="javascript:void(0);" class="dropdown-item edit-classroom-btn" data-id="' . $classroom->id . '">
                        <i class="fas fa-edit text-primary me-1"></i> Edit
                    </a>
                </li>
                <li>
                    <form id="delete-form-' . $classroom->id . '" action="' . $deleteUrl . '" method="POST" style="margin:0;">
                        ' . csrf_field() . '
                        <button type="button" class="dropdown-item text-danger" onclick="confirmDelete(' . $classroom->id . ')">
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

<<<<<<< HEAD
    // Store Classroom
=======
    // Store classroom
>>>>>>> 8464e592 (Initial commit)
    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'type' => 'required|in:online,offline,hybrid',
            'batch_id' => 'required|exists:batches,id',
            'no_of_seats' => 'nullable|integer|min:1',
        ]);

<<<<<<< HEAD
        Classroom::create([
=======
        classroom::create([
>>>>>>> 8464e592 (Initial commit)
            'name' => $request->name,
            'type' => $request->type,
            'batch_id' => $request->batch_id,
            'no_of_seats' => $request->no_of_seats,
            'description' => $request->description,
            'meeting_link' => $request->meeting_link,
            'meeting_password' => $request->meeting_password,
            'active' => 1,
        ]);

<<<<<<< HEAD
        return redirect()->back()->with('success', 'Classroom created successfully.');
    }

    // Get Classroom for Edit (AJAX)
    public function edit($id)
    {
        $classroom = Classroom::findOrFail($id);
        return response()->json(['classroom' => $classroom]);
    }

    // Update Classroom
    public function update(Request $request, $id)
    {
        $classroom = Classroom::findOrFail($id);
=======
        return redirect()->back()->with('success', 'classroom created successfully.');
    }

    // Get classroom for Edit (AJAX)
    public function edit($id)
    {
        $classroom = classroom::findOrFail($id);
        return response()->json(['classroom' => $classroom]);
    }

    // Update classroom
    public function update(Request $request, $id)
    {
        $classroom = classroom::findOrFail($id);
>>>>>>> 8464e592 (Initial commit)

        $request->validate([
            'name' => 'required|string|max:255',
            'type' => 'required|in:online,offline,hybrid',
            'batch_id' => 'required|exists:batches,id',
            'no_of_seats' => 'nullable|integer|min:1',
        ]);

        $classroom->update([
            'name' => $request->name,
            'type' => $request->type,
            'batch_id' => $request->batch_id,
            'no_of_seats' => $request->no_of_seats,
            'description' => $request->description,
            'meeting_link' => $request->meeting_link,
            'meeting_password' => $request->meeting_password,
            'active' => $request->active ?? 1,
        ]);

<<<<<<< HEAD
        return redirect()->back()->with('success', 'Classroom updated successfully.');
    }

    // Delete Classroom
    public function destroy($id)
    {
        $classroom = Classroom::findOrFail($id);
        $classroom->delete();

        return redirect()->back()->with('success', 'Classroom deleted successfully.');
=======
        return redirect()->back()->with('success', 'classroom updated successfully.');
    }

    // Delete classroom
    public function destroy($id)
    {
        $classroom = classroom::findOrFail($id);
        $classroom->delete();

        return redirect()->back()->with('success', 'classroom deleted successfully.');
>>>>>>> 8464e592 (Initial commit)
    }

    public function map()
    {
        $centers = center::all();
        $mapCenter = $centers->first();
        return view('admin.classroom.map', compact('centers', 'mapCenter'));
    }
}
