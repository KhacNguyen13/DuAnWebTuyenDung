<?php
ob_start();
ini_set('display_errors', 1);
error_reporting(E_ALL);
$allowed_origins = ['http://localhost:3000', 'http://localhost:3001'];
$origin = $_SERVER['HTTP_ORIGIN'] ?? '';

if (!$origin) {
    header("Access-Control-Allow-Origin: *");
} elseif (in_array($origin, $allowed_origins)) {
    header("Access-Control-Allow-Origin: $origin");
    header("Access-Control-Allow-Credentials: true");
}

header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    ob_clean();
    http_response_code(200);
    exit();
}

date_default_timezone_set('Asia/Bangkok');

define('JWT_SECRET', 'nguyen1672004@');
define('FRONTEND_BASE', 'http://localhost:3000');

$paths = [
    __DIR__ . '/vendor/autoload.php',
    __DIR__ . '/../vendor/autoload.php',
    __DIR__ . '/../../vendor/autoload.php'
];

foreach ($paths as $path) {
    if (file_exists($path)) {
        require_once $path;
        break;
    }
}

function get_db_conn()
{
    // Dọn sạch buffer trước khi xử lý DB để tránh rác
    if (ob_get_length()) ob_clean();

    $possible = [
        __DIR__ . '/../database/db_connect.php'
    ];

    $included = false;
    foreach ($possible as $p) {
        if (file_exists($p)) {
            require_once $p;
            $included = true;
            break;
        }
    }

    if (!$included) {
        http_response_code(500);
        echo json_encode(['success' => false, 'message' => 'Không tìm thấy file db_connect.php']);
        exit;
    }

    foreach (['$conn', '$mysqli', '$db', '$pdo', '$link'] as $var) {
        $name = trim($var, '$');
        if (isset($GLOBALS[$name])) {
            return $GLOBALS[$name];
        }
    }

    foreach ($GLOBALS as $g) {
        if ($g instanceof mysqli || $g instanceof PDO) return $g;
    }

    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Không tìm thấy kết nối DB']);
    exit;
}

function create_jwt($payload = [])
{
    if (class_exists('\Firebase\JWT\JWT')) {
        $issuedAt   = time();
        $expire     = $issuedAt + 60 * 60 * 24 * 7;
        $token = array_merge([
            'iat' => $issuedAt,
            'exp' => $expire,
        ], $payload);
        return \Firebase\JWT\JWT::encode($token, JWT_SECRET, 'HS256');
    }
    return bin2hex(random_bytes(32));
}

function respond_json($data)
{
    ob_clean();
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data);
    ob_end_flush();
    exit;
}
