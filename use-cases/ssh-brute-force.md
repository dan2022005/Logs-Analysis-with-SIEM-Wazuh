# Điều tra xác thực SSH

Nguồn: báo cáo mục 3.3.1. Ngày 15/06/2026, endpoint `client` ghi nhận nhiều lần xác thực thất bại và sau đó có phiên đăng nhập thành công.

![Nhật ký xác thực SSH](../docs/images/hinh-3-4.png)

![Cảnh báo trên Dashboard](../docs/images/hinh-3-5.png)

| Rule ID | Mức | Nội dung |
|---|---:|---|
| 5760 | 5 | Xác thực thất bại |
| 5763 | 10 | Dò mật khẩu SSH |
| 40112 | 12 | Nhiều lần xác thực thất bại trước một lần thành công |

Đối chiếu `timestamp`, `agent.name`, IP nguồn và tài khoản giữa nhật ký gốc với cảnh báo. Nhật ký ghi nhận xác thực thành công và phiên được mở; không đủ căn cứ xác định quyền quản trị hoặc hành vi sau đăng nhập. Chưa có bằng chứng chặn IP trong kịch bản này.

Ánh xạ tham khảo: MITRE ATT&CK T1110 (Brute Force). Hai ảnh chứa dữ liệu mật khẩu được loại khỏi bản công khai.
