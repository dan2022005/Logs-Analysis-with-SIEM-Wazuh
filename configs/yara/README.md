# YARA safe validation

`lab-marker.yar` là luật mới dùng cho thử nghiệm vô hại, không phải luật Mirai trong báo cáo. Tạo tệp văn bản chứa chuỗi SOC_LAB_YARA_TEST_MARKER_2026 và một tệp đối chứng không chứa chuỗi. Quét bằng YARA với rule này rồi đối chiếu kết quả. Không thực thi mẫu mã độc, không đưa sample hoặc API key lên repo.

Phụ lục sử dụng YARA 4.5.5 và tập luật từ Valhalla; không tái phân phối bộ luật đó ở đây. Kiểm tra điều kiện sử dụng và lựa chọn phiên bản YARA được hỗ trợ.
