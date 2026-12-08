# Hướng dẫn triển khai

Lab gốc sử dụng ba máy Kali Linux. Tài liệu dưới đây là hướng dẫn tái triển khai dựa trên cấu trúc lab và các cấu hình tham khảo trong repo, chưa phải quy trình đã được chạy lại. Nên chọn hệ điều hành được Wazuh hỗ trợ chính thức cho máy chủ và đối chiếu phiên bản trước khi cài đặt.

## 1. Chuẩn bị Wazuh

- Triển khai Manager, Indexer và Dashboard theo [tài liệu cài đặt Wazuh](https://documentation.wazuh.com/current/installation-guide/index.html).
- Cài Wazuh Agent trên máy được giám sát, đăng ký với Manager và kiểm tra Agent ở trạng thái Active trên Dashboard.
- Kiểm tra kết nối và quyền truy cập nhật ký. Giao tiếp Agent–Manager mặc định sử dụng TCP 1514; cổng đăng ký mặc định là TCP 1515. Chỉ mở các cổng cần thiết trong mạng lab.

## 2. Thu thập nhật ký xác thực và giám sát tệp

Trên endpoint, sao lưu cấu hình `/var/ossec/etc/ossec.conf` trước khi thay đổi. Tham khảo [endpoint-monitoring.example.xml](../configs/wazuh/endpoint-monitoring.example.xml).

- Kiểm tra `/var/log/auth.log` có tồn tại và nhận sự kiện SSH. Nếu hệ điều hành dùng journal thay cho tệp này, điều chỉnh nguồn thu thập tương ứng.
- Tạo thư mục thử `/tmp/yara/malware/`. Ghép thẻ `directories` vào khối `syscheck` đang có; không ghi đè toàn bộ cấu hình hoặc tạo khối trùng.
- Sau khi kiểm tra cấu hình, khởi động lại Agent:

```bash
sudo systemctl restart wazuh-agent
sudo systemctl status wazuh-agent --no-pager
```

Tạo, chỉnh sửa và xóa một tệp vô hại trong thư mục giám sát. Đối chiếu cảnh báo FIM với đường dẫn tệp, thời gian và Rule ID. Không bật thu thập nội dung thay đổi cho toàn bộ `/root`.

## 3. Tích hợp Suricata

Cài đặt Suricata theo [tài liệu chính thức](https://docs.suricata.io/), chọn đúng giao diện mạng giám sát và cấu hình HOME_NET phù hợp với lab. Bật EVE JSON và kiểm tra tệp `/var/log/suricata/eve.json` được tạo.

Ghép [suricata-localfile.example.xml](../configs/wazuh/suricata-localfile.example.xml) vào khối `ossec_config` của Agent. Kiểm tra cấu hình Suricata trước khi khởi động lại:

```bash
sudo suricata -T -c /etc/suricata/suricata.yaml
sudo systemctl restart suricata
sudo systemctl restart wazuh-agent
```

Xác nhận sự kiện mạng xuất hiện trên Dashboard. So sánh chữ ký cảnh báo và địa chỉ nguồn với nhật ký EVE JSON. Rule ID `86601` được ghi nhận trong ảnh lab; không mặc định mọi cảnh báo Suricata đều phải có mã này.

## 4. Tích hợp YARA

Tham khảo [hướng dẫn YARA của Wazuh](https://documentation.wazuh.com/current/proof-of-concept-guide/detect-malware-yara-integration.html) để cấu hình script quét, Custom Rules và Decoder. Repo chưa chứa đầy đủ các thành phần này. Các luật FIM `100300` và `100301` trong ảnh là luật tùy chỉnh của lab gốc.

Có thể kiểm tra riêng trình quét YARA bằng luật vô hại [benign-test.example.yar](../configs/yara/benign-test.example.yar). Chạy từ thư mục gốc repo trên máy có YARA:

```bash
printf '%s\n' 'SIEM_WAZUH_BENIGN_TEST_MARKER' > /tmp/siem-wazuh-test.txt
yara configs/yara/benign-test.example.yar /tmp/siem-wazuh-test.txt
```

Kết quả mong đợi là tên luật `SIEM_Lab_Benign_Test`. Đây chỉ là phép thử trình quét độc lập, không phải bằng chứng Active Response đã gọi YARA hoặc Wazuh đã nhận kết quả. Không dùng mã độc thật trong phép thử này.

## 5. Kiểm tra Active Response

Lab gốc ghi nhận cảnh báo `firewall-drop` và luật DROP trong iptables. Repo chưa lưu cấu hình kích hoạt thực tế. Trước khi bật phản hồi tự động, xác định luật kích hoạt, endpoint thực thi, danh sách IP quản trị cần bảo vệ và cơ chế hoàn tác; thử trong mạng cách ly với quyền truy cập console để tránh mất kết nối quản trị.

Có thể kiểm tra trạng thái tường lửa bằng lệnh chỉ đọc:

```bash
sudo iptables -L -n
```

Đối chiếu địa chỉ IP với cảnh báo và nhật ký Active Response. Kiểm tra cả việc gỡ luật sau thời hạn được cấu hình; ảnh hiện có chưa chứng minh bước này.

## 6. Xác nhận kết quả

| Thành phần | Bằng chứng cần kiểm tra |
| --- | --- |
| Agent | Trạng thái kết nối trên Dashboard |
| FIM | Sự kiện tạo, sửa, xóa tệp |
| SSH | Nhật ký xác thực và cảnh báo tương ứng |
| Suricata | EVE JSON và cảnh báo trên Wazuh |
| YARA | Kết quả quét và cảnh báo khớp luật riêng biệt |
| Active Response | Nhật ký phản hồi, luật firewall và bằng chứng hoàn tác |

Chỉ công bố cấu hình và nhật ký đã loại bỏ thông tin nhạy cảm. Xem [lưu ý bảo mật](../SECURITY.md).
