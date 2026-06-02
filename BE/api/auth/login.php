<?php
$paths = [
    __DIR__ . '/bootstrap.php',
    __DIR__ . '/../bootstrap.php',
    __DIR__ . '/../../bootstrap.php'
];

$found = false;
foreach ($paths as $path) {
    if (file_exists($path)) {
        require_once $path;
        $found = true;
        break;
    }
}

if (!$found) {
    die(json_encode(['success' => false, 'message' => 'Không tìm thấy file bootstrap.php']));
}

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
if ($method !== 'POST') {
    http_response_code(405);
    respond_json(['success' => false, 'message' => 'Method not allowed']);
}

$input = json_decode(file_get_contents('php://input'), true);
$email = trim($input['email'] ?? '');
$password = $input['password'] ?? '';

if (!$email || !$password) {
    respond_json(['success' => false, 'message' => 'Email và mật khẩu là bắt buộc.']);
}

$db = get_db_conn();
if (!$db) {
    respond_json(['success' => false, 'message' => 'Lỗi kết nối CSDL']);
}

$is_pdo = ($db instanceof PDO);
try {
    if ($is_pdo) {
        $stmt = $db->prepare("SELECT user_id, email, full_name, password_hash, role, account_type, status, avatar FROM users WHERE email = :email LIMIT 1");
        $stmt->execute([':email' => $email]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);
    } else {
        $stmt = $db->prepare("SELECT user_id, email, full_name, password_hash, role, account_type, status, avatar FROM users WHERE email = ? LIMIT 1");
        $stmt->bind_param('s', $email);
        $stmt->execute();
        $res = $stmt->get_result();
        $user = $res->fetch_assoc();
    }
} catch (Exception $e) {
    respond_json(['success' => false, 'message' => 'Lỗi truy vấn: ' . $e->getMessage()]);
}

if (!$user) {
    respond_json(['success' => false, 'message' => 'Tài khoản không tồn tại.']);
}


$pwHash = $user['password_hash'] ?? $user['password'] ?? null;
if (!password_verify($password, $pwHash)) {
    respond_json(['success' => false, 'message' => 'Mật khẩu không đúng.']);
}

$token = create_jwt([
    'sub' => (int)$user['user_id'],
    'email' => $user['email'],
    'role' => $user['role'] ?? 'user'
]);

respond_json([
    'success' => true,
    'message' => 'Đăng nhập thành công',
    'token' => $token,
    'user' => [
        'user_id' => (int)$user['user_id'],
        'email' => $user['email'],
        'role' => $user['role']
    ]
]);
