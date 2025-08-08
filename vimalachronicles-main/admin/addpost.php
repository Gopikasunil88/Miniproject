<?php 
session_start();

// Ensure the user is logged in
if (isset($_SESSION['user_id']) && isset($_SESSION['username'])) {
    // Include your database connection and category-related functions
    include_once("../db_conn.php");  // Correct path to db_conn.php
    include_once("../data/Category.php"); // Correct path to Category.php
    
    // Fetch categories from the database
    $categories = getAllCategories($conn);
?>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Create Post</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-9ndCyUaIbzAi2FUVXJi0CjmCapSmO7SnpJef0486qhLnuZ2cdeRhO02iuK6FUUVM" crossorigin="anonymous">
    <link rel="stylesheet" href="../css/side-bar.css">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="main-table">
        <h3 class="mb-3">Create New Post</h3>
        <a href="index.php" class="btn btn-secondary">Back to Dashboard</a>
        
        <?php if (isset($_GET['error'])) { ?>  
            <div class="alert alert-warning">
                <?=htmlspecialchars($_GET['error'])?>
            </div>
        <?php } ?>

        <?php if (isset($_GET['success'])) { ?>  
            <div class="alert alert-success">
                <?=htmlspecialchars($_GET['success'])?>
            </div>
        <?php } ?>

        <form class="shadow p-3" action="req/post-create.php" method="post" enctype="multipart/form-data">
            <div class="mb-3">
                <label class="form-label">Title</label>
                <input type="text" class="form-control" name="title" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Cover Image</label>
                <input type="file" class="form-control" name="cover" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Text</label>
                <textarea class="form-control text" name="text" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Category</label>
                <select name="category" class="form-control" required>
                    <?php foreach ($categories as $category) { ?>
                        <option value="<?=$category['id']?>"><?=$category['category']?></option>
                    <?php } ?>
                </select>
            </div>

            <button type="submit" class="btn btn-primary">Create Post</button>
        </form>
    </div>

    <script>
        $(document).ready(function() {
            $('.text').richText();
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
</body>
</html>

<?php 
} else {
    // Redirect to login page if not logged in
    header("Location: ../login.php");
    exit;
} ?>
