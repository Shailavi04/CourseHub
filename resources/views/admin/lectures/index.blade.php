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
                                <option value="{{ $instructor->id }}">
                                    {{ $instructor->user->name ?? 'Unknown' }}
                                </option>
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
                        <div class="col-md-12">
                            <label>Online Class Link</label>
                            <input type="url" name="link" class="form-control" placeholder="https://example.com/meeting-link">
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
            @method('PUT')
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Lecture</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <!-- place to show validation errors -->
                    <div id="editErrors" class="alert alert-danger d-none"></div>

                    <div class="row g-3">
                        <input type="hidden" name="id" id="editLectureId">
                        <div class="col-md-12">
                            <label>Title</label>
                            <input type="text" name="title" id="editTitle" class="form-control" required>
                        </div>

                        @if(auth()->user()->role_id == 3)
                        <input type="hidden" name="students_instructor_id" value="{{ auth()->user()->id }}">
                        @elseif(in_array(auth()->user()->role_id, [1, 2]))
                        <div class="mb-3">
                            <label for="edit_students_instructor_id" class="form-label">Instructor</label>
                            <select name="students_instructor_id" id="edit_students_instructor_id" class="form-control" required>
                                <option value="">Select Instructor</option>
                                @foreach($instructors as $instructor)
                                <option value="{{ $instructor->id }}">
                                    {{ $instructor->user->name ?? 'Unknown' }}
                                </option>
                                @endforeach
                            </select>
                        </div>
                        @endif

                        <div class="col-md-6">
                            <label>Course</label>
                            <select name="course_id" id="editCourseId" class="form-select" required>
                                <option value="">-- Select Course --</option>
                                @foreach ($courses as $course)
                                <option value="{{ $course->id }}">{{ $course->name }}</option>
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

                        <div class="col-md-12">
                            <label>Online Class Link</label>
                            <input type="url" name="link" id="editLink" class="form-control" placeholder="https://example.com/meeting-link">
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
        // Keep the base lectures URL in JS (robust across route prefixes)
        const baseLecturesUrl = "{{ url('lectures') }}";

        // Setup DataTable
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

        var canManageLectures = "{{ in_array(auth()->user()->role_id, [1, 2, 3]) ? 'true' : 'false' }}";
        canManageLectures = (canManageLectures === "true");

        if (canManageLectures) {
            columns.push({
                data: 'action', // this must match $row['action'] in PHP
                name: 'action',
                orderable: false,
                searchable: false
            });
        }

        var canManageLectures = "{{ in_array(auth()->user()->role_id, [1, 2, 3]) ? 'true' : 'false' }}";
        canManageLectures = (canManageLectures === "true");

        if (canManageLectures) {
            console.log("Admin can see this");
        }


        const lectureTable = $('#lecture-table').DataTable({
            processing: true,
            serverSide: true,
            ajax: '{{ route("lectures.data") }}',
            columns: columns,
            language: {
                searchPlaceholder: "Search lectures...",
                search: ""
            }
        });

        // Setup global AJAX CSRF header (Laravel)
        if ($('meta[name="csrf-token"]').length) {
            $.ajaxSetup({
                headers: {
                    'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                }
            });
        } else {
            console.warn('CSRF meta tag not found. Make sure your layout includes <meta name="csrf-token" content="{{ csrf_token() }}">');
        }

        // Edit button click - fetch lecture and open modal
        $(document).on('click', '.edit-lecture-btn', function() {
            let id = $(this).data('id');
            if (!id) return;

            // Fetch lecture data (assumes your controller returns JSON with lecture)
            $.get(baseLecturesUrl + '/' + id + '/edit')
                .done(function(response) {
                    // Response shape might be { lecture: { ... } } or just the lecture object
                    const l = response.lecture ? response.lecture : response;

                    $('#editLectureId').val(l.id ?? '');
                    $('#editTitle').val(l.title ?? '');
                    $('#editCourseId').val(l.course_id ?? '');
                    $('#editBatchId').val(l.batch_id ?? '');
                    $('#editDate').val(l.date ?? '');
                    $('#editStartTime').val(l.start_time ?? '');
                    $('#editEndTime').val(l.end_time ?? '');
                    $('#editDescription').val(l.description ?? '');

                    // Only set instructor select if present in DOM
                    if ($('#edit_students_instructor_id').length) {
                        $('#edit_students_instructor_id').val(l.students_instructor_id ?? '').trigger('change');
                    }

                    // Set form action robustly
                    $('#editLectureForm').attr('action', baseLecturesUrl + '/' + id);

                    // Clear previous errors
                    $('#editErrors').addClass('d-none').html('');

                    // Show modal (Bootstrap 5 safe show)
                    const modalEl = document.getElementById('editLectureModal');
                    let editModal = bootstrap.Modal.getInstance(modalEl);
                    if (!editModal) editModal = new bootstrap.Modal(modalEl);
                    editModal.show();
                })
                .fail(function(xhr) {
                    // handle error fetching lecture
                    let message = 'Failed to fetch lecture data.';
                    if (xhr && xhr.responseJSON && xhr.responseJSON.message) message = xhr.responseJSON.message;
                    alert(message);
                });
        });

        // Submit edit form via AJAX to avoid full page reload and show validation errors inline
        $('#editLectureForm').on('submit', function(e) {
            e.preventDefault();
            const form = $(this);
            const action = form.attr('action');
            if (!action) {
                alert('Update URL not set. Please re-open the edit modal and try again.');
                return;
            }

            // Clear errors visually
            $('#editErrors').addClass('d-none').html('');

            $.ajax({
                url: action,
                method: 'POST', // use POST with _method=PUT override (present in the form)
                data: form.serialize(),
                success: function(res) {
                    // If your controller returns a JSON success response:
                    if (res && (res.success || res.updated)) {
                        // hide modal
                        const modalEl = document.getElementById('editLectureModal');
                        let modalInstance = bootstrap.Modal.getInstance(modalEl);
                        if (!modalInstance) modalInstance = new bootstrap.Modal(modalEl);
                        modalInstance.hide();

                        // reload datatable (without resetting paging)
                        lectureTable.ajax.reload(null, false);

                        // Optional: show a toast or alert (if you have toastr)
                        if (typeof toastr !== 'undefined') {
                            toastr.success(res.message ?? 'Lecture updated successfully.');
                        } else {
                            console.log(res.message ?? 'Lecture updated successfully.');
                        }
                    } else {
                        // If controller returned validation-like structure in 200
                        let html = '<ul>';
                        if (res && res.errors) {
                            $.each(res.errors, function(k, v) {
                                html += '<li>' + v[0] + '</li>';
                            });
                        } else {
                            html += '<li>Unexpected response. Please check server logs.</li>';
                        }
                        html += '</ul>';
                        $('#editErrors').removeClass('d-none').html(html);
                    }
                },
                error: function(xhr) {
                    if (xhr.status === 422 && xhr.responseJSON && xhr.responseJSON.errors) {
                        // Validation errors
                        let errors = xhr.responseJSON.errors;
                        let html = '<ul>';
                        $.each(errors, function(k, v) {
                            html += '<li>' + v[0] + '</li>';
                        });
                        html += '</ul>';
                        $('#editErrors').removeClass('d-none').html(html);
                    } else {
                        // Other errors
                        let message = 'An unexpected error occurred while updating. Check console/network tab.';
                        if (xhr.responseJSON && xhr.responseJSON.message) message = xhr.responseJSON.message;
                        $('#editErrors').removeClass('d-none').html('<p>' + message + '</p>');
                        console.error(xhr);
                    }
                }
            });
        });

        // Clear modal inputs & errors when hidden (clean state)
        $('#editLectureModal').on('hidden.bs.modal', function() {
            $('#editErrors').addClass('d-none').html('');
            $('#editLectureForm')[0].reset();
        });
    });

    // Confirm delete helper (unchanged)
    function confirmDelete(id) {
        if (confirm("Are you sure you want to delete this lecture?")) {
            document.getElementById('delete-form-' + id).submit();
        }
    }
</script>
@endpush