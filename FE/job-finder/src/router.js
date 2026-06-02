import { Routes, Route } from "react-router-dom";
import { ROUTES } from "./utils/router";
import HomePage from "./pages/users/homePage";
import MasterLayout from "./pages/users/theme/masterLayout";
import DetailJob from "./pages/users/homePage/detailJob";
import FavoriteJobs from "./pages/users/favoriteJobs";
import LoginForm from "./pages/users/login/LoginForm";


const RouterCustom = () => {
    return (
        <Routes>
            {/* Trang chủ */}
            <Route
                path={ROUTES.USER.HOME}
                element={
                    <MasterLayout>
                        <HomePage />
                    </MasterLayout>
                }
            />

            {/* Trang chi tiết công việc */}
            <Route
                path="/job/:id"
                element={
                    <MasterLayout>
                        <DetailJob />
                    </MasterLayout>
                }
            />

            {/* Trang việc làm yêu thích - THÊM ROUTE NÀY */}
            <Route
                path="/favorite-jobs"
                element={
                    <MasterLayout>
                        <FavoriteJobs />
                    </MasterLayout>
                }
            />
            {/* Trang đăng nhập */}
            <Route path="/login" element={<LoginForm />} />
        </Routes>
    );
};

export default RouterCustom;