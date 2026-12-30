<?php
require 'database/connectdb.php';

//get book id and chapter number
$book_id = filter_input(INPUT_GET, 'book', FILTER_VALIDATE_INT);
$chapter_no = filter_input(INPUT_GET, 'chapter', FILTER_VALIDATE_INT);
if(!$book_id || !$chapter_no){
    http_response_code(404);
    exit("Invalid 'book' or 'chapter' value");
}

//get book
$sql = "SELECT title FROM BOOKS WHERE bookID = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $book_id);
$stmt->execute();
$book = $stmt->get_result()->fetch_assoc();
if(!$book){
    http_response_code(404);
    exit("Book not found");
}

//get current chapter
$sql = "SELECT title, content FROM CHAPTERS WHERE bookID = ? AND chapterNumber = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $book_id, $chapter_no);
$stmt->execute();
$chapter = $stmt->get_result()->fetch_assoc();
if(!$chapter){
    http_response_code(404);
    exit("Chapter not found");
}

//get previous chapter number
$sql = "SELECT MAX(chapterNumber) AS prev FROM CHAPTERS WHERE bookID = ? AND chapterNumber < ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $book_id, $chapter_no);
$stmt->execute();
$prev = $stmt->get_result()->fetch_assoc()['prev'];

//get next chapter number
$sql = "SELECT MIN(chapterNumber) AS next FROM CHAPTERS WHERE bookID = ? AND chapterNumber > ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $book_id, $chapter_no);
$stmt->execute();
$next = $stmt->get_result()->fetch_assoc()['next'];

$pageTitle = $chapter['title'].' - '.$book['title'];
require 'includes/header.php';
?>
<body>
    <?php require 'includes/navbar.php'; ?>

    <main class="container" style="max-width: 720px">
        <a href="/book.php?id=<?=$book_id?>" class="text-decoration-none">&larr; <?=htmlspecialchars($book['title'])?></a>

        <h1 class="h3 my-4">Chương <?=$chapter_no?>: <?=htmlspecialchars($chapter['title'])?></h1>

        <div class="fs-5 lh-lg"><?=nl2br(htmlspecialchars($chapter['content']))?></div>

        <div class="d-flex justify-content-between mt-5">
            <?php if($prev): ?>
                <a href="/read.php?book=<?=$book_id?>&amp;chapter=<?=$prev?>" class="btn btn-outline-primary">&larr; Chương trước</a>
            <?php endif; ?>

            <?php if($next): ?>
                <a href="/read.php?book=<?=$book_id?>&amp;chapter=<?=$next?>" class="btn btn-primary ms-auto">Chương sau &rarr;</a>
            <?php endif; ?>
        </div>
    </main>

    <?php require 'includes/footer.php'; ?>
</body>
</html>