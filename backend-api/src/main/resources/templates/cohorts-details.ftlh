<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cohort Details</title>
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
                       href="/instructors/${instructorId}/cohorts">Cohorts</a>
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

    <#if successMessage??>
        <div class="alert alert-success">${successMessage}</div>
    </#if>

    <#if errorMessage??>
        <div class="alert alert-danger">${errorMessage}</div>
    </#if>

    <div class="content-card">
        <h2>${cohort.name}</h2>

        <p class="text-muted">
            Course: ${cohort.course.title}
        </p>

        <#if cohort.description?? && cohort.description?has_content>
            <p>${cohort.description}</p>
        </#if>

        <p>
            <strong>Start Date:</strong>
            <#if cohort.startDate??>
                ${cohort.startDate}
            <#else>
                Not set
            </#if>
        </p>

        <p>
            <strong>End Date:</strong>
            <#if cohort.endDate??>
                ${cohort.endDate}
            <#else>
                Not set
            </#if>
        </p>

        <p>
            <strong>Total Learners:</strong>
            ${cohort.learners?size}
        </p>
    </div>

    <div class="content-card">
        <h4 class="mb-3">Assign a Learner</h4>

        <#if availableEnrollments?has_content>
            <form method="POST"
                  action="/instructors/${instructorId}/cohorts/${cohort.id}/assign">

                <div class="mb-3">
                    <label class="form-label">Select an Enrolled Learner</label>

                    <select name="customerId" class="form-select" required>
                        <option value="">Choose a learner</option>

                        <#list availableEnrollments as enrollment>
                            <option value="${enrollment.customer.id}">
                                ${enrollment.customer.firstName}
                                ${enrollment.customer.lastName}
                                ${enrollment.customer.email}
                            </option>
                        </#list>
                    </select>
                </div>

                <button type="submit" class="btn btn-primary">
                    Assign Learner
                </button>
            </form>
        <#else>
            <p class="text-muted mb-0">
                There are no available enrolled learners to assign.
            </p>
        </#if>
    </div>

    <div class="content-card">
        <h4 class="mb-3">Assigned Learners</h4>

        <#if cohort.learners?has_content>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <#list cohort.learners as learner>
                        <tr>
                            <td>
                                ${learner.firstName}
                                ${learner.lastName}
                            </td>
                            <td>${learner.email}</td>
                            <td>
                                <form method="POST"
                                      action="/instructors/${instructorId}/cohorts/${cohort.id}/remove/${learner.id}">
                                    <button type="submit"
                                            class="btn btn-sm btn-outline-danger">
                                        Remove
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
                No learners have been assigned to this cohort yet.
            </p>
        </#if>
    </div>

    <a href="/instructors/${instructorId}/cohorts"
       class="btn btn-outline-secondary">Back to Cohorts</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>