# Logs Analysis with SIEM Wazuh

### Phân tích nhật ký bảo mật, điều tra cảnh báo và đánh giá hệ thống SOC Lab

![SIEM](https://img.shields.io/badge/SIEM-WAZUH-00A9E5?style=for-the-badge)
![NIDS](https://img.shields.io/badge/NIDS-SURICATA-EF7623?style=for-the-badge)
![Malware](https://img.shields.io/badge/MALWARE_DETECTION-YARA-8B0000?style=for-the-badge)
![Network](https://img.shields.io/badge/NETWORK_ANALYSIS-WIRESHARK-1679A7?style=for-the-badge&logo=wireshark&logoColor=white)
![OS](https://img.shields.io/badge/OS-UBUNTU-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Lab](https://img.shields.io/badge/STATUS-SOC_LAB-2EA44F?style=for-the-badge)

> Dự án Blue Team tập trung vào thu thập, phân tích và tương quan nhật ký từ endpoint Linux, IDS mạng và công cụ quét chữ ký tệp. Kết quả được trình bày thông qua ba kịch bản thực nghiệm trong môi trường ảo hóa.

## Mục lục

- [Tổng quan](#1-tổng-quan)
- [Kiến trúc](#2-kiến-trúc)
- [Môi trường](#3-môi-trường)
- [Kết quả thực nghiệm](#4-kết-quả-thực-nghiệm)
- [Đánh giá](#5-đánh-giá)
- [Tài liệu và dự án liên quan](#6-tài-liệu-và-dự-án-liên-quan)

## 1. Tổng quan

Project minh họa quy trình SOC từ sự kiện nguồn đến cảnh báo có thể điều tra: thu thập log, giải mã, áp dụng luật, lập chỉ mục và phân tích bằng chứng. Trọng tâm là phân tích log và xác minh cảnh báo, không phải xây dựng một hệ thống SOAR hoàn chỉnh.

| Nguồn dữ liệu | Công cụ | Mục tiêu |
|---|---|---|
| `/var/log/auth.log` | OpenSSH, Wazuh Agent | Phân tích xác thực SSH |
| `/var/log/suricata/eve.json` | Suricata, Wireshark | Đối chiếu cảnh báo và lưu lượng mạng |
| FIM và Active Response logs | Wazuh, YARA | Phát hiện thay đổi tệp và kết quả quét |

## 2. Kiến trúc

```mermaid
flowchart TD
    A[Ubuntu Client] --> B[SSH authentication logs]
    A --> C[Suricata EVE JSON]
    A --> D[File Integrity Monitoring]
    D --> E[Wazuh Agent]
    B --> E
    C --> E
    E --> F[Wazuh Manager]
    F --> G[Wazuh Indexer]
    G --> H[Wazuh Dashboard]
    F --> I[Active Response YARA scan]
    I --> J[Active Response logs]
    J --> E
    K[Wireshark on Windows host] -. Independent packet evidence .-> H
```

Sơ đồ trên là mô hình logic của luồng xử lý, không phải sơ đồ kết nối vật lý.

![Mô hình lab gốc](./docs/images/hinh-3-1.png)

## 3. Môi trường

| Vai trò | Hệ điều hành | CPU | RAM |
|---|---|---:|---:|
| Wazuh Server | Ubuntu Server 24.04 LTS | 2 cores | 8 GB |
| Endpoint | Ubuntu Client 24.04 LTS | 2 cores | 4 GB |
| Máy kiểm thử | Kali Linux 2024.4 | 2 cores | 2 GB |
| Host | Windows 11 Home | Ryzen 7 6800H | 16 GB |

Nền tảng ảo hóa: VMware Workstation, mạng NAT VMnet8 theo báo cáo gốc. Địa chỉ IP cụ thể được lược bỏ khỏi bảng công khai. Cấu hình này mô tả lab đã thực hiện, không phải yêu cầu tài nguyên tối thiểu.

## 4. Kết quả thực nghiệm

### 4.1. SSH Brute Force — Authentication Log Analysis

**Mục tiêu:** xác minh các sự kiện xác thực thất bại liên tiếp và sự kiện đăng nhập thành công trong lab được cấp phép.

<details>
<summary>Ảnh quá trình chuẩn bị và kiểm thử gốc</summary>

![Dữ liệu kiểm thử](./docs/images/hinh-3-2.png)
![Quá trình kiểm thử SSH](./docs/images/hinh-3-3.png)

</details>

![Nhật ký xác thực](./docs/images/hinh-3-4.png)

![Cảnh báo SSH trên Wazuh Dashboard](./docs/images/hinh-3-5.png)

| Rule ID | Level | Ý nghĩa theo báo cáo lab |
|---|---:|---|
| 5760 | 5 | Xác thực thất bại |
| 5763 | 10 | Hành vi brute force |
| 40112 | 12 | Nhiều lần thất bại trước một lần xác thực thành công |

Đối chiếu thời gian, IP nguồn, tài khoản và endpoint trước khi kết luận. Đăng nhập thành công không tự chứng minh quyền quản trị hay mức độ kiểm soát máy.

### 4.2. TCP SYN Flood — Network Log Analysis

**Mục tiêu:** đối chiếu dấu hiệu bất thường TCP, tài nguyên endpoint và cảnh báo Suricata được chuyển về SIEM.

<details>
<summary>Ảnh kịch bản kiểm thử gốc</summary>

![Kịch bản DoS](./docs/images/hinh-3-6.png)

</details>

![Quan sát tài nguyên endpoint](./docs/images/hinh-3-7.png)
![Bằng chứng gói tin](./docs/images/hinh-3-8.png)
![Cảnh báo mạng trên Dashboard](./docs/images/hinh-3-9.png)

Theo báo cáo, Wazuh ghi nhận rule `86601`, level `3`; Suricata nhận diện SYN Flood. Mức CPU quan sát được của Suricata là 110,6% và bộ nhớ 19,7%; đây là ảnh chụp tại một thời điểm, không phải kết quả benchmark. Nhiều IP nguồn giả mạo không đủ để kết luận có nhiều máy tấn công độc lập (DDoS).

### 4.3. FIM + YARA — File Detection Analysis

**Mục tiêu:** kiểm chứng luồng phát hiện thay đổi tệp, kích hoạt quét chữ ký và thu thập kết quả quét về Wazuh.

![Nhật ký kết quả YARA](./docs/images/hinh-3-10.png)
![Tương quan cảnh báo FIM và YARA](./docs/images/hinh-3-11.png)

Báo cáo ghi nhận luật YARA liên quan Mirai và cảnh báo tùy chỉnh level 12; khoảng cách giữa hai sự kiện FIM và YARA được ghi nhận khoảng một giây. Đây là quan sát của một lần thử, không phải độ trễ end-to-end đã đo độc lập. Kết quả khớp chữ ký không tự chứng minh mẫu đã được thực thi hay endpoint đã được cách ly.

## 5. Đánh giá

| Kịch bản | Kết quả được báo cáo | Giới hạn |
|---|---|---|
| SSH | Có cảnh báo xác thực và tương quan | Chưa đo false positive/negative |
| DoS | Có cảnh báo Suricata trên SIEM | Chưa benchmark tải hoặc khả năng chịu tải |
| YARA | Có cảnh báo FIM và khớp chữ ký | Chưa đánh giá độ bao phủ chữ ký hoặc cách ly |

Hệ thống cho thấy khả năng tập trung bằng chứng từ nhiều nguồn. Phạm vi vẫn giới hạn ở lab nhỏ; chưa chứng minh hiệu quả production, độ chính xác thống kê hoặc khả năng ứng phó toàn diện. Active Response trong kịch bản YARA là kích hoạt quét, không mặc nhiên là loại bỏ mã độc.

## 6. Tài liệu và dự án liên quan

- [Hướng dẫn điều tra cảnh báo](docs/investigation.md)
- [Phương pháp kiểm thử và đánh giá](docs/validation.md)
- [Môi trường và tái triển khai](docs/lab-environment.md)
- [Chính sách bảo mật](SECURITY.md)
- [SIEM-WAZUH — triển khai hạ tầng](https://github.com/dan2022005/SIEM-WAZUH)
- [Multi-Agent SOAR — tự động hóa ứng phó](https://github.com/dan2022005/Multi-Agent-SOAR-Wazuh-n8n)

### Tham khảo

- [Wazuh Documentation](https://documentation.wazuh.com/current/index.html)
- [Suricata Documentation](https://docs.suricata.io/)
- [YARA Documentation](https://yara.readthedocs.io/)
- [Wireshark Documentation](https://www.wireshark.org/docs/)
- Gupta, R. (2024). *Security Monitoring with Wazuh*. Packt Publishing.

> **Responsible use:** Chỉ kiểm thử trên hệ thống được cấp phép. Không phát hành mẫu mã độc, mật khẩu hoặc log nhạy cảm. Các ảnh là bằng chứng từ báo cáo gốc, cần rà soát thông tin nhận dạng trước khi công khai.

---

> **Lưu ý:** Repository này được tạo ra với mục đích học tập và nghiên cứu.
