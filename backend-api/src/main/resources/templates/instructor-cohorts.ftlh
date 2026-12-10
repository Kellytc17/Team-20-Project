<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Cohorts</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            background-color: #2563EB;
        }
        .navbar .nav-link,
        .navbar .navbar-brand {
            color: white;
        }
        .page-container {
            max-width: 1100px;
            margin: 40px auto;
        }
        .content-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            margin-bottom: 25px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">MicroCourse</a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link"
                       href="/instructors/${instructorId}">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link"
                       href="/instructors/${instructorId}/courses">Courses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link"
                       href="/instructors/${instructorId}/reviews">Reviews</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link"
                       href="/instructors/${instructorId}/learners">Learners</a>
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

<div class="container page-container">

    <h2 class="mb-4">Manage Cohorts</h2>

    <#if successMessage??>
        <div class="alert alert-success">${successMessage}</div>
    </#if>

    <#if errorMessage??>
        <div class="alert alert-danger">${errorMessage}</div>
    </#if>

    <div class="content-card">
        <h4 class="mb-3">Create a Cohort</h4>

        <form method="POST"
              action="/instructors/${instructorId}/cohorts">

            <div class="mb-3">
                <label class="form-label">Cohort Name</label>
                <input type="text" name="name"
                       class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Course</label>
                <select name="courseId" class="form-select" required>
                    <option value="">Select a course</option>
                    <#list courses as course>
                        <option value="${course.id}">
                            ${course.title}
                        </option>
                    </#list>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control"
                          rows="3"></textarea>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Start Date</label>
                    <input type="date" name="startDate"
                           class="form-control">
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label">End Date</label>
                    <input type="date" name="endDate"
                           class="form-control">
                </div>
            </div>

            <button type="submit" class="btn btn-primary">
                Create Cohort
            </button>
        </form>
    </div>

    <div class="content-card">
        <h4 class="mb-3">Your Cohorts</h4>

        <#if cohorts?has_content>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                    <tr>
                        <th>Cohort</th>
                        <th>Course</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Learners</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <#list cohorts as cohort>
                        <tr>
                            <td>${cohort.name}</td>
                            <td>${cohort.course.title}</td>
                            <td>
                                <#if cohort.startDate??>
                                    ${cohort.startDate}
                                <#else>
                                    Not set
                                </#if>
                            </td>
                            <td>
                                <#if cohort.endDate??>
                                    ${cohort.endDate}
                                <#else>
                                    Not set
                                </#if>
                            </td>
                            <td>${cohort.learners?size}</td>
                            <td>
                                <a class="btn btn-sm btn-primary"
                                   href="/instructors/${instructorId}/cohorts/${cohort.id}">
                                    View
                                </a>

                                <form method="POST" class="d-inline"
                                      action="/instructors/${instructorId}/cohorts/${cohort.id}/delete"
                                      onsubmit="return confirm('Delete this cohort?');">
                                    <button type="submit"
                                            class="btn btn-sm btn-danger">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </#list>
                    </tbody>
                </table>
            </div>
        <#else>
            <p class="text-muted mb-0">
                You have not created any cohorts yet.
            </p>
        </#if>
    </div>

    <a href="/instructors/${instructorId}"
       class="btn btn-outline-secondary">Back to Dashboard</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>