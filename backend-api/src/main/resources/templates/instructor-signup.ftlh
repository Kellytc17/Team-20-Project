<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MicroCourse - Instructor Signup</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .signup-container {
            max-width: 750px;
            margin: 50px auto;
        }

        .signup-card {
            border: none;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.07);
        }

        .signup-header {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            padding: 30px;
            border-radius: 14px 14px 0 0;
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
            font-size: 0.85rem;
            color: #64748b;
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
                    <a class="nav-link" href="/instructors">Instructors</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/courses">Browse Courses</a>
                </li>
            </ul>

            <a href="/instructors/login" class="btn btn-outline-light">
                Log In
            </a>
        </div>
    </div>
</nav>

<div class="container signup-container">

    <div class="card signup-card">

        <div class="signup-header text-center">
            <h2 class="fw-bold mb-2">Become an Instructor</h2>
            <p class="mb-0">
                Create your account and start sharing your knowledge with learners.
            </p>
        </div>

        <div class="card-body p-4 p-md-5">

            <#if successMessage??>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${successMessage?html}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"
                            aria-label="Close"></button>
                </div>
            </#if>

            <#if errorMessage??>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${errorMessage?html}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"
                            aria-label="Close"></button>
                </div>
            </#if>

            <p class="required-note mb-4">Fields marked with * are required.</p>

            <form action="/instructors/signup" method="post">

                <h5 class="fw-bold mb-3">Account Information</h5>

                <div class="mb-3">
                    <label for="email" class="form-label">Email Address *</label>
                    <input type="email" id="email" name="email"
                           class="form-control"
                           placeholder="example@email.com"
                           autocomplete="email"
                           required>
                </div>

                <div class="mb-4">
                    <label for="password" class="form-label">Password *</label>
                    <input type="password" id="password" name="password"
                           class="form-control"
                           placeholder="Create a password"
                           autocomplete="new-password"
                           required>
                </div>

                <hr class="my-4">

                <h5 class="fw-bold mb-3">Instructor Information</h5>

                <div class="mb-3">
                    <label for="name" class="form-label">Full Name *</label>
                    <input type="text" id="name" name="name"
                           class="form-control"
                           placeholder="Enter your full name"
                           value="${(instructor.name)!''}"
                           autocomplete="name"
                           required>
                </div>

                <div class="mb-3">
                    <label for="qualifications" class="form-label">
                        Qualifications
                    </label>
                    <input type="text" id="qualifications" name="qualifications"
                           class="form-control"
                           placeholder="Degrees, certifications, or experience">
                </div>

                <div class="mb-3">
                    <label for="areasOfExpertise" class="form-label">
                        Areas of Expertise
                    </label>
                    <input type="text" id="areasOfExpertise" name="areasOfExpertise"
                           class="form-control"
                           placeholder="Example: Web Development, Mathematics">
                </div>

                <div class="mb-4">
                    <label for="profileDescription" class="form-label">
                        Profile Description
                    </label>
                    <textarea id="profileDescription" name="profileDescription"
                              class="form-control" rows="4"
                              placeholder="Tell learners a little about yourself and your teaching experience..."></textarea>
                </div>

                <button type="submit" class="btn btn-primary btn-lg w-100">
                    Create Instructor Account
                </button>

            </form>

            <div class="text-center mt-4">
                <p class="text-muted mb-0">
                    Already have an account?
                    <a href="/instructors/login" class="text-primary fw-semibold">
                        Log in here
                    </a>
                </p>
            </div>

        </div>
    </div>

    <p class="text-center text-muted mt-4">
        <a href="/" class="text-decoration-none">Return to MicroCourse Home</a>
    </p>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>