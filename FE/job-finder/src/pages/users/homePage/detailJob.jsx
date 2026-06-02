import { useNavigate, useParams, useLocation } from "react-router-dom";
import { useState, useEffect } from "react";
import axios from "axios";
import ApplyModal from "./ApplyModal";
import "./detailJob.scss";

const DetailJob = () => {
    const navigate = useNavigate();
    const { id } = useParams();
    const { state } = useLocation();
    const [selectedImage, setSelectedImage] = useState(null);
    const [openApply, setOpenApply] = useState(false);

    const [job, setJob] = useState(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        const fetchJobDetail = async () => {
            try {
                setLoading(true);
                setError(null);

                const response = await axios.get(
                    `http://localhost/DuAnWebTuyenDung/BE/admin/get-job-detail.php?id=${id}`
                );

                console.log("✅ Job Detail Response:", response.data);

                if (response.data.success) {
                    const apiJob = response.data.data;

                    const transformedJob = {
                        id: apiJob.id,
                        title: apiJob.title,
                        salary: apiJob.salary,
                        location: apiJob.location,
                        company: apiJob.company.name,
                        logo: getImageUrl(apiJob.company.logo),
                        deadline: formatDate(apiJob.updated_at),
                        experience: apiJob.level || "Không yêu cầu kinh nghiệm",
                        companySize: apiJob.company.size || "Chưa cập nhật",
                        industry: apiJob.industry || "Chưa xác định",
                        address: apiJob.company.address || apiJob.location,
                        description: parseTextToArray(apiJob.description),
                        jobRequirements: parseTextToArray(apiJob.requirements),

                        tags: [
                            apiJob.category?.name,
                            apiJob.level,
                            apiJob.work_form,
                            apiJob.job_type
                        ].filter(Boolean),

                        expertise: parseTextToArray(apiJob.requirements).slice(0, 4) || [
                            "Đang cập nhật thông tin"
                        ],

                        benefits: [
                            "Lương cạnh tranh",
                            "Được đào tạo",
                            "Môi trường chuyên nghiệp"
                        ],

                        images: apiJob.images && apiJob.images.length > 0
                            ? apiJob.images.map(img => getImageUrl(img))
                            : [],

                        level: apiJob.level || "Nhân viên",
                        education: apiJob.education || "Không yêu cầu",
                        quantity: apiJob.quantity ? `${apiJob.quantity} người` : "1 người",

                        companyWebsite: apiJob.company.website,
                        companyDescription: apiJob.company.description
                    };

                    setJob(transformedJob);
                } else {
                    setError("Không tìm thấy công việc");
                }
            } catch (err) {
                console.error("❌ Error fetching job:", err);
                setError("Lỗi kết nối đến server");
            } finally {
                setLoading(false);
            }
        };

        if (id) {
            fetchJobDetail();
        }
    }, [id]);
    const getImageUrl = (imagePath) => {
        if (!imagePath) return "https://via.placeholder.com/120x120?text=Logo";
        if (imagePath.startsWith('http')) return imagePath;
        return `http://localhost/DuAnWebTuyenDung/BE${imagePath}`;
    };

    const formatDate = (dateString) => {
        if (!dateString) return "N/A";
        const date = new Date(dateString);
        return date.toLocaleDateString("vi-VN", {
            day: "2-digit",
            month: "2-digit",
            year: "numeric"
        });
    };

    const parseTextToArray = (text) => {
        if (!text) return [];

        let items = text.split('\n').filter(line => line.trim());

        if (items.length <= 1) {
            items = text.split('.').filter(line => line.trim());
        }

        if (items.length <= 1) {
            return [text];
        }

        return items.map(item => item.trim()).filter(item => item.length > 0);
    };

    const openImageModal = (imageSrc) => {
        setSelectedImage(imageSrc);
    };

    const closeImageModal = () => {
        setSelectedImage(null);
    };

    if (loading) {
        return (
            <div className="detail-job__loading">
                <div className="spinner"></div>
                <p>Đang tải thông tin công việc...</p>
            </div>
        );
    }

    if (error || !job) {
        return (
            <div className="detail-job__notfound">
                <p>{error || "Không tìm thấy thông tin công việc."}</p>
                <button onClick={() => window.history.back()}>← Quay lại</button>
            </div>
        );
    }
    const handleApplyClick = () => {
        const token = localStorage.getItem("token");

        if (!token) {
            navigate("/login", {
                state: { redirectTo: `/job/${id}` }
            });
            return;
        }

        setOpenApply(true);
    };


    return (
        <div className="detail-job">
            {/* ===== HEADER ===== */}
            <header className="detail-job__header">
                <div className="header-left">
                    <h1 className="job-title">{job.title}</h1>
                    <div className="job-meta">
                        <div className="meta-item">
                            <span className="icon">💰</span>
                            <span>{job.salary}</span>
                        </div>
                        <div className="meta-item">
                            <span className="icon">📍</span>
                            <span>{job.location}</span>
                        </div>
                        <div className="meta-item">
                            <span className="icon">🎓</span>
                            <span>{job.experience}</span>
                        </div>
                    </div>

                    <div className="job-deadline">
                        <span>🕒 Hạn nộp hồ sơ: {job.deadline}</span>
                    </div>

                    <div className="job-actions">
                        <button
                            className="btn-apply"
                            onClick={handleApplyClick}
                        >
                            Ứng tuyển ngay
                        </button>


                        <button className="btn-save">♡ Lưu tin</button>
                    </div>

                    {/* --- MODAL ỨNG TUYỂN --- */}
                    <ApplyModal
                        open={openApply}
                        onClose={() => setOpenApply(false)}
                    />
                </div>

                <div className="header-right">
                    <div className="company-card">
                        <img src={job.logo} alt={job.company} className="company-logo" />
                        <h3 className="company-name">{job.company}</h3>

                        <ul className="company-info">
                            <li>👥 Quy mô: {job.companySize}</li>
                            <li>🏢 Lĩnh vực: {job.industry}</li>
                            <li>📍 Địa điểm: {job.address}</li>
                        </ul>

                        {job.companyWebsite && (
                            <a
                                href={job.companyWebsite}
                                target="_blank"
                                rel="noopener noreferrer"
                                className="view-company"
                            >
                                Xem trang công ty →
                            </a>
                        )}
                    </div>
                </div>
            </header>

            {/* ===== MAIN ===== */}
            <main className="detail-job__main">
                <section className="detail-job__content">
                    <div className="section">
                        <h2>Chi tiết tin tuyển dụng</h2>

                        {job.tags && job.tags.length > 0 && (
                            <div className="tags">
                                {job.tags.map((tag, index) => (
                                    <span key={index} className="tag">{tag}</span>
                                ))}
                            </div>
                        )}

                        <h3>Mô tả công việc</h3>
                        <ul className="list-disc">
                            {job.description.map((item, index) => (
                                <li key={index}>{item}</li>
                            ))}
                        </ul>

                        {/* Mục Yêu cầu */}
                        <h3>Yêu cầu</h3>
                        <ul className="list-disc">
                            {job.jobRequirements.map((item, index) => (
                                <li key={index}>{item}</li>
                            ))}
                        </ul>

                        {/* Mục Chuyên môn */}
                        {job.expertise && job.expertise.length > 0 && (
                            <>
                                <h3>Chuyên môn</h3>
                                <ul className="list-disc">
                                    {job.expertise.map((item, index) => (
                                        <li key={index}>{item}</li>
                                    ))}
                                </ul>
                            </>
                        )}

                        <h3>Quyền lợi</h3>
                        <ul className="list-disc">
                            {job.benefits.map((item, index) => (
                                <li key={index}>{item}</li>
                            ))}
                        </ul>

                        {/* Gallery ảnh */}
                        {job.images && job.images.length > 0 && (
                            <div className="job-images">
                                <h3>Hình ảnh văn phòng</h3>
                                <div className="image-gallery">
                                    {job.images.map((image, index) => (
                                        <div
                                            key={index}
                                            className="gallery-item"
                                            onClick={() => openImageModal(image)}
                                        >
                                            <img
                                                src={image}
                                                alt={`Ảnh ${index + 1}`}
                                                onError={(e) => {
                                                    e.target.src = "https://via.placeholder.com/300x200?text=No+Image";
                                                }}
                                            />
                                        </div>
                                    ))}
                                </div>
                            </div>
                        )}
                    </div>
                </section>

                <aside className="detail-job__sidebar">
                    <div className="sidebar-box">
                        <h3>Thông tin chung</h3>
                        <ul>
                            <li>🧑‍💼 Cấp bậc: {job.level}</li>
                            <li>🎓 Học vấn: {job.education}</li>
                            <li>👥 Số lượng tuyển: {job.quantity}</li>
                        </ul>
                    </div>

                    <div className="sidebar-box">
                        <h3>Địa điểm làm việc</h3>
                        <p>📍 {job.address}</p>
                    </div>

                    <div className="sidebar-box">
                        <h3>Cách thức ứng tuyển</h3>
                        <p>Ứng viên nộp hồ sơ trực tuyến bằng cách bấm <strong>Ứng tuyển ngay</strong> dưới đây.</p>
                        <button
                            className="btn-apply-sidebar"
                            onClick={() => setOpenApply(true)}
                        >
                            Ứng tuyển ngay
                        </button>
                        <p className="deadline-note">Hạn nộp hồ sơ: {job.deadline}</p>
                    </div>
                </aside>
            </main>

            {/* Modal xem ảnh */}
            {selectedImage && (
                <div className="image-modal" onClick={closeImageModal}>
                    <div className="modal-content" onClick={(e) => e.stopPropagation()}>
                        <span className="close-btn" onClick={closeImageModal}>&times;</span>
                        <img src={selectedImage} alt="Preview" />
                    </div>
                </div>
            )}
        </div>
    );
};

export default DetailJob;