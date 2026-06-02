import React from "react";
import "./ApplyModal.scss";

export default function ApplyModal({ open, onClose }) {
    if (!open) return null;

    return (
        <div className="apply-modal-overlay">
            <div className="apply-modal-container">
                <button className="close-btn" onClick={onClose}>×</button>

                <h2 className="job-title">Ứng tuyển CRO Specialist</h2>

                <div className="upload-section">
                    <h3>Chọn CV để ứng tuyển</h3>
                    <p>Tải lên CV (.doc, .docx, .pdf ≤ 5MB)</p>

                    <label className="btn-upload">
                        Chọn CV
                        <input type="file" hidden />
                    </label>
                </div>

                <form className="apply-form">
                    <label>Họ và tên *</label>
                    <input type="text" placeholder="Họ tên hiển thị với NTD" />

                    <div className="row">
                        <div className="col">
                            <label>Email *</label>
                            <input type="email" placeholder="Email hiển thị với NTD" />
                        </div>
                        <div className="col">
                            <label>Số điện thoại *</label>
                            <input type="text" placeholder="Số điện thoại hiển thị với NTD" />
                        </div>
                    </div>

                    <label>Địa điểm làm việc mong muốn *</label>
                    <input type="text" placeholder="TP. Hồ Chí Minh, Hà Nội..." />

                    <button type="submit" className="btn-submit">
                        Nộp hồ sơ ứng tuyển
                    </button>
                </form>
            </div>
        </div>
    );
}
