<?php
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

// Lấy job_id từ query string
$job_id = isset($_GET['id']) ? intval($_GET['id']) : 0;

if ($job_id <= 0) {
    http_response_code(400);
    echo json_encode([
        'success' => false,
        'message' => 'Thiếu ID công việc'
    ]);
    exit;
}

// Query lấy thông tin chi tiết job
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
        jp.status,
        jp.images,
        jp.created_at,
        jp.updated_at,
        
        -- EMPLOYER INFO
        e.employer_id,
        e.company_name,
        e.company_website,
        e.company_size,
        e.phone as company_phone,
        e.address as company_address,
        e.description AS company_description,
        e.logo AS company_logo,
        
        -- INDUSTRY
        i.name_industry,
        
        -- CATEGORY
        jc.name as category_name,
        jc.description as category_description
        
    FROM job_posts jp
    LEFT JOIN employers e ON jp.employer_id = e.employer_id
    LEFT JOIN industry i ON e.industry_id = i.industry_id
    LEFT JOIN job_categories jc ON jp.category_id = jc.category_id
    WHERE jp.job_id = ?
    LIMIT 1
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $job_id);
$stmt->execute();
$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    // Parse JSON images
    $images = json_decode($row['images'], true);
    if (!is_array($images)) $images = [];
    
    // Format response
    $job_detail = [
        'id' => $row['job_id'],
        'title' => $row['title'],
        'description' => $row['description'],
        'requirements' => $row['requirements'],
        'salary' => $row['salary_range'] ?: 'Thỏa thuận',
        'location' => $row['location'] ?: 'Không xác định',
        'job_type' => $row['job_type'],
        'level' => $row['level'],
        'education' => $row['education'],
        'quantity' => $row['quantity'],
        'work_form' => $row['work_form'],
        'status' => $row['status'],
        'created_at' => $row['created_at'],
        'updated_at' => $row['updated_at'],
        
        // Company info
        'company' => [
            'id' => $row['employer_id'],
            'name' => $row['company_name'],
            'website' => $row['company_website'],
            'size' => $row['company_size'],
            'phone' => $row['company_phone'],
            'address' => $row['company_address'],
            'description' => $row['company_description'],
            'logo' => $row['company_logo'] ?: '/public/default-company.png'
        ],
        
        // Industry & Category
        'industry' => $row['name_industry'],
        'category' => [
            'name' => $row['category_name'],
            'description' => $row['category_description']
        ],
        
        // Images
        'images' => $images
    ];
    
    // Tăng lượt xem (optional)
    // $sql_view = "UPDATE job_posts SET view_count = view_count + 1 WHERE job_id = ?";
    // $stmt_view = $conn->prepare($sql_view);
    // $stmt_view->bind_param("i", $job_id);
    // $stmt_view->execute();
    // $stmt_view->close();
    
    echo json_encode([
        'success' => true,
        'data' => $job_detail
    ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    
} else {
    http_response_code(404);
    echo json_encode([
        'success' => false,
        'message' => 'Không tìm thấy công việc'
    ]);
}

$stmt->close();
$conn->close();