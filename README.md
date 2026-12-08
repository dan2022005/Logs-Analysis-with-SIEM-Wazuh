# Phân tích nhật ký bảo mật với Wazuh

![Wazuh](https://img.shields.io/badge/SIEM-Wazuh-00A9E5?style=flat-square)
![Suricata](https://img.shields.io/badge/NIDS-Suricata-EF7623?style=flat-square)
![YARA](https://img.shields.io/badge/Scanner-YARA-8B0000?style=flat-square)
![Wireshark](https://img.shields.io/badge/Network-Wireshark-1679A7?style=flat-square)

Dự án thực hành SOC tập trung vào phân tích nhật ký xác thực SSH, cảnh báo mạng từ Suricata và kết quả quét tệp bằng YARA trên Wazuh. Nội dung được phát triển từ chuyên đề cơ sở của nhóm năm 2026 tại Học viện Kỹ thuật Mật mã.

## Kiến trúc và môi trường

![Mô hình lab VMware](docs/images/hinh-3-1.png)

*Mô hình gốc của nhóm. Các Rule ID và cổng 1514/UDP trong hình là chú thích của sơ đồ ban đầu; kết quả điều tra bên dưới sử dụng ID quan sát trên Dashboard. Cổng thực tế chưa được xác minh từ cấu hình gốc.*

| Máy | Hệ điều hành | CPU | RAM |
|---|---|---|---|
| Wazuh Server | Ubuntu Server 24.04 LTS | 2 lõi | 8 GB |
| Endpoint | Ubuntu Client 24.04 LTS | 2 lõi | 4 GB |
| Máy kiểm thử | Kali Linux 2024.4 | 2 lõi | 2 GB |
| Máy vật lý | Windows 11 Home | Ryzen 7 6800H | 16 GB |

Các máy ảo kết nối qua VMware Workstation, VMnet8 (NAT). Wireshark trên máy vật lý cung cấp bằng chứng lưu lượng để đối chiếu độc lập với cảnh báo SIEM.

```mermaid
flowchart LR
    SSH["Nhật ký SSH"] --> A["Wazuh Agent"]
    S["Suricata EVE JSON"] --> A
    F["FIM"] --> A
    A --> M["Wazuh Manager"]
    M --> I["Indexer"] --> D["Dashboard"]
    M --> Y["Quét YARA trên endpoint"]
    Y --> L["Nhật ký kết quả quét"] --> A
```

<details>
<summary>Kiến trúc mạng doanh nghiệp đề xuất</summary>

```mermaid
flowchart TD
    Internet --> FW["pfSense / Suricata IDS"]
    FW --> LAN["VLAN 10 — Nội bộ"]
    FW --> DMZ["VLAN 20 — Dịch vụ công cộng"]
    FW --> SOC["VLAN 30 — SOC"]
    LAN -. Nhật ký .-> SOC
    DMZ -. Nhật ký .-> SOC
    FW -. Nhật ký .-> SOC
```

Thiết kế hướng tới phân vùng mạng và giám sát tập trung. Đây là mô hình đề xuất trong Chương 2, không phải cấu hình pfSense/VLAN đã được kiểm chứng trong lab VMware.

</details>

## Kết quả thực nghiệm

| Kịch bản | Cảnh báo quan sát | Hồ sơ điều tra |
|---|---|---|
| SSH Brute Force | 5760 (5), 5763 (10), 40112 (12) | [Phân tích SSH](use-cases/ssh-brute-force.md) |
| TCP SYN Flood | 86601 (3) | [Phân tích lưu lượng](use-cases/tcp-syn-flood.md) |
| FIM và YARA | 100300 (7), 108001 (12) | [Phân tích tệp nghi vấn](use-cases/yara-malware-detection.md) |

Số trong ngoặc là mức cảnh báo (rule.level).

### 1. Phân tích xác thực SSH

![Cảnh báo SSH trên Wazuh](docs/images/hinh-3-5.png)

Ngày 15/06/2026, nhật ký ghi nhận nhiều lần xác thực thất bại, sau đó xuất hiện xác thực thành công. Rule 40112 hỗ trợ liên kết chuỗi sự kiện; chưa đủ căn cứ kết luận tài khoản có quyền quản trị hoặc máy đã bị kiểm soát.

### 2. Phân tích TCP SYN Flood

![Cảnh báo Suricata trên Wazuh](docs/images/hinh-3-9.png)

Ngày 17/06/2026, Suricata phát hiện SYN Flood, Wazuh ghi nhận rule 86601. Ảnh tài nguyên tại thời điểm quan sát cho thấy Suricata sử dụng 110,6% CPU và 19,7% RAM. Đây là số liệu của tiến trình, không phải mức sử dụng toàn máy. Nhiều IP nguồn giả mạo không chứng minh có nhiều máy tấn công độc lập.

### 3. Phân tích tệp bằng FIM và YARA

![Cảnh báo FIM và YARA](docs/images/hinh-3-11.png)

Ngày 18/06/2026, Dashboard ghi nhận sự kiện thay đổi tệp (100300) và khớp luật YARA liên quan Mirai (108001). Ảnh nhật ký quét trong hồ sơ điều tra xác nhận tên luật. Kết quả không chứng minh mã độc đã thực thi hoặc tệp đã được cách ly.

## Cấu hình và tái kiểm thử

Xem [hướng dẫn cấu hình](configs/README.md) để sử dụng các đoạn XML và luật YARA kiểm thử vô hại. Các cấu hình được hiệu chỉnh từ phụ lục báo cáo, chưa được chạy lại độc lập; Active Response mặc định tắt.

Hướng dẫn hạ tầng liên quan: [SIEM-WAZUH](https://github.com/dan2022005/SIEM-WAZUH).

## Giới hạn

Lab chưa có tập dữ liệu log xuất thô, phép đo độ chính xác phát hiện hoặc benchmark tải. Các kết quả dựa trên ảnh thực nghiệm, không phải cam kết hiệu năng trong môi trường doanh nghiệp.

Chỉ kiểm thử trên hệ thống được phép. Xem [chính sách bảo mật](SECURITY.md).
