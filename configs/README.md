# Configuration provenance

Các ví dụ Wazuh dựa trên phụ lục báo cáo, trang in 48–53. Chúng là đoạn cấu hình để merge, không phải bản sao file đang chạy. Thay đổi có chủ đích: thay đường dẫn /tmp/yara bằng /var/lib/wazuh-yara; bỏ trường log_type dư trong decoder, sửa tên trường trong mô tả cảnh báo; dùng hai rule ID FIM và hai rule ID YARA theo phụ lục. Xác minh không trùng ID và cú pháp bằng Wazuh đang cài. Luật YARA kiểm thử là ví dụ mới, không phải luật Mirai từ báo cáo. Không đóng gói rules thương mại hoặc mã độc.

- [Wazuh](wazuh/README.md)
- [Suricata](suricata/README.md)
- [YARA](yara/README.md)

Các đoạn XML đã được kiểm tra cú pháp XML chung, chưa kiểm tra ngữ nghĩa bằng Wazuh.
