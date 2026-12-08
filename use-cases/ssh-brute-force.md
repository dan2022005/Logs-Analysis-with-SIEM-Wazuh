# UC-01 — SSH authentication investigation

Nguồn: báo cáo mục 3.3.1, Hình 3.2–3.5. Lab ghi nhận chuỗi xác thực SSH thất bại và một sự kiện xác thực thành công ngày 15/06/2026.

| Rule ID | Level | Diễn giải báo cáo |
|---|---|---|
| 5760 | 5 | Authentication failed |
| 5763 | 10 | Brute force |
| 40112 | 12 | Multiple failures followed by success |

Luồng bằng chứng: auth.log → Wazuh Agent → decoder/rule → Dashboard. Đối chiếu timestamp, agent.name, tài khoản và IP nguồn trong log; không suy luận quyền quản trị từ xác thực thành công. Xác minh hoạt động đăng nhập được phép hay không. Đề xuất kiểm tra session và đổi thông tin xác thực lab nếu đã lộ; chưa có bằng chứng phản ứng firewall trong kịch bản này.

![Authentication log](../docs/images/hinh-3-4.png)
![Dashboard](../docs/images/hinh-3-5.png)

MITRE ATT&CK tham khảo: T1110 (Brute Force). Đây là ánh xạ đề xuất, không phải kết quả xác minh độc lập.
