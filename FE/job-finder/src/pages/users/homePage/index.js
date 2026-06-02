import { memo, useState, useRef, useEffect } from "react";
import logo_title from "../../../assets/imgs/logo/label-toppy-ai.png";
import {
    IoIosArrowDropleft,
    IoIosArrowDropright,
} from "react-icons/io";
import { IoFilterSharp } from "react-icons/io5";
import { FaRegHeart, FaHeart } from "react-icons/fa"; 
import { FaChevronDown, FaCheck } from "react-icons/fa6";
import logo1 from "../../../assets/imgs/logo_cty/conca.jpg";
import "./style.scss";
import Pagination from "./Pagination";
import Slider from "./Slider";
import { Link } from "react-router-dom";
import { useFavorite } from "../Context/FavoriteContext";
import axios from "axios";

const HomePage = () => {
    const { toggleFavorite, isFavorite } = useFavorite(); 
    const [selected, setSelected] = useState("Ngẫu nhiên");
    const [filterType, setFilterType] = useState("Địa điểm");
    const scrollRef = useRef();
    const [selectedCategory, setSelectedCategory] = useState("Tất cả");
    const [openDropdown, setOpenDropdown] = useState(false);
    const [jobs, setJobs] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const [page, setPage] = useState(1);
    const [totalPages, setTotalPages] = useState(1);
    const [totalJobs, setTotalJobs] = useState(0);

    const locations = [
        "Ngẫu nhiên",
        "Hà Nội",
        "Thành phố Hồ Chí Minh",
        "Miền Bắc",
        "Miền Nam",
    ];

    const [categories, setCategories] = useState([]);
    const [loadingCategories, setLoadingCategories] = useState(true);

    const companies = [
        {
            id: 1,
            name: "CÔNG TY CỔ PHẦN TẬP ĐOÀN KAROFI",
            industry: "Điện tử / Điện lạnh",
            jobs: 54,
            logo: "/images/fpt-logo.png",
        },
        {
            id: 2,
            name: "CÔNG TY CỔ PHẦN VNVC",
            industry: "Y tế / Dịch vụ",
            jobs: 32,
            logo: "/images/vnvc-logo.png",
        },
        {
            id: 3,
            name: "CÔNG TY GOLDEN GATE",
            industry: "Nhà hàng / Dịch vụ",
            jobs: 21,
            logo: "/images/goldengate-logo.png",
        },
    ];

    const filterOptions = ["Địa điểm", "Mức lương", "Kinh nghiệm", "Ngành nghề"];

    const fetchCategories = async () => {
        try {
            setLoadingCategories(true);
            const response = await axios.get(
                "http://localhost/BE/admin/get-categories-with-count.php"
            );

            if (response.data.success) {
                setCategories(response.data.data);
            }
        } catch (err) {
            console.error("❌ Error fetching categories:", err);
        } finally {
            setLoadingCategories(false);
        }
    };

    const fetchJobs = async () => {
        try {
            setLoading(true);
            setError(null);

            const params = {
                page: page,
                limit: 12,
                location: selected !== "Ngẫu nhiên" ? selected : "",
                category_id: selectedCategory !== "Tất cả" ? 
                    categories.find(cat => cat.name === selectedCategory)?.id : ""
            };

            const response = await axios.get(
                "http://localhost/BE/admin/get-job-posts.php",
                { params }
            );

            console.log("✅ API Response:", response.data);

            if (response.data.success) {
                setJobs(response.data.data);
                setTotalPages(response.data.pagination.total_pages);
                setTotalJobs(response.data.pagination.total_jobs);
            } else {
                setError("Không thể tải danh sách công việc");
            }
        } catch (err) {
            console.error("❌ Error fetching jobs:", err);
            setError("Lỗi kết nối đến server");
        } finally {
            setLoading(false);
        }
    };
    useEffect(() => {
        fetchCategories();
    }, []);

    useEffect(() => {
        fetchJobs();
    }, [page, selected, selectedCategory]);

    const scrollLeft = () => {
        scrollRef.current.scrollBy({ left: -700, behavior: "smooth" });
    };

    const scrollRight = () => {
        scrollRef.current.scrollBy({ left: 700, behavior: "smooth" });
    };

    const getImageUrl = (imagePath) => {
        if (!imagePath) return logo1; 
        if (imagePath.startsWith('http')) {
            return imagePath;
        }
        
        return `http://localhost/BE${imagePath}`;
    };

    return (
        <div className="job-section">
            {/* ---- HEADER ---- */}
            <div className="box-header">
                <div className="box-header-left">
                    <div className="box-header-title">Việc làm tốt nhất</div>
                    <div className="box-logo">
                        <img src={logo_title} alt="logo" />
                    </div>
                </div>
                <div className="box-header-right">
                    <span className="box-header-right-text">Xem tất cả</span>
                    <div className="box-header-right-icon">
                        <IoIosArrowDropleft className="icon-left" size={32} color="#00b14f" />
                        <IoIosArrowDropright className="icon-right" size={32} color="#00b14f" />
                    </div>
                </div>
            </div>

            {/* ---- THANH LỌC ---- */}
            <div className="box-filter">
                <div className="filter-left">
                    <IoFilterSharp className="filter-icon" />
                    <span className="filter-label">Lọc theo:</span>

                    <div className="filter-dropdown">
                        <button
                            className="filter-btn"
                            onClick={() => setOpenDropdown(!openDropdown)}
                        >
                            {filterType}
                            <FaChevronDown
                                className={`dropdown-icon ${openDropdown ? "rotate" : ""}`}
                            />
                        </button>

                        {openDropdown && (
                            <div className="dropdown-menu">
                                {filterOptions.map((option) => (
                                    <div
                                        key={option}
                                        className={`dropdown-item ${filterType === option ? "active" : ""}`}
                                        onClick={() => {
                                            setFilterType(option);
                                            setOpenDropdown(false);
                                        }}
                                    >
                                        <span>{option}</span>
                                        {filterType === option && (
                                            <FaCheck className="check-icon" />
                                        )}
                                    </div>
                                ))}
                            </div>
                        )}
                    </div>
                </div>

                <div className="filter-tags">
                    <IoIosArrowDropleft className="icon-left" size={32} color="#00b14f" />
                    {locations.map((loc) => (
                        <button
                            key={loc}
                            className={`tag-btn ${selected === loc ? "active" : ""}`}
                            onClick={() => {
                                setSelected(loc);
                                setPage(1); 
                            }}
                        >
                            {loc}
                        </button>
                    ))}
                    <IoIosArrowDropright className="icon-left1" size={32} color="#00b14f" />
                </div>
            </div>
            
            {/* ---- HIỂN THỊ JOBS ---- */}
            {loading ? (
                <div className="loading-container">
                    <p>Đang tải danh sách công việc...</p>
                </div>
            ) : error ? (
                <div className="error-container">
                    <p style={{ color: 'red' }}>{error}</p>
                    <button onClick={fetchJobs}>Thử lại</button>
                </div>
            ) : jobs.length === 0 ? (
                <div className="empty-container">
                    <p>Không tìm thấy công việc nào</p>
                </div>
            ) : (
                <div className="job-list">
                    {jobs.map((job) => {
                        if (!job || !job.id) return null;
                        const isJobFavorite = isFavorite(job.id);
                        
                        return (
                            <div key={job.id} className="job-card">
                                <div className="job-logo">
                                    <img 
                                        src={getImageUrl(job.logo)} 
                                        alt={job.company}
                                        onError={(e) => {
                                            e.target.src = logo1;
                                        }}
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
                                    className={`save-icon ${isJobFavorite ? "active" : ""}`}
                                    onClick={() => toggleFavorite(job.id)}
                                >
                                    {isJobFavorite ? (
                                        <FaHeart size={20} color="#00b14f" />
                                    ) : (
                                        <FaRegHeart size={20} />
                                    )}
                                </button>
                            </div>
                        );
                    })}
                </div>
            )}
            

            <Pagination
                currentPage={page}
                totalPages={totalPages}
                onPageChange={setPage}
                prevIcon={<IoIosArrowDropleft />}
                nextIcon={<IoIosArrowDropright />}
                color="#00b14f"
            />
            
            <Slider />
            
            <div className="section-divider">
                <div className="company-list">
                    <div className="category-container" ref={scrollRef}>
                        <button
                            className={`category-btn ${selectedCategory === "Tất cả" ? "active" : ""}`}
                            onClick={() => {
                                setSelectedCategory("Tất cả");
                                setPage(1); // Reset về trang 1
                            }}
                        >
                            Tất cả
                        </button>

                        {loadingCategories ? (
                            <span style={{ padding: '10px', color: '#666' }}>Đang tải...</span>
                        ) : (
                            categories.map((cat) => (
                                <button
                                    key={cat.id}
                                    className={`category-btn ${selectedCategory === cat.name ? "active" : ""}`}
                                    onClick={() => {
                                        setSelectedCategory(cat.name);
                                        setPage(1); // Reset về trang 1
                                    }}
                                    title={cat.description} // Hiển thị tooltip khi hover
                                >
                                    {cat.name}
                                    {cat.job_count > 0 && (
                                        <span className="job-count-badge">({cat.job_count})</span>
                                    )}
                                </button>
                            ))
                        )}
                    </div>
                    <div className="company-header">
                        <div className="scroll-controls">
                            <button className="scroll-btn" onClick={scrollLeft}>
                                <IoIosArrowDropleft />
                            </button>
                            <button className="scroll-btn" onClick={scrollRight}>
                                <IoIosArrowDropright />
                            </button>
                        </div>
                    </div>
                </div>
                <div className="company-list-divider">
                    {companies.map((company) => (
                        <article key={company.id} className="company-card" aria-labelledby={`company-${company.id}`}>
                            <div className="card-inner">
                                <div className="left">
                                    <div className="logo-wrap">
                                        <img src={company.logo} alt={company.name} />
                                    </div>
                                </div>

                                <div className="center">
                                    <h3 id={`company-${company.id}`} className="company-title">
                                        <a href="#" aria-label={`Xem chi tiết ${company.name}`}>{company.name}</a>
                                    </h3>
                                    <p className="company-industry">{company.industry}</p>

                                    <div className="meta-row">
                                        <div className="meta-left">
                                            <span className="icon-briefcase" aria-hidden="true">🧳</span>
                                            <span className="jobs-count">{company.jobs} việc làm</span>
                                        </div>
                                    </div>
                                </div>

                                <div className="right">
                                    <button className="follow-btn" type="button" aria-pressed="false">
                                        + Theo dõi
                                    </button>
                                </div>
                            </div>
                        </article>
                    ))}
                </div>
            </div>
        </div>
    );
};

export default memo(HomePage);