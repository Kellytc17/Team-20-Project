<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Courses</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4">
        My Courses
    </h2>

    <#if enrollments?has_content>

        <div class="row">

            <#list enrollments as enrollment>

                <div class="col-md-6 mb-3">

                    <div class="card shadow">

                        <div class="card-body">

                            <h4>
                                ${enrollment.course.title}
                            </h4>

                            <p>
                                ${enrollment.course.description}
                            </p>

                            <p>
                                <strong>Instructor:</strong>
                                ${enrollment.course.instructor.name}
                            </p>

                            <p>
                                <strong>Status:</strong>
                                ${enrollment.status}
                            </p>

                        </div>

                    </div>

                </div>

            </#list>

        </div>

    <#else>

        <div class="alert alert-info">

            You have not enrolled in any courses yet.

        </div>

    </#if>

</div>

</body>
</html>