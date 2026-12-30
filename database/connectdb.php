<?php
$servername = "localhost";
$username = "readme_md";
$password = "binh";
$dbname = "readme_md";

try {
    $conn = new mysqli($servername, $username, $password, $dbname);
    $conn->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
    error_log($e->getMessage());
    http_response_code(500);
    exit('Database connection failed');
}