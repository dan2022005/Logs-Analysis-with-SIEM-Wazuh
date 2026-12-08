# SOC Investigation Guide

Hướng dẫn đề xuất dựa trên ba kịch bản trong README, chưa phải playbook đã kiểm thử độc lập.

## SSH
- Lọc theo `rule.id` 5760, 5763, 40112; kiểm tra `timestamp`, `agent.name`, IP nguồn và tài khoản trong dữ liệu thực tế.
- Đối chiếu log xác thực gốc, xác minh đăng nhập có được cấp phép hay không.
- Ghi kết luận, bằng chứng, độ tin cậy và hành động đề xuất.

## Network
- Lọc rule 86601 và kiểm tra mô tả cảnh báo Suricata.
- Đối chiếu EVE JSON, capture Wireshark và số liệu tài nguyên trong cùng khoảng thời gian.
- Không coi IP nguồn giả mạo là danh tính xác thực. Không suy diễn DDoS chỉ từ nhiều IP nguồn.

## File integrity and YARA
- Đối chiếu sự kiện FIM, thời gian và đường dẫn tệp với Active Response log.
- Kiểm tra tên luật YARA, hash nếu có và trạng thái quét; không thực thi tệp nghi vấn.
- Phân biệt khớp chữ ký với thực thi mã độc, cách ly và khôi phục.

## Incident record (template)

| Field | Value |
|---|---|
| Incident ID | TBD |
| Timestamp / timezone | TBD |
| Endpoint | TBD |
| Rule IDs | TBD |
| Evidence references | TBD |
| Verdict / confidence | TBD |
| Recommended action | TBD |
| Analyst / review status | TBD |
