<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MicroCourse | Dashboard</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">

        <a class="navbar-brand fw-bold" href="/">
            MicroCourse
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav"
                aria-controls="navbarNav"
                aria-expanded="false"
                aria-label="Toggle navigation">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="/">
                        Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active"
                       href="/customers/dashboard/${customer.id}">
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="/customers/profile/${customer.id}">
                        Profile
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="#">
                        Courses
                    </a>
                </li>

            </ul>

        </div>

    </div>
</nav>

<!-- Dashboard Content -->
<div class="container mt-5">

    <h3 class="mb-4">
        Customer Dashboard
    </h3>

    <div class="card shadow p-4">

        <h4 class="fw-bold">
            Welcome, ${customer.firstName} ${customer.lastName}
        </h4>

        <p class="text-muted">
            Access your courses, reviews, and account settings from here.
        </p>

        <hr>

        <div class="row g-3">

            <div class="col-md-6">
                <a href="/courses"
                   class="btn btn-primary w-100">
                    Browse Courses
                </a>
            </div>

            <div class="col-md-6">
                <a href="/customers/my-courses"
                class="btn btn-primary w-100">
                    My Courses
                </a>
            </div>

            

            <div class="col-md-6">
                <a href="#"
                   class="btn btn-primary w-100">
                    My Reviews
                </a>
            </div>

            <div class="col-md-6">
                <a href="/customers/profile/${customer.id}"
                   class="btn btn-outline-primary w-100">
                    View Profile
                </a>
            </div>

            <div class="col-md-12">
                <a href="/customers/edit-details/${customer.id}"
                   class="btn btn-outline-secondary w-100">
                    Edit Profile
                </a>
            </div>

        </div>

        <hr class="my-4">

        <h5 class="fw-semibold">
            Account Summary
        </h5>

        <div class="mt-3">

            <p>
                <strong>Username:</strong>
                ${customer.userName}
            </p>

            <p>
                <strong>Email:</strong>
                ${customer.email}
            </p>

            <p>
                <strong>Phone Number:</strong>

                <#if customer.phoneNumber?? &&
                      customer.phoneNumber?has_content>

                    ${customer.phoneNumber}

                <#else>

                    Not Provided

                </#if>

            </p>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>