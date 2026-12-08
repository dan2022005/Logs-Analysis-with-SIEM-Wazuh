# Điều tra TCP SYN Flood

Nguồn: báo cáo mục 3.3.2. Ngày 17/06/2026, lab ghi nhận cảnh báo SYN Flood của Suricata trên endpoint `client`.

![Tài nguyên tiến trình](../docs/images/hinh-3-7.png)

![Lưu lượng TCP trong Wireshark](../docs/images/hinh-3-8.png)

![Cảnh báo mạng trên Wazuh](../docs/images/hinh-3-9.png)

| Quan sát | Giá trị |
|---|---|
| Wazuh Rule ID / mức | 86601 / 3 |
| CPU tiến trình Suricata | 110,6% |
| RAM tiến trình Suricata | 19,7% |
| CPU tiến trình ksoftirqd | 78,2% |

Đối chiếu thời gian, địa chỉ đích, cờ TCP và cảnh báo EVE JSON. IP nguồn giả mạo không phải danh tính đã xác minh. Đây là mô phỏng DoS từ một máy, không đủ bằng chứng kết luận DDoS.

CPU trên 100% có thể phản ánh sử dụng nhiều lõi. Chưa có phép đo độ trễ dịch vụ, khả năng xử lý sự kiện hoặc hiệu quả ngăn chặn; không kết luận dịch vụ đã ngừng hoạt động chỉ từ các ảnh.
