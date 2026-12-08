# Cấu hình và tái kiểm thử

Các đoạn cấu hình Wazuh được hiệu chỉnh từ phụ lục báo cáo (trang in 48–53), không phải bản xuất trực tiếp của hệ thống đang chạy. Phụ lục sử dụng Wazuh 4.14 và YARA 4.5.5; cần đối chiếu phiên bản thực tế.

## Thu thập nhật ký

- Cài đặt Wazuh theo [tài liệu chính thức](https://documentation.wazuh.com/current/installation-guide/index.html), đăng ký Agent trên Ubuntu Client. Cổng giao tiếp mặc định của Agent là 1514/TCP; sơ đồ gốc ghi UDP nhưng chưa xác minh được giao thức đã dùng.
- Bật EVE JSON trong Suricata, xác định interface và HOME_NET phù hợp. Kiểm tra cấu hình bằng `suricata -T`.
- Ghép các khối trong [agent-config.example.xml](wazuh/agent-config.example.xml) vào ossec.conf hiện có; không ghi đè toàn bộ. Kiểm tra quyền đọc log và tránh khai báo trùng.
- Ghép [decoder](wazuh/local_decoder.xml) và [rules](wazuh/local_rules.xml) vào cấu hình Manager. Kiểm tra ID không trùng, tên trường và kết quả bằng `wazuh-logtest`. Các tệp có nhiều phần tử gốc là đoạn cấu hình Wazuh, không phải tài liệu XML độc lập.

## Tích hợp YARA

Đường dẫn mẫu `/var/lib/wazuh-yara/` thay cho `/tmp/yara/` của lab gốc; cần tạo thư mục và đặt quyền phù hợp. Thư mục rules do quản trị viên quản lý, không cho người dùng không tin cậy sửa. Decoder đã bỏ trường dư và hiệu chỉnh mô tả cảnh báo; hiện chỉ xử lý đường dẫn không có khoảng trắng.

Luật [lab-marker.yar](yara/lab-marker.yar) là luật kiểm thử mới, không phải chữ ký Mirai. Có thể dùng một tệp văn bản chứa chuỗi `SOC_LAB_YARA_TEST_MARKER_2026` và một tệp đối chứng không chứa chuỗi để kiểm tra kết quả quét thủ công.

[manager-active-response.example.xml](wazuh/manager-active-response.example.xml) mặc định tắt. Script `yara.sh` không được đóng gói; xem [hướng dẫn tích hợp chính thức](https://documentation.wazuh.com/current/proof-of-concept-guide/detect-malware-yara-integration.html). Giữ thông báo bản quyền và giấy phép khi phân phối script bên thứ ba. Kiểm tra phạm vi quét, quyền, symlink, thời gian chờ và đường dẫn trước khi kích hoạt. Xác nhận Agent thu thập nhật ký kết quả Active Response.

Sao lưu cấu hình trước khi sửa, kiểm tra trên mạng lab cô lập và đối chiếu sự kiện gốc với Dashboard. Không thực thi tệp nghi vấn. Các ví dụ chưa được kiểm thử ngữ nghĩa trên Wazuh hoặc biên dịch bằng YARA trong lần rà soát này.
