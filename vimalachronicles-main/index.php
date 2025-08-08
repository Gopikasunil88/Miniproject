<?php 
session_start();
$logged = false;
if (isset($_SESSION['user_id']) && isset($_SESSION['username'])) {
    $logged = true;
    $user_id = $_SESSION['user_id'];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-9ndCyUaIbzAi2FUVXJi0CjmCapSmO7SnpJef0486qhLnuZ2cdeRhO02iuK6FUUVM" crossorigin="anonymous">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="css/style.css">

    <style>
        /* Style for the fixed footer */
        .fixed-footer {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background-color:  #0088FF;
            color: white;
            text-align: center;
            padding: 10px 0;
            font-size: 1rem;
        }

        /* Banner Section Style */
        .main-banner {
            background-image: url('https://source.unsplash.com/1600x900/?college,university'); /* Add a relevant college image */
            background-size: cover;
            background-position: center;
            height: 300px;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            text-align: center;
        }

        .main-banner h1 {
            font-size: 3rem;
            font-weight: bold;
        }

        /* Image Before Content */
        .image-section {
            text-align: center;
            margin-top: 20px;
        }

        .image-section img {
            width: 100%; /* Makes the image responsive */
            height: auto;
            max-height: 400px; /* Keeps the image within a certain height */
            object-fit: cover;
        }

        /* College Info Section */
        .college-info {
            padding: 40px;
            background-color: #f7f7f7;
        }

        .college-info h2 {
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .college-info p {
            font-size: 1.1rem;
            line-height: 1.6;
        }
        
        .btn-primary {
            background-color: #5c6bc0;
            border-color: #5c6bc0;
        }
    </style>
</head>
<body>
    <?php 
        include 'navbar/NavBar.php';
    ?>

    <!-- Image Section -->
    <div class="image-section">
        <img src="img/college.jpg" alt="College Image">
    </div>

    <!-- College Information Section -->
    <div class="college-info">
        <div class="container">
            <h2>About Vimalachronicles</h2>
            <p>Our college is one of the most prestigious institutions, dedicated to providing a world-class education. With state-of-the-art infrastructure, experienced faculty, and a vibrant student community, we ensure that our students are not only academically prepared but also socially responsible global citizens. Our college offers a diverse range of undergraduate, postgraduate, and professional programs, tailored to foster innovation, creativity, and leadership in every field.</p>
            <p>Whether you are interested in the arts, sciences, engineering, or business, our college offers the ideal platform to start your academic journey. We encourage our students to explore new ideas, engage in extracurricular activities, and build a network that will support their future endeavors.</p>
            <p>Join us today and take the first step toward shaping your future!</p>
            <a href="blog.php" class="btn btn-primary">Explore more...</a>
            <br>
            <br>
        </div>
    </div>

    <!-- Fixed Footer -->
    <div class="fixed-footer">
        <p>Email: Vimalachronicles@gmail.com | Contact: 9946171176</p>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
</body>
</html>
