<?php
// api/add_user.php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
// Khi dùng FormData, trình duyệt tự gửi Content-Type multipart/form-data, 
// nên header Content-Type application/json ở đây chỉ mang tính tham khảo hoặc trả về
header("Access-Control-Allow-Headers: Content-Type");
// header("Content-Type: application/json; charset=UTF-8"); // Có thể giữ hoặc bỏ

// Xử lý preflight request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit(0);
}

include '../database/db_connect.php';

// --- PHẦN 1: LẤY DỮ LIỆU TỪ $_POST (Do Frontend gửi FormData) ---
// Kiểm tra các trường bắt buộc
if (isset($_POST['username']) && isset($_POST['email']) && isset($_POST['password']) && isset($_POST['role'])) {

    // Sanitize dữ liệu để tránh lỗi SQL (ví dụ tên công ty có dấu nháy ')
    $username_val = mysqli_real_escape_string($conn, $_POST['username']);
    $email = mysqli_real_escape_string($conn, $_POST['email']);
    $password_raw = $_POST['password'];
    $role = mysqli_real_escape_string($conn, $_POST['role']);

    // Kiểm tra email trùng lặp
    $checkQuery = "SELECT email FROM users WHERE email = '$email'";
    $result = $conn->query($checkQuery);
    if ($result->num_rows > 0) {
        echo json_encode(["status" => "error", "message" => "Email này đã được sử dụng!"]);
        exit();
    }

    $password_hash = password_hash($password_raw, PASSWORD_BCRYPT);

    // --- PHẦN 2: INSERT VÀO BẢNG USERS ---
    $sql = "INSERT INTO users (username, email, password_hash, role, status, created_at, avatar) 
            VALUES ('$username_val', '$email', '$password_hash', '$role', 1, NOW(), '')";

    if ($conn->query($sql) === TRUE) {
        $new_user_id = $conn->insert_id;

        // Tạo profile mặc định
        $sql_profile = "INSERT INTO user_profiles (user_id, created_at, updated_at) 
                        VALUES ('$new_user_id', NOW(), NOW())";
        $conn->query($sql_profile);

        // --- PHẦN 3: XỬ LÝ INSERT VÀO BẢNG EMPLOYERS (NẾU LÀ NHÀ TUYỂN DỤNG) ---
        if ($role === 'employer') {
            // Lấy thông tin công ty từ $_POST
            $company_name = isset($_POST['companyName']) ? mysqli_real_escape_string($conn, $_POST['companyName']) : '';
            $phone = isset($_POST['phone']) ? mysqli_real_escape_string($conn, $_POST['phone']) : '';
            $website = isset($_POST['website']) ? mysqli_real_escape_string($conn, $_POST['website']) : '';
            $address = isset($_POST['address']) ? mysqli_real_escape_string($conn, $_POST['address']) : '';

            // --- XỬ LÝ UPLOAD LOGO ---
            $logoPathDatabase = ''; // Giá trị mặc định lưu vào DB (NULL hoặc rỗng)

            if (isset($_FILES['logo']) && $_FILES['logo']['error'] === UPLOAD_ERR_OK) {
                // 1. Định nghĩa thư mục lưu trữ (tương đối so với file php này)
                // Giả sử cấu trúc: BE/admin/add_user.php -> ra ngoài 2 cấp -> vào public/logos
                $target_dir = "../../public/logos/";

                // Kiểm tra nếu thư mục chưa có thì tạo (tùy chọn)
                if (!file_exists($target_dir)) {
                    mkdir($target_dir, 0777, true);
                }

                // 2. Tạo tên file mới để tránh trùng (dùng time + tên gốc)
                $file_extension = pathinfo($_FILES["logo"]["name"], PATHINFO_EXTENSION);
                $new_file_name = time() . '_' . uniqid() . '.' . $file_extension;
                $target_file = $target_dir . $new_file_name;

                // 3. Di chuyển file từ bộ nhớ tạm vào thư mục đích
                if (move_uploaded_file($_FILES["logo"]["tmp_name"], $target_file)) {
                    // Lưu đường dẫn tương đối để frontend dễ gọi
                    // Ví dụ: /public/logos/123456_abc.png
                    $logoPathDatabase = '../public/logos/' . $new_file_name;
                }
            }
            $sql_employer = "INSERT INTO employers (user_id, company_name, company_website, phone, address, logo) 
                             VALUES ('$new_user_id', '$company_name', '$website', '$phone', '$address', '$logoPathDatabase')";

            if (!$conn->query($sql_employer)) {
                echo json_encode(["status" => "warning", "message" => "Tạo tài khoản thành công nhưng lỗi lưu thông tin công ty: " . $conn->error]);
                exit();
            }
        }

        echo json_encode(["status" => "success", "message" => "Thêm tài khoản thành công!"]);
    } else {
        echo json_encode(["status" => "error", "message" => "Lỗi hệ thống: " . $conn->error]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Vui lòng điền đầy đủ thông tin"]);
}

$conn->close();
