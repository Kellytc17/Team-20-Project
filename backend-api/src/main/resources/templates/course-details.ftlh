<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MicroCourse | Course Details</title>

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
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link"
                       href="/customers/dashboard/1">
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="/courses">
                        Browse Courses
                    </a>
                </li>

            </ul>

        </div>

    </div>
</nav>

<!-- Course Content -->
<div class="container mt-5">

    <h3 class="mb-4">
        Course Details
    </h3>

    <div class="card shadow p-4">

        <h2 class="fw-bold">
            ${course.title}
        </h2>

        <p class="text-muted">
            ${course.topic!'General'}
        </p>

        <hr>

        <h5>Description</h5>

        <p>
            ${course.description!'No description provided.'}
        </p>

        <hr>

        <h5>Course Information</h5>

        <p>
            <strong>Instructor:</strong>
            ${(course.instructor.name)!'Not specified'}
        </p>

        <p>
            <strong>Duration:</strong>
            ${course.durationInHours!'N/A'} Hours
        </p>

        <p>
            <strong>Price:</strong>
            $${course.price!0}
        </p>

        <div class="mt-4">

            <form method="post"
      action="/customers/enroll/${course.id}">

                <button type="submit"
                        class="btn btn-success">
                    Enroll Now
                </button>

            </form>

            <hr>

<h4>Leave a Review</h4>

<form method="post"
      action="/customers/review/${course.instructor.id}">

    <div class="mb-3">
        <label class="form-label">
            Rating
        </label>

        <select name="rating"
                class="form-select">

            <option value="5">5 Stars</option>
            <option value="4">4 Stars</option>
            <option value="3">3 Stars</option>
            <option value="2">2 Stars</option>
            <option value="1">1 Star</option>

        </select>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Comment
            </label>

            <textarea name="comment"
                    class="form-control"
                    rows="4"
                    required>
            </textarea>

        </div>

        <button type="submit"
                class="btn btn-primary">

            Submit Review

        </button>

    </form>

            <a href="/courses"
               class="btn btn-outline-secondary ms-2">
                Back to Courses
            </a>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>