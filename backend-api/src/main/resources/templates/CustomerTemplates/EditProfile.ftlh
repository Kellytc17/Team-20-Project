<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title> MicroCourse | Edit Profile </title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"> MicroCourse </a>
    </div>
</nav>

<div class="container mt-5">
    <div class="card shadow p-4 mx-auto" style="max-width:700px;">
        <h3 class="text-center mb-4"> Edit Profile </h3>

        <form action="/customers/edit-details/${customer.id}"
              method="post">

            <!-- Username field-->

            <div class="mb-3">
                <label class="form-label"> Username </label>

                <input type="text" class="form-control"
                       value="${customer.userName}" disabled>
            </div>

            <!-- First Name -->
            <div class="mb-3">
                <label class="form-label"> First Name </label>

                <input type="text" class="form-control" name="firstName"
                       value="${customer.firstName}" required>
            </div>

            <!-- Last Name -->
            <div class="mb-3">
                <label class="form-label"> Last Name </label>

                <input type="text" class="form-control" name="lastName"
                       value="${customer.lastName}" required>
            </div>

            <!-- Email -->
            <div class="mb-3">
                <label class="form-label"> Email </label>

                <input type="email" class="form-control" name="email"
                       value="${customer.email}" required>
            </div>

            <!-- Phone -->
            <div class="mb-3">
                <label class="form-label"> Phone Number </label>

                <input type="text" class="form-control" name="phoneNumber"
                       value="${customer.phoneNumber!}">
            </div>

          
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-success"> Save Changes </button>

                <a href="/customers/dashboard/${customer.id}" class="btn btn-secondary">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>

</body>
</html>