<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') { exit(0); }
error_reporting(E_ALL);
ini_set('display_errors', 1);

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Content-Type: application/json; charset=UTF-8");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

include("../database/db_connect.php");

$page = isset($_GET['page']) ? intval($_GET['page']) : 1;
$limit = isset($_GET['limit']) ? intval($_GET['limit']) : 12;
$location = isset($_GET['location']) && $_GET['location'] !== '' ? trim($_GET['location']) : null;
$category_id = isset($_GET['category_id']) ? intval($_GET['category_id']) : 0;
$search = isset($_GET['search']) ? trim($_GET['search']) : null;

$offset = ($page - 1) * $limit;

$where = "jp.status = 'active'";
$params = [];
$types = "";

if (!empty($location)) {
    $where .= " AND jp.location LIKE ?";
    $params[] = "%$location%";
    $types .= "s";
}

if ($category_id > 0) {
    $where .= " AND jp.category_id = ?";
    $params[] = $category_id;
    $types .= "i";
}

if (!empty($search)) {
    $where .= " AND (jp.title LIKE ? OR jp.description LIKE ? OR e.company_name LIKE ?)";
    $search_param = "%$search%";
    $params[] = $search_param;
    $params[] = $search_param;
    $params[] = $search_param;
    $types .= "sss";
}

$count_sql = "
    SELECT COUNT(*) AS total
    FROM job_posts jp
    LEFT JOIN employers e ON jp.employer_id = e.employer_id
    WHERE $where
";

$stmt_count = $conn->prepare($count_sql);

if (!empty($params)) {
    $stmt_count->bind_param($types, ...$params);
}

$stmt_count->execute();
$total_jobs = $stmt_count->get_result()->fetch_assoc()['total'] ?? 0;
$stmt_count->close();

$total_pages = max(1, ceil($total_jobs / $limit));

$sql = "
    SELECT 
        jp.job_id,
        jp.title,
        jp.description,
        jp.requirements,
        jp.salary_range,
        jp.location,
        jp.job_type,
        jp.level,
        jp.education,
        jp.quantity,
        jp.work_form,
        jp.images,
        jp.created_at,

        -- EMPLOYER
        e.company_name,
        e.company_website,
        e.company_size,
        e.description AS company_description,
        e.logo AS company_logo,

        -- INDUSTRY
        i.name_industry

    FROM job_posts jp
    LEFT JOIN employers e ON jp.employer_id = e.employer_id
    LEFT JOIN industry i ON e.industry_id = i.industry_id
    WHERE $where
    ORDER BY jp.created_at DESC
    LIMIT ? OFFSET ?
";

$stmt = $conn->prepare($sql);

$params2 = $params;
$types2 = $types;

$params2[] = $limit;
$params2[] = $offset;
$types2 .= "ii";

$stmt->bind_param($types2, ...$params2);

$stmt->execute();
$result = $stmt->get_result();

$jobs = [];

while ($row = $result->fetch_assoc()) {
    $gallery = json_decode($row['images'], true);
    if (!is_array($gallery)) $gallery = [];

    $jobs[] = [
        'id' => $row['job_id'],
        'title' => $row['title'],
        'company' => $row['company_name'],
        'salary' => $row['salary_range'] ?: "Thỏa thuận",
        'location' => $row['location'] ?: "Không xác định",
        'job_type' => $row['job_type'],
        'industry' => $row['name_industry'],
        'logo' => $row['company_logo'] ?? "/public/default-company.png",
        'images' => $gallery,
        'description' => $row['description'],
        'requirements' => $row['requirements'],
        'company_description' => $row['company_description'],
        'company_size' => $row['company_size'],
        'company_website' => $row['company_website'],
        'created_at' => $row['created_at']
    ];
}

$stmt->close();
$conn->close();

echo json_encode([
    "success" => true,
    "data" => $jobs,
    "pagination" => [
        "current_page" => $page,
        "total_pages" => $total_pages,
        "total_jobs" => $total_jobs,
        "per_page" => $limit,
        "has_next" => $page < $total_pages,
        "has_prev" => $page > 1,
    ]
], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
