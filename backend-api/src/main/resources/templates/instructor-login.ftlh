<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MicroCourse - Instructor Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .login-container {
            max-width: 480px;
            margin: 65px auto;
        }

        .login-card {
            border: none;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.07);
        }

        .login-header {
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
            padding: 12px;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.2rem rgba(37, 99, 235, 0.15);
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

            <a href="/instructors/signup" class="btn btn-outline-light">
                Sign Up
            </a>
        </div>
    </div>
</nav>

<div class="container login-container">

    <div class="card login-card">

        <div class="login-header text-center">
            <h2 class="fw-bold mb-2">Welcome Back</h2>
            <p class="mb-0">
                Log in to manage your instructor account and courses.
            </p>
        </div>

        <div class="card-body p-4 p-md-5">

            <#if errorMessage??>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${errorMessage?html}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"
                            aria-label="Close"></button>
                </div>
            </#if>

            <form action="/instructors/login" method="post">

                <div class="mb-4">
                    <label for="email" class="form-label">Email Address</label>
                    <input type="email" id="email" name="email"
                           class="form-control"
                           placeholder="Enter your email"
                           autocomplete="username"
                           required>
                </div>

                <div class="mb-4">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" id="password" name="password"
                           class="form-control"
                           placeholder="Enter your password"
                           autocomplete="current-password"
                           required>
                </div>

                <button type="submit" class="btn btn-primary btn-lg w-100">
                    Log In
                </button>

            </form>

            <div class="text-center mt-4">
                <p class="text-muted mb-0">
                    Don't have an instructor account?
                    <a href="/instructors/signup" class="fw-semibold text-decoration-none">
                        Sign up here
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