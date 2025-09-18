@extends('admin.layouts.app')

@section('content')
<div class="container-fluid">

    <div class="my-4 page-header-breadcrumb d-flex align-items-center justify-content-between flex-wrap gap-2">
        <div>
            <h1 class="page-title fw-medium fs-18 mb-2">Lecture List</h1>
            <div class="">
                <nav>
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="javascript:void(0);">Tables</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Lectures</li>
                    </ol>
                </nav>
            </div>
        </div>

        <div class="d-flex align-items-center gap-2 flex-wrap">
            <a href="javascript:void(0);" class="btn btn-primary btn-wave d-flex align-items-center gap-2"
                data-bs-toggle="modal" data-bs-target="#addLectureModal">
                <i class="fas fa-plus"></i> Add Lecture
            </a>
        </div>

    </div>

    <div class="card">
        <div class="card-body">
            <table id="lecture-table" class="table table-bordered w-100">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Title</th>
                        <th>Course</th>
                        <th>Batch</th>
                        <th>Date</th>
                        <th>Start Time</th>
                        <th>End Time</th>
                        <th>Status</th>
                        @if (in_array(auth()->user()->role_id, [1,2,3]))
                        <th>Actions</th>
                        @endif
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<!-- Add Lecture Modal -->
<div class="modal fade" id="addLectureModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <form action="{{ route('lectures.store') }}" method="POST">
            @csrf
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add Lecture</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3">
                        <div class="col-md-12">
                            <label>Title</label>
                            <input type="text" name="title" class="form-control" required>
                        </div>


                        @if(auth()->user()->role_id == 3)
                        <input type="hidden" name="students_instructor_id" value="{{ auth()->user()->id }}">
                        @elseif(in_array(auth()->user()->role_id, [1, 2]))
                        <div class="mb-3">
                            <label for="students_instructor_id" class="form-label">Instructor</label>
                            <select name="students_instructor_id" id="students_instructor_id" class="form-control" required>
                                <option value="">Select Instructor</option>
                                @foreach($instructors as $instructor)
                                <option value="{{ $instructor->id }}">{{ $instructor->name }}</option>
                                @endforeach
                            </select>
                        </div>
                        @endif


                        <div class="col-md-6">
                            <label>Course</label>
                            <select name="course_id" class="form-select" required>
                                <option value="">-- Select Course --</option>
                                @foreach ($courses as $course)
                                <option value="{{ $course->id }}">{{ $course->name}}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label>Batch</label>
                            <select name="batch_id" class="form-select" required>
                                <option value="">-- Select Batch --</option>
                                @foreach ($batches as $batch)
                                <option value="{{ $batch->id }}">{{ $batch->name }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label>Date</label>
                            <input type="date" name="date" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label>Start Time</label>
                            <input type="time" name="start_time" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label>End Time</label>
                            <input type="time" name="end_time" class="form-control" required>
                        </div>
                        <div class="col-md-12">
                            <label>Description</label>
                            <textarea name="description" class="form-control" rows="3"></textarea>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save Lecture</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- Edit Lecture Modal -->
<div class="modal fade" id="editLectureModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <form method="POST" id="editLectureForm">
            @csrf
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Lecture</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3">
                        <input type="hidden" name="id" id="editLectureId">
                        <div class="col-md-12">
                            <label>Title</label>
                            <input type="text" name="title" id="editTitle" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label>Course</label>
                            <select name="course_id" id="editCourseId" class="form-select" required>
                                <option value="">-- Select Course --</option>
                                @foreach ($courses as $course)
                                <option value="{{ $course->id }}">{{ $course->title }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label>Batch</label>
                            <select name="batch_id" id="editBatchId" class="form-select" required>
                                <option value="">-- Select Batch --</option>
                                @foreach ($batches as $batch)
                                <option value="{{ $batch->id }}">{{ $batch->name }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label>Date</label>
                            <input type="date" name="date" id="editDate" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label>Start Time</label>
                            <input type="time" name="start_time" id="editStartTime" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label>End Time</label>
                            <input type="time" name="end_time" id="editEndTime" class="form-control" required>
                        </div>
                        <div class="col-md-12">
                            <label>Description</label>
                            <textarea name="description" id="editDescription" class="form-control" rows="3"></textarea>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Update Lecture</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </form>
    </div>
</div>
@endsection

@push('script')
<script>
    $(function() {
        // Define columns for DataTable
        let columns = [{
                data: 'DT_RowIndex',
                name: 'DT_RowIndex',
                orderable: false,
                searchable: false
            },
            {
                data: 'title',
                name: 'title'
            },
            {
                data: 'course',
                name: 'course'
            },
            {
                data: 'batch',
                name: 'batch'
            },
            {
                data: 'date',
                name: 'date'
            },
            {
                data: 'start_time',
                name: 'start_time'
            },
            {
                data: 'end_time',
                name: 'end_time'
            },
            {
                data: 'status',
                name: 'status'
            }
        ];

        @if(in_array(auth() -> user() -> role_id, [1, 2, 3]))
        columns.push({
            data: 'action',
            name: 'action',
            orderable: false,
            searchable: false
        });
        @endif

        $('#lecture-table').DataTable({
            processing: true,
            serverSide: true,
            ajax: "{{ route('lectures.data') }}",
            columns: columns,
            language: {
                searchPlaceholder: "Search lectures...",
                search: ""
            }
        });

        // Edit Lecture Modal population
        $(document).on('click', '.edit-lecture-btn', function() {
            let id = $(this).data('id');
            $.get("{{ url('lectures/edit') }}/" + id, function(response) {
                if (response.lecture) {
                    const l = response.lecture;
                    $('#editLectureId').val(l.id);
                    $('#editTitle').val(l.title);
                    $('#editCourseId').val(l.course_id);
                    $('#editBatchId').val(l.batch_id);
                    $('#editDate').val(l.date);
                    $('#editStartTime').val(l.start_time);
                    $('#editEndTime').val(l.end_time);
                    $('#editDescription').val(l.description);
                    $('#editLectureForm').attr('action', "{{ url('lectures/update') }}/" + id);
                    $('#editLectureModal').modal('show');
                }
            });
        });
    });
</script>
@endpush