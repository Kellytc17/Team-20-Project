<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MicroCourse - Publish a Course</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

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
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
        }

        .form-label {
            font-weight: 600;
            color: #334155;
        }

        .form-control {
            padding: 11px 12px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37, 99, 235, 0.15);
        }

        .required-note {
            color: #64748b;
            font-size: 0.85rem;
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
                    <a href="/instructors/${loggedInInstructorId}" class="btn btn-light">
                        My Profile
                    </a>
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
        <h1 class="fw-bold mb-2">Publish a Course</h1>
        <p class="mb-0">
            Share your knowledge by creating a new course for learners.
        </p>
    </div>

    <#if errorMessage??>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"
                    aria-label="Close"></button>
        </div>
    </#if>

    <div class="row g-4">

        <div class="col-lg-8">
            <div class="card form-card">
                <div class="card-body p-4 p-md-5">

                    <h4 class="fw-bold mb-2">Course Information</h4>
                    <p class="text-muted mb-4">
                        Fill out the details below to publish your course.
                    </p>

                    <p class="required-note mb-4">
                        Fields marked with * are required.
                    </p>

                    <form action="/instructors/${instructorId}/courses"
                          method="post">

                        <div class="mb-4">
                            <label for="title" class="form-label">
                                Course Title *
                            </label>
                            <input type="text" class="form-control"
                                   id="title" name="title"
                                   placeholder="Enter a course title"
                                   required>
                            <div class="form-text">
                                Choose a clear title that describes what learners will study.
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="description" class="form-label">
                                Course Description
                            </label>
                            <textarea class="form-control" id="description"
                                      name="description" rows="5"
                                      placeholder="Describe what your course covers and what learners can expect..."></textarea>
                        </div>

                        <div class="mb-4">
                            <label for="topic" class="form-label">
                                Course Topic
                            </label>
                            <input type="text" class="form-control"
                                   id="topic" name="topic"
                                   placeholder="Example: Programming, Mathematics, Business">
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
                                       placeholder="0.00" required>
                            </div>

                            <div class="col-md-6">
                                <label for="durationInHours" class="form-label">
                                    Duration (Hours)
                                </label>
                                <input type="number" class="form-control"
                                       id="durationInHours"
                                       name="durationInHours"
                                       min="1" step="1"
                                       placeholder="Example: 5">
                            </div>
                        </div>

                        <div class="d-flex flex-column flex-sm-row gap-2 mt-5">
                            <button type="submit" class="btn btn-primary btn-lg">
                                Publish Course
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

                    <h5 class="fw-bold mb-3">Course Publishing Tips</h5>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Course Title</h6>
                        <p class="text-muted small mb-0">
                            Use a title that clearly explains what your course teaches.
                        </p>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Description</h6>
                        <p class="text-muted small mb-0">
                            Explain the topics covered and what learners can expect to gain.
                        </p>
                    </div>

                    <div class="mb-4">
                        <h6 class="fw-semibold text-primary">Topic</h6>
                        <p class="text-muted small mb-0">
                            Add a topic that helps learners understand the subject of your course.
                        </p>
                    </div>

                    <div>
                        <h6 class="fw-semibold text-primary">Pricing</h6>
                        <p class="text-muted small mb-0">
                            Set a price that reflects the value of the course.
                        </p>
                    </div>

                    <hr class="my-4">

                    <div class="bg-light rounded-3 p-3">
                        <p class="fw-semibold mb-1">Ready to publish?</p>
                        <p class="text-muted small mb-0">
                            Review your course information before submitting.
                            Once published, it can appear in the available courses catalog.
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