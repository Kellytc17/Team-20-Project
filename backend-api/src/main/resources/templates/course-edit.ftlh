<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Course</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .page-header {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            padding: 35px;
            border-radius: 14px;
        }

        .form-card,
        .info-card {
            border: none;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
        }

        .form-label {
            font-weight: 600;
            color: #334155;
        }

        .form-control {
            padding: 11px 12px;
            border-radius: 8px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37, 99, 235, 0.15);
        }

        .required-note {
            color: #64748b;
            font-size: 0.875rem;
        }

        .btn-primary {
            background-color: #2563eb;
            border-color: #2563eb;
        }

        .btn-primary:hover {
            background-color: #1d4ed8;
            border-color: #1d4ed8;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">

        <a class="navbar-brand fw-bold" href="/">MicroCourse</a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">

                <li class="nav-item">
                    <a class="nav-link" href="/">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="/courses">Browse Courses</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="/instructors/${instructorId}">
                        My Profile
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="/instructors/${instructorId}/courses">
                        My Courses
                    </a>
                </li>

            </ul>

            <div class="d-flex gap-2">
                <#if loggedInInstructorId??>
                    <form action="/instructors/logout" method="post">
                        <button type="submit" class="btn btn-outline-light">
                            Log Out
                        </button>
                    </form>
                <#else>
                    <a href="/instructors/login" class="btn btn-outline-light">
                        Instructor Login
                    </a>

                    <a href="/instructors/signup" class="btn btn-light">
                        Become an Instructor
                    </a>
                </#if>
            </div>
        </div>

    </div>
</nav>

<div class="container py-5">

    <div class="page-header mb-4">
        <p class="text-uppercase small mb-2">Instructor Dashboard</p>
        <h1 class="fw-bold mb-2">Edit Course</h1>
        <p class="mb-0">
            Update your course information and keep your learners informed.
        </p>
    </div>

    <#if errorMessage??>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${errorMessage}
            <button type="button" class="btn-close"
                    data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </#if>

    <div class="row g-4">

        <div class="col-lg-8">
            <div class="card form-card">
                <div class="card-body p-4 p-md-5">

                    <h4 class="fw-bold mb-2">Course Information</h4>
                    <p class="text-muted mb-4">
                        Update the details below to make changes to your published course.
                    </p>

                    <p class="required-note mb-4">
                        Fields marked with * are required.
                    </p>
                    <#if cohortCourseIds?seq_contains(course.id)>
                        <div class="alert alert-success">
                            <strong>Cohort Course:</strong> This course currently has a cohort.
                        </div>
                    <#else>
                        <div class="alert alert-info">
                            <strong>Regular Course:</strong> No cohort has been created for this course yet.
                        </div>
                    </#if>
                    <form action="/instructors/${instructorId}/courses/${course.id}/edit"
                          method="post">

                        <div class="mb-4">
                            <label for="title" class="form-label">
                                Course Title *
                            </label>
                            <input type="text" class="form-control"
                                   id="title" name="title"
                                   value="${course.title}" required>
                        </div>

                        <div class="mb-4">
                            <label for="description" class="form-label">
                                Course Description
                            </label>
                            <textarea class="form-control" id="description"
                                      name="description" rows="5">${course.description!''}</textarea>
                        </div>

                        <div class="mb-4">
                            <label for="topic" class="form-label">
                                Course Topic
                            </label>
                            <input type="text" class="form-control"
                                   id="topic" name="topic"
                                   value="${course.topic!''}">
                        </div>

                        <hr class="my-4">

                        <h5 class="fw-bold mb-3">Pricing and Duration</h5>

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label for="price" class="form-label">
                                    Price ($) *
                                </label>
                                <input type="number" class="form-control"
                                       id="price" name="price"
                                       min="0" step="0.01"
                                       value="${course.price!0}" required>
                            </div>

                            <div class="col-md-6">
                                <label for="durationInHours" class="form-label">
                                    Duration (Hours)
                                </label>
                                <input type="number" class="form-control"
                                       id="durationInHours" name="durationInHours"
                                       min="1" step="1"
                                       value="${course.durationInHours!''}">
                            </div>

                        </div>

                        <div class="d-flex flex-column flex-sm-row gap-2 mt-5">
                            <button type="submit" class="btn btn-primary btn-lg">
                                Save Changes
                            </button>

                            <a href="/instructors/${instructorId}/courses"
                               class="btn btn-outline-secondary btn-lg">
                                Cancel
                            </a>
                        </div>

                    </form>

                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card info-card">
                <div class="card-body p-4">

                    <h5 class="fw-bold mb-3">Course Editing Tips</h5>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Course Title</h6>
                        <p class="text-muted small mb-0">
                            Keep your title clear so learners understand what your course teaches.
                        </p>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Description</h6>
                        <p class="text-muted small mb-0">
                            Keep your description updated with the topics and information learners need.
                        </p>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Topic</h6>
                        <p class="text-muted small mb-0">
                            Make sure your topic accurately represents your course.
                        </p>
                    </div>

                    <div>
                        <h6 class="fw-semibold text-primary">Pricing and Duration</h6>
                        <p class="text-muted small mb-0">
                            Review your course price and estimated duration before saving.
                        </p>
                    </div>

                    <hr class="my-4">

                    <div class="bg-light rounded-3 p-3">
                        <p class="fw-semibold mb-1">Ready to save?</p>
                        <p class="text-muted small mb-0">
                            Review your changes before saving. Your updated course information will be displayed to learners.
                        </p>
                    </div>

                </div>
            </div>
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>