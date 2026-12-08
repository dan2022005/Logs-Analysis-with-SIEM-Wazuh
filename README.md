# SIEM-WAZUH

![Wazuh](https://img.shields.io/badge/SIEM-Wazuh-00A9E5?style=for-the-badge)
![Suricata](https://img.shields.io/badge/NIDS-Suricata-EF7623?style=for-the-badge)
![YARA](https://img.shields.io/badge/Scanner-YARA-8B0000?style=for-the-badge)
![Kali Linux](https://img.shields.io/badge/OS-Kali_Linux-555555?style=for-the-badge)

Dự án thực hành triển khai hệ thống giám sát an ninh tập trung với Wazuh, kết hợp Suricata để phát hiện xâm nhập mạng và nghiên cứu tích hợp YARA để quét tệp nghi vấn. Lab tập trung vào thu thập nhật ký, phát hiện sự kiện và phản hồi chặn IP.

## Kiến trúc hệ thống

![Mô hình triển khai](docs/images/1.png)

Mô hình gồm ba máy Kali Linux: máy chủ Wazuh All-in-One (Manager, Indexer, Dashboard), máy được giám sát (Wazuh Agent, Suricata và YARA) và máy kiểm thử trong lab.

```mermaid
flowchart LR
    L[Nhật ký SSH] --> A[Wazuh Agent]
    S[Suricata EVE JSON] --> A
    F[FIM] --> A
    A --> M[Wazuh Manager]
    M -->|Filebeat| I[Wazuh Indexer]
    I --> D[Wazuh Dashboard]
    M -->|Active Response| R[Firewall trên endpoint]
    M -.->|Luồng tích hợp YARA| Y[Quét tệp trên endpoint]
    Y -.->|Nhật ký kết quả quét| A
```

Đường nét đứt biểu diễn luồng tích hợp YARA dự kiến; ảnh hiện có chưa xác nhận kết quả khớp luật YARA.

## Triển khai

Xem [hướng dẫn triển khai](docs/deployment.md) để cấu hình thu thập nhật ký, FIM, Suricata và kiểm tra phản hồi chủ động. Các cấu hình trong repo là bản tham khảo, không phải bản xuất đầy đủ từ lab.

## Kết quả thực nghiệm

### 1. Giám sát tính toàn vẹn tệp (FIM)

Dashboard ghi nhận các thao tác tạo, sửa và xóa tệp trên endpoint. Các luật tương ứng là `554` (tạo), `550` (sửa) và `553` (xóa).

![Sự kiện tạo, sửa và xóa tệp](docs/images/2.png)

![Rule ID của các sự kiện FIM](docs/images/2.1.png)

### 2. Phát hiện SSH Brute Force

Wazuh phân tích nhật ký xác thực SSH và sinh cảnh báo `5763` (Level 10) khi ghi nhận hành vi dò mật khẩu. Nhật ký phản hồi `651` và bảng iptables cho thấy cơ chế `firewall-drop` đã tạo luật chặn IP trong lab.

![Cảnh báo SSH Brute Force](docs/images/3.png)

<details>
<summary>Nhật ký phản hồi và kiểm tra tường lửa</summary>

![Cảnh báo firewall-drop](docs/images/4.png)

![Luật DROP trong iptables](docs/images/5.png)

</details>

### 3. Phát hiện dò quét mạng với Suricata

Wazuh Agent chuyển tiếp nhật ký EVE JSON của Suricata về máy chủ. Dashboard hiển thị các cảnh báo mạng với Rule ID `86601`. Ảnh thực nghiệm cũng ghi nhận sự kiện phản hồi `651` và luật DROP trên endpoint.

![Cảnh báo Suricata](docs/images/6.png)

<details>
<summary>Nhật ký phản hồi và kiểm tra tường lửa</summary>

![Sự kiện phản hồi firewall](docs/images/7.png)

![Luật DROP trong iptables](docs/images/8.png)

</details>

### 4. Giám sát tệp phục vụ tích hợp YARA

FIM ghi nhận tệp được tạo hoặc sửa trong thư mục `/tmp/yara/malware/` với các luật tùy chỉnh `100301` và `100300` (Level 7). Đây là dữ liệu đầu vào cho luồng quét YARA.

![Cảnh báo FIM tại thư mục quét YARA](docs/images/9.png)

<details>
<summary>Chi tiết thay đổi tệp</summary>

![Thông tin kích thước và hash của tệp](docs/images/10.png)

</details>

Các ảnh trên xác nhận sự kiện FIM, chưa chứng minh YARA đã khớp chữ ký mã độc. Cần bổ sung nhật ký quét và cảnh báo khớp luật để xác nhận toàn bộ luồng tích hợp.

## Giới hạn

- Kết quả phản hồi firewall được ghi nhận tại thời điểm kiểm thử; chưa có bằng chứng về thời hạn chặn và quá trình tự gỡ chặn.
- Chưa có đầy đủ cấu hình Custom Rules, Decoder và script Active Response gốc trong repo.
- Chưa đánh giá định lượng độ chính xác phát hiện hoặc hiệu năng ở quy mô doanh nghiệp.

## Dự án liên quan

- [Logs Analysis with SIEM Wazuh](https://github.com/dan2022005/Logs-Analysis-with-SIEM-Wazuh): phân tích nhật ký và điều tra cảnh báo.
- [Multi-Agent SOAR Wazuh n8n](https://github.com/dan2022005/Multi-Agent-SOAR-Wazuh-n8n): tự động hóa điều tra và ứng phó sự cố.
