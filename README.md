# Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Kho độc lập:** `vbc-official/ent-annual-legal-compliance-audit` | **Giấy phép:** MIT

Hướng dẫn rà soát toàn diện tình trạng tuân thủ pháp luật doanh nghiệp định kỳ hằng năm (Corporate Health Check), bao gồm hồ sơ ĐKKD, quản trị nội bộ, nghĩa vụ thuế-kế toán, lao động, sở hữu trí tuệ và giấy phép con.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp thực hiện kiểm tra sức khỏe pháp lý định kỳ cuối năm hoặc đầu năm tài chính mới để phòng ngừa rủi ro bị xử phạt.
- Chuẩn bị hồ sơ sạch sẽ trước khi đón đoàn thanh tra liên ngành, gọi vốn đầu tư hoặc thực hiện M&A.
- Ban giám đốc mới tiếp quản doanh nghiệp và cần rà soát toàn bộ lỗ hổng pháp lý tồn đọng từ các năm trước.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ent-annual-legal-compliance-audit` để thực hiện: Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp số 59/2020/QH14 (nghĩa vụ lưu giữ tài liệu tại Điều 11, họp ĐHĐCĐ thường niên, công bố thông tin và cập nhật thay đổi).
- Nghị định 122/2021/NĐ-CP về xử phạt vi phạm hành chính trong lĩnh vực kế hoạch và đầu tư.
- Các quy định pháp luật liên quan về Thuế, Kế toán, Lao động - BHXH, An toàn vệ sinh lao động, PCCC và Sở hữu trí tuệ.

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
| **Bộ hồ sơ pháp nhân** | Giấy chứng nhận ĐKDN, Điều lệ, Giấy chứng nhận phần vốn góp/Sổ cổ đông, Danh sách UBO và giấy phép con. |
| **Hồ sơ quản trị & Sổ sách nội bộ** | Biên bản họp/Nghị quyết HĐTV, HĐQT, ĐHĐCĐ thường niên, hợp đồng giao dịch với người có liên quan. |
| **Tình trạng Thuế, Báo cáo & Lao động** | Báo cáo tài chính đã nộp, tình trạng hóa đơn, bảng kê lao động, nội quy lao động và tình hình đóng BHXH. |
| **Tài sản SHTT & Hợp đồng mẫu** | Văn bằng nhãn hiệu/bản quyền (ngày hết hạn), hợp đồng lao động mẫu và hợp đồng thương mại chính. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bộ hồ sơ pháp nhân": "<Giấy chứng nhận ĐKDN, Điều lệ, Giấy chứng nhận p>",
  "Hồ sơ quản trị & Sổ sách nội bộ": "<Biên bản họp/Nghị quyết HĐTV, HĐQT, ĐHĐCĐ thường>",
  "Tình trạng Thuế, Báo cáo & Lao động": "<Báo cáo tài chính đã nộp, tình trạng hóa đơn, bả>",
  "Tài sản SHTT & Hợp đồng mẫu": "<Văn bằng nhãn hiệu/bản quyền (ngày hết hạn), hợp>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm toán hồ sơ Đăng ký kinh doanh và Lưu giữ tài liệu (Điều 11 LDN)
  - Đối chiếu thông tin thực tế (trụ sở, người đại diện, vốn thực góp, thành viên/cổ đông, UBO, ngành nghề đang kinh doanh) với thông tin trên Cổng thông tin quốc gia.
  - Kiểm tra việc lưu giữ đầy đủ tài liệu bắt buộc tại trụ sở chính (Điều lệ, Sổ đăng ký thành viên/cổ đông, Biên bản họp, Nghị quyết, BCTC hằng năm).

### Bước 2: Kiểm tra tuân thủ Quản trị công ty và Giao dịch liên kết
  - Rà soát việc tổ chức ĐHĐCĐ thường niên (với CTCP) trong vòng 04 tháng đầu năm và việc ban hành nghị quyết thông qua BCTC.
  - Kiểm tra các hợp đồng ký với thành viên, cổ đông lớn, người quản lý hoặc công ty liên quan đã được HĐTV/HĐQT/ĐHĐCĐ chấp thuận đúng thẩm quyền chưa.

### Bước 3: Rà soát Giấy phép con, Sở hữu trí tuệ và An toàn vận hành
  - Kiểm tra thời hạn hiệu lực của các giấy phép con chuyên ngành, chứng chỉ hành nghề, giấy chứng nhận PCCC, ATTP.
  - Kiểm tra ngày hết hạn của văn bằng nhãn hiệu (chu kỳ 10 năm), chữ ký số, tên miền và bản quyền phần mềm.

### Bước 4: Rà soát tuân thủ Lao động, BHXH và Báo cáo thống kê/đầu tư
  - Kiểm tra Nội quy lao động (bắt buộc đăng ký nếu sử dụng từ 10 lao động trở lên), hợp đồng lao động, thang bảng lương và báo cáo tình hình sử dụng lao động 6 tháng/hằng năm.
  - Kiểm tra các báo cáo định kỳ đặc thù (báo cáo đầu tư nếu là FDI, báo cáo nhượng quyền nếu có, báo cáo môi trường).

### Bước 5: Lập Báo cáo đánh giá rủi ro (Red-Flag Report) và Kế hoạch khắc phục
  - Phân loại các lỗi tìm thấy theo mức độ rủi ro (Cao / Trung bình / Thấp) kèm mức phạt hành chính tham chiếu nếu không khắc phục.
  - Lập lộ trình hành động khắc phục cụ thể (Action Plan) theo thứ tự ưu tiên và phân công người phụ trách.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Danh mục tài liệu bắt buộc lưu giữ tại trụ sở chính (Điều 11 Luật Doanh nghiệp): Điều lệ, quy chế nội bộ, sổ đăng ký thành viên/cổ đông, văn bằng bảo hộ SHTT, tài liệu khẳng định quyền sở hữu tài sản, biên bản họp và nghị quyết, cáo bạch/báo cáo kiểm toán/BCTC hằng năm, danh sách UBO.
- Ngưỡng Nội quy lao động: Doanh nghiệp sử dụng từ 10 người lao động trở lên phải có Nội quy lao động bằng văn bản và đăng ký tại cơ quan chuyên môn về lao động cấp tỉnh/được phân cấp.
- Chu kỳ rà soát: Tối thiểu 01 lần/năm (nên thực hiện vào Quý IV hoặc Quý I) và rà soát đột xuất trước mỗi đợt thay đổi cấu trúc vốn lớn.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Doanh nghiệp hoạt động nhiều năm nhưng không có Sổ đăng ký thành viên/cổ đông và không lưu Biên bản họp ĐHĐCĐ thường niên.
- [!] Để giấy phép con, chứng chỉ hành nghề hoặc nhãn hiệu hết hạn mà không gia hạn kịp thời.
- [!] Không cập nhật thay đổi thông tin đăng ký doanh nghiệp quá thời hạn 10 ngày dẫn đến bị phạt theo Nghị định 122/2021/NĐ-CP.

### Checklist đầu ra bắt buộc
- [ ] Bảng câu hỏi kiểm toán tuân thủ pháp lý doanh nghiệp hằng năm (50+ điểm kiểm tra).
- [ ] Báo cáo phát hiện rủi ro pháp lý (Red-Flag Summary) phân loại theo mức độ ưu tiên.
- [ ] Kế hoạch hành động khắc phục (Remediation Action Plan) kèm thời hạn và đầu mối.
- [ ] Lịch tuân thủ pháp lý hằng năm (Annual Compliance Calendar) cho doanh nghiệp.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ent-annual-legal-compliance-audit.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ent-annual-legal-compliance-audit` (Windows) hoặc `~/.gemini/config/plugins/ent-annual-legal-compliance-audit` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ent-annual-legal-compliance-audit/` vào `.agents/skills/ent-annual-legal-compliance-audit` hoặc `.claude/skills/ent-annual-legal-compliance-audit`.

### Cấu trúc tệp trong Repository
```text
ent-annual-legal-compliance-audit/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ent-annual-legal-compliance-audit/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
