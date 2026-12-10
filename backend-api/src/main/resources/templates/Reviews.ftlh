<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>MicroCourse - Reviews</title>

    <!-- Everything made in Bootstrap :) -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-dark"
         style="background-color: #2563EB;">

        <div class="container">

            <a class="navbar-brand fw-bold" href="/">
                MicroCourse
            </a>

            <button
                class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

                <span class="navbar-toggler-icon"></span>

            </button>

            <div class="collapse navbar-collapse" id="navbarNav">

                <ul class="navbar-nav me-auto">

                    <li class="nav-item">
                        <a class="nav-link active" 
                            href="/">
                                Home
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active"
                           href="/instructors/${instructorId}">
                            Instructor Dashboard
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active"
                           href="/instructors/${instructor.id}/courses">
                            Courses
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active"
                           href="/instructors/${instructorId}/learners">
                            Learners
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link active"
                           href="/instructors/${instructorId}/reviews">
                            Reviews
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

    <section class="py-5 bg-light">
        <div class="container">

            <h1 class="fw-bold">
                Course Reviews
            </h1>

            <p class="text-muted mb-0">
                View ratings and comments from learners
                and manage your course reviews.
            </p>

        </div>
    </section>

<section class="py-5">
    <div class="container">
        <#if successMessage??>
            <div class="alert alert-success">
                ${successMessage}
            </div>
        </#if>
          <#if errorMessage??>
            <div class="alert alert-danger">
                ${errorMessage}
            </div>
        </#if>
        <div class="row g-4">

            <div class="col-lg-4">

                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">

                        <h3 class="fw-bold">
                            Overall Rating
                        </h3>

                        <div class="display-4 fw-bold">
                            ${averageRating}
                        </div>

                        <p class="mb-2">
                            ★ ★ ★ ★ ★
                        </p>

                        <p class="text-muted">
                            Based on ${totalReviews} learner reviews
                        </p>

                        <hr>

                        <div class="d-flex justify-content-between mb-2">
                            <span>5 Stars</span>
                            <span>${fiveStarCount}</span>
                        </div>

                        <div class="d-flex justify-content-between mb-2">
                            <span>4 Stars</span>
                            <span>${fourStarCount}</span>
                        </div>

                        <div class="d-flex justify-content-between mb-2">
                            <span>3 Stars</span>
                            <span>${threeStarCount}</span>
                        </div>

                        <div class="d-flex justify-content-between mb-2">
                            <span>2 Stars</span>
                            <span>${twoStarCount}</span>
                        </div>

                        <div class="d-flex justify-content-between">
                            <span>1 Star</span>
                            <span>${oneStarCount}</span>
                        </div>

                    </div>
                </div>

            </div>
              <#if reviews?has_content>
                                <#list reviews as review>
                                    <div class="border rounded p-3 mb-3">
                                        <div class="d-flex justify-content-between">
                                            <div>
                                                <h5 class="fw-bold mb-1">
                                                    <#if review.customer??>
                                                        ${review.customer.firstName}
                                                        ${review.customer.lastName}
                                                    <#else>
                                                        Anonymous learner
                                                    </#if>
                                                </h5>
                                                <p class="text-muted small mb-2">
                                                    Review #${review.id}
                                                </p>
                                            </div>
                                            <span class="text-warning">
                                                <#list 1..5 as star>
                                                    <#if star <= review.rating>
                                                        ★
                                                    <#else>
                                                        ☆
                                                    </#if>
                                                </#list>
                                            </span>
                                        </div>
                                        <p class="mb-3">
                                            ${(review.comment!"No comment provided.")}
                                        </p>
                                        <hr>
                                        <#if review.reply?? && review.reply?has_content>
                                            <div class="bg-light rounded p-3">
                                                <h6 class="fw-bold">
                                                    Your Reply
                                                </h6>
                                                <p class="mb-0">
                                                    ${review.reply}
                                                </p>
                                            </div>
                                        <#else>
                                            <form method="POST"
                                                  action="/instructors/${instructorId}/reviews/${review.id}/reply">

                                                <label class="form-label fw-bold">
                                                    Respond to this review
                                                </label>
                                                <textarea
                                                    class="form-control mb-2"
                                                    name="reply"
                                                    rows="3"
                                                    maxlength="2000"
                                                    placeholder="Write a response to this learner..."
                                                    required></textarea>
                                                <button
                                                    type="submit"
                                                    class="btn btn-outline-primary">
                                                    Post Reply
                                                </button>
                                            </form>
                                        </#if>
                                    </div>
                                </#list>
                            <#else>
                                <div class="alert alert-info">
                                    No learner reviews are available yet.
                                </div>
                            </#if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

<footer class="py-4 bg-dark text-white">
    <div class="container">

        <div class="row">

            <div class="col-md-6">
                <h5 class="fw-bold">
                    MicroCourse
                </h5>

                <p class="text-white-50">
                    Empowering instructors to share knowledge
                    through bite-sized courses.
                </p>
            </div>

            <div class="col-md-6 text-md-end">

                <a href="/" class="text-white text-decoration-none me-3">
                    Home
                </a>

                <a href="/instructors/${instructorId}" class="text-white text-decoration-none me-3">
                    Instructor Dashboard
                </a>

                <a href="/instructors/${instructorId}/reviews" class="text-white text-decoration-none me-3">
                    Reviews
                </a>

                <a href="/courses" class="text-white text-decoration-none">
                    Browse Courses
                </a>

            </div>

        </div>

        <hr>

        <p class="text-center text-white-50 mb-0">
            &copy; 2026 MicroCourse. All rights reserved.
        </p>

    </div>
</footer>

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>