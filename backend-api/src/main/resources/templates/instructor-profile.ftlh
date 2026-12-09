<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Instructor Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .navbar-brand,
        .navbar .nav-link {
            color: white;
        }

        .navbar .nav-link:hover {
            color: #dbeafe;
        }

        .profile-header {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            border-radius: 12px;
            padding: 30px;
        }

        .content-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
        }

        .info-label {
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .info-value {
            color: #1e293b;
            margin-bottom: 20px;
        }

        .action-card {
            transition: transform 0.2s ease;
        }

        .action-card:hover {
            transform: translateY(-3px);
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">MicroCourse</a>

        <button class="navbar-toggler bg-light" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav">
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
                    <a class="nav-link" href="/instructors">Instructors</a>
                </li>
            </ul>

            <#if loggedInInstructorId??>
                <a href="/instructors/${loggedInInstructorId}"
                    class="btn btn-light btn-sm me-2">
                        My Profile
                </a>

                <form action="/instructors/logout" method="post" class="d-inline">
                    <button type="submit" class="btn btn-outline-light btn-sm">
                        Log Out
                    </button>
                </form>
            <#else>
                <a href="/instructors/login" class="btn btn-light btn-sm me-2">
                    Log In
                </a>

                <a href="/instructors/signup" class="btn btn-outline-light btn-sm">
                    Create Profile
                 </a>
            </#if>
            </a>
        </div>
    </div>
</nav>

<div class="container py-5">

    <#if successMessage??>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </#if>

    <div class="profile-header mb-4">
        <p class="text-uppercase small mb-2">Instructor Dashboard</p>
        <h2 class="fw-bold mb-2">${instructor.name}</h2>
        <p class="mb-0">Manage your profile, courses, reviews, and learners.</p>
    </div>

    <div class="row g-4">

        <div class="col-lg-8">
            <div class="card content-card h-100">
                <div class="card-body p-4">
                    <h4 class="fw-bold mb-4">Profile Information</h4>

                    <div class="info-label">Qualifications</div>
                    <p class="info-value">
                        ${instructor.qualifications!"Not provided"}
                    </p>

                    <div class="info-label">Areas of Expertise</div>
                    <p class="info-value">
                        ${instructor.areasOfExpertise!"Not provided"}
                    </p>

                    <div class="info-label">Profile Description</div>
                    <p class="info-value mb-0">
                        ${instructor.profileDescription!"Not provided"}
                    </p>
                </div>
            </div>
        </div>

        <#if loggedInInstructorId?? && loggedInInstructorId == instructor.id>
            <div class="col-lg-4">
                <div class="card content-card h-100">
                    <div class="card-body p-4">
                        <h4 class="fw-bold mb-3">Quick Actions</h4>

                        <a href="/instructors/${instructor.id}/courses/new"
                            class="btn btn-primary w-100 mb-2">
                                Publish a Course
                        </a>

                        <a href="/instructors/${instructor.id}/courses"
                            class="btn btn-outline-primary w-100 mb-2">
                                View My Courses
                        </a>

                        <a href="/instructors/${instructor.id}/reviews"
                            class="btn btn-outline-primary w-100 mb-2">
                                Manage Reviews
                        </a>

                        <a href="/instructors/${instructor.id}/learners"
                            class="btn btn-outline-primary w-100 mb-2">
                            Manage Learners
                        </a>

                        <a href="/instructors/${instructor.id}/cohorts"
                            class="btn btn-outline-primary w-100">
                            Manage Cohorts
                        </a>
                    </div>
                </div>
            </div>
        </#if>
    </div>

    <div class="card content-card mt-4">
        <div class="card-body p-4 d-flex flex-column flex-md-row
                    justify-content-between align-items-md-center gap-3">
            <div>
                <h5 class="fw-bold mb-1">Account Management</h5>
                <p class="text-muted mb-0">
                    Permanently remove this instructor profile.
                </p>
            </div>
            <#if loggedInInstructorId?? && loggedInInstructorId == instructor.id>
                <form action="/instructors/${instructor.id}/delete"
                    method="post"
                    onsubmit="return confirm('Are you sure you want to delete this instructor?');">
                    <button type="submit" class="btn btn-outline-danger">
                        Delete Profile
                    </button>
                </form>
            </#if>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>