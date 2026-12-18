# Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-contract-risk-redline-review` | **Giấy phép:** MIT

Rà soát, thẩm định toàn diện hợp đồng B2B do đối tác gửi đến theo danh mục 15 điểm rủi ro pháp lý - thương mại trọng yếu, phân loại mức độ rủi ro (Cao/Trung bình/Thấp) và viết sẵn câu chữ đề xuất sửa đổi (Redline) để đàm phán.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhận được dự thảo hợp đồng mẫu từ đối tác lớn (nhà cung cấp, khách hàng, chủ đầu tư, sàn TMĐT) và cần kiểm tra bẫy pháp lý trước khi ký.
- Ban giám đốc cần báo cáo tóm tắt các điểm bất lợi và phương án sửa đổi cụ thể (Fallback position) để đi đàm phán.
- Kiểm tra chéo hợp đồng trước khi trình Người đại diện theo pháp luật ký duyệt.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-contract-risk-redline-review` để thực hiện: Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 91/2015/QH13 & Luật Thương mại 36/2005/QH11 (kiểm tra điều khoản vô hiệu, phạt vượt trần 8%, thời hiệu).
- Luật Doanh nghiệp 2020 (thẩm quyền ký kết, giao dịch với người có liên quan).
- Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP & Luật Sở hữu trí tuệ.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Văn bản dự thảo Hợp đồng** | Toàn văn dự thảo hợp đồng và phụ lục (hoặc các điều khoản chính cần rà soát). |
| **Vị thế của Doanh nghiệp** | Bên Mua/Khách hàng hay Bên Bán/Nhà cung cấp; quy mô giá trị hợp đồng. |
| **Mục tiêu ưu tiên đàm phán** | Ưu tiên bảo vệ dòng tiền, tiến độ, sở hữu trí tuệ hay giới hạn trách nhiệm bồi thường. |
| **Bối cảnh giao dịch** | Giao dịch một lần hay dài hạn, có yếu tố nước ngoài hoặc tài sản/dữ liệu nhạy cảm không. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Văn bản dự thảo Hợp đồng": "<Toàn văn dự thảo hợp đồng và phụ lục (hoặc các đ>",
  "Vị thế của Doanh nghiệp": "<Bên Mua/Khách hàng hay Bên Bán/Nhà cung cấp; quy>",
  "Mục tiêu ưu tiên đàm phán": "<Ưu tiên bảo vệ dòng tiền, tiến độ, sở hữu trí tu>",
  "Bối cảnh giao dịch": "<Giao dịch một lần hay dài hạn, có yếu tố nước ng>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra Nhóm 1 (Pháp lý nền tảng - Điểm 1 đến 4)
  - 1. Tư cách chủ thể & Thẩm quyền ký (kiểm tra Giấy UQ nếu không phải ĐDPL); 2. Đối tượng & Phạm vi công việc (Scope) có rõ ràng để tránh làm không công; 3. Luật áp dụng & Cơ quan giải quyết tranh chấp (tránh chọn Tòa án nước ngoài bất lợi nếu giao dịch nội địa); 4. Điều khoản hiệu lực & Ưu tiên tài liệu.
  - Đánh dấu các lỗi có thể làm hợp đồng vô hiệu từng phần hoặc toàn bộ.

### Bước 2: Kiểm tra Nhóm 2 (Thương mại & Dòng tiền - Điểm 5 đến 9)
  - 5. Giá cả, thuế & chi phí ẩn; 6. Điều kiện & thời hạn thanh toán (cảnh giác điều khoản 'Pay-when-paid' hoặc thanh toán phụ thuộc nghiệm thu bên thứ ba); 7. Giao nhận & Chuyển rủi ro; 8. Quy trình nghiệm thu (tránh nghiệm thu cảm tính không có deadline); 9. Hóa đơn GTGT chuẩn NĐ 70/2025.
  - Đề xuất bổ sung thời hạn phản hồi nghiệm thu tối đa 05-07 ngày làm việc.

### Bước 3: Kiểm tra Nhóm 3 (Chế tài & Bảo vệ tài sản - Điểm 10 đến 15)
  - 10. Phạt vi phạm (kiểm tra trần 8% LTM) & Bồi thường thiệt hại (tránh bồi thường gián tiếp/không giới hạn); 11. Giới hạn trách nhiệm (Liability Cap); 12. Sở hữu trí tuệ (IP) & Bảo mật (NDA); 13. Bảo vệ dữ liệu cá nhân; 14. Đơn phương chấm dứt & Gia hạn tự động; 15. Bất khả kháng & Bảo hành.
  - Phát hiện các điều khoản bất cân xứng (ví dụ: đối tác được quyền chấm dứt bất kỳ lúc nào không phạt, còn bên mình chấm dứt bị phạt nặng).

### Bước 4: Phân loại Rủi ro (Đỏ/Vàng/Xanh) và Soạn bảng Redline
  - Xếp hạng từng vấn đề: Mức ĐỎ (Deal-breaker - Bắt buộc sửa trước khi ký), Mức VÀNG (Cần thương lượng hoặc có phương án dự phòng), Mức XANH (Chấp nhận được).
  - Với mỗi điểm Đỏ/Vàng, trích dẫn nguyên văn câu gốc của đối tác và viết sẵn 01 đoạn văn bản sửa đổi (Proposed Redline) cân bằng, chuyên nghiệp để copy dán vào file Word.

### Bước 5: Tổng hợp Tóm tắt điều hành (Executive Summary) cho Ban Giám đốc
  - Đưa ra khuyến nghị rõ ràng: Ký ngay / Ký sau khi sửa X điểm Đỏ / Không nên ký.
  - Gợi ý phương án nhượng bộ chiến lược (Fallback position) nếu đối tác cứng rắn ở một số điều khoản thương mại.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Bảng thẩm định chuẩn 5 cột: [Điều/Khoản] | [Mức độ rủi ro: Đỏ/Vàng/Xanh] | [Phân tích rủi ro thực tế] | [Đề xuất sửa đổi (Redline)] | [Phương án lùi (Fallback)].
- Nguyên tắc cân xứng (Reciprocity): Mọi quyền đơn phương chấm dứt, phạt vi phạm, bảo mật và bồi thường thiệt hại nên áp dụng đối xứng cho cả hai bên.
- Cảnh báo bẫy 'Tự động gia hạn' (Auto-renewal) và 'Thanh toán khi khách hàng cuối trả tiền' (Pay-when-paid) trong hợp đồng B2B.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chỉ sửa câu chữ mang tính lý thuyết chung chung mà không viết sẵn đoạn Redline cụ thể để đội kinh doanh gửi lại cho đối tác.
- [!] Quên kiểm tra phần Phụ lục đính kèm (nơi thường chứa các bảng giá, SLA hoặc điều khoản miễn trừ trách nhiệm quan trọng nhất).
- [!] Sửa quá nhiều tiểu tiết không quan trọng (mức Xanh) làm kéo dài thời gian chốt hợp đồng và gây khó chịu cho đối tác.

### Checklist đầu ra bắt buộc
- [ ] Báo cáo thẩm định rủi ro hợp đồng theo đủ 15 điểm trọng yếu.
- [ ] Bảng tổng hợp phân loại rủi ro (Đỏ/Vàng/Xanh) kèm giải thích hậu quả thực tế.
- [ ] Câu chữ đề xuất sửa đổi (Redline) sẵn sàng copy-paste vào dự thảo hợp đồng.
- [ ] Khuyến nghị phê duyệt ký kết và phương án nhượng bộ (Fallback) khi đàm phán.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-contract-risk-redline-review.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-contract-risk-redline-review` (Windows) hoặc `~/.gemini/config/plugins/ctr-contract-risk-redline-review` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-contract-risk-redline-review/` vào `.agents/skills/ctr-contract-risk-redline-review` hoặc `.claude/skills/ctr-contract-risk-redline-review`.

### Cấu trúc tệp trong Repository
```text
ctr-contract-risk-redline-review/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-contract-risk-redline-review/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
