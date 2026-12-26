# Hướng dẫn AI tạo dữ liệu JSON cho "Bộ test môn học" (MedSim Pro)

Tài liệu này dùng để giao cho AI agent chuyển đổi bộ đề thi các năm trước thành file `.json` hợp lệ, sẵn sàng nhập 1 chạm vào mục **Kho Test** (chỉ dành cho Admin).

> **Lưu ý bảo mật:** Không bao giờ đẩy file `.json` đề thi thật lên GitHub repo công khai. Hãy lưu đề ở máy cục bộ rồi dùng nút **Kho Test → Nhập JSON** trong web để tải thẳng vào Supabase (bảng đã khóa RLS + REVOKE hoàn toàn với tài khoản `free`/`vip`/`pro`).

## 1. Cấu trúc tệp JSON chuẩn

Có 2 cách bọc dữ liệu:
1. **Khuyên dùng (kèm thông tin môn học):** đối tượng có khóa `subject` và `questions` — hệ thống sẽ tự nhận/tạo môn nếu chưa tồn tại.
2. **Chỉ mảng câu hỏi:** `[ { ... }, { ... } ]` — khi nhập Admin chọn sẵn môn học đích trên giao diện.

### Các trường của `subject`
| Trường | Bắt buộc | Mô tả |
|---|---|---|
| `code` | Có | Mã môn viết hoa không dấu, ví dụ `NOI_KHOA`, `HUYET_HOC_S23`, `DUOC_LY` |
| `name` | Có | Tên hiển thị tiếng Việt, ví dụ `Huyết học (S2.3)` |
| `description` | Không | Mô tả ngắn về bộ đề |
| `sort_order` | Không | Số thứ tự hiển thị (mặc định `0`) |

### Các trường của mỗi câu hỏi trong `questions`
| Trường | Bắt buộc | Mô tả |
|---|---|---|
| `question_code` | Khuyên dùng | Mã duy nhất trong môn (VD: `HH-2024-001`). Nếu nhập lại cùng mã, hệ thống sẽ **cập nhật** câu cũ thay vì tạo bản trùng |
| `question_type` | Không | `single` (1 đáp án đúng, mặc định), `multi` (nhiều đáp án đúng), hoặc `true_false` (Đúng/Sai). Nếu `correct_keys` có ≥ 2 phần tử, server tự đặt `multi` |
| `stem` | Có | Nội dung câu hỏi (hỗ trợ Markdown và bảng Markdown `\|...\|`) |
| `options` | Có | Mảng đối tượng `[{ "key": "A", "text": "..." }, ...]` (tối thiểu 2 phương án). Cũng hỗ trợ object `{"A": "..."}` hoặc mảng chuỗi |
| `correct_keys` | Có | Mảng khóa đáp án đúng, ví dụ `["B"]` hoặc `["A", "C"]` — phải tồn tại trong `options` |
| `explanation` | Khuyên dùng | Giải thích ngắn gọn, rõ cơ chế, hỗ trợ Markdown |
| `source_note` | Khuyên dùng | Nguồn đề/tài liệu đối chiếu (VD: `Đề cuối kỳ S2.3 năm 2024 - Câu 12; Slide LEC02 trang 15`) |
| `chapter` | Không | Tên chương/bài học để lọc đề (VD: `LEC02 - Sắt và hemoglobin`) |
| `exam_year` | Không | Số nguyên năm thi (VD: `2024`) |
| `difficulty` | Không | `basic`, `medium` (mặc định), hoặc `expert` |
| `tags` | Không | Mảng thẻ phân loại (VD: `["Huyết học", "Thiếu máu"]`) |

## 2. Quy tắc bắt buộc cho AI agent
1. Xuất tệp UTF-8 đuôi `.json` hợp lệ (không thêm dấu rào ```` ``` ````, không lời dẫn, không dấu phẩy thừa cuối mảng).
2. Giữ nguyên số liệu, đơn vị xét nghiệm và nội dung câu hỏi từ đề gốc; nếu thiếu đáp án chuẩn hoặc đề mâu thuẫn, tách riêng báo lại cho Admin thay vì tự đoán.
3. Không gộp lời giải vào `stem` — luôn tách riêng vào `explanation` và `source_note`.
4. Dùng `\n` để xuống dòng trong chuỗi JSON. Bảng xét nghiệm viết theo Markdown chuẩn với hàng phân cách `|---|---|`.
5. Đặt `question_code` theo quy ước `<MÃ_MÔN>-<NĂM>-<STT>` (VD: `HH-2024-001`) để dễ rà soát và cập nhật về sau.

## 3. Ví dụ JSON mẫu hoàn chỉnh

```json
{
  "subject": {
    "code": "HUYET_HOC_S23",
    "name": "Huyết học cơ sở (S2.3)",
    "description": "Ngân hàng câu hỏi trắc nghiệm ôn tập học phần S2.3 từ đề các năm trước",
    "sort_order": 1
  },
  "questions": [
    {
      "question_code": "HH-2024-001",
      "question_type": "single",
      "stem": "Một bệnh nhân nữ 22 tuổi có công thức máu sau:\n| Chỉ số | Kết quả | Tham chiếu |\n|---|---|---|\n| HGB | 88 g/L | 120–160 g/L |\n| MCV | 72 fL | 80–100 fL |\n| MCHC | 290 g/L | 320–360 g/L |\nHình thái thiếu máu phù hợp nhất là gì?",
      "options": [
        { "key": "A", "text": "Thiếu máu hồng cầu to, ưu sắc" },
        { "key": "B", "text": "Thiếu máu hồng cầu nhỏ, nhược sắc" },
        { "key": "C", "text": "Thiếu máu hồng cầu bình thường, đẳng sắc" },
        { "key": "D", "text": "Thiếu máu hồng cầu nhỏ, đẳng sắc" }
      ],
      "correct_keys": ["B"],
      "explanation": "- **MCV < 80 fL** → hồng cầu nhỏ.\n- **MCHC < 320 g/L** → nhược sắc.\nThường gặp nhất trong thiếu máu thiếu sắt hoặc thalassemia.",
      "source_note": "Đề minh họa S2.3 — Chỉ số hồng cầu",
      "chapter": "LEC02 - Sắt và hemoglobin",
      "exam_year": 2024,
      "difficulty": "basic",
      "tags": ["Công thức máu", "Thiếu máu"]
    },
    {
      "question_code": "HH-2024-002",
      "question_type": "multi",
      "stem": "Chọn **TẤT CẢ** các nguyên nhân có thể gây thiếu máu hồng cầu nhỏ (MCV < 80 fL):",
      "options": [
        { "key": "A", "text": "Thiếu máu thiếu sắt" },
        { "key": "B", "text": "Thiếu vitamin B12" },
        { "key": "C", "text": "Thalassemia" },
        { "key": "D", "text": "Thiếu acid folic" }
      ],
      "correct_keys": ["A", "C"],
      "explanation": "Thiếu sắt và thalassemia làm giảm tổng hợp hemoglobin nên gây hồng cầu nhỏ. Thiếu vitamin B12 và acid folic gây thiếu máu hồng cầu to (MCV > 100 fL).",
      "source_note": "Đề minh họa S2.3 — Phân loại thiếu máu",
      "chapter": "LEC02 - Sắt và hemoglobin",
      "exam_year": 2024,
      "difficulty": "medium",
      "tags": ["Thiếu máu", "Chọn nhiều đáp án"]
    }
  ]
}
```
