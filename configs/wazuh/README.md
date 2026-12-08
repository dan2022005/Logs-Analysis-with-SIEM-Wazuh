# Wazuh configuration snippets

- `agent-config.example.xml`: merge localfile và directories vào ossec.conf của Agent, giữ nguyên các cấu hình hiện hữu. Tạo thư mục giám sát riêng được cấp quyền phù hợp.
- `local_decoder.xml`: merge hai decoder vào local_decoder.xml của Manager.
- `local_rules.xml`: merge các group vào local_rules.xml; kiểm tra ID không trùng. Định dạng nhiều phần tử gốc là đoạn Wazuh để merge, không phải tài liệu XML độc lập.
- `manager-active-response.example.xml`: chỉ bật sau khi script upstream đã được kiểm tra và cài đúng vị trí; mặc định disabled=yes.

Các đường dẫn ví dụ phải nhất quán giữa Agent, rule và script. Decoder sử dụng đường dẫn không chứa khoảng trắng làm dữ liệu kiểm thử ban đầu; cần kiểm thử đường dẫn phức tạp trước khi dùng thật. Dùng wazuh-logtest kiểm tra các log mẫu lành tính và log quét, xác nhận trường động yara_rule và yara_scanned_file. Không giả định cấu hình này đã chạy thành công.
