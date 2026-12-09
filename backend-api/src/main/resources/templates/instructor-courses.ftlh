<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MicroCourse - My Published Courses</title>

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

        .course-card {
            border: none;
            border-radius: 14px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .course-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 7px 18px rgba(0, 0, 0, 0.1);
        }

        .course-topic {
            display: inline-block;
            background-color: #dbeafe;
            color: #1d4ed8;
            border-radius: 20px;
            padding: 5px 12px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .course-description {
            color: #64748b;
            min-height: 48px;
        }

        .empty-state {
            background-color: white;
            border-radius: 14px;
            padding: 55px 25px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.05);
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
                    <a class="nav-link" href="/instructors/${instructorId}">My Profile</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="/instructors/${instructorId}/courses">
                        My Courses
                    </a>
                </li>
            </ul>

            <div class="d-flex gap-2 align-items-center">
                <#if loggedInInstructorId?? && loggedInInstructorId == instructorId> 
                    <a href="/instructors/${instructorId}/courses/new" class="btn btn-light btn-sm">
                        Publish a Course
                    </a>
                </#if>
                <#if loggedInInstructorId??>
                    <form action="/instructors/logout" method="post">
                        <button type="submit" class="btn btn-outline-light btn-sm">
                            Log Out
                        </button>
                    </form>
                <#else>
                    <a href="/instructors/login" class="btn btn-outline-light btn-sm">
                        Instructor Login
                    </a>
                </#if>
            </div>
        </div>
    </div>
</nav>

<div class="container py-5">

    <#if successMessage??>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"
                    aria-label="Close"></button>
        </div>
    </#if>

    <div class="page-header mb-4">
        <div class="d-flex flex-column flex-md-row justify-content-between
                    align-items-md-center gap-3">
            <div>
                <p class="text-uppercase small mb-2">Instructor Dashboard</p>
                <h1 class="fw-bold mb-2">My Published Courses</h1>
                <p class="mb-0">
                    View and keep track of the courses you have published.
                </p>
            </div>
            <#if loggedInInstructorId?? && loggedInInstructorId == instructorId> 
                <a href="/instructors/${instructorId}/courses/new"
                class="btn btn-light btn-lg">
                    + Publish New Course
                </a>
            </#if>
        </div>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4 class="fw-bold mb-0">Your Courses</h4>

        <span class="text-muted">
            <#if courses?has_content>
                ${courses?size} course(s)
            <#else>
                0 courses
            </#if>
        </span>
    </div>

    <#if courses?has_content>

        <div class="row g-4">

            <#list courses as course>

                <div class="col-md-6 col-lg-4">
                    <div class="card course-card h-100">
                        <div class="card-body p-4 d-flex flex-column">

                            <div class="mb-3">
                                <span class="course-topic">
                                    ${course.topic!'General'}
                                </span>
                                <#if cohortCourseIds?? && cohortCourseIds?seq_contains(course.id)>
                                    <span class="badge bg-success ms-2">Cohort Course</span>
                                </#if>
                            </div>

                            <h5 class="fw-bold mb-3">
                                ${course.title}
                            </h5>

                            <p class="course-description">
                                ${course.description!'No description provided.'}
                            </p>

                            <hr>

                            <div class="mb-2">
                                <span class="text-muted">Price</span>
                                <span class="fw-bold float-end">
                                    $${course.price!0}
                                </span>
                            </div>

                            <div class="mb-2">
                                <span class="text-muted">Duration</span>
                                <span class="fw-semibold float-end">
                                    ${course.durationInHours!'Not specified'}
                                    <#if course.durationInHours??>
                                        hours
                                    </#if>
                                </span>
                            </div>

                            <div class="mt-auto pt-3">
                                 <div class="d-flex justify-content-between align-items-center mb-3">
                                    <span class="badge bg-success-subtle text-success">
                                        Published
                                    </span>
                                </div>
                                <#if loggedInInstructorId?? && loggedInInstructorId == instructorId> 
                                    <div class="d-flex gap-2">
                                        <a href="/instructors/${instructorId}/courses/${course.id}/edit" class="btn btn-outline-primary btn-sm flex-fill">
                                            Edit
                                        </a>
                                        <form action="/instructors/${instructorId}/courses/${course.id}/delete" method="post" class="flex-fill" onsubmit="return confirm('Are you sure you want to delete this course?');">
                                            <button type="submit" class="btn btn-outline-danger btn-sm w-100">
                                                Delete
                                            </button>
                                        </form>
                                    </div>
                                </#if>
                            </div>
                        </div>
                    </div>
                </div>

            </#list>

        </div>

    <#else>

        <div class="empty-state text-center">
            <h4 class="fw-bold mb-2">No Courses Published Yet</h4>

            <p class="text-muted mb-4">
                You haven't published any courses. Create your first course
                to start sharing your knowledge with learners.
            </p>

            <a href="/instructors/${instructorId}/courses/new"
               class="btn btn-primary btn-lg">
                Publish Your First Course
            </a>
        </div>

    </#if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>