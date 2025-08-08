<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog Page</title>

    <!-- Bootstrap CSS (optional, if not included already) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        /* Adjust the navbar height */
        .navbar {
            padding: 1rem 2rem; /* Increase padding for height */
        }

        /* Increase the font size of navbar brand */
        .navbar-brand {
            font-size: 2rem; /* Larger font for the brand */
        }

        /* Increase the font size of the navbar links */
        .navbar-nav .nav-link {
            font-size: 1.2rem; /* Increase font size of links */
        }

        /* Make the brand name bold and larger */
        .navbar-brand b {
            font-size: 2.2rem; /* Increase size of the bold part */
        }

        /* Change the color of the brand part */
        .navbar-brand span {
            color: #0088FF;
        }

        /* Increase the search input size */
        .form-control {
            font-size: 1.1rem; /* Larger font for the search bar */
            padding: 0.8rem; /* Increase padding for better height */
        }

        /* Increase the search button size */
        .btn-outline-success {
            font-size: 1.1rem; /* Larger button text */
            padding: 0.8rem 1.2rem; /* Adjust padding for button */
        }
    </style>
</head>
<body>
    <!-- Your existing navbar HTML code goes here -->
    <nav class="navbar navbar-expand-lg bg-body-tertiary">
        <div class="container-fluid">
            <a class="navbar-brand" href="blog.php">
                <b>Vimala<span style="color: #0088FF;">Chronicles</span></b>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="index.php">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="blog.php">Blog</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="category.php">Category</a>
                    </li>
                    <?php 
                        if ($logged) {
                    ?>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="profile.php" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fa fa-user" aria-hidden="true"></i> @<?=$_SESSION['username']?>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="logout.php">Logout</a></li>
                        </ul>
                    </li>
                    <?php 
                        } else {
                    ?>
                    <li class="nav-item">
                        <a class="nav-link" href="login.php">Login</a>
                    </li>
                    <?php 
                        }
                    ?>
                </ul>
                <form class="d-flex" role="search" method="GET" action="blog.php">
                    <input class="form-control me-2" type="search" name="search" placeholder="Search" aria-label="Search">
                    <button class="btn btn-outline-success" type="submit">Search</button>
                </form>
            </div>
        </div>
    </nav>
</body>
</html>
