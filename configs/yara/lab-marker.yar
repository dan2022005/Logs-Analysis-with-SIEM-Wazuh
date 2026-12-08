// Luật kiểm thử vô hại, không phải chữ ký mã độc.
rule SOC_Lab_Test_Marker {
    strings:
        $marker = "SOC_LAB_YARA_TEST_MARKER_2026" ascii
    condition:
        $marker
}
