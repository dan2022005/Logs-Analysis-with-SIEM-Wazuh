# Enterprise Security Architecture — Proposed Design

Nguồn: báo cáo Chuyên đề cơ sở, Chương 2, mục 2.1–2.4 và Hình 2.1 (trang in 12–22).

| Vùng | Thành phần | Mục tiêu |
|---|---|---|
| WAN / Gateway | pfSense, Suricata | Kiểm soát lưu lượng, giám sát mạng |
| VLAN 10 | Máy trạm, DHCP, file server | Giám sát endpoint, giới hạn truy cập |
| VLAN 20 | Web server, SSH gateway | Cô lập dịch vụ công cộng |
| VLAN 30 | Wazuh central components, SOC analyst | Thu thập, phân tích và quản trị |

Đề xuất chính sách mặc định từ chối lưu lượng liên vùng, chỉ mở kết nối phục vụ nghiệp vụ và chuyển log cần thiết. VLAN không tự bảo đảm cách ly nếu thiếu ACL/firewall. Suricata ở chế độ IDS chỉ phát hiện; IPS là cấu hình khác. Cần kiểm chứng khả năng quan sát từng interface và phương án chuyển EVE JSON bằng relay/syslog phù hợp; không mặc định Wazuh Agent chạy trực tiếp trên pfSense.

Chương 3 chỉ mô tả lab VMware NAT với ba VM. Kiến trúc trên không phải bằng chứng đã triển khai đầy đủ VLAN hoặc kiểm thử firewall doanh nghiệp.
