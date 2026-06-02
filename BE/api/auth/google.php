<?php
// api/auth/google.php
require_once __DIR__ . '/bootstrap.php';

// cấu hình Google (thay bằng giá trị của bạn)
$clientId = 'YOUR_GOOGLE_CLIENT_ID';
$redirectUri = 'http://localhost/api/auth/google_callback.php'; // phải khớp Google Console
$scope = urlencode('openid email profile');
$state = bin2hex(random_bytes(8));
// optional: có thể cho frontend truyền state_redirect param để redirect sau khi xong
$state_redirect = isset($_GET['state_redirect']) ? $_GET['state_redirect'] : FRONTEND_BASE;

$authUrl = "https://accounts.google.com/o/oauth2/v2/auth?client_id={$clientId}&redirect_uri=" . urlencode($redirectUri) . "&response_type=code&scope={$scope}&access_type=offline&prompt=select_account&state={$state}";

// lưu state + state_redirect vào session nếu muốn kiểm tra CSRF
session_start();
$_SESSION['oauth_state'] = $state;
$_SESSION['oauth_state_redirect'] = $state_redirect;

header("Location: $authUrl");
exit;
