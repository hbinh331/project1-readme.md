<?php
    require 'database/connectdb.php';

    $sql = "SELECT * FROM BOOKS";
    $res = $conn->query($sql);
    $books = $res->fetch_all(MYSQLI_ASSOC);

    $pageTitle = "README.md - Read your way";
    require 'includes/header.php';
?>
<body>
    <?php require 'includes/navbar.php' ?>

    <main class="container">
        <?php 
            if(empty($books)){
                echo "<p> Chưa có sách </p>";
            }
        ?>
        <div class="row row-cols-2 row-cols-lg-4 g-4">
            <?php foreach ($books as $book): ?>
            <div class="col">
                <div class="card h-100">
                    <?php
                    $path = htmlspecialchars($book['cover']);
                    $title = htmlspecialchars($book['title']);
                    $author = htmlspecialchars($book['author']);
                    $description = htmlspecialchars($book['description']);
                    $id = htmlspecialchars($book['bookID']);
                    ?>
                    <img src="/images/<?= $path?>" class="card-img-top" alt="<?=$title?>">
                    <div class="card-body d-flex flex-column">
                        <h2 class="card-title h5"><?=$title?></h2>
                        <p class="text-secondary mb-2"><?=$author?></p>
                        <p class="card-text small"><?=$description?></p>
                        <a href="/book.php?id=<?=$id?>" class="btn btn-primary mt-auto">Xem sách</a>
                    </div>
                </div>
            </div>
            <?php endforeach; ?>
        </div>
    </main>

    <?php require 'includes/footer.php'; ?>

</body>
</html>