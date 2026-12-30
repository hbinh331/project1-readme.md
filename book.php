<?php
require __DIR__ . '/database/connectdb.php';
//get bookID
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
if(!$id){
    http_response_code(404);
    exit("Invalid 'id' value");
}

$sql = "SELECT * FROM BOOKS WHERE bookID = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $id);
$stmt->execute();

$book = $stmt->get_result()->fetch_assoc();
if(!$book){
    http_response_code(404);
    exit("Book not found");
}

//get chapters
$sql = 'SELECT chapterNumber, title FROM CHAPTERS WHERE bookID = ? ORDER BY chapterNumber';
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $id);
$stmt->execute();

$chapters = $stmt->get_result()->fetch_all(MYSQLI_ASSOC); 

$pageTitle = 'README.md - '.$book['title'];
require __DIR__ . '/includes/header.php';
?>
<body>
    <?php require __DIR__ . '/includes/navbar.php'; ?>

    <main class="container">
        <nav class="mb-4">
            <a href="/index.php" class="text-decoration-none">&larr; Tất cả sách</a>
        </nav>

        <div class="row g-4">
            
            
            <?php 
            $book_title = htmlspecialchars($book['title']);
            $book_cover = htmlspecialchars($book['cover']);
            $book_author = htmlspecialchars($book['author']);
            $book_description = htmlspecialchars($book['description']);
            $book_id = htmlspecialchars($book['bookID']);

            ?>
            <!-- Lèt column -->
            <div class="col-md-4 col-lg-3">
                <img src="/images/<?=$book_cover?>" class="img-fluid rounded shadow" alt="<?=$book_title?>">
            </div>

            <!-- Right column -->
            <div class="col-md-8 col-lg-9">
                <h1 class="h2"><?=$book_title?></h1>
                <p class="text-secondary"><?=$book_author?></p>
                <p><?=$book_description?></p>

                <?php if (empty($chapters)): ?>
                    <div class="alert alert-info">Sách này chưa có chương nào.</div>
                <?php else: ?>
                    <?php $chapter_first = $chapters[0]['chapterNumber'];?>
                    <a href="/read.php?book=<?=$book_id?>&amp;chapter=<?=$chapter_first?>" class="btn btn-primary mb-4">Đọc sách</a>

                    <h2 class="h5">Mục lục</h2>
                    <div class="list-group">
                        <?php foreach ($chapters as $chapter): ?>
                            <?php $chapter_no = htmlspecialchars($chapter['chapterNumber']);?>
                            <a href="/read.php?book=<?=$book_id?>&amp;chapter=<?=$chapter_no?>" class="list-group-item list-group-item-action">
                                <?php echo $chapter_no.' - '.htmlspecialchars($chapter['title']); ?>
                            </a>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>
            </div>

        </div>
    </main>

    <?php require __DIR__ . '/includes/footer.php'; ?>
</body>
</html>