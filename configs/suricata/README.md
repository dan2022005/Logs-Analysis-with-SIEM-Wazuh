# Suricata EVE JSON

Phụ lục (trang in 48) cấu hình HOME_NET và thu thập `/var/log/suricata/eve.json` bằng Wazuh Agent. Trong lab Suricata chạy trên Ubuntu Client, không phải pfSense.

Xác nhận interface giám sát, HOME_NET theo mạng thực tế, EVE JSON được bật và quyền đọc log phù hợp với Agent. Không mở quyền đọc log cho mọi người nếu chứa dữ liệu nhạy cảm. Dùng cấu hình mặc định theo phiên bản và kiểm tra bằng `suricata -T` trước khi restart. Không cung cấp tập luật SYN Flood gốc vì báo cáo không chứa đầy đủ nội dung rule đó.

Xem [Agent snippet](../wazuh/agent-config.example.xml).
