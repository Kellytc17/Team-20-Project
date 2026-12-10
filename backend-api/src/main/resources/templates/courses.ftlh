<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MicroCourse - Available Courses</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .hero {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            padding: 60px 0;
        }

        .course-card {
            border: none;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .course-card:hover {
            transform: translateY(-5px);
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
            min-height: 65px;
        }

        .course-detail {
            color: #475569;
            font-size: 0.95rem;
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
                    <a class="nav-link active" href="/courses">Browse Courses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/instructors">Instructors</a>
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
                    <a href="/login" class="btn btn-outline-light">
                        Login
                    </a>

                    <a href="/register" class="btn btn-light">
                        Register
                    </a>
                </#if>
            </div>
        </div>
    </div>
</nav>

<section class="hero text-center">
    <div class="container">
        <h1 class="display-5 fw-bold mb-3">Explore Our Courses</h1>
        <p class="lead mb-0">
            Discover new skills, explore different topics, and learn
            from instructors with knowledge and experience.
        </p>
    </div>
</section>

<section class="py-5">
    <div class="container">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold mb-1">Available Courses</h3>
                <p class="text-muted mb-0">
                    Find a course that interests you.
                </p>
            </div>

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
                                    <#if cohortCourseIds?seq_contains(course.id)>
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

                                <div class="course-detail mb-2">
                                    <strong>Instructor:</strong>
                                    ${(course.instructor.name)!'Instructor not specified'}
                                </div>

                                <div class="course-detail mb-2">
                                    <strong>Duration:</strong>
                                    ${course.durationInHours!'Not specified'}
                                    <#if course.durationInHours??>
                                        hours
                                    </#if>
                                </div>

                               <div class="mt-auto pt-3">

                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <div>
                                        <small class="text-muted d-block">
                                            Course Price
                                        </small>

                                        <span class="fs-4 fw-bold text-primary">
                                            $${course.price!0}
                                        </span>
                                    </div>
                                </div>

                                <a href="/customers/course/${course.id}"
                                class="btn btn-primary w-100">
                                    View Details
                                </a>

                            </div>

                            </div>
                        </div>
                    </div>

                </#list>

            </div>

        <#else>

            <div class="empty-state text-center">
                <h4 class="fw-bold mb-2">No Courses Available Yet</h4>

                <p class="text-muted mb-0">
                    There are currently no published courses.
                    Check back later to see what our instructors have added.
                </p>
            </div>

        </#if>

    </div>
</section>

<footer class="py-4 text-white" style="background-color: #172033;">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h5 class="fw-bold">MicroCourse</h5>
                <p class="text-white-50 mb-0">
                    Empowering instructors to share knowledge
                    through bite-sized courses.
                </p>
            </div>

            <div class="col-md-6 text-md-end mt-3 mt-md-0">
                <a href="/" class="text-white text-decoration-none me-3">Home</a>
                <a href="/courses" class="text-white text-decoration-none me-3">Courses</a>
                <a href="/instructors" class="text-white text-decoration-none">Instructors</a>
            </div>
        </div>

        <hr class="border-secondary">

        <p class="text-center text-white-50 mb-0">
            &copy; 2026 MicroCourse. All rights reserved.
        </p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>