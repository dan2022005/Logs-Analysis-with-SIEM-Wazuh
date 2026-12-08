# UC-02 — TCP SYN Flood investigation

Nguồn: mục 3.3.2, Hình 3.6–3.9. Báo cáo mô tả DoS từ một máy kiểm thử và IP nguồn giả mạo, không đủ bằng chứng kết luận DDoS nhiều máy độc lập.

| Quan sát | Giá trị báo cáo |
|---|---|
| Wazuh rule | 86601, level 3 |
| Suricata CPU | 110,6% |
| Suricata RAM | 19,7% |
| ksoftirqd CPU | 78,2% |

Đối chiếu dấu thời gian, địa chỉ đích, cờ TCP, cảnh báo EVE JSON và tài nguyên. Rule level của Wazuh không tự phản ánh tác động nghiệp vụ. CPU trên 100% có thể là sử dụng nhiều lõi; số liệu tại một thời điểm không chứng minh dịch vụ mất khả năng phục vụ. Chưa đo packet loss, EPS, độ trễ ứng dụng hoặc hiệu quả ngăn chặn.

![Resource snapshot](../docs/images/hinh-3-7.png)
![Packet evidence](../docs/images/hinh-3-8.png)
![Dashboard](../docs/images/hinh-3-9.png)
