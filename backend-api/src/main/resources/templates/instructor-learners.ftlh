<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Enrolled Learners - MicroCourse</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #2563EB;">
    <div class="container">
        <a class="navbar-brand" href="/">MicroCourse</a>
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
                    <a class="nav-link" href="/courses">Browse Courses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/instructors">Instructors</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/instructors/${instructorId}">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/instructors/${instructorId}/courses">Courses</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/instructors/${instructorId}/reviews">Reviews</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="/instructors/${instructorId}/learners">Learners</a>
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
    <h1>Enrolled Learners</h1>
    <p class="text-muted">
        View learners enrolled in your published courses.
    </p>
    <#if successMessage??>
        <div class="alert alert-success">${successMessage}</div>
    </#if>
    <#if errorMessage??>
        <div class="alert alert-danger">${errorMessage}</div>
    </#if>
    <div class="card mb-4">
        <div class="card-body">
            <h5>Total Unique Learners</h5>
            <h2>${totalLearners}</h2>
        </div>
    </div>
    <div class="card">
        <div class="card-body">
            <h4 class="mb-3">Learner List</h4>
            <#if enrollments?has_content>
                <div class="table-responsive">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>Learner</th>
                                <th>Email</th>
                                <th>Course</th>
                                <th>Status</th>
                                <th>Update</th>
                            </tr>
                        </thead>

                        <tbody>
                            <#list enrollments as enrollment>
                                <tr>
                                    <td>
                                        ${enrollment.customer.firstName}
                                        ${enrollment.customer.lastName}
                                    </td>
                                    <td>
                                        ${enrollment.customer.email}
                                    </td>
                                    <td>
                                        ${enrollment.course.title}
                                    </td>
                                    <td>
                                        ${enrollment.status}
                                    </td>
                                    <td>
                                        <form method="POST"
                                              action="/instructors/${instructorId}/learners/${enrollment.id}/status">

                                            <select name="status" class="form-select mb-2">
                                                <option value="Enrolled"
                                                    <#if enrollment.status == "Enrolled">selected</#if>>
                                                    Enrolled
                                                </option>
                                                <option value="Completed"
                                                    <#if enrollment.status == "Completed">selected</#if>>
                                                    Completed
                                                </option>
                                                <option value="Cancelled"
                                                    <#if enrollment.status == "Cancelled">selected</#if>>
                                                    Cancelled
                                                </option>
                                            </select>
                                            <button class="btn btn-sm btn-primary" type="submit">
                                                Save
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </#list>
                        </tbody>
                    </table>
                </div>
            <#else>
                <p>No learners are enrolled in your courses yet.</p>
            </#if>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>