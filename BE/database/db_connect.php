<?php
header("Access-Control-Allow-Origin: *"); // Cho phép tất cả các cổng bao gồm 3000 và 3001 gọi vào
header("Access-Control-Allow-Methods: GET, POST, OPTIONS, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With");
$servername = "mysql"; // ĐÃ SỬA: Thay "localhost" bằng "mysql" để trỏ đúng sang container DB
$username = "root";
$password = ""; // Nếu trong docker-compose bạn đặt mật khẩu root thì điền vào đây, nếu để trống thì giữ nguyên
$dbname = "tuyendung";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die(json_encode(array("success" => false, "message" => "Kết nối CSDL thất bại: " . $conn->connect_error)));
}

$conn->set_charset("utf8mb4");