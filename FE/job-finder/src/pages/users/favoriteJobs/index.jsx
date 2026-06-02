import { useEffect, useState } from "react";
import { useFavorite } from "../Context/FavoriteContext";
import { Link } from "react-router-dom";
import { FaHeart } from "react-icons/fa";
import axios from "axios"; // Nhớ import axios
import logo1 from "../../../assets/imgs/logo_cty/conca.jpg";
import "./style.scss";

const FavoriteJobs = () => {
    const { favorites, toggleFavorite } = useFavorite();
    const [favoriteJobsList, setFavoriteJobsList] = useState([]);
    const [loading, setLoading] = useState(true);

    // Hàm lấy ảnh (copy từ HomePage sang để xử lý ảnh lỗi)
    const getImageUrl = (imagePath) => {
        if (!imagePath) return logo1;
        if (imagePath.startsWith('http')) {
            return imagePath;
        }
        return `http://localhost/DuAnWebTuyenDung/BE${imagePath}`;
    };

    useEffect(() => {
        const fetchFavoriteJobs = async () => {
            // Nếu không có bài nào được tim thì không cần gọi API
            if (favorites.length === 0) {
                setFavoriteJobsList([]);
                setLoading(false);
                return;
            }

            try {
                // Gọi API lấy danh sách công việc (Lấy số lượng lớn để đảm bảo tìm thấy job đã lưu)
                // Tốt nhất bạn nên bảo Backend viết thêm API: get-jobs-by-ids.php gửi lên danh sách ID
                const response = await axios.get(
                    "http://localhost/DuAnWebTuyenDung/BE/admin/get-job-posts.php?limit=100"
                );

                if (response.data.success) {
                    const allJobs = response.data.data;

                    // Lọc ra những công việc có ID nằm trong danh sách favorites
                    // Lưu ý: Kiểm tra xem API trả về là 'id' hay 'job_id' để so sánh cho đúng
                    const filtered = allJobs.filter(job => favorites.includes(job.id));
                    setFavoriteJobsList(filtered);
                }
            } catch (err) {
                console.error("Lỗi khi tải danh sách yêu thích:", err);
            } finally {
                setLoading(false);
            }
        };

        fetchFavoriteJobs();
    }, [favorites]); // Chạy lại khi danh sách favorites thay đổi

    if (loading) {
        return <div className="favorite-jobs-page" style={{ textAlign: 'center', marginTop: '50px' }}>Đang tải...</div>;
    }

    return (
        <div className="favorite-jobs-page">
            <h1 className="page-title">Việc làm đã lưu ({favorites.length})</h1>

            {favoriteJobsList.length === 0 ? (
                <div className="empty-state">
                    <p>Bạn chưa lưu việc làm nào hoặc bài đăng đã bị xóa.</p>
                    <Link to="/" className="back-home-btn">
                        Về trang chủ
                    </Link>
                </div>
            ) : (
                <div className="job-list">
                    {favoriteJobsList.map((job) => (
                        <div key={job.id} className="job-card">
                            <div className="job-logo">
                                <img
                                    src={getImageUrl(job.logo)}
                                    alt={job.company}
                                    onError={(e) => { e.target.src = logo1; }}
                                />
                            </div>

                            <div className="job-info">
                                <h3 className="job-title">
                                    <Link to={`/job/${job.id}`}>{job.title}</Link>
                                </h3>
                                <p className="company-name">{job.company}</p>
                                <div className="job-meta">
                                    <span className="salary">{job.salary}</span>
                                    <span className="location">{job.location}</span>
                                </div>
                            </div>

                            <button
                                className="save-icon active"
                                onClick={() => toggleFavorite(job.id)}
                            >
                                <FaHeart size={20} color="#00b14f" />
                            </button>
                        </div>
                    ))}
                </div>
            )}
        </div>
    );
};

export default FavoriteJobs;