<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MicroCourse - Instructors</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6fb;
        }

        .navbar {
            background-color: #2563eb;
        }

        .hero {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            padding: 65px 0;
        }

        .instructor-card {
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .instructor-card:hover {
            transform: translateY(-5px);
        }

        .instructor-card .card {
            border: none;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
        }

        .instructor-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background-color: #dbeafe;
            color: #1d4ed8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            font-weight: bold;
            margin: 0 auto 15px;
        }

        .section-title {
            color: #1e293b;
        }

        .search-container {
            background-color: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.05);
        }

        .card-description {
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        footer {
            background-color: #172033;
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
                    <a class="nav-link active" href="/instructors">Instructors</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/courses">Browse Courses</a>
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

<section class="hero text-center">
    <div class="container">
        <h1 class="fw-bold display-5 mb-3">Meet Our Instructors</h1>
        <p class="lead mb-0">
            Learn from knowledgeable instructors and discover
            courses that help you build new skills.
        </p>
    </div>
</section>

<section class="py-4">
    <div class="container">
        <div class="search-container">
            <div class="row align-items-end g-3">
                <div class="col-md-10">
                    <label for="instructorSearch" class="form-label fw-semibold">
                        Find an Instructor
                    </label>
                    <input type="text" id="instructorSearch"
                           class="form-control form-control-lg"
                           placeholder="Search by name, expertise, or qualifications...">
                </div>

                <div class="col-md-2">
                    <button type="button" id="searchButton"
                            class="btn btn-primary btn-lg w-100">
                        Search
                    </button>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="pb-5">
    <div class="container">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="section-title fw-bold mb-0">Available Instructors</h3>
            <span class="text-muted">
                <#if instructors?has_content>
                    ${instructors?size} instructor(s)
                <#else>
                    0 instructors
                </#if>
            </span>
        </div>

        <div class="row g-4" id="instructorList">

            <#if instructors?has_content>
                <#list instructors as instructor>

                    <div class="col-md-6 col-lg-4 instructor-card"
                         data-search="${((instructor.name!'')?lower_case + ' ' + (instructor.areasOfExpertise!'')?lower_case + ' ' + (instructor.qualifications!'')?lower_case)}">

                        <div class="card h-100">
                            <div class="card-body p-4 d-flex flex-column">

                                <div class="text-center mb-3">
                                    <div class="instructor-avatar">
                                        ${(instructor.name!'I')?substring(0,1)?upper_case}
                                    </div>

                                    <h4 class="fw-bold mb-1">
                                        ${instructor.name}
                                    </h4>

                                    <p class="text-primary fw-semibold mb-0">
                                        ${instructor.areasOfExpertise!'Instructor'}
                                    </p>
                                </div>

                                <hr>

                                <div class="mb-3">
                                    <h6 class="fw-bold">Qualifications</h6>
                                    <p class="text-muted card-description mb-0">
                                        ${instructor.qualifications!'No qualifications provided yet.'}
                                    </p>
                                </div>

                                <div class="mb-4">
                                    <h6 class="fw-bold">About</h6>
                                    <p class="text-muted card-description mb-0">
                                        ${instructor.profileDescription!'This instructor has not added a profile description yet.'}
                                    </p>
                                </div>

                                <div class="mt-auto">
                                    <a href="/instructors/${instructor.id}"
                                       class="btn btn-primary w-100">
                                        View Instructor Profile
                                    </a>
                                </div>

                            </div>
                        </div>
                    </div>

                </#list>

            <#else>

                <div class="col-12">
                    <div class="text-center bg-white rounded-4 shadow-sm py-5 px-3">
                        <h4 class="fw-bold">No Instructors Yet</h4>
                        <p class="text-muted mb-4">
                            There are currently no instructor profiles available.
                            Check back later or create your own instructor profile.
                        </p>
                        <a href="/instructors/signup" class="btn btn-primary">
                            Become an Instructor
                        </a>
                    </div>
                </div>

            </#if>

        </div>

        <p id="noSearchResults" class="text-center text-muted mt-4"
           style="display: none;">
            No instructors match your search. Try a different keyword.
        </p>

    </div>
</section>

<footer class="py-4 text-white">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h5 class="fw-bold">MicroCourse</h5>
                <p class="text-white-50 mb-0">
                    Empowering instructors to share knowledge
                    through bite-sized courses.
                </p>
            </div>

            <div class="col-md-6 text-md-end mt-3 mt-md-0">
                <a href="/" class="text-white text-decoration-none me-3">Home</a>
                <a href="/instructors" class="text-white text-decoration-none me-3">Instructors</a>
                <a href="/courses" class="text-white text-decoration-none">Browse Courses</a>
            </div>
        </div>

        <hr class="border-secondary">

        <p class="text-center text-white-50 mb-0">
            &copy; 2026 MicroCourse. All rights reserved.
        </p>
    </div>
</footer>

<script>
    const searchInput = document.getElementById("instructorSearch");
    const searchButton = document.getElementById("searchButton");
    const instructorCards = document.querySelectorAll(".instructor-card");
    const noResults = document.getElementById("noSearchResults");

    function searchInstructors() {
        const searchText = searchInput.value.toLowerCase().trim();
        let visibleCount = 0;

        instructorCards.forEach(card => {
            const instructorInfo = card.dataset.search || "";
            const matches = instructorInfo.includes(searchText);

            card.style.display = matches ? "" : "none";

            if (matches) {
                visibleCount++;
            }
        });

        noResults.style.display =
            instructorCards.length > 0 && visibleCount === 0 ? "block" : "none";
    }

    searchButton.addEventListener("click", searchInstructors);
    searchInput.addEventListener("input", searchInstructors);
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>