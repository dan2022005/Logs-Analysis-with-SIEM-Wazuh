# Deployment — Lab reproduction guide

Nguồn: phụ lục báo cáo, trang in 45–53; hướng dẫn dưới đây là bản hiệu chỉnh, chưa chạy trên lab.

1. Tạo mạng lab cô lập, snapshot các VM, hạn chế kết nối Internet. Xem [lab environment](lab-environment.md).
2. Cài Wazuh Manager, Indexer và Dashboard theo [hướng dẫn chính thức](https://documentation.wazuh.com/current/installation-guide/index.html). Phụ lục dùng nhánh 4.14; lựa chọn phiên bản còn được hỗ trợ và tương thích. Không đưa mật khẩu/chứng chỉ cài đặt lên GitHub.
3. Enroll Wazuh Agent trên Ubuntu Client. Cổng Agent–Manager mặc định 1514/TCP; xác nhận cấu hình thực tế. Kênh đăng ký và API là các kênh riêng; không mặc định tất cả sử dụng TLS giống nhau.
4. Cài Suricata trên endpoint, kiểm tra interface, HOME_NET và EVE JSON. Tham khảo [cấu hình](../configs/suricata/README.md).
5. Merge các đoạn XML trong [configs/wazuh](../configs/wazuh/README.md) vào cấu hình hiện có. Backup trước khi sửa. Không ghi đè toàn bộ ossec.conf, không tạo ID trùng.
6. Tích hợp YARA bằng hướng dẫn [scripts](../scripts/README.md), chỉ thử với chuỗi văn bản vô hại. Thiết lập thư mục rules do root quản lý, không dùng thư mục tạm có thể bị sửa bởi người dùng không tin cậy.
7. Dùng công cụ kiểm tra cấu hình của phiên bản đang cài (ví dụ wazuh-logtest cho decoder/rule, suricata -T), kiểm tra log dịch vụ rồi mới áp dụng. Xác minh log lành tính và cảnh báo trên Dashboard.
8. Ghi lại phiên bản, UTC/timezone, rule ID, event ID và bằng chứng đã ẩn thông tin. Không tự động xóa tệp hoặc chặn IP trong lab này.

Không tắt xác minh TLS hoặc cập nhật bảo mật như một mặc định. Bản này không phải bộ cài tự động.
