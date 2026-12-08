# YARA Active Response integration

Phụ lục báo cáo (trang in 49–51) chứa `yara.sh` với thông báo bản quyền Wazuh và GPLv2. Không sao chép script này vào gói công khai do chưa xác nhận quyền phân phối bản chỉnh sửa và chưa kiểm thử an toàn.

Tham khảo [tài liệu tích hợp YARA của Wazuh](https://documentation.wazuh.com/current/proof-of-concept-guide/detect-malware-yara-integration.html) để lấy script đúng phiên bản, giữ nguyên thông báo bản quyền và giấy phép khi phân phối. Trước khi bật Active Response, rà soát đường dẫn tệp, symlink, quyền ghi rules, thời gian chờ và xử lý lỗi; giới hạn phạm vi quét vào thư mục lab. Không chạy tệp được quét. Ghi log kết quả và xác nhận Agent thu thập log Active Response.

File manager-active-response.example.xml mặc định tắt. Chỉ bật sau khi xác minh script, đường dẫn binary và rules, và kiểm thử thủ công trên tệp vô hại. Đây là phản ứng quét chữ ký, không phải cách ly hay xóa tệp.
