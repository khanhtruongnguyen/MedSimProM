-- =====================================================================
-- Nhập 220 case Huyết học S2.3 (LEC01 - LEC11) vào public.case_bank
-- Chạy 1 lần trong Supabase Dashboard -> SQL Editor
-- Có kiểm tra chống trùng theo title (chạy lại không tạo bản trùng)
-- =====================================================================
BEGIN;

-- --- LEC01 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-001 · Thay đổi vị trí sinh máu qua các lứa tuổi', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Đọc bảng']::text[], 'Sinh viên Y2 quan sát biểu đồ vị trí sinh máu theo tuổi (mốc 0 là lúc sinh) và ghi lại ba thời điểm giả lập dưới đây.
| Thời điểm | Cơ quan tạo máu nổi bật |
|---|---|
| Tháng thứ 2 thai kỳ | Túi noãn hoàng đang giảm nhanh, gan bắt đầu tăng mạnh |
| Tháng thứ 5 thai kỳ | Gan đạt đỉnh khoảng 75–80%, lách đạt đỉnh khoảng 20–25%, tủy xương bắt đầu tăng |
| Người 35 tuổi | Chủ yếu ở xương sống, xương ức, xương sườn; xương chày và xương đùi đã giảm về 0 |
Câu 1. Xác định giai đoạn sinh máu nổi bật ở từng thời điểm trên.
Câu 2. Ở người 35 tuổi, vì sao lấy mẫu tủy ở thân xương chày lại không phản ánh tốt khả năng tạo máu bình thường?
Câu 3. Kể tên hai vị trí xương dẹt hoặc xương trục còn duy trì tủy đỏ ở người trưởng thành.', 'Câu 1. Ba thời điểm tương ứng lần lượt với: giai đoạn phôi sớm (chuyển từ túi noãn hoàng sang gan), giai đoạn giữa thai kỳ (gan và lách chiếm ưu thế, tủy xương bắt đầu tham gia) và giai đoạn trưởng thành (tủy xương trục đảm nhiệm).
Dựa trên biểu đồ, tháng thứ 2 là lúc hoạt động của túi noãn hoàng đi xuống còn gan đi lên; tháng thứ 5 gan và lách đạt đỉnh trước khi nhường dần cho tủy xương; đến 35 tuổi, các xương dài như xương chày và xương đùi không còn tạo máu đáng kể.
Câu 2. Vì ở người trưởng thành, tủy đỏ ở thân các xương dài đã dần bị thay thế bởi tủy vàng (mô mỡ), không còn chức năng tạo máu chính.
Theo sách, khi trẻ lớn lên, chỉ có tủy đỏ giữ vai trò sinh máu; nếu lấy mẫu ở thân xương chày của người 35 tuổi sẽ chủ yếu gặp mô mỡ và không đại diện cho khoang tạo máu đang hoạt động.
Câu 3. Các vị trí còn duy trì tủy đỏ ở người trưởng thành gồm đốt sống (xương sống), xương ức, xương sườn (ngoài ra còn xương sọ, xương chậu theo sách).
Dễ nhầm – Nghĩ rằng mọi xương ở người lớn đều còn tủy đỏ như trẻ sơ sinh.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 3 (biểu đồ vị trí sinh máu theo tuổi); sách/Bai-07-Sinh-ly-mau.md, dòng 96–98 (mục 3.3.1); Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 1. Dữ kiện ba mốc thời điểm là tóm tắt minh họa.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-001 · Thay đổi vị trí sinh máu qua các lứa tuổi');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-002 · Phân tầng bốn loại tế bào nguồn sinh máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Phân loại']::text[], 'Trong bài thực hành về tế bào gốc tạo máu, giảng viên đưa danh sách bốn mẫu tế bào giả lập kèm khả năng tạo dòng:
| Mẫu | Khả năng biệt hóa ghi nhận |
|---|---|
| X | Chỉ tạo được hồng cầu trưởng thành (BFU-E, CFU-E) |
| Y | Tạo được cả hai dòng bạch cầu hạt và đại thực bào (CFU-GM) |
| Z | Bao quát tất cả các dòng tế bào máu, có dấu ấn CD34 |
| T | Định hướng nhánh tủy, tạo bạch cầu hạt, hồng cầu, mono và mẫu tiểu cầu (CFU-GEMM) |
Câu 1. Xếp mỗi mẫu X, Y, Z, T vào đúng một trong bốn loại tế bào nguồn sinh máu theo bài giảng.
Câu 2. Sắp xếp bốn mẫu theo thứ tự từ kém biệt hóa nhất (sớm nhất) đến biệt hóa sâu nhất.
Câu 3. Theo bài giảng, tế bào nguồn sinh máu chiếm tỷ lệ bao nhiêu trong tủy xương và so với máu ngoại vi thì khác nhau thế nào?', 'Câu 1. Phân loại đúng gồm: Z là tế bào nguồn vạn năng (pluripotential stem cell); T là tế bào nguồn đa năng (multipotential stem cell); Y là tế bào nguồn hai dòng (bipotential stem cell); X là tế bào nguồn một dòng (unipotential stem cell).
Mỗi nhóm được phân biệt dựa trên số lượng dòng tế bào mà tế bào đó còn khả năng sinh ra.
Câu 2. Thứ tự từ sớm nhất đến biệt hóa sâu nhất là: Z → T → Y → X.
Càng đi sâu vào quá trình phát triển, tế bào gốc càng thu hẹp phạm vi biệt hóa (từ tất cả các dòng máu xuống nhóm tủy, xuống hai dòng, rồi một dòng duy nhất).
Câu 3. Trong tủy xương, tế bào nguồn sinh máu chỉ chiếm khoảng 0,01–0,05% tổng số tế bào tủy. Ở máu ngoại vi, tỷ lệ này rất ít, chỉ bằng khoảng 1/100 số lượng tế bào nguồn trong tủy xương.
Dễ nhầm – Nhầm CFU-GEMM là tế bào vạn năng; thực tế CFU-GEMM đã định hướng nhánh tủy nên không tạo dòng lympho (CFU-L).
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 5–6. Dữ kiện bốn ký hiệu mẫu X, Y, Z, T là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-002 · Phân tầng bốn loại tế bào nguồn sinh máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-003 · Sắp thứ tự trưởng thành dòng hồng cầu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Sắp thứ tự']::text[], 'Một sinh viên xáo trộn các thẻ mô tả hình thái tế bào dòng hồng cầu (kèm ký hiệu A–E) như sau:
| Thẻ | Mô tả đặc điểm |
|---|---|
| A | Không còn nhân, còn vết tích lưới (ARN ribosom), tổng hợp rất ít hemoglobin |
| B | Bào tương rất ưa base (xanh tím đậm) do nhiều ribosom |
| C | Hình đĩa lõm hai mặt, không nhân, gần như không còn bào quan |
| D | Bào tương màu pha trộn giữa xanh tím và hồng (đa sắc), vẫn còn phân bào |
| E | Bào tương ưa acid (hồng rõ), nhân cô đặc chuẩn bị bị đẩy ra ngoài |
Câu 1. Sắp xếp các thẻ A–E theo đúng trình tự trưởng thành từ sớm đến muộn.
Câu 2. Trong chuỗi trên, thẻ nào đánh dấu giai đoạn cuối cùng tế bào còn phân bào?
Câu 3. Giải thích vì sao bào tương đổi màu từ ưa base (thẻ B) sang ưa acid (thẻ E).', 'Câu 1. Thứ tự đúng là: B → D → E → A → C (tương ứng nguyên hồng cầu ưa base → nguyên hồng cầu đa sắc → nguyên hồng cầu ưa acid → hồng cầu lưới → hồng cầu trưởng thành).
Kích thước tế bào giảm dần, nhân cô đặc rồi bị đẩy ra ngoài ở giai đoạn ưa acid, sau đó vết tích nhân/bào quan biến mất dần để thành hồng cầu chín.
Câu 2. Thẻ D (nguyên hồng cầu đa sắc) là giai đoạn cuối cùng tế bào còn khả năng phân bào.
Từ giai đoạn ưa acid trở đi, tế bào không phân bào nữa mà chỉ hoàn tất quá trình chín và đẩy nhân.
Câu 3. Bào tương đổi từ xanh tím sang hồng do giảm dần ribosom (chứa ARN bắt màu ưa base) và tăng dần lượng hemoglobin (bắt màu ưa acid/hồng).
Ở giai đoạn đa sắc (D), hai thành phần cùng hiện diện tạo màu pha trộn; đến ưa acid (E), hemoglobin chiếm ưu thế nên bào tương ngả hồng rõ.
Dễ nhầm – Cho rằng hồng cầu lưới đã hoàn toàn ngừng tổng hợp hemoglobin; thực tế hồng cầu lưới vẫn còn ít ribosom và ti thể nên tổng hợp một lượng rất ít Hb.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 8; sách/Bai-07-Sinh-ly-mau.md, dòng 112–120 (mục 3.3.3); Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 04.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-003 · Sắp thứ tự trưởng thành dòng hồng cầu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-004 · Nhận diện đặc điểm mẫu tiểu cầu trong tủy xương', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Nhận diện hình thái']::text[], 'Bảng sau ghi lại số liệu quan sát giả lập của ba loại mẫu tiểu cầu trong một tiêu bản tủy xương bình thường:
| Loại tế bào | Tỷ lệ trong nhóm mẫu tiểu cầu | Tỷ lệ nhân/bào tương | Đặc điểm bào tương |
|---|---|---|---|
| 1 | 5% | > 1 | Rất ưa base, chưa có hạt |
| 2 | 15% | ≈ 1 | Ưa base nhẹ hơn, chưa có hạt |
| 3 | Nhóm còn lại | Nhỏ hơn nhiều | Ưa acid, nhiều hạt tím, nhân chia nhiều múi |
Câu 1. Gọi tên đúng ba giai đoạn mẫu tiểu cầu 1, 2 và 3 theo bài giảng.
Câu 2. Làm thế nào để phân biệt mẫu tiểu cầu có hạt chưa sinh tiểu cầu với mẫu tiểu cầu có hạt đang sinh tiểu cầu?
Câu 3. Trung bình một mẫu tiểu cầu trưởng thành giải phóng bao nhiêu tiểu cầu và đời sống tiểu cầu là bao lâu?', 'Câu 1. Theo đúng thứ tự phát triển: loại 1 là nguyên mẫu tiểu cầu (megakaryoblast); loại 2 là mẫu tiểu cầu ưa base; loại 3 là mẫu tiểu cầu có hạt.
Nguyên mẫu tiểu cầu kích thước 20–50 µm, chiếm khoảng 5%, nhân lớn (>1) và bào tương chưa hạt. Sang mẫu tiểu cầu ưa base (15%), tế bào to hơn và tỷ lệ nhân/bào tương giảm về xấp xỉ 1. Sau đó xuất hiện hạt tím và nhân chia nhiều múi ở giai đoạn có hạt.
Câu 2. Dựa vào sự nguyên vẹn của màng bào tương.
Mẫu tiểu cầu có hạt chưa sinh tiểu cầu có màng bào tương còn nguyên vẹn. Khi bước sang giai đoạn đang sinh tiểu cầu, màng bào tương rách nhiều đoạn để giải phóng tiểu cầu ra ngoài; phóng thích hết chỉ còn nhân trơ thoái hóa.
Câu 3. Theo bài giảng LEC 1, trung bình một mẫu tiểu cầu phóng thích khoảng 3.000–4.000 tiểu cầu (đường kính 2–5 µm), và đời sống tiểu cầu khoảng 8–10 ngày.
Ghi chú đối chiếu: sách Sinh lý máu (mục 6.2) nêu khoảng 6.000 tiểu cầu/mẫu tiểu cầu; khi ôn theo bài giảng LEC 1 dùng mốc 3.000–4.000.
Dễ nhầm – Nghĩ tiểu cầu có nhân nhỏ; thực tế tiểu cầu là mảnh bào tương không có nhân, còn nhân mẫu tiểu cầu ở lại tủy và thoái hóa.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 11–13; sách/Bai-07-Sinh-ly-mau.md, dòng 576–584 (mục 6.2). Bảng trình bày là tóm tắt minh họa.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-004 · Nhận diện đặc điểm mẫu tiểu cầu trong tủy xương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-005 · Phân bố tiểu cầu giữa máu ngoại vi và lách', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Tính toán']::text[], 'Một mẫu máu tĩnh mạch giả lập của người trưởng thành có số lượng tiểu cầu (PLT) đo được là 240 × 10⁹/L và thể tích máu toàn phần giả định là 5 L.
Theo bài giảng, bình thường chỉ có 2/3 tổng lượng tiểu cầu lưu hành ở máu ngoại vi, còn 1/3 tích tụ ở lách.
Câu 1. Tính tổng số tiểu cầu đang lưu hành trong toàn bộ 5 L máu ngoại vi.
Câu 2. Ước tính số tiểu cầu đang được tích tụ trong lách và tổng lượng tiểu cầu trong hai khoang (máu + lách).
Câu 3. Đối chiếu nồng độ PLT = 240 × 10⁹/L với khoảng tham chiếu trong bài giảng LEC 1.', 'Câu 1. Tổng số tiểu cầu lưu hành trong máu ngoại vi = Nồng độ PLT × Thể tích máu = (240 × 10⁹/L) × 5 L = 1.200 × 10⁹ tiểu cầu (= 1,2 × 10¹² tiểu cầu).
Câu 2. Vì máu ngoại vi chiếm 2/3 tổng lượng tiểu cầu và lách chiếm 1/3, nên số tiểu cầu ở lách bằng một nửa số tiểu cầu trong máu ngoại vi: (1.200 × 10⁹) ÷ 2 = 600 × 10⁹ tiểu cầu (= 0,6 × 10¹²).
Tổng lượng tiểu cầu ở cả hai khoang = 1.200 × 10⁹ + 600 × 10⁹ = 1.800 × 10⁹ tiểu cầu (= 1,8 × 10¹²). Kiểm tra lại: 1.200 / 1.800 = 2/3 và 600 / 1.800 = 1/3.
Câu 3. Nồng độ PLT 240 × 10⁹/L nằm trong khoảng bình thường nêu ở bài giảng LEC 1 (150–500 × 10⁹/L).
Kết quả xét nghiệm máu ngoại vi chỉ phản ánh phần 2/3 đang lưu hành, không đếm trực tiếp 1/3 dự trữ tại lách.
Dễ nhầm – Lấy 1/3 của 1.200 × 10⁹ thay vì nhận ra 1.200 × 10⁹ đã là 2/3 của tổng.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 13 (lưu ý slide ghi OCR ''150-500 X 109/1'', đơn vị đúng là × 10⁹/L). Số liệu PLT 240 × 10⁹/L và thể tích máu 5 L là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-005 · Phân bố tiểu cầu giữa máu ngoại vi và lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-006 · Nhận diện các nhóm tế bào lympho và dấu ấn bề mặt', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Đọc bảng']::text[], 'Bảng sau tóm tắt kết quả phân tích tỷ lệ phần trăm giả lập của các nhóm lympho bào theo chức năng ở một mẫu máu người khỏe mạnh:
| Nhóm chức năng | Tỷ lệ (%) |
|---|---|
| Lympho T | 80 |
| Lympho B | 12 |
| Tế bào NK (Natural Killer) | 8 |
Câu 1. Đối chiếu tỷ lệ từng nhóm trên với số liệu ước lượng trong bài giảng LEC 1.
Câu 2. Chữ viết tắt CD (Cluster of Differentiation) mang ý nghĩa gì trong quá trình biệt hóa bạch cầu?
Câu 3. Mô tả ngắn gọn đặc điểm hình thái chung của lympho bào trên tiêu bản máu.', 'Câu 1. Kết quả giả lập gần sát với tỷ lệ tham khảo trong LEC 1: lympho T khoảng 85%, lympho B khoảng 10%, và tế bào NK khoảng 5–10%.
Tổng ba tỷ lệ giả lập là 80 + 12 + 8 = 100%. Lympho T vẫn chiếm đa số tuyệt đối.
Câu 2. CD (Cluster of Differentiation) là các kháng nguyên bề mặt tế bào.
Trong quá trình biệt hóa, các tế bào dòng lympho (và các dòng bạch cầu khác) sẽ thêm vào hoặc mất đi hàng loạt kháng nguyên bề mặt CD, nhờ đó có thể nhận diện loại và giai đoạn biệt hóa của tế bào.
Câu 3. Lympho bào có nhân tròn, chiếm gần hết bào tương, không thấy hạt nhân rõ.
Về kích thước, bài giảng chia thành lympho nhỏ (giống kích thước hồng cầu trưởng thành, chiếm phần lớn) và lympho lớn (đường kính khoảng 9–12 µm).
Dễ nhầm – Nghĩ rằng chỉ nhìn hình thái kính hiển vi thường là phân biệt được lympho T và lympho B; thực tế chúng rất giống nhau nên phải dựa vào dấu ấn CD hoặc vị trí mô.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 9–10. Bảng tỷ lệ 80/12/8 là số liệu giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-006 · Nhận diện các nhóm tế bào lympho và dấu ấn bề mặt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-007 · Phân biệt yếu tố kích thích tạo cụm đa dòng và đơn dòng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Phân loại']::text[], 'Trong phòng thí nghiệm nuôi cấy tế bào tủy giả lập, sinh viên được phát danh sách sáu protein điều hòa sinh máu: IL-3, CSF-GM, CSF-G, CSF-M, EPO, TPO.
(Ghi chú: CSF là yếu tố kích thích tạo cụm – Colony Stimulating Factor; EPO là erythropoietin; TPO là thrombopoietin; IL là interleukin.)
Câu 1. Xếp sáu yếu tố trên vào hai nhóm: không đặc hiệu (tác động nhiều dòng) và đặc hiệu đơn dòng.
Câu 2. Nêu tên các dòng tế bào mà IL-3 và CSF-GM tác động.
Câu 3. Những loại tế bào nào trong cơ thể sản xuất các yếu tố phát triển sinh máu này (nêu ít nhất ba loại)?', 'Câu 1. Nhóm không đặc hiệu gồm: IL-3 và CSF-GM. Nhóm đặc hiệu đơn dòng gồm: CSF-G, CSF-M, EPO và TPO.
Câu 2. IL-3 (Multi-CSF) kích thích tạo cụm nhiều dòng gồm bạch cầu hạt, đại thực bào, dưỡng bào, dòng hồng cầu và dòng mẫu tiểu cầu. CSF-GM kích thích tế bào mẹ tạo dòng bạch cầu hạt và đại thực bào.
So với các yếu tố đơn dòng (CSF-G chỉ dòng hạt trung tính, CSF-M dòng mono, EPO dòng hồng cầu, TPO dòng mẫu tiểu cầu), phạm vi của IL-3 rộng nhất.
Câu 3. Các yếu tố phát triển này do lympho, bạch cầu mono, đại thực bào, tế bào nội mạch (nội mô), nguyên bào xơ và các tế bào khác sản xuất (ngoài ra thận sản xuất chủ yếu EPO theo sách).
Dễ nhầm – Xếp CSF-GM vào nhóm đặc hiệu đơn dòng; thực tế GM đại diện cho hai dòng Granulocyte (hạt) và Macrophage (đại thực bào).
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 14–15; sách/Bai-07-Sinh-ly-mau.md, dòng 138–140 (nguồn gốc EPO).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-007 · Phân biệt yếu tố kích thích tạo cụm đa dòng và đơn dòng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-008 · Tính Hct và so sánh hai mẫu thực hành', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Tính toán']::text[], 'Trong buổi học thực hành, sinh viên ly tâm hai ống máu giả lập của hai tình nguyện viên trưởng thành (cùng phương pháp) và thu được số liệu sau:
| Mẫu | Giới | Máu toàn phần (mL) | Thể tích khối hồng cầu (mL) |
|---|---|---|---|
| 1 | Nam | 6,0 | 2,7 |
| 2 | Nữ | 5,0 | 1,6 |
Câu 1. Tính hematocrit (Hct) theo phần trăm của mẫu 1 và mẫu 2.
Câu 2. Đối chiếu từng kết quả với khoảng tham chiếu người trưởng thành trong sách Sinh lý máu (nam 44% ± 3%, nữ 41% ± 3%).
Câu 3. Nhận xét xu hướng thay đổi (bình thường, tăng hay giảm) ở từng mẫu và nêu giới hạn nếu chỉ dựa vào Hct để chẩn đoán nguyên nhân.', 'Câu 1. Công thức: Hct (%) = (thể tích hồng cầu / thể tích máu toàn phần) × 100.
Mẫu 1: 2,7 / 6,0 × 100 = 45%. Mẫu 2: 1,6 / 5,0 × 100 = 32%.
Đơn vị mL ở tử số và mẫu số triệt tiêu.
Câu 2. Theo sách Sinh lý máu, khoảng tham chiếu nam là 44% ± 3% (41–47%) và nữ là 41% ± 3% (38–44%).
Mẫu 1 (45%) nằm trong khoảng bình thường của nam giới. Mẫu 2 (32%) thấp hơn giới hạn dưới của nữ giới (38%) là 6 điểm phần trăm.
Câu 3. Mẫu 1 có Hct bình thường, còn mẫu 2 có Hct giảm (gợi ý thiếu máu theo định nghĩa chung). Tuy nhiên, riêng chỉ số Hct không thể kết luận nguyên nhân (mất máu, thiếu sắt, thiếu B12 hay tan máu) và cũng chưa loại trừ ảnh hưởng của pha loãng máu do thừa dịch.
Dễ nhầm – Quên dùng khoảng tham chiếu khác nhau giữa nam và nữ hoặc quên kiểm tra tình trạng thể tích huyết tương.
Nguồn cho câu 1–3 – sách/Bai-07-Sinh-ly-mau.md, dòng 52–60 (mục 2, định nghĩa và giá trị Hct). Số liệu hai mẫu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-008 · Tính Hct và so sánh hai mẫu thực hành');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-009 · Tương tác trong vi môi trường tủy xương', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Giải thích cơ chế']::text[], 'Một mô hình giả lập mô tả hai biến cố tại tủy xương:
- Biến cố A: Tổn thương lớp tế bào ''vỏ khoang'' (tế bào nội mô mạch máu và tế bào liên võng ngoại mạc).
- Biến cố B: Thiếu hụt các protein gian bào như fibronectin, collagen và laminin.
Câu 1. Trong điều kiện bình thường, lớp tế bào ''vỏ khoang'' đảm nhiệm hai chức năng chính nào?
Câu 2. Nếu biến cố A xảy ra, việc phóng thích tế bào máu ra ngoại vi và hàng rào bảo vệ tủy sẽ thay đổi như thế nào?
Câu 3. Vì sao biến cố B vẫn có thể làm rối loạn sinh máu ngay cả khi tế bào gốc ban đầu không bị đột biến?', 'Câu 1. Lớp tế bào ''vỏ khoang'' (nội mô mạch máu + liên võng ngoại mạc) tạo hàng rào ngăn cách tương đối giữa tế bào sinh máu và tuần hoàn tủy xương. Hai chức năng chính là: (1) kiểm soát sự xâm nhập của tế bào lạ từ máu vào tủy xương và điều hòa việc phóng thích tế bào trưởng thành từ tủy ra máu; (2) tế bào liên võng ngoại mạc tỏa tua bào tương vào khoang sinh máu làm khung đỡ cho tế bào máu cư trú.
Câu 2. Khi hàng rào vỏ khoang tổn thương, sự kiểm soát lỏng lẻo khiến tế bào máu chưa trưởng thành có thể thoát sớm ra máu ngoại vi, đồng thời tế bào lạ từ tuần hoàn dễ xâm nhập vào tủy xương hơn; khung đỡ cơ học cho tế bào non cũng suy yếu.
Câu 3. Các protein gian bào (proteoglycan, fibronectin, collagen, laminin, osteonectin...) đóng vai trò dẫn truyền thông tin điều hòa sinh máu trong tương tác giữa tế bào gốc và tế bào đệm. Khi thiếu các protein này, tế bào gốc mất chỗ bám và mất tín hiệu điều hòa tại chỗ nên khả năng tăng sinh, biệt hóa bị rối loạn dù bản thân tế bào gốc bình thường.
Dễ nhầm – Nghĩ tủy xương chỉ là nơi chứa tế bào gốc thụ động; thực tế cả tế bào đệm lẫn chất gian bào đều chủ động điều hòa sinh máu.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 4. Hai biến cố A, B là tình huống giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-009 · Tương tác trong vi môi trường tủy xương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-010 · So sánh hai giai đoạn ngừng phân bào của hồng cầu và bạch cầu hạt', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'So sánh']::text[], 'Bảng sau theo dõi khả năng phân bào và biến đổi hình thái của hai dòng tế bào trong tủy xương:
| Dòng tế bào | Giai đoạn cuối còn phân bào | Biến đổi chính sau khi ngừng phân bào |
|---|---|---|
| Hồng cầu | ? (1) | Đẩy nhân ra ngoài, mất dần bào quan |
| Bạch cầu hạt trung tính | ? (2) | ? (3) |
Câu 1. Điền đúng tên các giai đoạn (1), (2) và mô tả (3).
Câu 2. Chỉ ra điểm khác nhau cốt lõi về số phận của nhân tế bào giữa hai dòng sau khi trưởng thành.
Câu 3. Nếu một tác nhân làm ngừng phân bào đúng ở giai đoạn hậu tủy bào, số lượng bạch cầu trung tính trưởng thành có giảm ngay lập tức không? Giải thích từ dữ kiện.', 'Câu 1. (1) Nguyên hồng cầu đa sắc. (2) Tủy bào. (3) Nhân lõm dần thành hình hạt đậu (hậu tủy bào), kéo dài dạng que cong (bạch cầu đũa) rồi thắt nhiều múi (bạch cầu đoạn) nhưng vẫn tiếp tục trưởng thành về chức năng.
Câu 2. Dòng hồng cầu mất nhân hoàn toàn (nhân cô đặc và bị đẩy ra ngoài ở giai đoạn ưa acid → hồng cầu lưới và hồng cầu chín không nhân). Ngược lại, bạch cầu hạt trung tính giữ lại nhân suốt đời, chỉ biến đổi hình dạng nhân thành nhiều múi nối nhau.
Câu 3. Không nhất thiết làm ngừng quá trình trưởng thành của các hậu tủy bào đã có sẵn. Vì hậu tủy bào vốn đã ngừng phân bào tự nhiên; chúng vẫn có thể tiếp tục biến đổi nhân thành bạch cầu đũa và đoạn để thực hiện chức năng. Tuy nhiên, nếu tác nhân chặn luôn các giai đoạn sớm hơn (nguyên/tiền/tủy bào), nguồn bổ sung lâu dài sẽ bị cạn.
Dễ nhầm – Đồng nhất ''tăng sinh'' (phân bào) với ''biệt hóa'' (trưởng thành hình thái và chức năng).
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 8–9; Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 02, 04, 06.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-010 · So sánh hai giai đoạn ngừng phân bào của hồng cầu và bạch cầu hạt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-011 · Tác động chọn lọc của chất ức chế sinh máu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Suy luận cơ chế']::text[], 'Trong thí nghiệm nuôi cấy tủy giả lập, sinh viên thêm hai chất ức chế sinh máu vào hai đĩa khác nhau (cùng điều kiện nền):
- Đĩa 1: thêm Prostaglandin E₂ (PGE₂).
- Đĩa 2: thêm Tiểu đơn vị ferritin (subunit ferritin).
Câu 1. Dựa vào bài giảng LEC 1, xác định các tiền thân (CFU/BFU) bị ức chế ở Đĩa 1 và Đĩa 2.
Câu 2. Nếu chỉ xét đích tác động trực tiếp được nêu trong bài, đĩa nào ít ảnh hưởng trực tiếp tới tiền thân hồng cầu hơn? Giải thích.
Câu 3. Cơ chế nào giải thích việc tiểu đơn vị ferritin làm giảm bạch cầu đoạn trung tính ở máu ngoại vi?', 'Câu 1. Đĩa 1 (PGE₂): ức chế trực tiếp CFU-M, CFU-GM và CFU-G, không ức chế CFU-E. Đĩa 2 (subunit ferritin): ức chế BFU-E, CFU-GEMM và CFU-GM.
Câu 2. Đĩa 1 (PGE₂) ít ảnh hưởng trực tiếp tới dòng hồng cầu hơn. Bài giảng nêu rõ PGE₁ và PGE₂ ức chế dòng hạt – mono (CFU-M, CFU-GM, CFU-G) nhưng không ức chế CFU-E. Ngược lại, subunit ferritin ức chế cả tiền thân hồng cầu sớm (BFU-E) lẫn tiền thân đa năng nhánh tủy (CFU-GEMM).
Câu 3. Subunit ferritin ức chế CFU-GM bằng cách làm giảm số tế bào bước vào chu kỳ phân bào, dẫn đến giảm số lượng tế bào con ở tủy xương và lách, cuối cùng làm giảm số bạch cầu đoạn trung tính ở máu ngoại vi.
Dễ nhầm – Nghĩ rằng mọi chất ức chế sinh máu đều ức chế đồng đều cả ba dòng hồng cầu, bạch cầu và tiểu cầu.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 16. Thiết kế hai đĩa thí nghiệm là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-011 · Tác động chọn lọc của chất ức chế sinh máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-012 · Phản hồi âm EPO khi thay đổi độ cao sống', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Chuỗi nguyên nhân']::text[], 'Một tình nguyện viên khỏe mạnh chuyển từ đồng bằng lên sống dài ngày ở vùng núi cao (áp suất riêng phần oxy trong khí thở giảm). Giả sử chức năng thận, tủy xương và nguồn nguyên liệu tạo máu đều bình thường.
Câu 1. Tại sao ngay trong ngày đầu lên núi cao, nồng độ EPO trong máu có xu hướng tăng dù số lượng hồng cầu chưa giảm?
Câu 2. Kể theo thứ tự chuỗi đáp ứng từ lúc EPO tăng đến khi số hồng cầu ngoại vi tăng lên. Vì sao hồng cầu lưới không tăng đột biến ngay sau 1 giờ?
Câu 3. Giải thích cơ chế phản hồi âm giúp số hồng cầu không tăng vô hạn khi người đó sống ổn định ở vùng núi cao.', 'Câu 1. Yếu tố chính điều hòa tiết EPO là lượng oxy cung cấp cho mô (đặc biệt là thận), không phải chỉ riêng số lượng hồng cầu. Ở vùng núi cao, phân áp oxy thấp làm giảm oxy tới mô thận dù số hồng cầu ban đầu bình thường, kích thích thận tăng tiết EPO.
Câu 2. Chuỗi đáp ứng: thiếu oxy mô thận → thận tăng tiết EPO → EPO theo máu tới tủy xương → kích thích tiền thân dòng hồng cầu (như CFU-E) tăng sinh, trưởng thành và giải phóng hồng cầu lưới → hồng cầu lưới chín sau 1–2 ngày thành hồng cầu trưởng thành làm tăng số lượng hồng cầu ngoại vi.
Hồng cầu lưới không tăng sau 1 giờ vì các tế bào tiền thân cần thời gian nhiều ngày để phân chia, tổng hợp hemoglobin và đẩy nhân trước khi ra máu.
Câu 3. Khi số hồng cầu tăng lên, khả năng vận chuyển oxy của máu tăng trở lại, cải thiện lượng oxy cung cấp cho mô thận. Tín hiệu kích thích giảm đi nên thận giảm tiết EPO; tốc độ sinh hồng cầu trở lại mức cân bằng mới (phản hồi âm).
Dễ nhầm – Cho rằng chỉ mất máu hoặc thiếu máu mới làm tăng EPO.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 14–15; sách/Bai-07-Sinh-ly-mau.md, dòng 128–140 (mục 3.4); Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 05 và 09.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-012 · Phản hồi âm EPO khi thay đổi độ cao sống');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-013 · Đọc tỷ lệ hồng cầu lưới trong hai mẫu thiếu máu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Tính toán']::text[], 'Bảng dưới ghi số liệu máu ngoại vi giả lập của hai người trưởng thành cùng giới nam có giảm hồng cầu:
| Mẫu | Số lượng hồng cầu (T/L) | Hồng cầu lưới (%) |
|---|---|---|
| A | 2,5 | 4,0 |
| B | 5,0 | 2,0 |
(Chú thích: 1 T/L = 10¹²/L. Số lượng hồng cầu lưới tuyệt đối = Số lượng HC × Tỷ lệ HC lưới / 100. Bình thường tỷ lệ HC lưới khoảng 1–2% theo sách Sinh lý máu.)
Câu 1. Tính số lượng hồng cầu lưới tuyệt đối (đơn vị G/L, với 1 G/L = 10⁹/L) ở mẫu A và mẫu B.
Câu 2. Một sinh viên kết luận mẫu A có tủy đáp ứng mạnh gấp đôi mẫu B vì 4,0% gấp đôi 2,0%. Nhận định này đúng hay sai? Giải thích.
Câu 3. Nếu muốn biết tủy của mẫu A có thực sự bù trừ tốt khi thiếu máu hay không, cần theo dõi thêm điều kiện gì?', 'Câu 1. Quy đổi: 1 T/L = 1.000 G/L.
Mẫu A: 2,5 × 1.000 × (4,0 / 100) = 100 G/L (= 0,10 × 10¹²/L).
Mẫu B: 5,0 × 1.000 × (2,0 / 100) = 100 G/L (= 0,10 × 10¹²/L).
Hai mẫu có cùng số lượng hồng cầu lưới tuyệt đối là 100 G/L.
Câu 2. Nhận định đó sai. Tỷ lệ phần trăm phụ thuộc vào mẫu số là tổng số hồng cầu. Mẫu A có số lượng hồng cầu giảm một nửa (2,5 so với 5,0 T/L) nên dù số hồng cầu lưới tuyệt đối bằng nhau (100 G/L), tỷ lệ phần trăm của A vẫn bị đẩy lên gấp đôi (4,0% so với 2,0%).
Câu 3. Cần phối hợp số lượng hồng cầu lưới tuyệt đối (hoặc chỉ số hiệu chỉnh), mức độ thiếu máu (Hb, Hct), diễn biến thời gian sau biến cố (vì tủy cần vài ngày để đáp ứng) và đánh giá đủ nguyên liệu tạo máu (sắt, vitamin B12, acid folic).
Dễ nhầm – So sánh trực tiếp phần trăm hồng cầu lưới giữa hai mẫu có tổng số hồng cầu khác nhau.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 8; Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 05 (cảnh báo đọc tỷ lệ % và số tuyệt đối). Số liệu mẫu A và B là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-013 · Đọc tỷ lệ hồng cầu lưới trong hai mẫu thiếu máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-014 · Phân tích hai tác nhân ức chế gián tiếp qua cytokin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Giải thích cơ chế']::text[], 'Bảng đối chiếu ba chất ức chế sinh máu trích từ bài giảng LEC 1:
| Chất ức chế | Đích hoặc cơ chế mô tả trong bài |
|---|---|
| Lactoferrin | Protein gắn sắt, ức chế giải phóng CSF và IL-1 |
| Interferon α, β, γ và TNF α, β | Làm giảm nhiều loại cytokin, ức chế IL-4, CFU-GM và CFU-G |
| Pentapeptid, seraspenid | Chuỗi peptid nhỏ, ức chế CFU-S, pre CFU-S và CFU-GM do ức chế phân bào |
Câu 1. Phân biệt cách thức ức chế của lactoferrin so với pentapeptid/seraspenid.
Câu 2. Nếu có mặt đồng thời cả interferon/TNF kéo dài, những dòng bạch cầu nào ở nhánh tủy chịu tác động trực tiếp theo bảng trên?
Câu 3. Giải thích vì sao một chất làm giảm giải phóng IL-1 và CSF lại ảnh hưởng tới nhiều khâu sinh máu dù không trực tiếp phá hủy tế bào gốc.', 'Câu 1. Lactoferrin tác động gián tiếp bằng cách ức chế giải phóng các yếu tố kích thích tạo cụm (CSF) và IL-1, làm giảm tín hiệu thúc đẩy tế bào nguồn. Trong khi đó, các chuỗi peptid nhỏ (pentapeptid, seraspenid) tác động lên chu kỳ tế bào, ức chế phân bào của các tiền thân sớm (CFU-S, pre CFU-S, CFU-GM).
Câu 2. Dựa trên bảng, interferon/TNF ức chế CFU-GM và CFU-G, do đó ảnh hưởng trực tiếp đến dòng bạch cầu hạt (nhất là bạch cầu trung tính) và bạch cầu mono/đại thực bào (do CFU-GM là tiền thân chung của cả hai).
Câu 3. Tế bào gốc và các tiền thân cần tín hiệu protein kích thích (như CSF, các interleukin) từ vi môi trường để tăng sinh và biệt hóa thành tế bào chín. Khi nguồn CSF và IL-1 bị giảm, tế bào nguồn thiếu tín hiệu kích thích nên chậm tăng sinh và tạo ít tế bào con hơn dù cấu trúc DNA hay màng tế bào gốc vẫn còn nguyên vẹn.
Dễ nhầm – Cho rằng mọi yếu tố ức chế đều gây độc chết trực tiếp tế bào gốc.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 14–16.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-014 · Phân tích hai tác nhân ức chế gián tiếp qua cytokin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-015 · Truy vết hai nhánh tạo bạch cầu từ tế bào gốc', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Sơ đồ']::text[], 'Một sinh viên ghi chép kết quả học tập như sau: ''Tất cả bạch cầu đều sinh ra từ CFU-GM và đều chứa hạt đặc hiệu, trong đó lympho là loại có khả năng thực bào mạnh nhất.''
Câu 1. Chỉ ra ít nhất ba điểm chưa chính xác trong phát biểu trên.
Câu 2. Vẽ lại bằng lời hai con đường tạo bạch cầu riêng biệt bắt đầu từ tế bào gốc vạn năng đến các loại bạch cầu trưởng thành (nhánh tủy và nhánh lympho).
Câu 3. Nếu một rối loạn chỉ ảnh hưởng riêng đến CFU-L, những dòng tế bào máu nào có thể bị giảm và dòng nào ít chịu ảnh hưởng trực tiếp?', 'Câu 1. Ba điểm sai: (1) Không phải mọi bạch cầu đều từ CFU-GM — dòng lympho xuất phát từ CFU-L (nhánh lympho); (2) Không phải mọi bạch cầu đều có hạt đặc hiệu — chỉ bạch cầu hạt (trung tính, ưa acid, ưa base) mới có hạt đặc hiệu rõ; mono có ít hạt không đặc hiệu, lympho không thuộc nhóm bạch cầu hạt; (3) Khả năng thực bào mạnh không phải đặc trưng chính của lympho bào (bạch cầu trung tính và mono/đại thực bào đảm nhiệm thực bào chính).
Câu 2. Nhánh tủy: Tế bào gốc vạn năng → CFU-GEMM → CFU-GM → (a) CFU-G / CFU-Eo / CFU-Ba → bạch cầu hạt trung tính / ưa acid / ưa base; (b) CFU-M → bạch cầu mono → đại thực bào (trong mô).
Nhánh lympho: Tế bào gốc vạn năng → CFU-L → tiền thân dòng T (đến tuyến ức trưởng thành thành lympho T), dòng B (thành lympho B), và tế bào NK.
Câu 3. Rối loạn riêng CFU-L có thể làm giảm lympho T, lympho B và tế bào NK. Các dòng thuộc nhánh tủy (hồng cầu, tiểu cầu, bạch cầu hạt và bạch cầu mono) phát triển từ CFU-GEMM nên ít chịu ảnh hưởng trực tiếp.
Dễ nhầm – Gộp chung ''bạch cầu'' thành một dòng duy nhất nên suy đoán sai về tổn thương định hướng dòng.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 6–7 (sơ đồ phân dòng), 9–10; sách/Bai-07-Sinh-ly-mau.md, dòng 483–525.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-015 · Truy vết hai nhánh tạo bạch cầu từ tế bào gốc');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-016 · Phân tích khác biệt số liệu giữa hồng cầu, bạch cầu mono và tiểu cầu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'So sánh']::text[], 'Bảng sau tóm tắt ba loại tế bào trưởng thành ở máu ngoại vi cùng một số đặc điểm nguồn gốc (giả lập phần cột khuyết):
| Tế bào | Tiền thân gần nhất trong tủy | Nhân tế bào | Đặc điểm bào tương/hạt nổi bật |
|---|---|---|---|
| Hồng cầu | CFU-E | ? (1) | Không hạt, giàu hemoglobin |
| Bạch cầu mono | ? (2) | Còn nhân | Ít hạt, chia 2 nhóm (phổ biến chứa phosphatase acid và peroxydase) |
| Tiểu cầu | CFU-Meg | ? (3) | Hình tròn nhuộm Giemsa, nhiều hạt dạng chấm, dễ kết đám |
Câu 1. Điền đúng thông tin vào (1), (2), (3).
Câu 2. Giải thích mối liên hệ giữa việc hồng cầu không còn nhân/bào quan và thời gian sống hữu hạn (~120 ngày) của nó.
Câu 3. Khi bạch cầu mono từ máu di chuyển vào mô, nó có thể trở thành tế bào nào và thực hiện chức năng gì nổi bật?', 'Câu 1. (1) Không nhân (đã đẩy nhân ở giai đoạn nguyên hồng cầu ưa acid). (2) CFU-GM (hoặc CFU-M theo sơ đồ trang 7). (3) Không nhân (mảnh bào tương tách từ mẫu tiểu cầu có hạt).
Câu 2. Vì hồng cầu trưởng thành không có nhân và không có các bào quan cần thiết để tự duy trì/sửa chữa protein mới, màng và enzym hồng cầu dần suy yếu theo thời gian. Do đó đời sống hồng cầu chỉ khoảng 120 ngày (~4 tháng) trước khi bị đại thực bào bắt giữ và phá hủy.
Câu 3. Bạch cầu mono ra khỏi máu vào mô sẽ biệt hóa thành đại thực bào, thực hiện chức năng ẩm bào, thực bào các tác nhân lạ/tế bào già và trình diện kháng nguyên (nhờ các enzym như phosphatase acid, peroxydase trong hạt/lysosom).
Dễ nhầm – Nhầm bạch cầu mono là tế bào không hạt hoàn toàn (slide LEC 1 tr. 9 nêu mono có ít hạt chia làm hai nhóm).
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 7–9, 12–13; sách/Bai-07-Sinh-ly-mau.md, dòng 209 (đời sống hồng cầu) và dòng 517–521 (mono).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-016 · Phân tích khác biệt số liệu giữa hồng cầu, bạch cầu mono và tiểu cầu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-017 · So sánh hai giả thuyết gây giảm ba dòng máu ngoại vi', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'So sánh giả thuyết']::text[], 'Một tình huống học tập giả lập ghi nhận cả hồng cầu, bạch cầu hạt trung tính và tiểu cầu ở máu ngoại vi đều giảm, trong khi số lượng lympho bào vẫn tương đối bảo tồn.
Hai sinh viên đưa ra hai giả thuyết khác nhau:
- Giả thuyết 1: Tổn thương tại tế bào gốc vạn năng (CD34+).
- Giả thuyết 2: Tổn thương chọn lọc tại tiền thân đa năng dòng tủy (CFU-GEMM).
Câu 1. Dựa vào sơ đồ phân dòng sinh máu (LEC 1, trang 7), giả thuyết nào phù hợp hơn với kiểu giảm tế bào trên? Giải thích.
Câu 2. Nếu Giả thuyết 1 là đúng, diễn biến của dòng lympho có thể thay đổi ra sao về lâu dài (dựa vào đời sống tế bào)?
Câu 3. Nêu thêm một dữ kiện xét nghiệm còn thiếu cần có để phân biệt giữa giảm sản xuất tại tủy xương và tăng phá hủy/bắt giữ ngoài tủy (ví dụ tại lách).', 'Câu 1. Giả thuyết 2 (tổn thương CFU-GEMM) phù hợp hơn ở thời điểm hiện tại. Theo sơ đồ phân dòng sinh máu, CFU-GEMM sinh ra cả ba dòng bị giảm gồm hồng cầu (BFU-E/CFU-E), bạch cầu hạt (CFU-GM → CFU-G) và mẫu tiểu cầu/tiểu cầu (CFU-Meg). Trong khi đó, dòng lympho tách nhánh riêng qua CFU-L nên có thể tương đối bảo tồn.
Câu 2. Nếu tổn thương xảy ra từ tế bào gốc vạn năng, cả CFU-GEMM lẫn CFU-L đều mất nguồn bổ sung. Về lâu dài, dòng lympho cũng sẽ giảm theo (dù có thể biểu hiện muộn hơn nếu các tế bào lympho đã trưởng thành còn tồn tại lâu ở ngoại vi).
Câu 3. Dữ kiện còn thiếu là đánh giá hoạt động tại tủy xương (ví dụ tủy đồ/sinh thiết tủy xem tủy giàu hay nghèo tế bào tiền thân) và các chỉ số đáp ứng như hồng cầu lưới tuyệt đối. Nếu tủy nghèo tế bào gốc/tiền thân và hồng cầu lưới thấp thì hướng về giảm sản xuất; nếu tủy tăng sinh bù trừ mạnh và hồng cầu lưới cao thì cần nghĩ tới tăng phá hủy hoặc mất tế bào ở ngoại vi (hoặc bắt giữ ở lách).
Dễ nhầm – Loại trừ quá sớm giả thuyết tổn thương tế bào gốc vạn năng chỉ dựa vào một thời điểm đo mà chưa xét đến động học thời gian và khảo sát tủy.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 5–7, 13; Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 03 và 05. Tình huống giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-017 · So sánh hai giả thuyết gây giảm ba dòng máu ngoại vi');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-018 · Đánh giá giới hạn của dấu ấn CD34 và định hướng dòng', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Nhận diện giới hạn']::text[], 'Trong một báo cáo thực tập giả lập, sinh viên quan sát một quần thể tế bào tủy xương có biểu hiện CD34 dương tính (CD34+) và kết luận ngay: ''100% các tế bào này đều là tế bào gốc vạn năng giống hệt nhau và chắc chắn đang tạo đủ hồng cầu, tiểu cầu bình thường.''
Câu 1. Chỉ ra hai điểm suy luận vượt quá bằng chứng trong kết luận trên.
Câu 2. Giải thích vì sao một người vẫn có thể thiếu máu dù có đủ tế bào CD34+ trong tủy xương (nêu ít nhất hai khâu có thể bị tắc nghẽn theo bài giảng).
Câu 3. Nếu muốn chứng minh một mẫu tủy có đủ cả khả năng sinh dòng tủy và dòng lympho, cần bổ sung loại thông tin nào ngoài CD34?', 'Câu 1. Hai điểm vượt quá bằng chứng: (1) Chỉ dựa vào CD34+ chưa thể khẳng định một tế bào là tế bào gốc vạn năng đồng nhất — dấu ấn CD34 xuất hiện trên tế bào gốc vạn năng nhưng cũng còn gặp ở một số tế bào tiền thân sinh máu; (2) Có mặt tế bào CD34+ chưa chứng minh chúng đang biệt hóa hiệu quả thành hồng cầu và tiểu cầu trưởng thành.
Câu 2. Thiếu máu vẫn xảy ra nếu có tắc nghẽn ở các khâu sau CD34+: (a) rối loạn vi môi trường tủy xương (tế bào đệm, chất gian bào không dẫn truyền tín hiệu điều hòa); (b) thiếu các yếu tố kích thích phát triển đặc hiệu (như EPO, IL-3) hoặc tăng các chất ức chế (như TGF-β, subunit ferritin); (c) thiếu nguyên liệu tổng hợp Hb/DNA (sắt, vitamin B12, acid folic) làm tế bào không trưởng thành được.
Câu 3. Cần phối hợp thêm các dấu ấn CD đặc hiệu từng dòng/giai đoạn (khi biệt hóa tế bào thêm/mất nhiều kháng nguyên CD), khảo sát hình thái các tế bào tiền thân trên tủy đồ, hoặc theo dõi khả năng tạo cụm chức năng (như CFU-GEMM, CFU-L, BFU-E/CFU-E).
Dễ nhầm – Đồng nhất một dấu ấn bề mặt đơn lẻ (CD34) với toàn bộ năng lực tạo máu chức năng.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 4–6, 9–10, 14–16; Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 02 và 07. Tình huống báo cáo là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-018 · Đánh giá giới hạn của dấu ấn CD34 và định hướng dòng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-019 · Dự đoán hệ quả khi thay đổi một tín hiệu trong mô hình sinh máu', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Dự đoán thay đổi']::text[], 'Xét một tình huống giả lập mất máu cấp vừa xảy ra ở người trưởng thành khỏe mạnh. Ở ba kịch bản riêng biệt, mỗi kịch bản chỉ thay đổi duy nhất một yếu tố so với bình thường:
- Kịch bản 1: Thận bị mất khả năng tiết EPO (chức năng tủy và nguyên liệu bình thường).
- Kịch bản 2: Thận tiết EPO tăng mạnh, tủy bình thường, nhưng dự trữ sắt cạn kiệt.
- Kịch bản 3: Tăng mạnh nồng độ TGF-β (β1, β2, β3) tại vi môi trường tủy.
Câu 1. Dự đoán đáp ứng dòng hồng cầu ở từng kịch bản 1, 2 và 3.
Câu 2. So sánh sự khác nhau về cơ chế hạn chế tạo hồng cầu giữa Kịch bản 1 và Kịch bản 2.
Câu 3. Ở Kịch bản 3, vì sao dòng hồng cầu bị ảnh hưởng ngay từ sớm? (Liên hệ đích tác động của TGF-β trong bài giảng).', 'Câu 1. Kịch bản 1: đáp ứng tăng sinh hồng cầu rất yếu do thiếu hormon kích thích chính từ thận (gan chỉ sản xuất phần nhỏ EPO). Kịch bản 2: tủy nhận tín hiệu kích thích mạnh từ EPO nhưng thiếu sắt để tạo hem nên không thể tổng hợp đủ hemoglobin và phục hồi hiệu quả khối hồng cầu. Kịch bản 3: quá trình tạo hồng cầu bị ức chế ngay từ các tiền thân sớm (BFU-E và CFU-S).
Câu 2. Kịch bản 1 thiếu ''tín hiệu điều hòa'' (EPO) nên tiền thân dòng hồng cầu không được thúc đẩy nhân lên, biệt hóa và giải phóng khỏi tủy. Kịch bản 2 có đủ ''tín hiệu điều hòa'' (EPO cao) nhưng thiếu ''nguyên liệu cấu trúc'' (sắt để tổng hợp hem của Hb) nên năng lực đáp ứng bị nghẽn ở khâu trưởng thành và tạo Hb.
Câu 3. Theo bài giảng LEC 1, TGF-β1, β2, β3 tác động trên thụ thể serin-threonin kinase để ức chế BFU-E và CFU-S. Vì BFU-E là tiền thân sớm của dòng hồng cầu, việc chặn tại đây làm giảm nguồn cung cho CFU-E và các nguyên hồng cầu phía sau.
Dễ nhầm – Nghĩ rằng chỉ cần tiêm/tăng EPO thật cao là luôn khắc phục được mọi trường hợp thiếu máu (bỏ quên vai trò của sắt và chất ức chế tại vi môi trường).
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 14–16; sách/Bai-07-Sinh-ly-mau.md, dòng 138–152 (EPO và sắt); Handout_LEC1_Sinh_mau_binh_thuong.docx, mục 11. Ba kịch bản là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-019 · Dự đoán hệ quả khi thay đổi một tín hiệu trong mô hình sinh máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L01-020 · Đọc bảng kết quả giả lập giữa sinh máu trong tủy và ngoài tủy', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC01', 'Nhận diện giới hạn']::text[], 'Hai bản ghi giả lập ở hai người trưởng thành đều ghi nhận có sự hiện diện của tế bào tạo máu (tiền thân hồng cầu và mẫu tiểu cầu) tại lách:
- Bản ghi P: Có tăng sinh mô tạo máu ở lách kèm thiếu máu tan máu mạn tính kéo dài từ nhỏ.
- Bản ghi Q: Chỉ có một dòng ghi chú ngắn ''siêu âm thấy lách to'', không có tủy đồ, không có công thức máu và không có tiền sử bệnh lý.
Câu 1. Hiện tượng tạo máu tại gan hoặc lách ở người trưởng thành được gọi là gì và liên hệ thế nào với giai đoạn phôi thai?
Câu 2. Ở Bản ghi P, cơ chế nào giải thích việc lách có thể to lên và chứa mẫu tiểu cầu?
Câu 3. Với Bản ghi Q, có thể kết luận người này đang có sinh máu ngoài tủy hay không? Nêu ít nhất hai dữ kiện còn thiếu và hai nguyên nhân khác cũng có thể làm lách to.', 'Câu 1. Gọi là sinh máu ngoài tủy (extramedullary hematopoiesis). Trong thời kỳ bào thai, gan và lách từng là những cơ quan tạo máu chính (đạt đỉnh quanh tháng thứ 5 thai kỳ) trước khi tủy xương đảm nhiệm sau sinh. Ở người trưởng thành bình thường, sinh máu ngoài tủy hầu như không xảy ra nhưng có thể tái xuất hiện trong một số bệnh lý về máu (như bài giảng LEC 1 lưu ý mẫu tiểu cầu ngoài tủy là bất thường/bệnh lý).
Câu 2. Khi thiếu máu tan máu mạn tính kéo dài (nhu cầu bù máu cao vượt khả năng của tủy xương), lách không chỉ tăng loại bỏ hồng cầu bất thường mà còn có thể tham gia sinh máu trở lại (tạo hồng cầu, đôi khi thấy cả mẫu tiểu cầu ngoài tủy), góp phần làm lách to.
Câu 3. Không thể kết luận có sinh máu ngoài tủy ở Bản ghi Q. Dữ kiện còn thiếu gồm: công thức máu/huyết đồ, tiền sử bệnh máu mạn tính hoặc bệnh gan, xét nghiệm tế bào/mô học khẳng định tế bào tạo máu ở lách. Lách to có thể do nhiều nguyên nhân khác như ứ máu (xơ gan, tăng áp lực tĩnh mạch cửa), nhiễm trùng/đáp ứng miễn dịch, hoặc thâm nhiễm bệnh ác tính (lymphoma, bệnh bạch cầu).
Dễ nhầm – Cho rằng mọi trường hợp lách to ở người trưởng thành đều là do sinh máu ngoài tủy.
Nguồn cho câu 1–3 – LEC 1. Sản sinh máu.pdf, trang 3, 11; sách/Bai-07-Sinh-ly-mau.md, dòng 96–100 (mục 3.3.1); Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 47 (nguyên nhân lách to). Bản ghi P và Q là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L01-020 · Đọc bảng kết quả giả lập giữa sinh máu trong tủy và ngoài tủy');

-- --- LEC02 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-001 · Phân biệt cấu trúc các loại hemoglobin ở người', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc bảng']::text[], 'Bảng sau tóm tắt ba loại hemoglobin (Hb) sinh lý ở người trưởng thành theo bài giảng:
| Loại Hb | Cấu trúc chuỗi globin | Tỷ lệ ở người trưởng thành | Đặc điểm ghi nhận |
|---|---|---|---|
| HbA₁ | α₂β₂ | 98% | α: 141 acid amin; β: 146 acid amin |
| HbA₂ | α₂δ₂ | 2% | Điện di chạy chậm hơn HbA₁ |
| HbF | α₂γ₂ | < 0,5% (mới sinh: 80%; 2–3 tháng: 50%) | Ái lực với O₂ cao hơn HbA₁ |
Câu 1. Một phân tử HbA₁ hoàn chỉnh gồm bao nhiêu chuỗi globin và bao nhiêu nhóm hem?
Câu 2. Nêu hai thành phần cấu tạo trực tiếp của một nhóm hem và hóa trị của ion sắt bắt buộc để vận chuyển O₂.
Câu 3. So sánh thành phần chuỗi globin giữa HbA₁, HbA₂ và HbF (điểm giống và điểm khác).', 'Câu 1. Một phân tử HbA₁ hoàn chỉnh gồm 4 chuỗi globin (2 chuỗi α và 2 chuỗi β) và 4 nhóm hem (mỗi tiểu đơn vị = 1 hem + 1 chuỗi polypeptid), ngoài ra còn có 1 phân tử 2,3-DPG gắn giữa 2 chuỗi β.
Câu 2. Hem = protoporphyrin IX + ion sắt hóa trị II (Fe²⁺). Để vận chuyển thuận nghịch phân tử O₂, sắt bắt buộc phải ở trạng thái Fe²⁺ (nếu bị oxy hóa thành Fe³⁺ sẽ tạo methemoglobin không vận chuyển được O₂).
Câu 3. Giống nhau: cả ba loại đều có 2 chuỗi α (141 acid amin). Khác nhau: cặp chuỗi còn lại là β₂ ở HbA₁, δ₂ ở HbA₂ và γ₂ ở HbF.
Dễ nhầm – Nghĩ HbA₁ có 4 chuỗi α và β giống hệt nhau hoặc nhầm HbA₂ là α₂γ₂.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 4–6, 8, 12 (lưu ý sửa lỗi in hoa ''Α2δ2'' ở slide 8 thành α₂δ₂).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-001 · Phân biệt cấu trúc các loại hemoglobin ở người');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-002 · Đọc đường cong bão hòa oxy của HbF và HbA', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc số liệu']::text[], 'Trên đồ thị đường cong bão hòa oxy (O₂) trích từ bài giảng (trục hoành là phân áp oxy pO₂ tính bằng mmHg, trục tung là độ bão hòa oxy sO₂ tính bằng %), người ta ghi nhận hai giá trị P₅₀ (phân áp O₂ tại mức bão hòa 50%):
- Đường cong HbF (hemoglobin bào thai) nằm lệch về bên trái: P₅₀ = 19 mmHg.
- Đường cong HbA (hemoglobin người lớn) nằm lệch về bên phải: P₅₀ = 26,8 mmHg.
- Tại pO₂ = 80 mmHg, cả hai đường đều tiệm cận khoảng 95,8%.
Câu 1. Loại hemoglobin nào có ái lực với O₂ cao hơn? Dựa vào dữ kiện nào?
Câu 2. Tại bánh nhau (nơi pO₂ thấp hơn phổi), chênh lệch vị trí giữa hai đường cong có ý nghĩa gì đối với thai nhi?
Câu 3. Kể tên bốn yếu tố sinh lý ảnh hưởng tới sự kết hợp thuận nghịch giữa Hb và O₂ theo bài giảng.', 'Câu 1. HbF có ái lực với O₂ cao hơn HbA. Dữ kiện là P₅₀ của HbF thấp hơn (19 mmHg < 26,8 mmHg), nghĩa là HbF chỉ cần phân áp oxy thấp hơn để đạt mức bão hòa 50% (đường cong lệch trái).
Câu 2. Ở pO₂ thấp tại bánh nhau, với cùng một mức phân áp oxy, HbF đạt độ bão hòa O₂ cao hơn HbA. Điều này giúp HbF của thai nhi dễ dàng tiếp nhận O₂ từ máu mẹ (chứa HbA) qua nhau thai.
Câu 3. Theo bài giảng LEC 2, sự kết hợp thuận nghịch của Hb với O₂ phụ thuộc vào H⁺ (pH), 2,3-DPG, CO₂ và nhiệt độ.
Dễ nhầm – Cho rằng P₅₀ càng cao thì ái lực càng mạnh; thực tế P₅₀ thấp mới thể hiện ái lực cao hơn.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 7–10 (đồ thị trang 9). Giá trị P₅₀ 19 và 26,8 mmHg đọc trực tiếp từ hình trang 9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-002 · Đọc đường cong bão hòa oxy của HbF và HbA');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-003 · Khí CO và các chất oxy hóa tác động lên hemoglobin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Giải thích cơ chế']::text[], 'Bảng sau tóm tắt hai phản ứng bất thường giữa hemoglobin và tác nhân ngoại lai:
| Phản ứng | Sản phẩm tạo thành | Hệ quả chính |
|---|---|---|
| HbO₂ + CO ⇌ HbCO + O₂ | Carboxyhemoglobin (HbCO) | CO đẩy O₂ khỏi vị trí gắn |
| HbFe²⁺ → MetHbFe³⁺ + e⁻ | Methemoglobin (MetHb) | Mất khả năng vận chuyển O₂ |
Câu 1. Vì sao chỉ một lượng nhỏ khí CO (carbon monoxide) trong không khí đã có thể gây thiếu oxy nặng?
Câu 2. Kể tên ba chất oxy hóa có thể biến HbFe²⁺ thành MetHb theo bài giảng LEC 2.
Câu 3. So sánh phản ứng tạo dẫn xuất carbamin (HbNHCOOH) với CO₂ và phản ứng tạo HbCO với CO.', 'Câu 1. Theo bài giảng, CO có ái lực gắn với Hb mạnh gấp hơn 210 lần so với O₂. Do đó CO dễ dàng cạnh tranh và đẩy O₂ ra khỏi phân tử HbO₂ tạo HbCO, làm giảm nhanh lượng Hb còn khả năng vận chuyển O₂ đến mô.
Câu 2. Ba chất oxy hóa nêu trên slide là nitrit, clorat và cyanua (cyanid).
Câu 3. Khi kết hợp với CO₂ (HbNH₂ + CO₂ ⇌ HbNHCOOH), CO₂ gắn vào nhóm amin tự do trên chuỗi globin theo phản ứng thuận nghịch sinh lý. Ngược lại, CO cạnh tranh trực tiếp với O₂ ở sắt của nhân hem với ái lực vượt trội (>210 lần O₂), gây ngộ độc thiếu oxy mô.
Dễ nhầm – Nghĩ rằng CO₂ và CO gắn vào cùng một vị trí trên phân tử hemoglobin.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 10 và 12.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-003 · Khí CO và các chất oxy hóa tác động lên hemoglobin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-004 · Đọc công thức chuyển đổi Transferrin từ TIBC', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Tính toán']::text[], 'Bài giảng cung cấp công thức ước tính gián tiếp transferrin huyết thanh từ khả năng gắn sắt toàn phần (TIBC – Total Iron Binding Capacity):
Transferrin (g/L) = 0,007 × TIBC (µg/dL)
(Khoảng tham chiếu theo bài giảng: TIBC 255–450 µg/dL; Transferrin 2,0–3,6 g/L.)
Một mẫu xét nghiệm giả lập có TIBC = 400 µg/dL.
Câu 1. Tính nồng độ transferrin gián tiếp (đơn vị g/L) của mẫu trên.
Câu 2. Đối chiếu kết quả với khoảng tham chiếu trong bài giảng và cho biết transferrin này nằm trong giới hạn bình thường hay tăng.
Câu 3. Dựa vào khối lượng phân tử transferrin (78.000 g/mol) và số vị trí gắn sắt (2 Fe³⁺/phân tử, tương ứng 2 × 56 = 112 g Fe/mol), giải thích ngắn gọn nguồn gốc hệ số 0,007.', 'Câu 1. Áp dụng công thức: Transferrin (g/L) = 0,007 × 400 = 2,8 g/L.
Câu 2. So với khoảng tham chiếu 2,0–3,6 g/L của bài giảng, giá trị 2,8 g/L nằm trong giới hạn bình thường (TIBC 400 µg/dL cũng nằm trong 255–450 µg/dL).
Câu 3. Một mol transferrin (78.000 g) gắn tối đa 2 mol Fe³⁺ (112 g), nên khối lượng transferrin gấp 78.000 ÷ 112 = 696,4 ≈ 700 lần khối lượng sắt bão hòa (TIBC). Vì 1 g/L = 10⁵ µg/dL, ta quy đổi: 700 ÷ 10⁵ = 0,007.
Dễ nhầm – Nhầm đơn vị giữa g/L và µg/dL nên nhân sai hệ số 10 hoặc 100.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 71, 73–74. Giá trị TIBC 400 µg/dL là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-004 · Đọc công thức chuyển đổi Transferrin từ TIBC');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-005 · Tính độ bão hòa transferrin từ dữ kiện cơ bản', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Tính toán']::text[], 'Độ bão hòa transferrin (TfS – Transferrin Saturation) được tính theo công thức:
TfS (%) = (Sắt huyết thanh / TIBC) × 100%
(Chú ý hai chỉ số phải cùng đơn vị khối lượng/thể tích; khoảng tham chiếu TfS trong bài giảng là 25–35%.)
Cho hai mẫu huyết thanh giả lập (đã quy cùng đơn vị µg/dL):
| Mẫu | Sắt huyết thanh (µg/dL) | TIBC (µg/dL) |
|---|---|---|
| X | 90 | 300 |
| Y | 45 | 450 |
Câu 1. Tính TfS (%) cho mẫu X và mẫu Y.
Câu 2. Đối chiếu từng mẫu với khoảng tham chiếu 25–35%.
Câu 3. Tại sao mẫu Y vừa có sắt huyết thanh thấp hơn vừa có TIBC cao hơn mẫu X lại khiến TfS giảm mạnh?', 'Câu 1. Mẫu X: TfS = (90 / 300) × 100% = 30%. Mẫu Y: TfS = (45 / 450) × 100% = 10%.
Đơn vị µg/dL ở tử và mẫu triệt tiêu.
Câu 2. Mẫu X (30%) nằm trong khoảng tham chiếu bình thường (25–35%). Mẫu Y (10%) giảm rõ rệt dưới giới hạn dưới (25%).
Câu 3. Trong công thức tỷ lệ, mẫu Y có tử số (sắt huyết thanh) giảm một nửa đồng thời mẫu số (TIBC — phản ánh lượng transferrin gắn sắt) tăng gấp 1,5 lần so với X. Tác động kép ''tử nhỏ – mẫu lớn'' làm TfS giảm xuống còn 1/3 so với mẫu X (10% so với 30%).
Dễ nhầm – Trộn lẫn đơn vị µmol/L (sắt HT) với µg/dL (TIBC) khi áp dụng công thức tính TfS.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 49 và 72. Số liệu hai mẫu X, Y là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-005 · Tính độ bão hòa transferrin từ dữ kiện cơ bản');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-006 · Phân bố sắt giữa các khoang trong cơ thể', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc sơ đồ']::text[], 'Sơ đồ phân bố sắt trong cơ thể người lớn (tổng lượng 3–4 g) ở bài giảng LEC 2, trang 45 ghi các khoang xấp xỉ như sau:
| Khoang chứa sắt | Lượng sắt xấp xỉ (mg) |
|---|---|
| Hồng cầu lưu hành | 1.800 |
| Tủy xương (sử dụng tạo hồng cầu) | 300 |
| Myoglobin (cơ) | 300 |
| Đại thực bào | 600 |
| Gan (dự trữ, biến thiên) | 300–1.000 |
| Transferrin huyết tương | 3 |
Câu 1. Khoang nào chứa lượng sắt lớn nhất và khoang nào chứa lượng sắt nhỏ nhất trong bảng?
Câu 2. Giải thích vì sao lượng sắt trên transferrin huyết tương chỉ khoảng 3 mg nhưng vẫn đáp ứng được nhu cầu tạo khoảng 6 g hemoglobin/ngày (xấp xỉ 20 mg sắt/ngày)?
Câu 3. Dựa vào tỷ lệ sắt chiếm 0,34% trong hemoglobin (khoảng 1 mg sắt trong 1 mL hồng cầu), ước tính lượng sắt có trong 250 mL hồng cầu.', 'Câu 1. Khoang lớn nhất là hồng cầu lưu hành (1.800 mg). Khoang nhỏ nhất là transferrin huyết tương (3 mg).
Câu 2. Transferrin là phương tiện vận chuyển luân chuyển liên tục giữa đại thực bào (nơi tái chế sắt từ hồng cầu già), ruột, gan và tủy xương. Dù tại một thời điểm chỉ mang khoảng 3 mg sắt, khoang vận chuyển này quay vòng rất nhanh trong ngày nên đủ cung cấp khoảng 20 mg sắt/ngày cho tủy xương tổng hợp hemoglobin.
Câu 3. Vì 1 mL hồng cầu chứa xấp xỉ 1 mg sắt, nên 250 mL hồng cầu chứa khoảng 250 × 1 = 250 mg sắt.
Dễ nhầm – Nghĩ rằng định lượng sắt huyết thanh thấp đồng nghĩa toàn bộ kho sắt cơ thể đều bằng 0.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 43, 45 (hình phân bố sắt) và 46.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-006 · Phân bố sắt giữa các khoang trong cơ thể');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-007 · Yếu tố tăng và ức chế hấp thu sắt ở ruột', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Phân loại']::text[], 'Một sinh viên liệt kê các thành phần thường gặp trong bữa ăn hoặc thuốc đi kèm: acid ascorbic (vitamin C), trà đặc (chứa tannat), thịt cá, sữa giàu calci, cám ngũ cốc (chứa phytat), acid HCl dạ dày, thuốc kháng acid (antacid).
Câu 1. Xếp bảy yếu tố trên thành hai nhóm: tăng hấp thu sắt và ức chế hấp thu sắt.
Câu 2. Sắt không gắn hem phải ở hóa trị nào (Fe²⁺ hay Fe³⁺) để được tế bào ruột hấp thu?
Câu 3. Vì sao cân bằng sắt trong cơ thể chủ yếu được duy trì bằng điều hòa hấp thu chứ không phải điều hòa bài tiết?', 'Câu 1. Nhóm tăng hấp thu: acid ascorbic (vitamin C), thịt cá, acid HCl dạ dày.
Nhóm ức chế hấp thu: trà đặc (tannat), sữa giàu calci, cám ngũ cốc (phytat), thuốc kháng acid (antacid).
Câu 2. Sắt không gắn hem phải ở dạng sắt hóa trị II (Fe²⁺) để đi qua màng đỉnh tế bào ruột vào bên trong.
Câu 3. Theo bài giảng LEC 2, cơ thể không có con đường chuyên biệt để chủ động thải trừ sắt thừa ra ngoài (chỉ mất lượng nhỏ thụ động qua bong tróc tế bào da, ruột, nước tiểu và kinh nguyệt). Do đó, cân bằng sắt phải được điều chỉnh chủ yếu ở khâu hấp thu tại ruột.
Dễ nhầm – Cho rằng ăn nhiều sắt thừa thì thận sẽ tăng lọc thải hết như một số ion hòa tan khác.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 53, 55, 57, 62–63.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-007 · Yếu tố tăng và ức chế hấp thu sắt ở ruột');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-008 · Nhận diện ba bệnh di truyền rối loạn chuyển hóa bilirubin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc bảng']::text[], 'Bảng mô tả ba hội chứng di truyền giả lập (ký hiệu I, II, III) về chuyển hóa bilirubin:
| Hội chứng | Tổn thương chính | Loại bilirubin tăng ưu thế | Mức độ lâm sàng |
|---|---|---|---|
| I | Thiếu hụt trầm trọng UDP-glucuronyl transferase (UGT1A1) | ? | Vàng da rất nặng |
| II | Giảm nhẹ hoạt tính UGT1A1 | ? | Vàng da nhẹ khi bị ốm |
| III | Bất thường vận chuyển bilirubin liên hợp vào hệ dẫn mật | ? | Vàng da nhẹ |
Câu 1. Gọi tên đúng ba hội chứng I, II và III theo bài giảng.
Câu 2. Điền loại bilirubin tăng ưu thế (tự do/gián tiếp hay liên hợp/trực tiếp) cho từng hội chứng.
Câu 3. Vì sao bilirubin tự do ở mức rất cao đặc biệt nguy hiểm với trẻ sơ sinh?', 'Câu 1. I là hội chứng Crigler–Najjar; II là hội chứng Gilbert; III là hội chứng Dubin–Johnson.
Câu 2. Hội chứng I (Crigler–Najjar): bilirubin tự do (gián tiếp) tăng rất cao (↑↑↑). Hội chứng II (Gilbert): bilirubin tự do (gián tiếp) tăng nhẹ (↑). Hội chứng III (Dubin–Johnson): bilirubin liên hợp (trực tiếp) tăng cao (↑↑).
Vì I và II rối loạn khâu liên hợp nên bilirubin tự do ứ lại; còn III đã liên hợp được nhưng không bài tiết vào đường mật nên bilirubin liên hợp trào ngược vào máu.
Câu 3. Bilirubin tự do không tan trong nước mà tan trong lipid, có thể thấm vào não và gây độc thần kinh ở trẻ sơ sinh (khi hàng rào máu – não chưa hoàn thiện).
Dễ nhầm – Xếp hội chứng Dubin–Johnson vào nhóm tăng bilirubin tự do.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 16–17, 24.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-008 · Nhận diện ba bệnh di truyền rối loạn chuyển hóa bilirubin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-009 · Phân biệt ba giai đoạn thiếu sắt bằng bộ xét nghiệm', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc bảng']::text[], 'Bảng kết quả giả lập của ba người trưởng thành (đã loại trừ viêm nhiễm cấp/mạn) như sau:
| Chỉ số | Người 1 | Người 2 | Người 3 | Tham chiếu (theo bài giảng) |
|---|---|---|---|---|
| Ferritin (µg/L) | 16 | 10 | 8 | Nam 20–250; Nữ 20–200 |
| Transferrin (g/L) | 3,7 | 4,0 | 4,5 | 2,0–3,6 |
| Sắt huyết thanh | Bình thường | Giảm | Giảm | ♂ 11–27; ♀ 7–26 µmol/L |
| Độ bão hòa transferrin (%) | Giảm nhẹ | Giảm rõ | Giảm rất rõ | 25–35% |
| Hemoglobin & kích thước HC | Bình thường | Bình thường | Giảm, HC nhỏ nhược sắc | Theo tuổi, giới |
Câu 1. Xếp Người 1, Người 2 và Người 3 vào đúng ba giai đoạn thiếu sắt (tiền tiềm tàng, tiềm tàng, lâm sàng).
Câu 2. Giải thích thứ tự thay đổi của ferritin, transferrin và hemoglobin khi cơ thể cạn dần sắt.
Câu 3. Trong ba giai đoạn trên, giai đoạn nào mới bắt đầu ảnh hưởng trực tiếp tới hình thái hồng cầu?', 'Câu 1. Người 1: thiếu sắt tiền tiềm tàng (chỉ giảm dự trữ ferritin < 20 µg/L, transferrin tăng nhẹ 3,6–3,8 g/L, sắt HT và Hb còn bình thường). Người 2: thiếu sắt tiềm tàng (ferritin < 12 µg/L, transferrin > 3,8 g/L, sắt HT và độ bão hòa giảm, nhưng chưa thiếu máu). Người 3: thiếu sắt lâm sàng (thiếu máu nhược sắc, hồng cầu nhỏ kèm giảm cả sắt dự trữ, vận chuyển và Hb).
Câu 2. Cơ thể ưu tiên bảo vệ tạo hồng cầu nên rút dần kho dự trữ trước (ferritin giảm đầu tiên), đồng thời tăng tổng hợp protein vận chuyển (transferrin tăng) để tăng khả năng huy động sắt. Khi kho dự trữ cạn, sắt vận chuyển (sắt HT, TfS) mới giảm rõ. Cuối cùng mới đến thiếu sắt cung cấp cho tủy tạo hemoglobin và hồng cầu nhỏ nhược sắc.
Câu 3. Chỉ tới giai đoạn 3 (thiếu sắt lâm sàng) thì hemoglobin, kích thước hồng cầu (MCV) mới giảm rõ.
Dễ nhầm – Loại trừ thiếu sắt chỉ vì hemoglobin còn bình thường (bỏ sót giai đoạn tiền tiềm tàng và tiềm tàng).
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 70, 73, 75, 79–81, 88 (không dùng trang 83 vì slide đó bị nhầm đơn vị ferritin). Số liệu 3 người là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-009 · Phân biệt ba giai đoạn thiếu sắt bằng bộ xét nghiệm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-010 · Phân biệt thiếu sắt thực sự và rối loạn phân bố sắt do viêm mạn', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'So sánh']::text[], 'Hai mẫu xét nghiệm giả lập đều có thiếu máu và giảm sắt huyết thanh:
| Chỉ số | Mẫu A | Mẫu B |
|---|---|---|
| Ferritin | Giảm sâu | Tăng |
| Transferrin | Tăng cao | Giảm hoặc bình thường |
| Sắt huyết thanh | Giảm | Giảm |
| Độ bão hòa transferrin | Giảm rất mạnh | Giảm hoặc bình thường |
| Hồng cầu | Nhỏ, nhược sắc | Bình thường hoặc nhược sắc nhẹ |
Câu 1. Đối chiếu bảng tổng hợp bài giảng (trang 88), mẫu nào gợi ý thiếu sắt lâm sàng và mẫu nào gợi ý rối loạn phân bố sắt (ví dụ thiếu máu do viêm mạn – ACD)?
Câu 2. Nêu vai trò của hormon gan hepcidin và protein ferroportin trong cơ chế làm sắt huyết thanh giảm ở Mẫu B.
Câu 3. Tại sao ferritin ở Mẫu B lại tăng dù sắt huyết thanh thấp?', 'Câu 1. Mẫu A gợi ý thiếu sắt lâm sàng (cạn cả dự trữ ferritin lẫn sắt lưu hành, transferrin tăng bù). Mẫu B gợi ý rối loạn phân bố sắt (viêm mạn, khối u — thiếu máu do bệnh mạn tính/ACD).
Câu 2. Theo bài giảng (trang 67, 69), tình trạng nhiễm trùng hoặc viêm kích thích gan tăng tổng hợp hepcidin. Hepcidin gắn vào ferroportin (kênh xuất sắt ở màng đáy tế bào ruột và màng đại thực bào) gây nội hóa và thoái hóa kênh này. Kết quả là sắt bị khóa chặt trong đại thực bào (lưới nội mô) và giảm hấp thu ở ruột, làm sắt huyết thanh hạ thấp.
Câu 3. Trong Mẫu B, tổng lượng sắt dự trữ thực sự không cạn mà bị ''cô lập'' trong đại thực bào hệ võng nội mô; đồng thời ferritin là protein phản ứng pha cấp nên tăng trong bối cảnh viêm.
Dễ nhầm – Nhìn thấy sắt huyết thanh thấp là vội kết luận thiếu sắt dự trữ mà bỏ qua ferritin và transferrin.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 65, 67, 69, 88. Dữ liệu bảng Mẫu A, B là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-010 · Phân biệt thiếu sắt thực sự và rối loạn phân bố sắt do viêm mạn');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-011 · Cơ chế điều hòa hepcidin trong bốn trạng thái sinh lý – bệnh lý', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Chuỗi nguyên nhân']::text[], 'Bài giảng nêu bốn quá trình chính điều chỉnh tổng hợp hepcidin ở tế bào gan: (1) tình trạng sắt, (2) hoạt động tạo hồng cầu, (3) thiếu oxy và (4) viêm.
Xét hai tình huống giả lập:
- Tình huống 1: Mất máu mạn dẫn đến thiếu oxy mô và tăng hoạt tính erythropoietin (EPO).
- Tình huống 2: Nhiễm khuẩn mạn tính gây phản ứng viêm kéo dài.
Câu 1. Ở Tình huống 1 và 2, tổng hợp hepcidin của tế bào gan tăng hay giảm?
Câu 2. Nêu ảnh hưởng tương ứng của mỗi tình huống lên hoạt động của ferroportin ở tế bào ruột và đại thực bào.
Câu 3. Giải thích vai trò của ceruloplasmin và hephaestin ngay sau bước sắt đi qua ferroportin.', 'Câu 1. Tình huống 1 (thiếu oxy, thiếu máu, tăng EPO): hepcidin giảm. Tình huống 2 (viêm/nhiễm khuẩn): hepcidin tăng.
Câu 2. Tình huống 1: hepcidin giảm → ferroportin duy trì hoạt động trên màng → tăng hấp thu sắt từ thức ăn ở ruột và tăng giải phóng sắt dự trữ từ đại thực bào vào máu cho tủy xương tạo hồng cầu. Tình huống 2: hepcidin tăng → kích hoạt nội hóa và thoái hóa ferroportin → giảm hấp thu sắt ở ruột và giữ sắt trong đại thực bào.
Câu 3. Ferroportin đưa sắt ra khỏi tế bào ở dạng Fe²⁺. Hephaestin (ở tế bào ruột) và ceruloplasmin (ở gan và đại thực bào) là các ferroxidase chứa đồng giúp oxy hóa Fe²⁺ thành Fe³⁺ để gắn vào transferrin trong tuần hoàn.
Dễ nhầm – Đảo ngược chiều tác động của hepcidin (nhầm rằng hepcidin tăng giúp tăng hấp thu sắt).
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 56, 65, 67, 69.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-011 · Cơ chế điều hòa hepcidin trong bốn trạng thái sinh lý – bệnh lý');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-012 · Phân biệt ba loại vàng da bằng chuyển hóa bilirubin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc bảng']::text[], 'Bảng kết quả giả lập mô tả ba người bị vàng da (X, Y, Z):
| Đặc điểm | X | Y | Z |
|---|---|---|---|
| Bilirubin ưu thế trong máu | Gián tiếp (tự do) tăng cao | Trực tiếp (liên hợp) tăng cao | Cả hai cùng tăng |
| Màu sắc phân | Sẫm màu | Nhạt/bạc màu | Bình thường hoặc nhạt nhẹ |
| Bối cảnh lâm sàng | Tan huyết kéo dài | Sỏi kẹt đường mật ngoài gan | Viêm gan cấp tổn thương tế bào gan |
Câu 1. Xếp X, Y, Z vào đúng nhóm vàng da trước gan, tại gan hay sau gan.
Câu 2. Giải thích vì sao phân của Y bạc màu còn phân của X lại sẫm màu (liên hệ urobilinogen và stercobilin).
Câu 3. Vì sao ở Y có thể xuất hiện bilirubin liên hợp trong nước tiểu, còn ở X thì không?', 'Câu 1. X là vàng da trước gan (tan huyết); Y là vàng da sau gan (tắc mật ngoài gan); Z là vàng da tại gan (tổn thương tế bào gan).
Câu 2. Ở X, lượng lớn hồng cầu bị phá hủy tạo nhiều bilirubin tự do; gan tăng liên hợp và bài tiết xuống ruột làm tăng urobilinogen và tăng stercobilin nên phân sẫm màu. Ở Y, sỏi cản trở mật xuống tá tràng nên ít bilirubin liên hợp tới ruột, lượng stercobilin tạo thành giảm mạnh khiến phân bạc màu.
Câu 3. Bilirubin liên hợp (diglucuronide) tan tốt trong nước nên khi tăng cao trong máu ở Y có thể lọc qua cầu thận ra nước tiểu. Ngược lại, bilirubin tự do tăng ở X không tan trong nước và gắn chặt với albumin nên không lọc qua thận ra nước tiểu.
Dễ nhầm – Nhầm lẫn rằng tăng bất kỳ loại bilirubin nào cũng làm nước tiểu có bilirubin.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 17–18, 20–23. Bảng dữ liệu X, Y, Z là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-012 · Phân biệt ba loại vàng da bằng chuyển hóa bilirubin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-013 · Tan huyết nội mạch và vai trò của haptoglobin, hemopexin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Giải thích cơ chế']::text[], 'Bình thường hơn 90% hồng cầu già bị tiêu hủy ở đại thực bào (ngoại mạch) và dưới 10% hemoglobin giải phóng trực tiếp vào máu (nội mạch). Xét một tình huống giả lập tan huyết nội mạch tăng mạnh cấp tính.
Câu 1. Kể tên hai protein huyết tương chuyên bắt giữ dimer (α, β) và hem/hematin tự do theo sơ đồ trang 19 bài giảng.
Câu 2. Khi tan huyết nội mạch xảy ra ồ ạt, nồng độ haptoglobin tự do trong huyết thanh sẽ thay đổi theo chiều nào? Vì sao?
Câu 3. Nơi đích xử lý phức hợp Haptoglobin–dimer và phức hợp Hem–Hemopexin là những cơ quan/tế bào nào?', 'Câu 1. Haptoglobin bắt giữ dimer globin (α, β); hemopexin bắt giữ hem tự do và hematin tự do.
Câu 2. Nồng độ haptoglobin tự do trong huyết thanh giảm mạnh (có thể gần bằng 0). Nguyên nhân là lượng lớn dimer Hb giải phóng vào máu nhanh chóng gắn hết vào haptoglobin có sẵn để tạo phức hợp đưa đi thoái hóa, vượt tốc độ tổng hợp bù.
Câu 3. Phức hợp Haptoglobin–dimer được đưa tới tế bào hệ võng nội mô để thoái hóa hem thành bilirubin. Phức hợp Hem–Hemopexin và Hematin–Hemopexin được đưa về gan để thoái hóa tiếp nhờ enzym heme oxygenase.
Dễ nhầm – Cho rằng mọi hồng cầu già bình thường đều vỡ trực tiếp trong lòng mạch rồi mới về lách.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 14, 19.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-013 · Tan huyết nội mạch và vai trò của haptoglobin, hemopexin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-014 · Độc tính của chì lên hai enzym sinh tổng hợp hem', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Chuỗi nguyên nhân']::text[], 'Chì (Pb²⁺) là kim loại nặng ức chế mạnh một số enzym trong con đường sinh tổng hợp hem (phần lớn xảy ra ở tiền thân hồng cầu tủy xương 80% và gan 15%).
Một mẫu xét nghiệm giả lập ở người phơi nhiễm chì ghi nhận: thiếu máu, tăng nồng độ δ-aminolevulinate (ALA) trong nước tiểu, kèm đau bụng và triệu chứng rối loạn thần kinh.
Câu 1. Kể tên ít nhất hai enzym tổng hợp hem bị chì ức chế theo bài giảng LEC 2 (gợi ý một enzym ở bào tương và một ở ty thể).
Câu 2. Nêu hai cơ chế giải thích vì sao sự ứ đọng ALA lại gây triệu chứng rối loạn thần kinh.
Câu 3. Phản ứng tạo ALA từ giai đoạn 1 xảy ra ở bào quan nào và cần dẫn xuất của vitamin nào làm coenzym?', 'Câu 1. Theo bài giảng (trang 29, 35), chì ức chế mạnh ALA dehydratase (hay PBG synthase, ở bào tương, vốn cần Zn²⁺) và ferrochelatase (ở ty thể — bước gắn sắt vào protoporphyrin IX). Bài giảng còn nêu uroporphyrinogen decarboxylase cũng có thể bị ảnh hưởng bởi chì.
Câu 2. Hai cơ chế: (1) ALA có cấu trúc tương tự GABA (một chất ức chế dẫn truyền thần kinh trung ương) nên làm nhiễu loạn hoạt động thần kinh; (2) ALA tự oxy hóa sinh ra các gốc tự do gây tổn thương tế bào thần kinh.
Câu 3. Giai đoạn 1 (tổng hợp ALA) xảy ra trong ty thể và cần pyridoxal phosphate (dẫn xuất của vitamin B₆) làm coenzym.
Dễ nhầm – Nhầm lẫn vị trí các giai đoạn tổng hợp hem (giai đoạn 1 và 3 ở ty thể, giai đoạn 2 ở bào tương).
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 25, 27–29, 35–36. Bối cảnh xét nghiệm là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-014 · Độc tính của chì lên hai enzym sinh tổng hợp hem');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-015 · Phân tích bất thường sinh tổng hợp globin: HbS và Thalassemia', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'So sánh']::text[], 'Bảng sau mô tả hai rối loạn di truyền giả lập ở phần protein globin của hemoglobin:
| Đặc điểm | Bệnh lý 1 (HbS) | Bệnh lý 2 (Thalassemia) |
|---|---|---|
| Bản chất đột biến | Thay đổi trình tự acid amin chuỗi β | Bất thường gen điều hòa tổng hợp chuỗi α hoặc β |
| Phân loại rối loạn | Rối loạn chất lượng (cấu trúc) | ? (1) |
| Hậu quả chính | Giảm độ tan/bền vững của Hb | ? (2) |
Câu 1. Điền đúng nội dung cho (1) và (2).
Câu 2. Nêu chính xác đột biến acid amin của chuỗi β ở bệnh HbS (lưu ý kiểm chứng thứ tự thay thế).
Câu 3. Vì sao mất cân bằng tổng hợp giữa chuỗi α và β lại gây thiếu máu hồng cầu nhỏ và huyết tán?', 'Câu 1. (1) Rối loạn số lượng chuỗi globin (suy giảm tổng hợp chuỗi α hoặc β). (2) Mất cân bằng tỷ lệ chuỗi globin → huyết tán và thiếu máu hồng cầu nhỏ (thể nhẹ đến nặng tùy mức độ đột biến).
Câu 2. Trong bệnh HbS chuẩn, acid glutamic (Glu) ở vị trí số 6 của chuỗi β bị thay bằng valin (Val) — tức Glu6Val.
Lưu ý đối chiếu tài liệu: trên slide gốc LEC 2 trang 39 có câu gõ ngược ''Val ở vị trí số 6 thay bởi Glu''; theo cơ sở hóa sinh chuẩn (ghi nhận trong giáo trình và phần đính chính học liệu), chuỗi bình thường có Glu ở vị trí 6 và đột biến thay thế bằng Val.
Câu 3. Khi thiếu một loại chuỗi (ví dụ β), lượng tetramer HbA₁ (α₂β₂) hoàn chỉnh tạo ra giảm khiến hồng cầu nhỏ và ít Hb (nhược sắc). Đồng thời, các chuỗi còn lại dư thừa kém bền, dễ kết tủa gây tổn thương hồng cầu và dẫn tới huyết tán.
Dễ nhầm – Nhầm lẫn chiều thay thế Glu → Val với Val → Glu do lỗi gõ ngược trên slide gốc.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 38–39; đối chiếu mục bệnh huyết sắc tố trong sách/Chuong-8-Huyet-hoc.md, dòng 538–628. Bảng là tóm tắt minh họa.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-015 · Phân tích bất thường sinh tổng hợp globin: HbS và Thalassemia');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-016 · Định hướng bảng enzyme trong bệnh porphyria', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Đọc bảng']::text[], 'Bảng sau trích chọn ba dòng kết quả giả lập dựa trên bảng rối loạn sinh tổng hợp hem (LEC 2, trang 36):
| Mẫu | Triệu chứng nổi bật | Chất tăng trong xét nghiệm |
|---|---|---|
| 1 | Đau bụng, triệu chứng tâm thần kinh | ↑ ALA và PBG trong nước tiểu |
| 2 | Nhạy cảm ánh sáng, không nêu đau bụng | ↑ protoporphyrin trong phân |
| 3 | Thiếu máu (RBC và Hb giảm) | Không ghi nhận tăng ALA/PBG |
Câu 1. Đối chiếu bảng trang 36 bài giảng, gợi ý enzym bị ảnh hưởng tương ứng với Mẫu 1, 2 và 3.
Câu 2. Giải thích vì sao thiếu enzym bước đầu tiên (Mẫu 3) gây thiếu máu nhưng không làm tích tụ ALA hay PBG.
Câu 3. Nguồn gốc tên gọi ''porphyria'' bắt nguồn từ hiện tượng gì?', 'Câu 1. Mẫu 1: thiếu hụt uroporphyrinogen I synthase (tăng ALA và PBG nước tiểu, đau bụng và triệu chứng tâm thần kinh). Mẫu 2: thiếu hụt ferrochelatase (tăng protoporphyrin phân, nhạy cảm ánh sáng). Mẫu 3: thiếu hụt ALA synthase (giảm tạo hem nên giảm RBC và Hb).
Câu 2. ALA synthase là enzym ở giai đoạn 1 xúc tác tạo δ-aminolevulinate (ALA). Khi thiếu enzym này, nguyên liệu đầu nguồn không được tạo thành nên cả ALA lẫn PBG (bước sau) đều không bị ứ đọng; hậu quả chính là thiếu hem dẫn tới thiếu máu.
Câu 3. Porphyria bắt nguồn từ tiếng Hy Lạp ''porphyros'' nghĩa là màu tím, mô tả nước tiểu có màu tím khi các tiền chất porphyrin tích tụ và thải ra ngoài.
Dễ nhầm – Nhầm lẫn nhóm porphyria gây triệu chứng thần kinh – đau bụng (ứ tiền chất sớm ALA/PBG) với nhóm nhạy cảm ánh sáng (ứ porphyrin vòng).
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 35–36. Ba mẫu 1, 2, 3 là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-016 · Định hướng bảng enzyme trong bệnh porphyria');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-017 · So sánh hai giả thuyết thừa sắt qua hồng cầu lưới', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'So sánh giả thuyết']::text[], 'Hai mẫu xét nghiệm giả lập đều có đặc điểm thừa sắt: ferritin tăng, transferrin giảm hoặc bình thường, sắt huyết thanh tăng hoặc bình thường, độ bão hòa transferrin tăng hoặc bình thường.
- Mẫu P: Hồng cầu lưới tăng cao, có các dấu hiệu phá hủy hồng cầu (haptoglobin giảm, bilirubin gián tiếp tăng).
- Mẫu Q: Hồng cầu lưới không tăng, không có bằng chứng truyền máu nhiều lần.
Câu 1. Dựa vào bảng tổng hợp trang 88 bài giảng LEC 2, xếp loại cơ chế thừa sắt phù hợp với Mẫu P và Mẫu Q.
Câu 2. Nêu phản ứng hóa học cơ bản giải thích vì sao sắt tự do dư thừa (Fe²⁺) lại gây độc cho nhu mô các cơ quan như gan, tim, tụy.
Câu 3. Vì sao ferritin được bài giảng nhận xét là kém nhạy hơn TIBC, sắt huyết thanh và độ bão hòa transferrin trong phát hiện thừa sắt sớm?', 'Câu 1. Mẫu P gợi ý thừa sắt do tan huyết (hồng cầu lưới tăng bù trừ kèm dấu hiệu huyết tán). Mẫu Q gợi ý thừa sắt do tạo hồng cầu không hiệu quả (hồng cầu lưới không tăng), ngoài ra cần khảo sát thêm khả năng nhiễm sắc tố sắt di truyền (khi sắt HT, TfS và ferritin tăng rõ kèm tổn thương cơ quan) nếu chưa loại trừ.
Câu 2. Sắt hóa trị II tự do xúc tác phản ứng tạo gốc tự do hydroxyl có độc tính cao (phản ứng Fenton, trang 42): Fe²⁺ + H₂O₂ → Fe³⁺ + OH⁻ + •OH. Các gốc tự do này phá hủy màng và bào quan, gây lắng đọng hemosiderin và rối loạn chức năng mô, cơ quan.
Câu 3. Theo trang 75 và 88 bài giảng, ferritin tăng trong nhiều tình huống (kể cả viêm, rối loạn phân bố sắt) và phản ánh kho dự trữ toàn cơ thể, do đó kém nhạy/đặc hiệu hơn việc phối hợp sắt HT, TIBC và độ bão hòa transferrin khi nhận diện thừa sắt sớm.
Dễ nhầm – Nhìn thấy ferritin tăng là vội kết luận thừa sắt do truyền máu mà bỏ qua hồng cầu lưới và bối cảnh viêm/tan huyết.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 42, 72, 75, 86–88. Hai mẫu P, Q là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-017 · So sánh hai giả thuyết thừa sắt qua hồng cầu lưới');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-018 · Nhận diện yếu tố gây nhiễu khi đọc bộ chỉ số sắt', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Nhận diện giới hạn']::text[], 'Một bệnh nhân giả lập bị suy dinh dưỡng nặng (albumin và protein máu rất thấp) đồng thời đang có đợt nhiễm khuẩn mạn tính. Phiếu xét nghiệm chỉ ghi nhận duy nhất hai chỉ số:
- Transferrin = 1,4 g/L (khoảng tham chiếu: 2,0–3,6 g/L)
- Ferritin = 180 µg/L (khoảng tham chiếu nữ: 20–200 µg/L)
Một bạn sinh viên kết luận chắc chắn: ''Transferrin giảm và ferritin ở mức bình thường cao chứng tỏ người này hoàn toàn không thiếu sắt.''
Câu 1. Nêu ít nhất hai yếu tố gây nhiễu có thể làm kết luận trên chưa đủ căn cứ.
Câu 2. Nếu bệnh nhân đồng thời thiếu sắt dự trữ và đang bị viêm mạn, chỉ số nào trong bộ xét nghiệm hóa sinh ở trang 76 bài giảng hỗ trợ đánh giá chính xác hơn? Giải thích.
Câu 3. Kể thêm ba tình huống khác có thể làm giảm giả transferrin theo trang 73 bài giảng.', 'Câu 1. Hai yếu tố gây nhiễu lớn: (1) Suy dinh dưỡng/ăn nghèo protein làm gan giảm tổng hợp transferrin, khiến transferrin giảm dù có thể đang thiếu sắt (nhiễu ngược chiều với xu hướng tăng transferrin khi thiếu sắt); (2) Nhiễm khuẩn/viêm mạn tính làm tăng hepcidin (gây rối loạn phân bố sắt) và có thể giữ ferritin tăng cao dù kho sắt thực sự đang cạn kiệt.
Câu 2. Thụ thể transferrin hòa tan (sTfR – soluble Transferrin Receptor, trang 76). sTfR tăng khi thiếu sắt và phản ánh đúng hoạt động sinh máu tại tủy xương (trên màng tế bào tiền thân hồng cầu), ít bị nhiễu bởi phản ứng viêm hơn ferritin.
Câu 3. Theo trang 73 bài giảng, transferrin còn có thể giảm khi: chế độ ăn nghèo protein, xơ gan và hội chứng thận hư (HCTH).
Dễ nhầm – Diễn giải ferritin và transferrin một cách máy móc mà không xét tình trạng viêm và dinh dưỡng protein của người bệnh.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 69, 73, 75–76, 88. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-018 · Nhận diện yếu tố gây nhiễu khi đọc bộ chỉ số sắt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-019 · Dự đoán kết quả khi thay đổi đơn vị và công thức đánh giá sắt', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Phân tích sai số']::text[], 'Sinh viên nhận phiếu kết quả giả lập chưa chuẩn hóa đơn vị như sau:
| Chỉ số | Kết quả | Đơn vị | Khoảng tham chiếu (bài giảng) |
|---|---|---|---|
| Sắt huyết thanh | 10 | µmol/L | Nam 11–27; Nữ 7–26 µmol/L |
| TIBC | 420 | µg/dL | 255–450 µg/dL |
(Gợi ý quy đổi chuẩn hóa học: nguyên tử khối sắt ≈ 55,85 ≈ 56 g/mol, nên 1 µmol/L sắt ≈ 5,6 µg/dL.)
Một bạn tính thẳng độ bão hòa transferrin: TfS = (10 / 420) × 100% = 2,38%.
Câu 1. Phép tính TfS = 2,38% sai ở đâu? Tính lại TfS đúng (%) sau khi quy đổi cùng đơn vị µg/dL.
Câu 2. Tính transferrin gián tiếp (g/L) theo công thức của bài giảng và đối chiếu với khoảng tham chiếu 2,0–3,6 g/L.
Câu 3. Vì sao vẫn chưa thể xếp loại người này bị thiếu sắt hay bình thường nếu chỉ có hai dòng dữ liệu trên?', 'Câu 1. Phép tính 2,38% sai vì chia trực tiếp sắt huyết thanh (µmol/L) cho TIBC (µg/dL) khi hai đại lượng chưa cùng đơn vị.
Quy đổi: Sắt HT = 10 µmol/L × 5,6 = 56 µg/dL.
TfS (%) = (56 / 420) × 100% ≈ 13,3% (nếu dùng 55,85: 55,85 / 420 × 100% ≈ 13,3%). Giá trị 13,3% thấp rõ rệt so với khoảng bình thường 25–35% (gấp ~5,6 lần con số sai 2,38%).
Câu 2. Transferrin (g/L) = 0,007 × TIBC (µg/dL) = 0,007 × 420 = 2,94 g/L. Giá trị 2,94 g/L nằm trong giới hạn bình thường 2,0–3,6 g/L của bài giảng.
Câu 3. Chưa đủ để xếp loại vì thiếu ít nhất ba thông tin quan trọng: (1) giới tính và tuổi (sắt HT 10 µmol/L là giảm nhẹ ở nam 11–27 nhưng bình thường ở nữ 7–26); (2) ferritin (để phân biệt cạn dự trữ thật sự hay rối loạn phân bố sắt do viêm); (3) chỉ số huyết học (Hb, MCV, MCH) và bối cảnh viêm/dinh dưỡng.
Dễ nhầm – Áp dụng máy móc công thức tỷ số phần trăm khi tử số và mẫu số khác đơn vị đo.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 70–74, 88. Số liệu phiếu xét nghiệm là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-019 · Dự đoán kết quả khi thay đổi đơn vị và công thức đánh giá sắt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L02-020 · Liên hệ cấu trúc 2,3-DPG với hai trạng thái gắn oxy ở mô và phổi', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC02', 'Dự đoán thay đổi']::text[], 'Xét phân tử 2,3-DPG (2,3-diphosphoglycerate) trong hồng cầu người trưởng thành. Bài giảng nêu 2,3-DPG được tạo ra từ thoái hóa glucose, gắn tỷ lệ 1:1 qua liên kết muối với hai chuỗi β của HbA₁ và làm giảm ái lực của Hb với O₂.
Đặt ba kịch bản thay đổi đơn lẻ:
- Kịch bản A: Nồng độ 2,3-DPG trong hồng cầu giảm mạnh.
- Kịch bản B: Thay cặp chuỗi β₂ bằng cặp chuỗi γ₂ (chuyển từ HbA₁ sang HbF).
- Kịch bản C: Mô đang hoạt động mạnh làm tăng CO₂ và ion H⁺ tại chỗ.
Câu 1. Dự đoán chiều dịch chuyển (sang trái hay sang phải) của đường cong bão hòa oxy ở từng kịch bản A, B và C.
Câu 2. Trong Kịch bản A, dù hemoglobin vẫn gắn đủ oxy ở phổi, việc cung cấp oxy cho mô ngoại vi thay đổi như thế nào?
Câu 3. Giải thích vì sao một người trưởng thành có thể gặp khó khăn nếu chỉ dùng đơn độc dữ kiện SpO₂ hoặc số lượng Hb mà bỏ qua ái lực gắn O₂ của hemoglobin.', 'Câu 1. Kịch bản A (giảm 2,3-DPG): đường cong dịch sang trái (ái lực với O₂ tăng lên). Kịch bản B (HbA₁ → HbF): đường cong dịch sang trái (HbF có ái lực O₂ cao hơn, P₅₀ = 19 so với 26,8 mmHg ở HbA). Kịch bản C (tăng CO₂ và H⁺): đường cong dịch sang phải (ái lực giảm, dễ nhả O₂ tại mô).
Câu 2. Khi 2,3-DPG giảm mạnh, ái lực của Hb với O₂ tăng cao nên hemoglobin ''giữ chặt'' oxy và khó nhả O₂ cho mô tại phân áp oxy thấp của mao mạch mô (lượng oxy giải phóng đến mô giảm dù máu lên phổi vẫn bão hòa tốt).
Câu 3. Khả năng cung cấp oxy cho mô phụ thuộc cả vào lượng Hb (sức chở O₂), độ bão hòa O₂ lẫn khả năng nhả O₂ (ái lực phụ thuộc pH, CO₂, nhiệt độ, 2,3-DPG và loại Hb). Nếu chỉ nhìn nồng độ Hb bình thường hoặc bão hòa cao nhưng đường cong bị lệch trái mạnh (hoặc có HbCO/MetHb), mô vẫn có nguy cơ thiếu oxy.
Dễ nhầm – Nghĩ rằng ái lực gắn oxy càng cao thì cung cấp oxy cho mô càng tốt.
Nguồn cho câu 1–3 – LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 4, 7–10, 12; Handout_LEC2_Chuyen_Hoa_Sat_va_Hemoglobin.docx, mục 1.1.3 và 1.3.1 (giải thích cơ chế cấu hình T/R và hiệu ứng Bohr). Ba kịch bản là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L02-020 · Liên hệ cấu trúc 2,3-DPG với hai trạng thái gắn oxy ở mô và phổi');

-- --- LEC03 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-001 · Đối chiếu ngưỡng thiếu máu giữa slide và chuẩn sách', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Đọc bảng']::text[], 'Bảng sau đặt cạnh nhau ngưỡng bình thường hemoglobin (Hb) từ slide LEC 3 và ngưỡng chẩn đoán thiếu máu theo chuẩn WHO/Chương VIII:
| Đối tượng | Giá trị ghi trên slide LEC 3 | Ngưỡng thiếu máu (WHO/Chương VIII) |
|---|---|---|
| Nam trưởng thành | 12 g/100 mL (120 g/L) | < 13 g/dL (130 g/L) |
| Nữ trưởng thành | 10 g/100 mL (100 g/L) | < 12 g/dL (120 g/L) |
| Phụ nữ có thai | Không ghi rõ | < 11 g/dL (110 g/L) |
| Trẻ sơ sinh | Không ghi rõ | < 14 g/dL (140 g/L) |
Một mẫu xét nghiệm giả lập ở nữ trưởng thành không mang thai ghi nhận Hb = 11,2 g/dL.
Câu 1. Nêu định nghĩa chung của thiếu máu theo bài giảng LEC 3.
Câu 2. Nếu dùng mốc ở slide LEC 3 (nữ 10 g/dL) so với chuẩn WHO/Chương VIII (nữ < 12 g/dL), kết quả Hb = 11,2 g/dL sẽ được xếp loại khác nhau như thế nào?
Câu 3. Theo sách Chương VIII, vì sao nồng độ Hb đáng tin cậy hơn số lượng hồng cầu khi xác định thiếu máu?', 'Câu 1. Thiếu máu là tình trạng giảm số lượng hồng cầu, giảm huyết sắc tố (Hb) hoặc giảm hematocrit (Hct) xuống dưới mức bình thường so với người khỏe mạnh cùng tuổi và cùng giới.
Câu 2. Với mốc slide LEC 3 (10 g/dL), giá trị 11,2 g/dL chưa bị xem là thấp hơn ngưỡng; nhưng theo chuẩn WHO/Chương VIII (< 12 g/dL), nữ trưởng thành có Hb = 11,2 g/dL đã được xếp vào thiếu máu (mức độ nhẹ: 90 đến < 120 g/L).
Bài giảng LEC 3 dùng ngưỡng cũ thấp hơn, nên cần lưu ý sự chênh lệch khi giải thích kết quả.
Câu 3. Vì nồng độ Hb phản ánh trực tiếp lượng sắc tố vận chuyển oxy. Trong một số bệnh lý (như bệnh huyết sắc tố/thalassemia), số lượng hồng cầu có thể bình thường hoặc tăng nhưng mỗi hồng cầu rất nhỏ và chứa ít Hb nên người bệnh vẫn thiếu máu.
Dễ nhầm – Áp dụng máy móc ngưỡng 10 g/dL ở nữ từ slide cũ dẫn đến bỏ sót thiếu máu nhẹ.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 1; sách/Chuong-8-Huyet-hoc.md, dòng 108–124 và 202–220; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 1.1. Giá trị Hb 11,2 g/dL là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-001 · Đối chiếu ngưỡng thiếu máu giữa slide và chuẩn sách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-002 · Phân loại ba nhóm nguyên nhân và ba nhóm hình thái thiếu máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Phân loại']::text[], 'Bảng sau mô tả bốn tình huống nguyên nhân giả lập dẫn tới thiếu máu:
| Tình huống | Mô tả cơ chế |
|---|---|
| 1 | Chảy máu tiêu hóa mạn tính do loét dạ dày |
| 2 | Suy thận mạn làm giảm khả năng tiết erythropoietin (EPO) |
| 3 | Thiếu vitamin B12 do giảm yếu tố nội sau cắt dạ dày |
| 4 | Phá hủy hồng cầu tăng mạnh trong lòng mạch |
Câu 1. Xếp mỗi tình huống 1–4 vào đúng nhóm nguyên nhân trong bài LEC 3: mất máu, giảm sản xuất hồng cầu (ghi rõ nhánh nào), hay tăng phá hủy/tan máu.
Câu 2. Nêu ba nhóm phân loại thiếu máu dựa vào chỉ số hồng cầu trong bài LEC 3.
Câu 3. Khi đối chiếu giá trị thể tích trung bình hồng cầu (MCV), bài giảng LEC 3 trang 5 ghi ngưỡng hồng cầu nhỏ/to khác với chuẩn Chương VIII ra sao?', 'Câu 1. Tình huống 1: mất máu (mạn tính, lâu dài có thể dẫn tới thiếu sắt thứ phát). Tình huống 2: giảm sản xuất hồng cầu (do thiếu/giảm đáp ứng với EPO). Tình huống 3: giảm sản xuất hồng cầu (do thiếu nguyên liệu). Tình huống 4: tăng phá hủy hồng cầu (tan máu).
Câu 2. Ba nhóm theo màu sắc/chỉ số hồng cầu ở LEC 3 trang 1 là: thiếu máu nhược sắc, thiếu máu đẳng sắc và thiếu máu ưu sắc.
Câu 3. Slide LEC 3 trang 5 ghi hồng cầu nhỏ V < 70 fL và hồng cầu to V > 110 fL. Trong khi đó, sách Chương VIII. Huyết học dùng ngưỡng chuẩn MCV < 80 fL (hồng cầu nhỏ), 80–100 fL (bình thường), và > 100 fL (hồng cầu to).
Dễ nhầm – Cho rằng mọi trường hợp thiếu máu giảm sản xuất đều do thiếu sắt.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 1 và 5; sách/Chuong-8-Huyet-hoc.md, dòng 96–106. Bốn tình huống là minh họa.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-002 · Phân loại ba nhóm nguyên nhân và ba nhóm hình thái thiếu máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-003 · Vai trò sinh lý và nhu cầu sắt ở các nhóm đối tượng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Đọc số liệu']::text[], 'Bảng nhu cầu sắt hấp thu hằng ngày trích từ slide LEC 3 (trang 1):
| Đối tượng | Nhu cầu sắt (mg/ngày) |
|---|---|
| Người lớn bình thường | 0,5–1 |
| Phụ nữ chu kỳ kinh nguyệt (CKKN) | 1,5–2 |
| Phụ nữ có thai (PNCT) | 1–6 |
(Tổng lượng sắt ở người lớn: 3–5 g; trong đó hemoglobin chiếm khoảng 60%.)
Câu 1. Ngoài hemoglobin, sắt còn tham gia cấu trúc những hợp chất sinh học nào theo bài giảng?
Câu 2. Giải thích ngắn gọn vì sao nhu cầu sắt ở PNCT và phụ nữ trong CKKN cao hơn người lớn bình thường.
Câu 3. Tính khoảng chênh lệch lượng sắt dự kiến có trong hemoglobin (60%) nếu tổng lượng sắt cơ thể dao động từ 3 g đến 5 g.', 'Câu 1. Ngoài hemoglobin (khoảng 60%), sắt còn tham gia cấu trúc myoglobin và một số enzym như cytochrom, catalase, peroxydase...
Câu 2. Phụ nữ trong CKKN bị mất thêm máu (và sắt trong hemoglobin) định kỳ nên nhu cầu bù tăng lên 1,5–2 mg/ngày. Phụ nữ có thai cần thêm sắt để tăng khối hồng cầu mẹ, phát triển thai nhi và bánh nhau nên nhu cầu có thể lên tới 1–6 mg/ngày.
Câu 3. Công thức: Lượng sắt trong Hb = 60% × tổng lượng sắt.
Với tổng 3 g: 0,60 × 3 = 1,8 g. Với tổng 5 g: 0,60 × 5 = 3,0 g.
Vậy lượng sắt trong hemoglobin vào khoảng 1,8–3,0 g.
Dễ nhầm – Nhầm lẫn nhu cầu sắt hấp thu hằng ngày (0,5–1 mg/ngày) với lượng sắt trong khẩu phần ăn.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-003 · Vai trò sinh lý và nhu cầu sắt ở các nhóm đối tượng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-004 · Chọn đường dùng sắt và giải thích hướng dẫn uống xa bữa ăn', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Giải thích cơ chế']::text[], 'Một bảng so sánh hai nhóm chế phẩm sắt trong bài giảng LEC 3 gồm:
- Nhóm uống: sắt sulfat, fumarat, clorid, ascorbat, gluconat...
- Nhóm tiêm: sắt dextran.
Câu 1. Vì sao chế phẩm sắt uống được khuyến cáo uống xa bữa ăn (trước ăn 1 giờ hoặc sau ăn 2 giờ)?
Câu 2. Kể tên các tác dụng không mong muốn thường gặp của sắt đường uống (tối thiểu ba biểu hiện theo slide).
Câu 3. Trong bối cảnh nào thì nhóm sắt tiêm (như sắt dextran) được lựa chọn thay cho đường uống?', 'Câu 1. Uống xa bữa ăn giúp tối ưu hấp thu sắt qua niêm mạc ruột, hạn chế việc thức ăn tạo phức không tan cản trở hấp thu (phytat, tannat trong trà, phosphat, oxalat, calci trong sữa...).
Câu 2. Tác dụng không mong muốn thường gặp của sắt uống gồm buồn nôn, nôn, kích ứng dạ dày, rối loạn tiêu hóa (táo bón hoặc tiêu chảy) và đi ngoài phân đen.
Câu 3. Sắt tiêm được chỉ định khi người bệnh không thể dung nạp hoặc không hấp thu được sắt đường uống; ưu điểm là ít tác dụng không mong muốn trên đường tiêu hóa.
Dễ nhầm – Nghĩ phân đen khi uống sắt là dấu hiệu chắc chắn của xuất huyết tiêu hóa (cần hỏi tiền sử dùng thuốc sắt để tránh nhầm lẫn).
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 2; đối chiếu yếu tố cản trở hấp thu ở LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 57.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-004 · Chọn đường dùng sắt và giải thích hướng dẫn uống xa bữa ăn');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-005 · Nhận diện đặc điểm sinh lý và vai trò kép của vitamin B12', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Đọc số liệu']::text[], 'Sinh viên tổng hợp bốn vai trò sinh lý của vitamin B12 từ slide LEC 3 (trang 3): (1) tổng hợp acid nucleic; (2) tham gia tạo hồng cầu; (3) tham gia chu trình Krebs qua bước Methylmalonyl-CoA → Succinyl-CoA; (4) duy trì nồng độ myelin trong các neuron.
Nhu cầu hằng ngày theo slide là 0,3–2,6 µg/ngày (sách Sinh lý máu ghi 1–3 µg/ngày).
Câu 1. Từ bốn vai trò trên, hai biểu hiện lâm sàng chính khi thiếu vitamin B12 là gì?
Câu 2. Ngoài điều trị thiếu vitamin B12 và thiếu máu hồng cầu to, bài giảng nêu dạng hydroxocobalamin được dùng cho ngộ độc nào?
Câu 3. Nêu một chống chỉ định quan trọng của vitamin B12 được ghi rõ trên slide LEC 3 trang 3.', 'Câu 1. Thiếu máu hồng cầu to (do rối loạn tổng hợp acid nucleic) kèm tổn thương thần kinh (do rối loạn chuyển hóa Methylmalonyl-CoA → Succinyl-CoA và suy giảm duy trì bao myelin ở neuron).
Câu 2. Hydroxocobalamin được chỉ định trong ngộ độc cyanid.
Câu 3. Theo slide LEC 3 trang 3, chống chỉ định không được dùng vitamin B12 cho các khối u ác tính.
Dễ nhầm – Cho rằng mọi thiếu máu hồng cầu to đều do thiếu vitamin B12 hoặc chỉ ảnh hưởng đến dòng hồng cầu mà không ảnh hưởng thần kinh.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3; sách/Bai-07-Sinh-ly-mau.md, dòng 162 (mục 3.5.2).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-005 · Nhận diện đặc điểm sinh lý và vai trò kép của vitamin B12');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-006 · Vai trò và chỉ định của acid folic trong các giai đoạn đặc biệt', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Đọc bảng']::text[], 'Bảng nhu cầu acid folic trích từ slide LEC 3 (trang 3):
| Đối tượng | Nhu cầu acid folic (µg/ngày) |
|---|---|
| Người lớn bình thường | 25–50 |
| Phụ nữ có thai (PNCT), cho con bú (CCB), trẻ em | 100–200 |
Câu 1. Nêu ba vai trò sinh lý chính của acid folic theo slide LEC 3 trang 4.
Câu 2. So với người lớn bình thường, nhu cầu acid folic ở PNCT/CCB/trẻ em tăng gấp khoảng bao nhiêu lần?
Câu 3. Kể tên bốn chỉ định chính của acid folic được nêu trong bài giảng.', 'Câu 1. Ba vai trò: tổng hợp acid nucleic, tham gia tạo hồng cầu và hỗ trợ sự phát triển của thai nhi (nhất là ống thần kinh).
Câu 2. So sánh cận dưới: 100 ÷ 25 = 4 lần; so sánh cận trên: 200 ÷ 50 = 4 lần. Vậy nhu cầu tăng gấp khoảng 4 lần so với người lớn bình thường.
Câu 3. Bốn chỉ định theo slide LEC 3 trang 4: (1) thiếu máu hồng cầu to không kèm tổn thương thần kinh; (2) thiếu acid folic; (3) thiếu máu tan máu; (4) dự phòng dị tật bẩm sinh ống thần kinh ở thai nhi.
Dễ nhầm – Quên vai trò dự phòng dị tật ống thần kinh hoặc nhầm thiếu acid folic đơn thuần gây thoái hóa myelin giống thiếu B12.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3–4.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-006 · Vai trò và chỉ định của acid folic trong các giai đoạn đặc biệt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-007 · Đích tác động sinh lý và nguồn gốc của erythropoietin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Giải thích cơ chế']::text[], 'Erythropoietin (EPO) là một yếu tố tạo máu được sản xuất trong cơ thể và hiện có thể tạo bằng công nghệ dược phẩm tái tổ hợp gen.
Câu 1. Cơ quan nào sản xuất EPO chủ yếu ở người trưởng thành và cơ quan nào tham gia phần còn lại?
Câu 2. Nêu ba tác dụng sinh lý chính của EPO tại tủy xương theo bài giảng LEC 3 trang 4.
Câu 3. Kể tên ít nhất ba chỉ định thiếu máu có thể dùng EPO được ghi trên slide LEC 3.', 'Câu 1. Thận là nơi sản xuất chủ yếu (theo sách là 80–90%); gan tham gia phần còn lại.
Câu 2. Ba tác dụng sinh lý: (1) điều hòa sự nhân lên của tế bào gốc/tiền thân dòng hồng cầu trong tủy xương; (2) kích thích sự trưởng thành của hồng cầu non; (3) giải phóng hồng cầu khỏi tủy xương ra máu.
Câu 3. Theo slide LEC 3 trang 4, các chỉ định gồm: thiếu máu trong suy thận mạn, hóa trị liệu ung thư, trẻ đẻ non thiếu máu (dạng không chất bảo quản), một số nguyên nhân khác (AIDS, viêm khớp dạng thấp...), và giảm truyền máu trong/sau phẫu thuật.
Dễ nhầm – Nhầm lẫn rằng EPO được dùng để thay thế sắt hoặc vitamin B12 trong mọi loại thiếu máu.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 4; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 3.1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-007 · Đích tác động sinh lý và nguồn gốc của erythropoietin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-008 · Nhận diện hai thuốc kích thích dòng bạch cầu khác', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Phân biệt']::text[], 'Cuối bài giảng LEC 3 (trang 4), mục ''5. Các thuốc khác'' nêu hai tên thuốc: **Filgrastim** và **Molgramostim**. Tài liệu handout và giáo trình Huyết học – Truyền máu SĐH giải thích rõ bản chất cytokin của chúng.
Câu 1. Filgrastim và Molgramostim lần lượt là dạng tái tổ hợp của yếu tố kích thích tạo cụm (CSF) nào?
Câu 2. So sánh phạm vi tế bào đích giữa hai thuốc này.
Câu 3. Vì sao hai thuốc này không thay thế trực tiếp được erythropoietin (EPO) ở người thiếu máu đơn thuần do suy thận mạn?', 'Câu 1. Filgrastim là G-CSF tái tổ hợp (Granulocyte-CSF). Molgramostim là GM-CSF tái tổ hợp (Granulocyte-Macrophage-CSF).
Câu 2. Filgrastim (G-CSF) tác động chuyên biệt lên dòng bạch cầu hạt trung tính. Molgramostim (GM-CSF) có phạm vi rộng hơn: tác động lên dòng bạch cầu hạt trung tính, mono (đại thực bào), bạch cầu ưa acid (và tham gia hỗ trợ một phần tiền thân khác).
Câu 3. EPO đặc hiệu cho dòng hồng cầu (kích thích sản xuất hồng cầu từ tủy). Filgrastim và Molgramostim nhắm chủ yếu vào dòng bạch cầu hạt/mono (dùng trong giảm bạch cầu hạt nặng sau hóa trị, suy tủy...), không giải quyết trực tiếp việc thiếu tín hiệu tạo hồng cầu trong suy thận mạn.
Dễ nhầm – Nhầm Filgrastim là thuốc điều trị thiếu máu thiếu sắt hoặc thiếu EPO.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 4; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 3.2 (bảng đối chiếu từ Huyết học – Truyền máu SĐH).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-008 · Nhận diện hai thuốc kích thích dòng bạch cầu khác');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-009 · Hai tình huống thiếu nguyên liệu: hồng cầu nhỏ so với hồng cầu to', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'So sánh']::text[], 'Bảng sau tóm tắt hai mẫu xét nghiệm giả lập đều thuộc nhóm thiếu máu giảm sản xuất do thiếu nguyên liệu:
| Đặc điểm | Tình huống A | Tình huống B |
|---|---|---|
| Kích thước và màu sắc hồng cầu | Hồng cầu nhỏ, nhược sắc (MCV giảm) | Hồng cầu to (MCV tăng) |
| Triệu chứng kèm theo | Mệt mỏi, móng dễ gãy, không có tê bì | Mệt mỏi, kèm tê bì và rối loạn cảm giác chi |
| Tiền sử nổi bật | Mất máu rỉ rả đường tiêu hóa | Đã từng phẫu thuật cắt dạ dày |
Câu 1. Xác định nguyên liệu thiếu hụt gợi ý ở Tình huống A và Tình huống B.
Câu 2. Giải thích vì sao thiếu nguyên liệu ở A làm hồng cầu nhỏ nhược sắc, còn thiếu ở B làm hồng cầu to.
Câu 3. Ở Tình huống B, nếu người đó chỉ được bổ sung sắt uống thì tình trạng thiếu máu và triệu chứng thần kinh có được giải quyết tận gốc không? Giải thích.', 'Câu 1. Tình huống A gợi ý thiếu sắt (mất máu tiêu hóa mạn, hồng cầu nhỏ nhược sắc). Tình huống B gợi ý thiếu vitamin B12 (hồng cầu to kèm tổn thương thần kinh, liên quan cắt dạ dày làm giảm yếu tố nội).
Câu 2. Ở A, sắt là thành phần của nhân hem; thiếu sắt khiến tổng hợp hemoglobin giảm mạnh so với phân bào, tạo hồng cầu nhỏ và nhạt màu. Ở B, vitamin B12 cần cho tổng hợp acid nucleic (DNA); thiếu B12 làm chậm trưởng thành nhân trong khi bào tương vẫn tổng hợp Hb bình thường, tạo hồng cầu to bất thường.
Câu 3. Không. Ở Tình huống B nguyên nhân là thiếu vitamin B12 (do giảm yếu tố nội sau cắt dạ dày), không phải thiếu sắt. Bổ sung sắt không khắc phục được rối loạn tổng hợp DNA hay thoái hóa myelin; hơn nữa, sắt dư thừa còn có nguy cơ lắng đọng gây hại nếu cơ thể không thiếu sắt.
Dễ nhầm – Nghĩ rằng mọi thuốc điều trị thiếu máu đều có thể dùng thay thế nhau.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 1–3, 5; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 1.2, 2.1, 2.2. Hai tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-009 · Hai tình huống thiếu nguyên liệu: hồng cầu nhỏ so với hồng cầu to');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-010 · Phân biệt thiếu vitamin B12 và thiếu acid folic', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'So sánh']::text[], 'Hai tình huống giả lập đều ghi nhận thiếu máu hồng cầu to:
- Mẫu 1: Kèm biểu hiện viêm dây thần kinh, tê bì chi; tiền sử cắt đoạn dạ dày.
- Mẫu 2: Không có tổn thương thần kinh; chế độ ăn rất ít rau xanh kéo dài, uống nhiều rượu.
Câu 1. Mỗi mẫu gợi ý thiếu hụt loại vitamin nào? Nêu hai dữ kiện quyết định cho từng mẫu.
Câu 2. Giải thích cơ chế sinh hóa vì sao thiếu vitamin ở Mẫu 1 gây tổn thương thần kinh, còn thiếu vitamin ở Mẫu 2 đơn thuần thì không.
Câu 3. Vì sao kho dự trữ ở gan làm tốc độ biểu hiện thiếu hụt của hai vitamin này khác nhau?', 'Câu 1. Mẫu 1 gợi ý thiếu vitamin B12 (có tổn thương thần kinh + tiền sử cắt dạ dày giảm yếu tố nội). Mẫu 2 gợi ý thiếu acid folic (không có tổn thương thần kinh + ít ăn rau xanh, dùng rượu).
Câu 2. Cả hai đều tham gia tổng hợp acid nucleic nên đều gây thiếu máu hồng cầu to. Riêng vitamin B12 còn là coenzym của phản ứng chuyển Methylmalonyl-CoA thành Succinyl-CoA đi vào chu trình Krebs và giúp duy trì bao myelin của neuron. Khi thiếu B12, quá trình này bị gián đoạn gây tổn thương thần kinh; acid folic không đảm nhiệm phản ứng này.
Câu 3. Theo sách Sinh lý máu, kho dự trữ vitamin B12 ở gan rất lớn (gấp khoảng 1.000 lần nhu cầu ngày) nên triệu chứng thiếu thường xuất hiện chậm. Ngược lại, kho dự trữ folat nhỏ hơn nhiều nên dễ thiếu hụt sớm khi cung cấp không đủ.
Dễ nhầm – Nghĩ rằng cứ thiếu máu hồng cầu to thì bổ sung đơn độc acid folic là đủ an toàn.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3–4; sách/Bai-07-Sinh-ly-mau.md, dòng 158–164 (mục 3.5.2); LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 2.2–2.3. Hai mẫu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-010 · Phân biệt thiếu vitamin B12 và thiếu acid folic');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-011 · Động học sắt và nguyên nhân giảm hấp thu sau cắt dạ dày', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Chuỗi nguyên nhân']::text[], 'Dựa vào sơ đồ động học của sắt trên slide LEC 3 (trang 2): thức ăn chứa Fe²⁺ hoặc Fe³⁺ → tác dụng của HCl → Fe²⁺ → niêm mạc ruột (gắn apoferritin thành ferritin dự trữ tạm hoặc vận chuyển vào máu dạng transferrin Fe³⁺) → tủy xương / mô / dự trữ / thải trừ.
Xét hai tình huống giả lập:
- Tình huống X: Người sau cắt bỏ phần lớn dạ dày.
- Tình huống Y: Người khỏe mạnh uống sắt dạng muối kèm một cốc trà đặc và viên thuốc kháng acid (antacid).
Câu 1. Trong sơ đồ động học, mắt xích nào bị suy giảm trực tiếp ở Tình huống X?
Câu 2. Ở Tình huống Y, hai yếu tố kèm theo làm ảnh hưởng đến hấp thu sắt theo cơ chế nào?
Câu 3. Ngoài giảm hấp thu sắt, cắt dạ dày còn có thể ảnh hưởng đến hấp thu nguyên liệu tạo máu khác nào (nêu rõ tên chất trung gian bị thiếu)?', 'Câu 1. Mắt xích tiết acid HCl ở dạ dày bị giảm. Không đủ HCl làm giảm hiệu quả chuyển Fe³⁺ từ thức ăn về dạng Fe²⁺ dễ hấp thu tại niêm mạc ruột.
Câu 2. Antacid làm trung hòa/giảm độ acid HCl dạ dày, còn trà đặc chứa tannat có thể tạo phức kết tủa không tan với sắt trong lòng ruột. Cả hai đều làm giảm lượng sắt tự do sẵn sàng hấp thu.
Câu 3. Cắt dạ dày làm giảm tiết yếu tố nội (Intrinsic Factor), là chất bắt buộc giúp hấp thu vitamin B12 ở hồi tràng. Vì vậy người sau cắt dạ dày có nguy cơ thiếu cả sắt lẫn vitamin B12.
Dễ nhầm – Chỉ chú ý đến thiếu sắt sau cắt dạ dày mà bỏ sót yếu tố nội và vitamin B12.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 2–3; đối chiếu LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 57 (yếu tố tăng/ức chế hấp thu); sách/Bai-07-Sinh-ly-mau.md, dòng 160. Tình huống X, Y là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-011 · Động học sắt và nguyên nhân giảm hấp thu sau cắt dạ dày');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-012 · Nhận diện và xử trí cơ bản quá liều sắt ở trẻ em', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Giải thích cơ chế']::text[], 'Một tình huống học tập giả lập mô tả trẻ nhỏ nuốt nhầm một lượng viên sắt của người lớn (ước tính 1,5 g sắt). Sau đó trẻ xuất hiện nôn, đau bụng, tiêu chảy rồi chuyển sang thở nhanh, tím tái, ngủ gà và tụt huyết áp (trụy tim mạch).
Câu 1. So sánh liều ước tính 1,5 g với ngưỡng quá liều gây độc ở trẻ em được ghi trên slide LEC 3 trang 2.
Câu 2. Nhóm triệu chứng trên cho thấy có tình trạng rối loạn thăng bằng acid-base nào (được nêu trực tiếp trên slide)?
Câu 3. Nêu ba nhóm biện pháp nguyên tắc trong xử trí quá liều sắt cấp theo slide LEC 3 (không cần ghi liều kê đơn).', 'Câu 1. Theo slide LEC 3 trang 2, quá liều sắt thường gặp ở trẻ em với liều 1–2 g. Mức ước tính 1,5 g nằm ngay trong khoảng liều gây ngộ độc nặng.
Câu 2. Nhiễm toan chuyển hóa (kèm biểu hiện xanh xao, tím tái, ngủ gà, thở nhanh và trụy tim mạch sau giai đoạn rối loạn tiêu hóa).
Câu 3. Ba nhóm nguyên tắc theo slide trang 2 gồm: (1) điều trị tích cực (hồi sức) và điều trị triệu chứng; (2) loại trừ chất độc (gây nôn, rửa ruột); (3) thải sắt (bằng thuốc tạo phức chelat đặc hiệu theo giáo trình như deferoxamin).
Dễ nhầm – Nghĩ rằng sắt là ''thuốc bổ máu'' nên uống nhầm quá liều không gây nguy hiểm cấp tính.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 2; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 2.1.4. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-012 · Nhận diện và xử trí cơ bản quá liều sắt ở trẻ em');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-013 · Nguyên nhân và điều kiện để erythropoietin phát huy hiệu quả', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Suy luận cơ chế']::text[], 'Bảng sau mô tả hai trường hợp giả lập có thiếu máu ở người lớn tuổi:
| Chỉ số/Bối cảnh | Trường hợp 1 | Trường hợp 2 |
|---|---|---|
| Bệnh nền | Suy thận mạn | Thiếu sắt lâm sàng nặng, chức năng thận bình thường |
| Sản xuất EPO nội sinh | Giảm | Tăng cao bù trừ |
| Kho dự trữ sắt, B12, folat | Đủ | Thiếu sắt rõ (ferritin rất thấp) |
Câu 1. Trong hai trường hợp trên, trường hợp nào có đích tác động phù hợp với erythropoietin tái tổ hợp (EPO)? Giải thích.
Câu 2. Vì sao ở Trường hợp 2, việc dùng EPO mà không bổ sung sắt sẽ không giải quyết được nguyên nhân thiếu máu?
Câu 3. Theo slide LEC 3, khi sử dụng EPO cho trẻ đẻ non thiếu máu cần lưu ý đặc biệt điều gì ở dạng chế phẩm?', 'Câu 1. Trường hợp 1 phù hợp với đích tác động của EPO. Trong suy thận mạn, thận mất khả năng tiết đủ EPO nội sinh (nguồn chính của EPO), trong khi tủy đã có đủ nguyên liệu (sắt, B12, folat) nên EPO ngoại sinh có thể kích thích tủy tạo hồng cầu hiệu quả.
Câu 2. Ở Trường hợp 2, cơ thể đã tự tăng EPO bù trừ nhưng vấn đề nằm ở chỗ thiếu sắt (nguyên liệu tạo hem). Thêm EPO chỉ làm tăng kích thích lên tủy xương đang thiếu nguyên liệu nên không cải thiện được tổng hợp hemoglobin.
Câu 3. Theo slide LEC 3 trang 4, khi dùng cho trẻ đẻ non thiếu máu phải chọn chế phẩm EPO không có chất bảo quản.
Dễ nhầm – Nghĩ rằng EPO luôn làm tăng hemoglobin bất kể kho dự trữ sắt, B12 và acid folic ra sao.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 4; sách/Bai-07-Sinh-ly-mau.md, dòng 144; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 3.1.1. Hai trường hợp là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-013 · Nguyên nhân và điều kiện để erythropoietin phát huy hiệu quả');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-014 · Vì sao acid folic được chỉ định kèm trong thiếu máu tan máu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Giải thích cơ chế']::text[], 'Một tình huống giả lập mô tả người bị thiếu máu tan máu mạn tính (hồng cầu bị phá hủy sớm hơn bình thường, tủy xương tăng sinh hồng cầu liên tục để bù trừ). Kết quả sắt huyết thanh tăng, ferritin tăng cao.
Câu 1. Theo nguyên tắc điều trị ở slide LEC 3 trang 5, hai trụ cột xử trí thiếu máu tan máu là gì?
Câu 2. Giải thích cơ chế vì sao thiếu máu tan máu mạn lại dễ dẫn tới thiếu hụt acid folic.
Câu 3. Vì sao không nên tự động bổ sung sắt cho trường hợp này?', 'Câu 1. Hai trụ cột theo slide LEC 3 trang 5 gồm: hạn chế/điều trị nguyên nhân gây tan máu, kết hợp bổ sung acid folic.
Câu 2. Trong tan máu mạn, tủy xương phải tăng tốc phân chia và sản sinh hồng cầu mới liên tục để bù lại lượng hồng cầu bị vỡ. Quá trình phân chia nhanh này làm tăng mạnh nhu cầu tổng hợp acid nucleic (DNA), do đó tiêu thụ cạn kiệt nguồn dự trữ acid folic nhanh hơn.
Câu 3. Hồng cầu bị vỡ giải phóng lại sắt vào trong cơ thể (tái chế, không mất ra ngoài). Hơn nữa, dữ kiện cho thấy sắt huyết thanh và ferritin đều đã tăng cao (nguy cơ quá tải sắt); bổ sung thêm sắt sẽ làm tăng ứ đọng sắt gây độc cho mô.
Dễ nhầm – Áp dụng máy móc ''cứ thiếu máu là bổ sung sắt''.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3–5; đối chiếu thừa sắt ở LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 86–88. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-014 · Vì sao acid folic được chỉ định kèm trong thiếu máu tan máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-015 · Vai trò của vitamin B6 kết hợp sắt trong thiếu máu hồng cầu nhỏ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Liên hệ kiến thức']::text[], 'Slide nguyên tắc điều trị thiếu máu (LEC 3, trang 5) ghi chú với thiếu máu giảm sản xuất hồng cầu nhỏ: dùng ''sắt kết hợp B6''.
Câu 1. Kết nối kiến thức từ bài LEC 2 (sinh tổng hợp hem), vitamin B6 tham gia ở giai đoạn nào và giữ vai trò gì trong quá trình tạo hemoglobin?
Câu 2. Trong nhóm chế phẩm sắt uống (slide trang 2), hợp chất nào phối hợp với acid ascorbic (vitamin C) và vai trò của vitamin C là gì?
Câu 3. Vì sao cần kiểm tra tình trạng sắt và loại trừ nguyên nhân di truyền (như thalassemia) trước khi dùng sắt phối hợp vitamin B6?', 'Câu 1. Ở giai đoạn 1 của sinh tổng hợp hem (trong ty thể), dẫn xuất hoạt động của vitamin B6 (pyridoxal phosphate – PLP) là coenzym bắt buộc của enzym ALA synthase, xúc tác bước đầu tiên tạo δ-aminolevulinate (ALA). Do đó B6 hỗ trợ trực tiếp con đường tổng hợp hem.
Câu 2. Chế phẩm sắt ascorbat (hoặc uống sắt kèm vitamin C). Vitamin C giúp tăng hấp thu sắt ở ruột bằng cách giữ/khử sắt về dạng Fe²⁺ dễ hấp thu.
Câu 3. Không phải mọi thiếu máu hồng cầu nhỏ đều do thiếu sắt (ví dụ thalassemia là rối loạn tổng hợp globin kèm quá tải sắt). Nếu bổ sung sắt khi không thiếu sắt sẽ gây ứ đọng và tổn thương cơ quan.
Dễ nhầm – Đồng nhất ''thiếu máu hồng cầu nhỏ'' với ''chắc chắn do thiếu sắt''.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 2 và 5; LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 27 và 57.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-015 · Vai trò của vitamin B6 kết hợp sắt trong thiếu máu hồng cầu nhỏ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-016 · Phân tích sáu nhóm nguyên nhân gây thiếu vitamin B12', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Phân loại']::text[], 'Slide LEC 3 trang 3 liệt kê sáu nguyên nhân gây thiếu vitamin B12: (a) cung cấp không đủ; (b) mất cân bằng cung – cầu; (c) giảm hấp thu ở ruột; (d) giảm yếu tố nội; (e) rối loạn chu kỳ gan – ruột, bệnh lý tụy; (f) thiếu transcobalamin di truyền.
Xét bốn bối cảnh giả lập:
- 1: Người ăn chay trường nghiêm ngặt nhiều năm, không dùng thực phẩm nguồn động vật.
- 2: Rối loạn tự miễn phá hủy tế bào viền dạ dày.
- 3: Bệnh lý bẩm sinh làm thiếu protein vận chuyển B12 trong máu.
- 4: Tổn thương hoặc cắt bỏ đoạn cuối hồi tràng.
Câu 1. Nối mỗi bối cảnh 1–4 với đúng nhóm nguyên nhân (a)–(f) ở trên.
Câu 2. Ở bối cảnh 2 và 4, nếu chỉ tăng lượng vitamin B12 thông thường trong thức ăn (qua đường tiêu hóa sinh lý bình thường) thì có dễ khắc phục không? Giải thích.
Câu 3. Tại sao ở bối cảnh 1, biểu hiện thiếu vitamin B12 thường xuất hiện chậm sau nhiều năm?', 'Câu 1. Nối đúng: 1 → (a) cung cấp không đủ; 2 → (d) giảm yếu tố nội; 3 → (f) thiếu transcobalamin di truyền; 4 → (c) giảm hấp thu ở ruột.
Câu 2. Khó khắc phục bằng chế độ ăn thông thường. Vì dù tăng lượng B12 trong thức ăn, cơ thể vẫn thiếu yếu tố nội (bối cảnh 2) hoặc mất vùng niêm mạc hấp thu ở đoạn cuối hồi tràng (bối cảnh 4), khiến phức hợp B12–yếu tố nội không thể hấp thu hiệu quả vào máu.
Câu 3. Theo sách Sinh lý máu, lượng vitamin B12 dự trữ ở gan và các mô cao gấp khoảng 1.000 lần nhu cầu hằng ngày, nên phải mất một thời gian rất dài (nhiều năm) sau khi ngừng cung cấp mới cạn kho dự trữ và gây triệu chứng.
Dễ nhầm – Nghĩ rằng chỉ cần khuyên ăn nhiều thịt hơn là giải quyết được mọi nguyên nhân thiếu vitamin B12.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3; sách/Bai-07-Sinh-ly-mau.md, dòng 160–162 (mục 3.5.2). Bốn bối cảnh là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-016 · Phân tích sáu nhóm nguyên nhân gây thiếu vitamin B12');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-017 · Rủi ro che lấp triệu chứng khi dùng đơn độc acid folic', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'So sánh giả thuyết']::text[], 'Một tình huống giả lập mô tả người có thiếu máu hồng cầu to chưa rõ nguyên nhân. Do chưa làm xét nghiệm định lượng B12 và folat, một sinh viên đề xuất giả thuyết: ''Cứ dùng đơn độc acid folic trước, nếu huyết sắc tố tăng lên thì chứng tỏ chắc chắn bệnh nhân chỉ thiếu acid folic, không thiếu vitamin B12.''
Câu 1. Nhận định trên có an toàn và chính xác về mặt cơ chế sinh hóa không? Giải thích.
Câu 2. Nếu bệnh nhân thực chất đang thiếu vitamin B12, điều gì có thể xảy ra đối với hai nhóm biểu hiện (thiếu máu và tổn thương thần kinh) khi dùng acid folic đơn độc?
Câu 3. Nêu dữ kiện xét nghiệm còn thiếu cần kiểm tra trước khi chọn một trong hai nhóm thuốc đơn độc.', 'Câu 1. Nhận định đó không chính xác và tiềm ẩn nguy hiểm. Việc cải thiện tạm thời chỉ số hồng cầu khi dùng acid folic không loại trừ được thiếu hụt vitamin B12 đi kèm.
Câu 2. Acid folic có thể hỗ trợ một phần khâu tổng hợp acid nucleic nên có khả năng làm giảm hoặc che lấp biểu hiện thiếu máu hồng cầu to (cải thiện Hb/MCV). Tuy nhiên, acid folic không thay thế được vitamin B12 trong phản ứng Methylmalonyl-CoA → Succinyl-CoA để duy trì bao myelin thần kinh. Hậu quả là tổn thương thần kinh vẫn âm thầm tiến triển và có thể nặng hơn.
Câu 3. Dữ kiện còn thiếu là xét nghiệm định lượng trực tiếp nồng độ vitamin B12 và acid folic trong huyết thanh (cùng đánh giá dấu hiệu tổn thương thần kinh và tiền sử bệnh dạ dày/hồi tràng).
Dễ nhầm – Dựa vào sự tăng Hb thoáng qua sau khi dùng acid folic để loại trừ thiếu vitamin B12.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3–5; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 1.2 (bảng 2), 2.3 (bảng 4) và 4.1. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-017 · Rủi ro che lấp triệu chứng khi dùng đơn độc acid folic');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-018 · Đánh giá sự không phù hợp khi dùng sắt ở hai bối cảnh đối lập', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Nhận diện giới hạn']::text[], 'Hai mẫu xét nghiệm giả lập đều có thiếu máu hồng cầu nhỏ (MCV < 80 fL):
| Chỉ số | Mẫu X | Mẫu Y |
|---|---|---|
| Hb | Giảm | Giảm |
| MCV | Giảm | Giảm |
| Sắt huyết thanh | Giảm | Tăng |
| Ferritin | Giảm sâu (< 12 µg/L) | Tăng rất cao (> 1.000 µg/L) |
| Hồng cầu lưới | Thấp | Tăng |
Câu 1. So sánh hai giả thuyết nguyên nhân phù hợp với Mẫu X và Mẫu Y.
Câu 2. Giải thích lý do vì sao bổ sung sắt lại là lựa chọn không phù hợp (thậm chí gây hại) ở Mẫu Y.
Câu 3. Dựa vào bài LEC 3 và LEC 2, hãy nêu thêm một ví dụ bệnh lý hồng cầu nhỏ khác (khác thiếu sắt và khác tan máu) cũng cần thận trọng với sắt, và dữ kiện nào giúp nhận diện nó.', 'Câu 1. Mẫu X gợi ý thiếu máu thiếu sắt lâm sàng (thiếu sắt dự trữ ferritin thấp, sắt HT thấp, tủy không tăng hồng cầu lưới). Mẫu Y gợi ý thiếu máu tan máu mạn hồng cầu nhỏ (ví dụ thalassemia) kèm quá tải sắt (sắt HT và ferritin đều rất cao, hồng cầu lưới tăng).
Câu 2. Ở Mẫu Y, cơ thể không thiếu sắt mà đã thừa sắt nặng (> 1.000 µg/L). Theo LEC 2, sắt dư thừa xúc tác phản ứng tạo gốc tự do hydroxyl gây tổn thương gan, tim, tụy và các cơ quan khác. Đích phù hợp là giải quyết nguyên nhân, xem xét acid folic hỗ trợ tăng sinh tủy và thải sắt (khi có chỉ định), không bổ sung sắt.
Câu 3. Ví dụ là thiếu máu do viêm mạn/rối loạn phân bố sắt (ACD). Trong đó sắt huyết thanh giảm nhưng ferritin tăng hoặc bình thường do hepcidin tăng giữ sắt trong đại thực bào (dữ kiện phân biệt chính là ferritin và transferrin không theo hướng cạn dự trữ như thiếu sắt).
Dễ nhầm – Nhìn thấy MCV thấp là tự động suy ra thiếu sắt mà không kiểm tra ferritin và sắt huyết thanh.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 1, 4–5; LEC 2. Chuyển hóa Sắt và Hemoglobin.pdf, trang 42, 69, 88; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, bảng 2 và câu 6. Hai mẫu X, Y là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-018 · Đánh giá sự không phù hợp khi dùng sắt ở hai bối cảnh đối lập');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-019 · Cân nhắc chống chỉ định và điều kiện dùng vitamin B12', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Nhận diện giới hạn']::text[], 'Xét ba hồ sơ giả lập có đề nghị dùng vitamin B12:
- Hồ sơ 1: Người mắc khối u ác tính đang tiến triển, chưa rõ tình trạng B12.
- Hồ sơ 2: Người thiếu máu hồng cầu to do mất yếu tố nội dạ dày, không có bệnh ác tính.
- Hồ sơ 3: Người có nghi ngờ phơi nhiễm cyanid cấp tính.
Câu 1. Đánh giá tính phù hợp về mặt dược lý cơ sở của việc dùng vitamin B12 ở từng hồ sơ 1, 2 và 3 theo bài LEC 3.
Câu 2. Ở Hồ sơ 1, giải thích cơ chế sinh học khiến slide LEC 3 nêu chống chỉ định với khối u ác tính.
Câu 3. Ở Hồ sơ 3, cần lưu ý dùng đúng dạng chế phẩm nào trong hai dạng cyanocobalamin và hydroxocobalamin? Giải thích ngắn gọn.', 'Câu 1. Hồ sơ 1: chống chỉ định theo slide LEC 3 trang 3 (không dùng vitamin B12 cho khối u ác tính). Hồ sơ 2: có chỉ định phù hợp (nhưng vì mất yếu tố nội nên hấp thu đường uống kém hiệu quả). Hồ sơ 3: có chỉ định giải độc đặc hiệu với dạng hydroxocobalamin.
Câu 2. Vitamin B12 tham gia trực tiếp tổng hợp acid nucleic (DNA) giúp tế bào phân chia. Ở khối u ác tính, nguy cơ là thúc đẩy tăng sinh của các tế bào ác tính.
Câu 3. Phải dùng hydroxocobalamin, không dùng cyanocobalamin. Hydroxocobalamin có khả năng gắn ion cyanid tạo thành phức hợp cyanocobalamin không độc để thải ra ngoài qua nước tiểu.
Dễ nhầm – Nhầm lẫn tên hai chế phẩm cyanocobalamin và hydroxocobalamin trong tình huống giải độc cyanid.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 3; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 2.2.3. Ba hồ sơ là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-019 · Cân nhắc chống chỉ định và điều kiện dùng vitamin B12');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L03-020 · Dự đoán kết quả khi thay đổi biến số ở thiếu máu do hóa trị', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC03', 'Dự đoán thay đổi']::text[], 'Một tình huống giả lập khảo sát giảm sản xuất máu sau đợt hóa trị liệu ung thư. Có ba thuốc được nhắc tới trong slide LEC 3: erythropoietin (EPO), filgrastim (G-CSF) và molgramostim (GM-CSF).
Giả sử chỉ thay đổi một điều kiện trong mỗi câu hỏi dưới đây:
- Điều kiện 1: Chỉ có bạch cầu hạt trung tính giảm rất sâu, hồng cầu và EPO bình thường.
- Điều kiện 2: Chỉ có thiếu máu kéo dài do giảm sản xuất hồng cầu liên quan hóa trị, các dòng bạch cầu bình thường, kho sắt/B12/folat đủ.
- Điều kiện 3: Cần phục hồi đồng thời bạch cầu trung tính, bạch cầu mono và bạch cầu ưa acid.
Câu 1. Thuốc nào trong ba thuốc trên tương ứng hợp lý nhất với từng điều kiện 1, 2 và 3? Giải thích theo đích tác động.
Câu 2. So với hai thuốc còn lại, EPO không trực tiếp cải thiện dòng tế bào nào ở Điều kiện 1?
Câu 3. Nêu ít nhất hai điều kiện còn thiếu cần kiểm tra trước khi kỳ vọng EPO đạt đáp ứng ở Điều kiện 2.', 'Câu 1. Điều kiện 1: filgrastim (G-CSF tái tổ hợp), tác động chuyên biệt lên dòng bạch cầu hạt trung tính. Điều kiện 2: erythropoietin (EPO tái tổ hợp), tác động lên tiền thân dòng hồng cầu để kích thích nhân lên, trưởng thành và giải phóng hồng cầu. Điều kiện 3: molgramostim (GM-CSF tái tổ hợp), có phạm vi tác động rộng hơn trên bạch cầu trung tính, mono và ưa acid.
Câu 2. EPO không trực tiếp kích thích dòng bạch cầu hạt trung tính (đích chính của EPO là dòng hồng cầu).
Câu 3. Cần kiểm tra: (1) mức độ EPO nội sinh (EPO chỉ hiệu quả rõ khi thiếu/giảm đáp ứng EPO); (2) khả năng đáp ứng của tủy xương (tủy không bị phá hủy hoàn toàn); (3) tình trạng viêm/mất máu kèm theo và duy trì đủ dự trữ sắt, vitamin B12, acid folic trong suốt quá trình tăng sinh hồng cầu.
Dễ nhầm – Cho rằng mọi yếu tố kích thích tạo máu tái tổ hợp đều tác động giống hệt nhau lên cả ba dòng máu.
Nguồn cho câu 1–3 – Lec 3. Thuốc điều trị thiếu máu.pdf, trang 4–5; LEC3_Handout_Thuoc_Dieu_Tri_Thieu_Mau.docx, mục 3.1–3.2 (bảng 5). Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L03-020 · Dự đoán kết quả khi thay đổi biến số ở thiếu máu do hóa trị');

-- --- LEC04 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-001 · Ba giai đoạn liên hoàn sau tổn thương thành mạch', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Sắp thứ tự']::text[], 'Sau khi một mạch máu nhỏ bị rách, sinh viên ghi lại sáu hiện tượng sinh lý theo thứ tự xáo trộn:
A. Plasmin làm tan sợi fibrin để trả lại sự thông thoáng lòng mạch
B. Co mạch tức thời tại chỗ tổn thương
C. Tiểu cầu dính vào collagen dưới nội mạc nhờ vWF và GPIb
D. Thrombin chuyển fibrinogen thành sợi fibrin
E. Giải phóng ADP, thromboxan A₂ gây ngưng tập tạo nút tiểu cầu
F. Yếu tố XIIIa cùng Ca²⁺ làm mạng lưới fibrin bền vững không hòa tan
Câu 1. Sắp xếp sáu hiện tượng A–F theo đúng trình tự thời gian từ lúc mạch bị tổn thương.
Câu 2. Xếp mỗi hiện tượng vào đúng một trong ba giai đoạn lớn trên slide LEC 4 trang 3: cầm máu thì đầu, đông máu huyết tương, hay tiêu sợi huyết.
Câu 3. Nêu ba cơ chế phối hợp gây co mạch tức thời ngay sau tổn thương mạch.', 'Câu 1. Thứ tự đúng: B → C → E → D → F → A.
Câu 2. Cầm máu thì đầu gồm B, C, E. Đông máu huyết tương gồm D, F. Tiêu sợi huyết gồm A.
Câu 3. Theo slide LEC 4 trang 4, ba cơ chế gây co mạch là: (1) phản xạ thần kinh do đau; (2) co cơ trơn thành mạch tại chỗ do chính tổn thương khởi phát; (3) các yếu tố thể dịch từ mô tổn thương và tiểu cầu (thromboxan A₂, serotonin và epinephrin).
Dễ nhầm – Nhầm lẫn rằng mạng lưới fibrin hình thành trước nút tiểu cầu.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 3–4, 6–9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-001 · Ba giai đoạn liên hoàn sau tổn thương thành mạch');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-002 · Phân biệt hai loại hạt trong tiểu cầu và vai trò co rút', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc bảng']::text[], 'Bảng sau tóm tắt các thành phần cấu tạo bên trong tiểu cầu (LEC 4, trang 5):
| Thành phần | Các chất chính chứa bên trong |
|---|---|
| Hạt alpha (α) | PDGF (yếu tố tăng trưởng nguồn tiểu cầu) |
| Hạt đặc | ADP, ATP, Ca²⁺, serotonin, epinephrin |
| Phân tử co rút | Actin, myosin, thrombosthenin |
| Màng tiểu cầu | Giàu phospholipid (PF₃) và lớp glycoprotein bề mặt |
Câu 1. Nêu chức năng của PDGF trong hạt alpha sau khi mạch máu tổn thương.
Câu 2. Các chất trong hạt đặc (ADP, serotonin, epinephrin) tham gia hỗ trợ hai quá trình nào của cầm máu ban đầu?
Câu 3. Nếu thiếu các phân tử actin, myosin và thrombosthenin thì hiện tượng nào sau khi cục máu đông hình thành sẽ bị rối loạn?', 'Câu 1. PDGF (platelet-derived growth factor) giúp làm liền vết thương (hỗ trợ phục hồi thành mạch).
Câu 2. Hỗ trợ co mạch (serotonin, epinephrin) và ngưng tập tiểu cầu để chiêu mộ thêm tiểu cầu tạo nút tiểu cầu (ADP, cùng thromboxan A₂ do enzym tiểu cầu tổng hợp).
Câu 3. Quá trình co cục máu đông (và ép tiết huyết thanh) sẽ bị rối loạn vì actin, myosin và thrombosthenin là bộ máy protein co rút giúp co cục máu đông và kéo sát mép vết thương.
Dễ nhầm – Nhầm lẫn PF₃ nằm trong hạt đặc (thực tế PF₃ là phospholipid trên màng tiểu cầu được bộc lộ khi hoạt hóa).
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 5–6; sách/Bai-07-Sinh-ly-mau.md, dòng 670–676 (co cục máu đông).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-002 · Phân biệt hai loại hạt trong tiểu cầu và vai trò co rút');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-003 · Phân nhóm ba loại yếu tố đông máu theo tính chất hóa sinh', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Phân loại']::text[], 'Slide LEC 4 trang 8 chia các yếu tố đông máu thành ba nhóm lớn:
- Nhóm tiếp xúc
- Nhóm prothrombin
- Nhóm fibrinogen
Danh sách yếu tố: I, II, V, VII, VIII, IX, X, XI, XII, XIII, prekallikrein, kininogen (HMWK).
Câu 1. Xếp đủ 12 yếu tố trên vào đúng ba nhóm.
Câu 2. Nhóm nào bắt buộc phụ thuộc vitamin K khi tổng hợp tại gan và cần Ca²⁺ khi hoạt hóa?
Câu 3. Nhóm nào bị tiêu thụ hoàn toàn trong quá trình đông máu (không có mặt trong huyết thanh)?', 'Câu 1. Nhóm tiếp xúc: XI, XII, prekallikrein, kininogen (HMWK). Nhóm prothrombin: II, VII, IX, X. Nhóm fibrinogen: I, V, VIII, XIII.
Câu 2. Nhóm prothrombin (II, VII, IX, X) phụ thuộc vitamin K khi tổng hợp tại gan và cần Ca²⁺ khi hoạt hóa.
Câu 3. Nhóm fibrinogen (I, V, VIII, XIII) bị tiêu thụ trong quá trình đông máu nên không còn mặt trong huyết thanh (ngoài ra yếu tố II trong nhóm prothrombin cũng bị tiêu thụ).
Dễ nhầm – Xếp yếu tố VIII hoặc V vào nhóm phụ thuộc vitamin K (thực tế chúng thuộc nhóm fibrinogen và không bền trong huyết tương lưu trữ).
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 8.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-003 · Phân nhóm ba loại yếu tố đông máu theo tính chất hóa sinh');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-004 · Thời gian bán hủy và nơi tổng hợp của một số yếu tố đông máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc bảng']::text[], 'Bảng trích từ LEC 4 trang 7 (cột nồng độ huyết tương mg/L theo chuẩn handout):
| Yếu tố | Nơi tổng hợp | Thời gian bán hủy (T½) |
|---|---|---|
| I – Fibrinogen | Gan | 4–5 ngày |
| II – Prothrombin | Gan (có vitamin K) | 3 ngày |
| VII – Proconvertin | Gan (có vitamin K) | 4–7 giờ |
| VIII – Chống hemophilia A | Gan | 8–10 giờ |
| IX – Christmas | Gan (có vitamin K) | 24 giờ |
| X – Stuart-Prower | Gan (có vitamin K) | 2 ngày |
Câu 1. Trong bốn yếu tố phụ thuộc vitamin K (II, VII, IX, X), yếu tố nào có thời gian bán hủy ngắn nhất và yếu tố nào dài nhất?
Câu 2. Dựa vào T½, khi gan ngừng tổng hợp các yếu tố phụ thuộc vitamin K đột ngột, xét nghiệm nào (PT hay aPTT) có xu hướng biến đổi sớm hơn?
Câu 3. Kể tên yếu tố đông máu có thời gian bán hủy dài nhất trong bảng trên.', 'Câu 1. Yếu tố VII có T½ ngắn nhất (4–7 giờ). Yếu tố II (prothrombin) có T½ dài nhất trong bốn yếu tố phụ thuộc vitamin K (3 ngày).
Câu 2. PT (thăm dò đường ngoại sinh và đường chung) có xu hướng kéo dài sớm hơn vì phụ thuộc trực tiếp vào yếu tố VII — yếu tố có T½ rất ngắn (4–7 giờ) nên giảm hoạt tính trước tiên.
Câu 3. Fibrinogen (yếu tố I) có thời gian bán hủy dài nhất trong bảng đã cho (4–5 ngày).
Dễ nhầm – Nghĩ cả bốn yếu tố II, VII, IX, X đều giảm với tốc độ như nhau ngay sau khi thiếu vitamin K.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 7; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, bảng 1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-004 · Thời gian bán hủy và nơi tổng hợp của một số yếu tố đông máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-005 · Phân biệt con đường nội sinh, ngoại sinh và đường chung', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc sơ đồ']::text[], 'Dựa vào sơ đồ đông máu huyết tương (LEC 4, trang 8), hai con đường khởi phát riêng biệt trước khi gặp nhau ở con đường chung.
Câu 1. Kể tên yếu tố khởi phát và các yếu tố chính thuộc con đường ngoại sinh.
Câu 2. Kể tên các yếu tố chính thuộc con đường nội sinh trước khi tạo Xa.
Câu 3. Hai con đường hội tụ tại yếu tố nào, và những thành phần nào tạo nên phức hợp prothrombinase?', 'Câu 1. Con đường ngoại sinh khởi phát từ yếu tố tổ chức (TF / yếu tố III) kết hợp yếu tố VII và Ca²⁺ tạo phức hợp VIIa–TF, hoạt hóa trực tiếp X thành Xa (và theo sơ đồ hiện đại còn hoạt hóa yếu tố IX → IXa).
Câu 2. Con đường nội sinh gồm các yếu tố tiếp xúc (XII, prekallikrein, kininogen/HMWK, XI) → XIa hoạt hóa IX → IXa cùng VIIIa, Ca²⁺ và phospholipid (PL/PF₃) hoạt hóa X thành Xa.
Câu 3. Hai con đường hội tụ tại yếu tố X/Xa (con đường chung). Phức hợp prothrombinase gồm: Xa + Va + Ca²⁺ + phospholipid (PL/PF₃), giúp chuyển prothrombin (II) thành thrombin (IIa).
Dễ nhầm – Xếp yếu tố VII vào con đường nội sinh hoặc quên vai trò của Ca²⁺ và phospholipid.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 7–8.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-005 · Phân biệt con đường nội sinh, ngoại sinh và đường chung');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-006 · Cơ chế tạo huyết khối (thrombus) và cục thuyên tắc (embolus)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Phân biệt']::text[], 'Slide LEC 4 trang 9 phân biệt hai khái niệm của đông máu bệnh lý:
- Thrombus (huyết khối)
- Embolus (cục thuyên tắc)
Câu 1. Phân biệt sự khác nhau về vị trí và tính di động giữa thrombus và embolus.
Câu 2. Nêu hậu quả chính đối với vùng mô được cấp máu khi thrombus gây hẹp hoặc tắc lòng mạch.
Câu 3. Một cục máu đông hình thành ở thành mạch lớn rồi bong ra, trôi đi gây tắc nhánh động mạch não nhỏ được gọi là gì?', 'Câu 1. Thrombus (huyết khối) là cục máu đông hình thành và bám tại chỗ trên thành mạch. Embolus (cục thuyên tắc) là khi thrombus bị ngắt rời khỏi thành mạch và trôi lưu hành theo dòng máu.
Câu 2. Vùng mô do mạch đó chi phối không được nuôi dưỡng đầy đủ (thiếu máu cục bộ, có thể hoại tử).
Câu 3. Gọi là embolus (cục thuyên tắc) — trong ví dụ trên gây thuyên tắc động mạch não.
Dễ nhầm – Dùng hai từ thrombus và embolus thay thế tùy tiện cho nhau.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-006 · Cơ chế tạo huyết khối (thrombus) và cục thuyên tắc (embolus)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-007 · Nhận diện giai đoạn tiêu sợi huyết và sản phẩm thoái giáng fibrin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc sơ đồ']::text[], 'Sơ đồ tiêu sợi huyết trên slide LEC 4 trang 9 mô tả quá trình chuyển plasminogen → plasmin để phân giải fibrin thành các mảnh X → Y+D → E+D.
Câu 1. Mục đích sinh lý chính của giai đoạn tiêu sợi huyết là gì?
Câu 2. Kể tên hai chất hoạt hóa nội sinh và hai chất hoạt hóa ngoại sinh của plasminogen theo sơ đồ trang 9.
Câu 3. Ngoài fibrin, enzym plasmin còn có thể tiêu hủy những yếu tố đông máu nào được ghi trên slide?', 'Câu 1. Làm tan mạng lưới fibrin để trả lại sự thông thoáng cho mạch máu sau khi vết thương được bịt kín.
Câu 2. Hoạt hóa nội sinh: yếu tố XIIa và kallikrein. Hoạt hóa ngoại sinh: tPA (chất hoạt hóa plasminogen mô) và urokinase (ngoài ra còn có thuốc streptokinase).
Câu 3. Theo slide LEC 4 trang 9, plasmin còn tiêu hủy fibrinogen, yếu tố V, yếu tố VIII và nhiều protein khác.
Dễ nhầm – Nghĩ rằng plasmin chỉ cắt đặc hiệu duy nhất fibrin mà không ảnh hưởng tới fibrinogen hay các yếu tố đông máu khác.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-007 · Nhận diện giai đoạn tiêu sợi huyết và sản phẩm thoái giáng fibrin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-008 · Nhận diện năm chất ức chế serin protease trong lòng mạch', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc bảng']::text[], 'Bảng nhóm 1 các chất ức chế đông máu sinh lý (LEC 4, trang 10):
| Chất ức chế serin protease | Nơi tổng hợp | Nồng độ HT (µmol/L) | Men bị ức chế chính |
|---|---|---|---|
| Antithrombin III (AT III) | Gan, tế bào nội mô | 4,1 ± 3 | Thrombin, Xa, IXa, XIIa, kallikrein |
| α₂-macroglobulin | Gan | 2,96 ± 0,15 | Thrombin, kallikrein |
| α₁-antitrypsin | Gan | 53,7 ± 8,3 | Thrombin, kallikrein, XIa |
| C1 ức chế | Gan | 2,3 ± 0,3 | Kallikrein, XIIa, XIa |
| Đồng yếu tố II của heparin | Gan | 1,37 ± 0,4 | Thrombin |
Câu 1. Chất nào có phạm vi ức chế bao trùm cả thrombin (IIa), Xa, IXa, XIIa và kallikrein?
Câu 2. Chất nào có nồng độ huyết tương cao nhất trong bảng?
Câu 3. Hậu quả chung gì có thể xảy ra nếu cơ thể thiếu hụt một trong các chất ức chế sinh lý này?', 'Câu 1. Antithrombin III (AT III).
Câu 2. α₁-antitrypsin (53,7 ± 8,3 µmol/L).
Câu 3. Cán cân đông – chống đông lệch về phía tăng đông, dẫn tới nguy cơ hình thành huyết khối và tắc mạch.
Dễ nhầm – Nhầm lẫn rằng chỉ cần có heparin thì máu mới không đông (thực tế ngay khi không tiêm thuốc, cơ thể vẫn có sẵn các chất ức chế sinh lý trong huyết tương).
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-008 · Nhận diện năm chất ức chế serin protease trong lòng mạch');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-009 · Vì sao máu bình thường lưu thông trong lòng mạch không đông', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Giải thích cơ chế']::text[], 'Một sinh viên giải thích: ''Máu không đông trong lòng mạch chỉ vì trong máu bình thường có sẵn antithrombin III.''
Câu 1. Giải thích vì sao câu trả lời trên còn chưa đầy đủ (nêu đủ ba nhóm yếu tố bảo vệ lớn theo bài giảng và sách).
Câu 2. Trình bày vai trò riêng biệt của từng thành phần trong hệ ức chế nhóm 2: protein C, thrombomodulin và protein S (slide LEC 4 trang 11).
Câu 3. Trong hai chất protein C và protein S, điều kiện nào tại gan bắt buộc cần cho quá trình tổng hợp chúng?', 'Câu 1. Chưa đầy đủ vì ngoài các chất ức chế serin protease (nhóm 1 như AT III), máu không đông nhờ: (a) đặc tính bề mặt nội mô lành (trơn nhẵn, tích điện âm/glycocalyx đẩy yếu tố đông máu và tiểu cầu, tiết PGI₂); (b) dòng máu chảy liên tục pha loãng các yếu tố vừa hoạt hóa cục bộ và đưa về gan thải trừ; (c) hệ thống ức chế nhóm 2 (protein C – thrombomodulin – protein S).
Câu 2. Thrombomodulin nằm trên tế bào nội mô, là đồng yếu tố giúp thrombin hoạt hóa protein C (đồng thời gắn thrombin làm mất khả năng gây đông). Protein C (zymogen của serin protease) khi hoạt hóa sẽ thoái hóa yếu tố Va và VIIIa. Protein S là đồng yếu tố hỗ trợ protein C bất hoạt Va và VIIIa.
Câu 3. Cả protein C và protein S đều được tổng hợp tại tế bào gan với sự có mặt của vitamin K.
Dễ nhầm – Nghĩ vitamin K chỉ liên quan đến các yếu tố gây đông (II, VII, IX, X) mà quên protein C và S cũng phụ thuộc vitamin K.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 10–11; sách/Bai-07-Sinh-ly-mau.md, dòng 696–724; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, mục 3.2 (bảng 4).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-009 · Vì sao máu bình thường lưu thông trong lòng mạch không đông');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-010 · Đọc bảng xét nghiệm đông máu theo giai đoạn', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc bảng']::text[], 'Bảng kết quả giả lập thăm dò đông máu ở hai bệnh nhân (P và Q):
| Xét nghiệm | Bệnh nhân P | Bệnh nhân Q | Khoảng tham chiếu (handout) |
|---|---|---|---|
| Số lượng tiểu cầu (G/L) | 220 | 240 | 150–300 |
| PT (giây) | 12,5 | 21,0 | 11–13 |
| aPTT (giây) | 64,0 | 31,0 | 27–35 |
| Fibrinogen (g/L) | 3,1 | 3,0 | 2–5 |
(Chú thích: PT là thời gian prothrombin; aPTT là thời gian thromboplastin từng phần hoạt hóa.)
Câu 1. Mỗi bệnh nhân P và Q đang có bất thường ở con đường đông máu nào (nội sinh, ngoại sinh hay đường chung)? Dữ kiện nào cho thấy điều đó?
Câu 2. Nêu các yếu tố đông máu điển hình có thể thiếu hụt phù hợp với kết quả của P và của Q.
Câu 3. Vì sao kết quả tiểu cầu bình thường ở cả hai không loại trừ rối loạn chảy máu?', 'Câu 1. Bệnh nhân P bất thường con đường nội sinh (aPTT kéo dài 64,0 giây > 35 giây, trong khi PT và fibrinogen bình thường). Bệnh nhân Q bất thường con đường ngoại sinh (PT kéo dài 21,0 giây > 13 giây, trong khi aPTT và fibrinogen bình thường).
Câu 2. Ở P: nghĩ tới thiếu hụt các yếu tố đường nội sinh như VIII (hemophilia A), IX (hemophilia B) hoặc XI, XII (hoặc có kháng đông nội sinh/heparin). Ở Q: nghĩ tới thiếu yếu tố VII (đường ngoại sinh) hoặc giai đoạn sớm của thiếu vitamin K (do VII có T½ rất ngắn 4–7 giờ).
Câu 3. Quá trình cầm máu gồm cả nút tiểu cầu và đông máu huyết tương. Tiểu cầu bình thường chỉ gợi ý số lượng tiểu cầu đủ, chưa đánh giá được mạng lưới fibrin do đông máu huyết tương tạo ra (và cũng chưa loại trừ rối loạn chức năng tiểu cầu).
Dễ nhầm – Nhầm xét nghiệm PT (đường ngoại sinh) với aPTT (đường nội sinh).
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 7–8, 12; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, bảng 6. Số liệu P, Q là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-010 · Đọc bảng xét nghiệm đông máu theo giai đoạn');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-011 · Vai trò phản hồi dương của thrombin và yếu tố XIIIa', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Chuỗi nguyên nhân']::text[], 'Khi prothrombinase chuyển prothrombin (II) thành thrombin (IIa), thrombin không chỉ tác động lên fibrinogen (I). Xét hai tình huống giả lập:
- Tình huống 1: Không còn ion Ca²⁺ tự do trong mẫu máu.
- Tình huống 2: Thiếu hụt riêng yếu tố XIII (yếu tố ổn định fibrin).
Câu 1. Mô tả chuỗi biến đổi từ fibrinogen (I) → fibrin đơn phân → fibrin polyme → fibrin không hòa tan bền vững.
Câu 2. Ở Tình huống 1 (mất Ca²⁺), phản ứng tạo prothrombinase và hoạt hóa XIIIa bị ảnh hưởng như thế nào?
Câu 3. Ở Tình huống 2 (thiếu XIII), cục máu đông ban đầu có hình thành không và chất lượng cục máu khác bình thường ở điểm nào?', 'Câu 1. Thrombin cắt fibrinogen (I) tạo fibrin đơn phân (monome) kèm fibrinopeptid A và B → các đơn phân tự trùng hợp thành fibrin polyme → yếu tố XIIIa (được thrombin hoạt hóa, cần Ca²⁺) tạo liên kết chéo giúp chuyển thành fibrin không hòa tan bền vững.
Câu 2. Ion Ca²⁺ (yếu tố IV) cần cho cả các phức hợp hoạt hóa ở đường nội sinh, ngoại sinh, phức hợp prothrombinase (Xa + Va + Ca²⁺ + PL) và bước XIIIa ổn định fibrin. Do đó mất Ca²⁺ tự do sẽ chặn quá trình đông máu (đó cũng là nguyên lý của các chất chống đông ống nghiệm như citrat, oxalat, EDTA).
Câu 3. Cục máu vẫn có thể hình thành tới mức fibrin polyme nhờ thrombin, nhưng thiếu XIIIa làm mạng lưới không được gắn chéo bền vững nên dễ tan/kém ổn định.
Dễ nhầm – Nghĩ rằng cứ có thrombin cắt fibrinogen là mặc nhiên tạo được cục máu đông bền vững mà không cần yếu tố XIIIa và Ca²⁺.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 3, 7–8; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, mục 2.2.2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-011 · Vai trò phản hồi dương của thrombin và yếu tố XIIIa');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-012 · So sánh cơ chế đông máu trong ống thủy tinh và ống tráng silicon', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Giải thích cơ chế']::text[], 'Sinh viên cho hai phần máu vừa lấy (không pha thuốc chống đông) vào hai loại ống khác nhau:
- Ống 1: Ống thủy tinh thường.
- Ống 2: Ống đã được tráng silicon ở mặt trong.
Câu 1. Trong ống nghiệm không có mô tổn thương giải phóng yếu tố tổ chức (TF), máu đông theo con đường nào (nội sinh hay ngoại sinh)?
Câu 2. So sánh thời gian đông máu tương đối giữa Ống 1 và Ống 2 và giải thích cơ chế.
Câu 3. Nếu thêm natri citrat đúng tỷ lệ vào Ống 1, máu không đông do cơ chế nào?', 'Câu 1. Máu đông theo con đường nội sinh vì trong ống nghiệm không có yếu tố tổ chức (TF) của mô tổn thương để khởi phát đường ngoại sinh.
Câu 2. Máu trong Ống 1 (thủy tinh) đông nhanh hơn Ống 2 (tráng silicon). Bề mặt thủy tinh tích điện âm kích thích trực tiếp các yếu tố tiếp xúc (như XII) và làm vỡ/hoạt hóa tiểu cầu. Lớp tráng silicon ngăn bề mặt tiếp xúc tích điện âm này nên kéo dài thời gian đông máu rất lâu.
Câu 3. Natri citrat kết hợp làm mất ion Ca²⁺ tự do trong máu (tạo calci citrat), mà Ca²⁺ bắt buộc cần cho các phức hợp hoạt hóa đông máu nên máu không đông.
Dễ nhầm – Nghĩ rằng máu để ngoài không khí luôn đông qua con đường ngoại sinh.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 8 và 11; sách/Bai-07-Sinh-ly-mau.md, dòng 744–748 (mục 7.6.2); LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, mục 2.2.1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-012 · So sánh cơ chế đông máu trong ống thủy tinh và ống tráng silicon');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-013 · So sánh hai thuốc chống đông heparin và warfarin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'So sánh']::text[], 'Bảng đối chiếu khuyết ô trích từ slide LEC 4 trang 12:
| Tính chất | Heparin | Warfarin (dẫn xuất coumarin) |
|---|---|---|
| Nơi tác dụng | ? (1) | Chỉ in vivo |
| Khởi đầu tác dụng | Nhanh | ? (2) |
| Chất chống độc | Protamin | ? (3) |
| Dùng cho phụ nữ có thai | ? (4) | Không được sử dụng |
| Xét nghiệm theo dõi | aPTT | ? (5) |
Câu 1. Điền đúng nội dung vào (1)–(5).
Câu 2. Giải thích vì sao warfarin không có tác dụng chống đông in vitro (trong ống nghiệm) còn heparin lại dùng được cả in vivo lẫn in vitro.
Câu 3. Vì sao warfarin chống chỉ định ở phụ nữ có thai còn heparin được sử dụng?', 'Câu 1. (1) Cả in vivo và in vitro. (2) Chậm. (3) Vitamin K. (4) Được sử dụng. (5) PT (INR).
Câu 2. Heparin gắn và hoạt hóa trực tiếp antithrombin III có sẵn trong huyết tương nên bất hoạt ngay IIa, Xa, IXa cả trong cơ thể lẫn trong ống nghiệm. Ngược lại, warfarin phải tác động tại gan (ức chế cạnh tranh với vitamin K để giảm tổng hợp yếu tố II, VII, IX, X mới) nên hoàn toàn vô tác dụng khi máu đã tách ra ống nghiệm.
Câu 3. Warfarin là phân tử nhỏ tan trong lipid nên đi qua nhau thai, gây nguy cơ bất thường/chảy máu cho thai. Heparin là chất trùng hợp lớn, mang điện âm nên không qua được nhau thai.
Dễ nhầm – Nhầm xét nghiệm theo dõi giữa hai thuốc (theo dõi warfarin bằng aPTT hoặc heparin bằng INR).
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 12; sách/Bai-07-Sinh-ly-mau.md, dòng 730–738.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-013 · So sánh hai thuốc chống đông heparin và warfarin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-014 · Vì sao co cục máu đông gắn với chức năng tiểu cầu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Giải thích cơ chế']::text[], 'Sau khi đông máu trong ống nghiệm khoảng 20–60 phút, một mẫu máu bình thường co nhỏ cục máu đông lại và ép tiết ra dịch màu vàng nhạt.
Ở một mẫu bệnh lý giả lập có số lượng tiểu cầu giảm nặng (15 G/L), cục máu đông hình thành nhưng không co lại sau nhiều giờ.
Câu 1. Dịch màu vàng nhạt tiết ra khi cục máu co lại gọi là huyết thanh hay huyết tương? Khác nhau cơ bản với thành phần còn lại ở điểm nào?
Câu 2. Giải thích cơ chế vì sao mẫu giảm tiểu cầu nặng lại không co cục máu đông.
Câu 3. Trong máu lưu thông bình thường, nút tiểu cầu ban đầu đảm bảo cầm máu ở loại mạch nào và vì sao vẫn cần đông máu huyết tương gia cố?', 'Câu 1. Gọi là huyết thanh. Khác biệt cơ bản là huyết thanh không còn fibrinogen (và đã mất các yếu tố bị tiêu thụ như I, II, V, VIII, XIII), nên huyết thanh không tự đông lại được nữa; còn huyết tương vẫn còn fibrinogen và các yếu tố đông máu.
Câu 2. Co cục máu đông phụ thuộc vào tiểu cầu: sau khi được thrombin và Ca²⁺ kích hoạt, protein co rút thrombosthenin (actomyosin) làm co các chân giả tiểu cầu bám vào sợi fibrin để kéo chặt mạng lưới. Khi giảm tiểu cầu quá nặng, lực co rút không đủ nên cục máu không co.
Câu 3. Theo slide LEC 4 trang 6, nút tiểu cầu ban đầu chỉ đảm bảo cầm máu tạm thời ở những mạch máu nhỏ. Để bịt chắc vết thương và ngăn chảy lại, cần đông máu huyết tương tạo mạng lưới fibrin không hòa tan gia cố.
Dễ nhầm – Gọi lẫn dịch tách từ ống máu đã đông (huyết thanh) là huyết tương.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 5–6, 8; sách/Bai-07-Sinh-ly-mau.md, dòng 670–676.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-014 · Vì sao co cục máu đông gắn với chức năng tiểu cầu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-015 · Cầu nối giữa đường ngoại sinh và nội sinh (VIIa–TF → IX)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Đọc sơ đồ']::text[], 'Trong sơ đồ đông máu huyết tương ở LEC 4 trang 8, có một mũi tên đỏ đậm đi từ phức hợp VIIa–TF (đường ngoại sinh) sang hoạt hóa yếu tố IX thành IXa (đường nội sinh).
Câu 1. Mũi tên này cho thấy hai con đường nội sinh và ngoại sinh có hoàn toàn tách rời nhau trong cơ thể sống (in vivo) không? Giải thích.
Câu 2. Nếu một người thiếu yếu tố VIII (hemophilia A), tại sao vẫn xảy ra chảy máu nặng dù đường ngoại sinh (VIIa–TF → Xa) vẫn còn nguyên vẹn?
Câu 3. Khi máu tiếp xúc với mặt dưới nội mạc bị tổn thương, yếu tố nào ở con đường nội sinh được hoạt hóa sớm cùng với kallikrein và HMWK?', 'Câu 1. Không hoàn toàn tách rời. Phức hợp VIIa–TF ở đường ngoại sinh không chỉ hoạt hóa trực tiếp X thành Xa mà còn hoạt hóa yếu tố IX thành IXa, liên kết chặt chẽ với nhánh khuếch đại của đường nội sinh.
Câu 2. Mặc dù VIIa–TF khởi phát tạo một lượng nhỏ Xa và thrombin ban đầu, nhưng để duy trì và khuếch đại đủ lượng thrombin tạo mạng lưới fibrin vững chắc (đặc biệt nhờ phức hợp IXa–VIIIa–Ca²⁺–PL hoạt hóa X mạnh mẽ), cơ thể vẫn cần cả yếu tố VIII và IX. Thiếu VIII làm khâu khuếch đại bị đứt gãy.
Câu 3. Yếu tố XII (Hageman) được hoạt hóa thành XIIa khi tiếp xúc bề mặt tích điện âm/dưới nội mạc cùng prekallikrein (PK) và kininogen trọng lượng phân tử cao (HMWK).
Dễ nhầm – Cho rằng đường nội sinh và đường ngoại sinh hoạt động như hai hệ thống độc lập hoàn toàn trong cơ thể.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 8; sách/Bai-07-Sinh-ly-mau.md, dòng 656–666 (mục 7.3.3).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-015 · Cầu nối giữa đường ngoại sinh và nội sinh (VIIa–TF → IX)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-016 · Phân biệt ba nhóm yếu tố khi bảo quản huyết tương lưu trữ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Phân tích']::text[], 'Bảng sau tổng hợp độ ổn định trong huyết tương lưu trữ của hai yếu tố trích từ LEC 4 trang 8:
- Nhóm A (gồm XI, XII, prekallikrein, HMWK): ổn định tốt.
- Nhóm B (gồm II, VII, IX, X): ổn định tốt.
- Nhóm C (gồm I, V, VIII, XIII): trong đó V và VIII mất hoạt tính trong huyết tương lưu trữ.
Câu 1. Dựa vào đặc tính trên, nếu cần đánh giá chính xác hoạt tính yếu tố V và VIII thì bệnh phẩm huyết tương cần được xử lý/bảo quản ra sao về mặt thời gian?
Câu 2. Trong bốn yếu tố của Nhóm B (II, VII, IX, X), những yếu tố nào còn tồn tại trong huyết thanh sau khi đông máu đã kết thúc?
Câu 3. Vì sao các yếu tố Nhóm A lại không bị ảnh hưởng khi sử dụng thuốc kháng vitamin K?', 'Câu 1. Yếu tố V và VIII là các yếu tố không bền, dễ mất hoạt tính khi để lâu. Do đó huyết tương cần được tách, vận chuyển nhanh và/hoặc thực hiện xét nghiệm sớm (nếu lưu trữ phải cấp đông đúng quy trình chuyên môn thay vì để lâu ở nhiệt độ thường).
Câu 2. Theo slide LEC 4 trang 8, trừ yếu tố II (bị tiêu thụ để tạo thrombin), ba yếu tố VII, IX và X còn mặt trong huyết thanh.
Câu 3. Các yếu tố Nhóm tiếp xúc (XI, XII, prekallikrein, kininogen) không phụ thuộc vào vitamin K khi tổng hợp ở gan và cũng không phụ thuộc Ca²⁺ trong quá trình hoạt hóa.
Dễ nhầm – Cho rằng mọi yếu tố đông máu trong huyết tương đều có độ bền lưu trữ như nhau.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 8.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-016 · Phân biệt ba nhóm yếu tố khi bảo quản huyết tương lưu trữ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-017 · So sánh hai giả thuyết kéo dài cả PT lẫn aPTT', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'So sánh giả thuyết']::text[], 'Một tình huống giả lập ghi nhận kết quả xét nghiệm đông máu: PT kéo dài rõ, aPTT kéo dài rõ, số lượng tiểu cầu giảm nhẹ.
Hai sinh viên đưa ra hai giả thuyết:
- Giả thuyết 1: Thiếu hụt đơn độc yếu tố VIII (hemophilia A).
- Giả thuyết 2: Thiếu vitamin K nặng hoặc bệnh lý giảm tổng hợp ở gan ảnh hưởng cả đường nội sinh, ngoại sinh và đường chung (hoặc rối loạn tiêu thụ nhiều yếu tố).
Câu 1. Dựa vào sơ đồ đông máu (LEC 4, trang 8), vì sao Giả thuyết 1 không giải thích được toàn bộ bảng kết quả?
Câu 2. Chỉ ra các yếu tố đông máu nằm ở vị trí có thể làm kéo dài đồng thời cả PT và aPTT.
Câu 3. Nêu thêm hai xét nghiệm cần bổ sung để phân biệt giữa thiếu vitamin K/giảm tổng hợp gan với đông máu rải rác trong lòng mạch (DIC).', 'Câu 1. Yếu tố VIII chỉ thuộc con đường nội sinh (phức hợp IXa–VIIIa). Thiếu đơn độc yếu tố VIII làm kéo dài aPTT nhưng không làm kéo dài PT (đường ngoại sinh vẫn bình thường) và không gây giảm tiểu cầu.
Câu 2. Kéo dài cả PT lẫn aPTT xảy ra khi giảm yếu tố ở con đường chung (X, V, II, I/fibrinogen) hoặc giảm đồng thời nhiều yếu tố của cả hai đường (như thiếu vitamin K làm giảm II, VII, IX, X; suy gan nặng giảm hầu hết yếu tố; hoặc tiêu thụ trong DIC).
Câu 3. Cần bổ sung định lượng fibrinogen và D-dimer (hoặc nghiệm pháp đánh giá tiêu sợi huyết như Von Kaulla/nghiệm pháp rượu), đồng thời đánh giá diễn biến số lượng tiểu cầu. Trong DIC thường có fibrinogen giảm kèm D-dimer tăng mạnh do vừa tạo vừa tiêu fibrin lan tỏa.
Dễ nhầm – Chỉ dựa vào một xét nghiệm aPTT kéo dài mà không nhìn chéo sang PT và tiểu cầu.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 7–9; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, bảng 6; sách/Bai-07-Sinh-ly-mau.md, dòng 752–784. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-017 · So sánh hai giả thuyết kéo dài cả PT lẫn aPTT');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-018 · Đính chính mô tả sai về cơ chế của dicoumarin và vitamin K', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Phân tích sai số']::text[], 'Trong một bản ghi chép, sinh viên chép lại ngắn gọn từ slide LEC 4 trang 11: ''Dicoumarin ức chế tổng hợp vitamin K, nên uống vào là máu loãng ngay lập tức giống heparin.''
Câu 1. Chỉ ra hai điểm sai trong câu ghi chép trên (về cơ chế và về tốc độ khởi phát).
Câu 2. Giải thích vì sao dù thuốc đã ức chế enzym ở gan ngay sau khi uống, tác dụng chống đông của warfarin/dicoumarin vẫn cần chờ nhiều giờ đến vài ngày mới rõ.
Câu 3. Liên hệ bảng T½ (trang 7), yếu tố đông máu nào trong nhóm phụ thuộc vitamin K giảm sớm nhất và yếu tố nào giảm chậm nhất?', 'Câu 1. Hai điểm sai: (1) Dicoumarin/warfarin không ức chế tổng hợp vitamin K — thuốc ức chế cạnh tranh với vitamin K tại gan (cản trở enzym khử vitamin K), làm gan không tổng hợp được dạng hoạt động của các yếu tố II, VII, IX, X; (2) Thuốc không có tác dụng ngay lập tức như heparin mà khởi phát chậm.
Câu 2. Thuốc chỉ ngăn gan tạo thêm yếu tố mới có hoạt tính chứ không bất hoạt các yếu tố II, VII, IX, X đã lưu hành sẵn trong máu. Phải chờ các yếu tố cũ tiêu thụ/phân hủy dần theo thời gian bán hủy của chúng thì tác dụng chống đông mới bộc lộ.
Câu 3. Theo bảng trang 7, yếu tố VII (T½ = 4–7 giờ) giảm sớm nhất; yếu tố II/prothrombin (T½ = 3 ngày) giảm chậm nhất (IX là 24 giờ, X là 2 ngày).
Dễ nhầm – Nhầm lẫn giữa ''ức chế tổng hợp vitamin K'' với ''đối kháng/ức chế cạnh tranh vitamin K tại gan''.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 7, 11–12; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, mục 4.2 (hộp đính chính slide 22–23); sách/Bai-07-Sinh-ly-mau.md, dòng 738.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-018 · Đính chính mô tả sai về cơ chế của dicoumarin và vitamin K');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-019 · Dự đoán hệ quả khi thay đổi đơn lẻ thành phần nội mô', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Dự đoán thay đổi']::text[], 'Xét ba kịch bản giả lập tại một đoạn mạch máu, mỗi kịch bản chỉ làm suy giảm duy nhất một hàng rào sinh lý:
- Kịch bản 1: Mất chức năng thrombomodulin trên màng tế bào nội mô.
- Kịch bản 2: Mất lớp nội mô lành, bộc lộ trực tiếp collagen dưới nội mạc.
- Kịch bản 3: Dòng máu bị ứ trệ nặng (chậm hẳn tốc độ lưu thông) trong một đoạn tĩnh mạch.
Câu 1. Dự đoán xu hướng thay đổi cán cân đông máu (tăng đông hay giảm đông) và cơ chế trực tiếp ở từng kịch bản.
Câu 2. Ở Kịch bản 1, hai đồng yếu tố đông máu nào sẽ không còn được bất hoạt hiệu quả qua hệ protein C?
Câu 3. Ở Kịch bản 2, nêu tên hai phân tử cầu nối/thụ thể giúp tiểu cầu bám dính ngay bước đầu vào collagen.', 'Câu 1. Cả ba kịch bản đều làm cán cân lệch về phía tăng đông (nguy cơ hình thành huyết khối). Kịch bản 1: thrombin không được gắn/bất hoạt bởi thrombomodulin và không kích hoạt được protein C để phanh lại quá trình đông. Kịch bản 2: mất bề mặt trơn nhẵn/điện tích âm/PGI₂, đồng thời bộc lộ collagen gây bám dính tiểu cầu và hoạt hóa đường nội sinh. Kịch bản 3: các yếu tố đông máu vừa hoạt hóa cục bộ không được pha loãng và đưa về gan thải trừ kịp thời.
Câu 2. Hai đồng yếu tố Va và VIIIa (theo slide LEC 4 trang 11).
Câu 3. Yếu tố von Willebrand (vWF) và thụ thể GPIb trên màng tiểu cầu (theo slide LEC 4 trang 6).
Dễ nhầm – Nghĩ rằng huyết khối chỉ do tăng nồng độ các yếu tố đông máu trong huyết tương mà bỏ qua vai trò nội mô và dòng chảy.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 6, 9–11; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, mục 3.2–3.3. Ba kịch bản là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-019 · Dự đoán hệ quả khi thay đổi đơn lẻ thành phần nội mô');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L04-020 · Nhận diện giới hạn khi chỉ dùng một xét nghiệm sàng lọc', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC04', 'Nhận diện giới hạn']::text[], 'Một mẫu giả lập có kết quả: PT = 12,0 giây (bình thường), aPTT = 30,0 giây (bình thường), số lượng tiểu cầu = 250 G/L (bình thường), nhưng người đó vẫn dễ xuất huyết sau chấn thương nhẹ.
Câu 1. Dựa vào phạm vi thăm dò của PT, aPTT và số lượng tiểu cầu, nêu ít nhất ba khiếm khuyết trong cơ chế cầm máu vẫn có thể bị bỏ sót bởi bộ ba xét nghiệm trên.
Câu 2. Giải thích vì sao một bất thường chất lượng tiểu cầu (dù số lượng bình thường) lại không làm thay đổi PT và aPTT.
Câu 3. Nêu một xét nghiệm trong tài liệu học phần hỗ trợ khảo sát giai đoạn cầm máu ban đầu hoặc giai đoạn tạo fibrin cuối cùng (sau khi có thrombin).', 'Câu 1. Ba nhóm có thể bị bỏ sót: (1) bất thường thành mạch (ví dụ viêm mạch, dị dạng/sức bền mao mạch giảm); (2) rối loạn chức năng tiểu cầu (ví dụ bất thường kết dính vWF/GPIb hoặc giảm giải phóng/ngưng tập); (3) thiếu yếu tố ổn định fibrin (XIII) hoặc tăng tiêu sợi huyết (ngoài ra thể nhẹ của thiếu VIII/IX đôi khi cũng có aPTT chưa vượt ngưỡng).
Câu 2. PT và aPTT đo thời gian tạo cục đông fibrin trong huyết tương đã tách tế bào (có bổ sung phospholipid thuốc thử), nên không khảo sát trực tiếp chức năng kết dính, giải phóng hay ngưng tập của tiểu cầu.
Câu 3. Hỗ trợ cầm máu ban đầu: thời gian máu chảy (TS), dấu hiệu dây thắt, co cục máu đông (hoặc đo ngưng tập tiểu cầu). Hỗ trợ đánh giá giai đoạn cuối tạo fibrin: thời gian thrombin (TT) và định lượng fibrinogen (hoặc D-dimer/Von Kaulla nếu nghi tiêu sợi huyết).
Dễ nhầm – Kết luận ''hệ thống cầm máu hoàn toàn bình thường'' chỉ vì PT, aPTT và số lượng tiểu cầu nằm trong khoảng tham chiếu.
Nguồn cho câu 1–3 – LEC 4. Sinh lý đông cầm máu.pdf, trang 6–9; LEC4_Handout_Sinh_Ly_Dong_Cam_Mau.docx, bảng 6; sách/Chuong-8-Huyet-hoc.md, dòng 3045–3100. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L04-020 · Nhận diện giới hạn khi chỉ dùng một xét nghiệm sàng lọc');

-- --- LEC05 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-001 · Phân biệt xuất huyết nội và xuất huyết ngoại', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Phân loại']::text[], 'Bảng mô tả bốn tình huống chảy máu giả lập:
| Tình huống | Biểu hiện quan sát được |
|---|---|
| 1 | Vết bầm tím dưới da sau va đập, da không rách |
| 2 | Chảy máu mũi nhỏ ra ngoài lỗ mũi |
| 3 | Máu đọng trong ổ bụng sau chấn thương kín |
| 4 | Vết cắt sâu ở cẳng tay làm máu chảy ra ngoài |
Câu 1. Nêu định nghĩa xuất huyết theo bài giảng LEC 5.
Câu 2. Xếp mỗi tình huống 1–4 vào nhóm xuất huyết nội hay xuất huyết ngoại.
Câu 3. Giải thích vì sao tình huống 1 vẫn được xếp là xuất huyết nội dù nhìn thấy màu tím từ bên ngoài.', 'Câu 1. Xuất huyết là hiện tượng máu thoát ra khỏi thành mạch (lòng mạch).
Câu 2. Xuất huyết nội: tình huống 1 và 3. Xuất huyết ngoại: tình huống 2 và 4.
Câu 3. Vì máu chỉ thoát ra khỏi mạch máu dưới da và đọng lại trong mô (không chảy ra khỏi bề mặt cơ thể). Việc nhìn thấy màu tím qua da chỉ là do lớp da mỏng cho phép quan sát ổ máu đọng bên dưới.
Dễ nhầm – Xếp vết bầm tím dưới da vào xuất huyết ngoại chỉ vì quan sát được bằng mắt thường.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 3; LEC5_Handout_Co_che_xuat_huyet.docx, mục 01. Bốn tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-001 · Phân biệt xuất huyết nội và xuất huyết ngoại');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-002 · Tính thể tích máu tuần hoàn theo cân nặng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Tính toán']::text[], 'Theo bài giảng LEC 5 (trang 3), lượng máu trong tuần hoàn ước tính:
- Người lớn: 70–80 mL/kg cân nặng.
- Trẻ em: 80–90 mL/kg cân nặng.
Giả sử tính toán cho hai đối tượng giả lập:
| Đối tượng | Cân nặng (kg) | Hệ số ước tính dùng để tính (mL/kg) |
|---|---|---|
| Người lớn A | 60 | 75 |
| Trẻ em B | 20 | 85 |
Câu 1. Tính thể tích máu tuần hoàn ước tính (đơn vị mL và L) của A và B.
Câu 2. Nếu cả A và B cùng mất nhanh 400 mL máu, tính tỷ lệ phần trăm thể tích máu bị mất ở từng người.
Câu 3. Vì sao cùng một lượng máu mất tuyệt đối (400 mL) nhưng mức độ nguy hiểm ở B lại cao hơn A rất nhiều?', 'Câu 1. Người lớn A: 60 kg × 75 mL/kg = 4.500 mL (= 4,5 L). Trẻ em B: 20 kg × 85 mL/kg = 1.700 mL (= 1,7 L).
Câu 2. Tỷ lệ mất máu (%) = (Thể tích máu mất / Thể tích máu ban đầu) × 100.
Người lớn A: (400 / 4.500) × 100 ≈ 8,9%. Trẻ em B: (400 / 1.700) × 100 ≈ 23,5%.
Đơn vị mL ở tử số và mẫu số triệt tiêu.
Câu 3. Vì thể tích máu nền của trẻ em B nhỏ hơn nhiều. Cùng mất 400 mL nhưng A mới mất khoảng 8,9% (mức độ I, < 15%), còn B đã mất khoảng 23,5% (tương đương mức độ II theo tỷ lệ 15–30%).
Dễ nhầm – Chỉ dựa vào số mL máu mất mà không quy đổi sang tỷ lệ phần trăm trên thể tích máu ban đầu.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 3–4, 6; LEC5_Handout_Co_che_xuat_huyet.docx, mục 02. Dữ kiện A, B là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-002 · Tính thể tích máu tuần hoàn theo cân nặng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-003 · Phân loại bốn mức độ mất máu theo thể tích', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Đọc bảng']::text[], 'Với người trưởng thành có thể tích máu nền 5.000 mL (5 L), bài giảng LEC 5 chia xuất huyết thành 4 mức độ theo tỷ lệ và thể tích máu mất.
Bảng dưới ghi lượng máu mất giả lập của bốn trường hợp:
| Trường hợp | Thể tích máu mất (mL) |
|---|---|
| I | 500 |
| II | 1.200 |
| III | 1.750 |
| IV | 2.250 |
Câu 1. Tính tỷ lệ % thể tích máu mất của từng trường hợp so với nền 5.000 mL.
Câu 2. Xếp mỗi trường hợp vào đúng mức độ I, II, III hay IV theo bài LEC 5.
Câu 3. Nêu nguyên tắc xử trí tóm tắt tương ứng từng mức độ I–IV trên slide LEC 5.', 'Câu 1. Công thức: % mất = (mL mất / 5.000) × 100.
I: 500 / 5.000 × 100 = 10%. II: 1.200 / 5.000 × 100 = 24%. III: 1.750 / 5.000 × 100 = 35%. IV: 2.250 / 5.000 × 100 = 45%.
Câu 2. Theo mốc slide (dưới 15%, 15–30%, 30–40%, trên 40%): I = độ I (10% < 15%); II = độ II (24%); III = độ III (35%); IV = độ IV (45% > 40%).
Câu 3. Nguyên tắc theo slide LEC 5 trang 5–9: Độ I: chưa cần thiết phải bù dịch. Độ II: bù dịch nhưng chưa cần truyền máu. Độ III: cần bù dịch và truyền máu. Độ IV: cần bù dịch và truyền máu cấp cứu.
Dễ nhầm – Nhầm ranh giới 15% (750 mL), 30% (1.500 mL) và 40% (2.000 mL) ở nền 5 L.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 4–9. Bốn trường hợp là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-003 · Phân loại bốn mức độ mất máu theo thể tích');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-004 · Nhận diện dấu hiệu điển hình của xuất huyết mức độ II', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Đọc số liệu']::text[], 'Một tình huống giả lập sau chấn thương ghi nhận: nhịp tim 112 lần/phút, nhịp thở 22 lần/phút, huyết áp 110/90 mmHg, da bắt đầu nhợt và lạnh, pH máu bình thường.
Câu 1. Tính hiệu áp (khoảng cách giữa huyết áp tâm thu và tâm trương) và so sánh với giá trị tham khảo thường gặp (120/80 mmHg → hiệu áp 40 mmHg).
Câu 2. Đối chiếu các dấu hiệu trên với bảng phân loại mức độ mất máu trong bài LEC 5 (trang 4–9) để xác định mức độ gợi ý.
Câu 3. Ở mức độ này, vì sao pH máu vẫn còn bình thường?', 'Câu 1. Hiệu áp = 110 − 90 = 20 mmHg. So với mức tham khảo 40 mmHg (120 − 80), hiệu áp bị thu hẹp đi một nửa (giảm 20 mmHg).
Câu 2. Mức độ II (tương ứng mất 15–30% thể tích tuần hoàn, khoảng 750–1.500 mL): nhịp tim 100–120 lần/phút (ở đây 112), hô hấp 20–24 lần/phút (ở đây 22), thu hẹp hiệu áp, da bắt đầu nhợt lạnh và pH máu còn bình thường.
Câu 3. Ở độ II, cơ chế bù của hệ tuần hoàn (tăng nhịp tim, co mạch ngoại vi) còn giữ được tưới máu tương đối cho mô nên chưa xuất hiện tình trạng nhiễm acid chuyển hóa rõ như độ III–IV.
Dễ nhầm – Nghĩ rằng huyết áp tâm thu chưa tụt thấp dưới 90 mmHg nghĩa là chưa mất máu đáng kể.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 6–7; LEC5_Handout_Co_che_xuat_huyet.docx, mục 02–03. Dữ kiện là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-004 · Nhận diện dấu hiệu điển hình của xuất huyết mức độ II');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-005 · Phân biệt xuất huyết cấp tính và mạn tính', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Phân biệt']::text[], 'Slide LEC 5 trang 10 phân loại xuất huyết theo diễn biến thành hai loại: cấp tính và mạn tính.
Xét hai tình huống giả lập:
- Tình huống X: Rách một động mạch lớn ở đùi do vật sắc nhọn, mất máu nhanh và nhiều.
- Tình huống Y: Tổn thương mạch máu nhỏ đường tiêu hóa gây mất máu rỉ rả từng ít một trong nhiều tháng.
Câu 1. Xếp X và Y vào đúng nhóm cấp tính hay mạn tính.
Câu 2. Nêu điểm khác nhau về kích thước mạch máu thường gặp giữa hai nhóm theo slide LEC 5 trang 10.
Câu 3. Hậu quả nổi bật trước mắt của X (lên huyết động) khác hậu quả lâu dài của Y (lên dòng hồng cầu và sắt) như thế nào?', 'Câu 1. Tình huống X là xuất huyết cấp tính. Tình huống Y là xuất huyết mạn tính.
Câu 2. Theo slide LEC 5 trang 10: xuất huyết cấp tính thường do tổn thương các mạch máu lớn (nhanh, nhiều); xuất huyết mạn tính thường do tổn thương mạch máu nhỏ (ít một, lâu dài).
Câu 3. Ở X, mất máu nhanh làm giảm thể tích tuần hoàn và máu về tim ngay lập tức, gây nguy cơ sốc mất máu cấp. Ở Y, cơ thể kịp bù phần dịch nhưng mất hồng cầu kéo dài làm cạn kho sắt và gây thiếu máu thiếu sắt mạn tính.
Dễ nhầm – Cho rằng xuất huyết mạn tính luôn ít nguy hiểm nên không gây thiếu máu nặng.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 10; LEC5_Handout_Co_che_xuat_huyet.docx, mục 01. Hai tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-005 · Phân biệt xuất huyết cấp tính và mạn tính');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-006 · Ba nhóm chấn thương gây tổn thương mạch máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Phân loại']::text[], 'Bài giảng LEC 5 trang 11 liệt kê ba loại chấn thương thường gây xuất huyết: (1) chà sát da, (2) tổn thương mô do vật sắc nhọn, (3) đụng dập.
Câu 1. Nêu vị trí/mức độ mạch máu dễ bị tổn thương ở từng loại chấn thương (1), (2) và (3).
Câu 2. Một người bị tai nạn có miệng vết đâm rất nhỏ ở da nhưng vẫn có nguy cơ mất máu lớn. Giải thích lý do.
Câu 3. Trong chấn thương đụng dập kín, không thấy vết rách da có loại trừ được xuất huyết hay không?', 'Câu 1. Chà sát da làm đứt các mạch nhỏ nông dưới da (rỉ máu bề mặt). Vật sắc nhọn có thể xuyên sâu cắt đứt mạch máu lớn bên trong. Đụng dập do lực ép/va đập làm vỡ mạch dưới da hoặc trong tạng.
Câu 2. Vì vật sắc nhọn có thể xuyên sâu làm tổn thương các mạch máu lớn bên dưới dù miệng vết thương ngoài da nhỏ, gây xuất huyết nội ồ ạt hoặc chảy máu khó thấy từ bên ngoài.
Câu 3. Không loại trừ được. Chấn thương đụng dập kín vẫn có thể làm vỡ mạch dưới da (bầm tím, tụ máu cơ) hoặc vỡ tạng đặc gây xuất huyết nội trong ổ bụng mà da vẫn nguyên vẹn.
Dễ nhầm – Đánh giá lượng máu mất chỉ dựa vào độ rộng của vết rách da bên ngoài.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 11; LEC5_Handout_Co_che_xuat_huyet.docx, mục 04.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-006 · Ba nhóm chấn thương gây tổn thương mạch máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-007 · Phân loại nguyên nhân bệnh lý theo ba vị trí quanh mạch máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Phân loại']::text[], 'Slide LEC 5 trang 12–13 chia nguyên nhân bệnh lý gây xuất huyết thành ba nhóm vị trí: trong lòng mạch, vách mạch và bên ngoài mạch.
Danh sách gồm: giảm tiểu cầu, viêm mạch, khối u xâm lấn, tăng huyết áp, dị dạng mạch, hemophilia A/B, ổ áp xe sát mạch.
Câu 1. Xếp đủ bảy nguyên nhân trên vào đúng ba nhóm vị trí.
Câu 2. Trong nhóm giảm tiểu cầu, nêu ba cơ chế bệnh sinh chính được ghi trên slide LEC 5 trang 12.
Câu 3. Với giảm/bất thường yếu tố đông máu, phân biệt ví dụ nguyên phát và ví dụ thứ phát theo slide trang 12.', 'Câu 1. Trong lòng mạch: giảm tiểu cầu, hemophilia A/B, tăng huyết áp. Vách mạch: dị dạng mạch, viêm mạch. Bên ngoài mạch: ổ áp xe sát mạch, khối u xâm lấn.
Câu 2. Ba cơ chế giảm tiểu cầu theo slide: (1) tăng phá hủy; (2) tăng tiêu thụ; (3) giảm sản xuất tiểu cầu.
Câu 3. Nguyên phát: di truyền như hemophilia A, B (thiếu VIII, IX). Thứ phát: có các chất kháng đông xuất hiện trong máu.
Dễ nhầm – Xếp tăng huyết áp vào nhóm ''bên ngoài mạch'' hoặc bỏ sót vai trò của viêm mạch/dị dạng mạch.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12–13.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-007 · Phân loại nguyên nhân bệnh lý theo ba vị trí quanh mạch máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-008 · Nhận diện ba cơ chế gây giảm số lượng tiểu cầu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Đọc bảng']::text[], 'Bảng mô tả ba tình huống giả lập đều có số lượng tiểu cầu máu ngoại vi giảm:
| Tình huống | Cơ chế mô tả |
|---|---|
| A | Tủy xương giảm sinh mẫu tiểu cầu (kèm giảm hồng cầu và bạch cầu) |
| B | Tự kháng thể bám lên tiểu cầu khiến đại thực bào ở lách loại bỏ nhanh |
| C | Hình thành nhiều vi huyết khối lan tỏa làm cạn cả tiểu cầu và yếu tố đông máu |
Câu 1. Gọi tên đúng cơ chế giảm tiểu cầu ở A, B và C (giảm sản xuất, tăng phá hủy hay tăng tiêu thụ).
Câu 2. Trong tình huống C, vì sao người bệnh có thể vừa bị tắc mạch vi thể vừa bị chảy máu?
Câu 3. Tình huống nào phù hợp với suy tủy xương và tình huống nào phù hợp với giảm tiểu cầu miễn dịch nguyên phát?', 'Câu 1. A: giảm sản xuất tiểu cầu. B: tăng phá hủy tiểu cầu. C: tăng tiêu thụ tiểu cầu.
Câu 2. Trong C (ví dụ đông máu rải rác trong lòng mạch – DIC), đông máu hoạt hóa lan tỏa tạo nhiều vi huyết khối (tắc vi mạch), đồng thời tiêu hao hết tiểu cầu và các yếu tố đông máu nên không còn đủ để cầm máu ở nơi tổn thương (chảy máu).
Câu 3. A phù hợp với suy tủy xương; B phù hợp với giảm tiểu cầu miễn dịch nguyên phát.
Dễ nhầm – Nghĩ rằng mọi trường hợp giảm tiểu cầu đều do tủy xương ngừng sản xuất.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12; LEC5_Handout_Co_che_xuat_huyet.docx, mục 05; sách/Chuong-8-Huyet-hoc.md, dòng 843, 1027. Ba tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-008 · Nhận diện ba cơ chế gây giảm số lượng tiểu cầu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-009 · So sánh kiểu xuất huyết do giảm tiểu cầu và do hemophilia', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'So sánh']::text[], 'Bảng đối chiếu hai hồ sơ giả lập có rối loạn chảy máu:
| Đặc điểm | Hồ sơ 1 | Hồ sơ 2 |
|---|---|---|
| Vị trí chảy máu nổi bật | Chấm xuất huyết dưới da, chảy máu mũi, lợi | Tụ máu trong cơ, chảy máu khớp gối lặp lại |
| Số lượng tiểu cầu | Giảm (35 G/L) | Bình thường (240 G/L) |
| PT (giây, TC 11–13) | 12,2 | 12,4 |
| aPTT (giây, TC 27–35) | 30,5 | 62,0 |
Câu 1. Dựa vào bằng chứng trong bảng, phân biệt cơ chế gây xuất huyết ở Hồ sơ 1 và Hồ sơ 2.
Câu 2. Giải thích vì sao Hồ sơ 1 hay chảy máu nông sớm ở da/niêm mạc còn Hồ sơ 2 hay tụ máu sâu và có thể chảy lại sau vận động.
Câu 3. Ở Hồ sơ 2, cặp yếu tố đông máu nào cần nghĩ đến đầu tiên trong hai thể hemophilia thường gặp?', 'Câu 1. Hồ sơ 1 gợi ý rối loạn cầm máu ban đầu do giảm tiểu cầu (PLT 35 G/L, PT và aPTT bình thường). Hồ sơ 2 gợi ý rối loạn đông máu huyết tương đường nội sinh (PLT bình thường, PT bình thường, aPTT kéo dài 62,0 giây > 35 giây).
Câu 2. Thiếu tiểu cầu (Hồ sơ 1) làm các tổn thương mao mạch nhỏ ở da/niêm mạc khó hình thành nút tiểu cầu bịt kín ngay từ đầu. Thiếu yếu tố đông máu nội sinh (Hồ sơ 2) vẫn có nút tiểu cầu ban đầu nhưng không tạo đủ thrombin và mạng lưới fibrin gia cố nên cục máu kém bền, dễ chảy muộn hoặc tái phát ở cơ, khớp.
Câu 3. Yếu tố VIII (hemophilia A) và yếu tố IX (hemophilia B). Muốn phân biệt chắc chắn giữa hai thể cần định lượng hoạt tính từng yếu tố.
Dễ nhầm – Nghĩ rằng chỉ cần tiểu cầu bình thường thì không thể bị chảy máu nặng.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12; LEC5_Handout_Co_che_xuat_huyet.docx, mục 05; sách/Chuong-8-Huyet-hoc.md, dòng 1051–1070 và 1220–1260. Dữ liệu hai hồ sơ là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-009 · So sánh kiểu xuất huyết do giảm tiểu cầu và do hemophilia');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-010 · Chuỗi cơ chế từ mất máu đến dấu hiệu sốc mất máu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Chuỗi nguyên nhân']::text[], 'Một tình huống giả lập mất khoảng 35% thể tích tuần hoàn cấp tính ghi nhận: mạch nhanh, huyết áp tụt, da lạnh nhợt, thở nhanh, tri giác lơ mơ, pH máu giảm và urê máu tăng.
Câu 1. Xếp tình huống này vào đúng mức độ mất máu theo bài LEC 5 (trang 7–8).
Câu 2. Giải thích chuỗi cơ chế từ giảm thể tích máu → thể tích nhát bóp → nhịp tim và da lạnh nhợt.
Câu 3. Nêu cơ chế giải thích đồng thời ba dấu hiệu ở độ III: (a) pH máu giảm; (b) urê máu tăng; (c) tri giác xấu đi.', 'Câu 1. Mất khoảng 35% thể tích máu tương ứng mức độ III (30–40%, khoảng 1.500–2.000 mL ở người 5 L).
Câu 2. Mất máu → giảm lượng máu tĩnh mạch về tim → giảm thể tích nhát bóp → giảm cung lượng tim và kích thích phản xạ giao cảm (tăng nhịp tim để bù cung lượng, co mạch ngoại vi ưu tiên máu cho tim và não). Co mạch da làm da lạnh và nhợt.
Câu 3. (a) Thiếu oxy mô làm tăng chuyển hóa yếm khí tạo acid lactic → nhiễm acid chuyển hóa, pH giảm (và thở nhanh để thải CO₂ bù trừ); (b) giảm tưới máu thận làm giảm lọc cầu thận → ứ lại urê trong máu (nặng hơn ở độ IV có thể vô niệu); (c) giảm tưới máu não khiến tế bào thần kinh thiếu oxy → tri giác xấu đi (bồn chồn, lơ mơ).
Dễ nhầm – Nhầm nhiễm acid chuyển hóa do thiếu oxy mô với nguyên nhân do thận hoặc hô hấp đơn thuần.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 7–9; LEC5_Handout_Co_che_xuat_huyet.docx, mục 03. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-010 · Chuỗi cơ chế từ mất máu đến dấu hiệu sốc mất máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-011 · Tính bù trừ nhịp tim khi thể tích nhát bóp giảm', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Tính toán']::text[], 'Giả sử cung lượng tim (CO) được tính bằng công thức: CO = Nhịp tim (HR) × Thể tích nhát bóp (SV).
Ở trạng thái nền bình thường, một người giả lập có HR = 75 lần/phút và SV = 64 mL/nhịp.
Sau khi mất máu cấp mức độ II, SV giảm xuống còn 40 mL/nhịp.
Câu 1. Tính cung lượng tim ban đầu (đơn vị mL/phút và L/phút).
Câu 2. Để giữ nguyên cung lượng tim bằng mức ban đầu, nhịp tim (HR) phải tăng lên bao nhiêu lần/phút?
Câu 3. Kết quả nhịp tim vừa tính khớp với đặc điểm của mức độ mất máu nào trên slide LEC 5?', 'Câu 1. CO ban đầu = 75 × 64 = 4.800 mL/phút (= 4,8 L/phút).
Câu 2. HR cần đạt = CO / SV mới = 4.800 / 40 = 120 lần/phút.
Câu 3. Nhịp tim 120 lần/phút nằm ở cận trên của khoảng 100–120 lần/phút đặc trưng cho xuất huyết mức độ II theo slide LEC 5 trang 6. Điều này minh họa cơ chế bù trừ bằng tăng nhịp tim khi thể tích nhát bóp giảm.
Dễ nhầm – Quên đổi đơn vị từ mL/phút sang L/phút hoặc cho rằng cơ thể chỉ dựa vào tăng nhịp tim mà không có co mạch ngoại vi.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 6; LEC5_Handout_Co_che_xuat_huyet.docx, mục 03. Các số HR, SV là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-011 · Tính bù trừ nhịp tim khi thể tích nhát bóp giảm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-012 · Xuất huyết do viêm mạch dù tiểu cầu và đông máu bình thường', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Giải thích cơ chế']::text[], 'Một tình huống giả lập ghi nhận ban xuất huyết dạng chấm/nốt ở hai chân, kèm kết quả: số lượng tiểu cầu 260 G/L (bình thường), PT 12,1 giây (bình thường), aPTT 30,0 giây (bình thường).
Câu 1. Vì sao có thể loại trừ giả thuyết giảm số lượng tiểu cầu và rối loạn đông máu huyết tương thường gặp (như hemophilia)?
Câu 2. Dựa vào phân loại nguyên nhân bệnh lý của LEC 5 (trang 13), nhóm vị trí nào cần được nghĩ tới tiếp theo?
Câu 3. Nêu cơ chế vì sao viêm mạch có thể gây xuất huyết dưới da ngay cả khi tiểu cầu và yếu tố đông máu vẫn bình thường.', 'Câu 1. Số lượng tiểu cầu bình thường (260 G/L) loại trừ giảm số lượng tiểu cầu. PT và aPTT đều bình thường gợi ý chưa thấy rối loạn rõ của các yếu tố đông máu huyết tương đường nội sinh, ngoại sinh hay đường chung (tuy chưa loại trừ hoàn toàn rối loạn chức năng tiểu cầu hay thiếu yếu tố XIII).
Câu 2. Nhóm nguyên nhân tại vách mạch (viêm mạch hoặc dị dạng mạch).
Câu 3. Trong viêm mạch, phản ứng viêm làm tổn thương trực tiếp thành mạch nhỏ, tăng tính thấm hoặc làm vỡ vách mạch, khiến hồng cầu thoát ra mô gây ban xuất huyết dù tiểu cầu và yếu tố đông máu trong lòng mạch vẫn đủ.
Dễ nhầm – Nhìn thấy ban xuất huyết chấm/nốt là mặc nhiên kết luận giảm tiểu cầu mà quên kiểm tra thành mạch.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12–13; LEC5_Handout_Co_che_xuat_huyet.docx, mục 04. Dữ liệu xét nghiệm là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-012 · Xuất huyết do viêm mạch dù tiểu cầu và đông máu bình thường');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-013 · Xuất huyết do tác động từ bên ngoài thành mạch', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Giải thích cơ chế']::text[], 'Hai trường hợp giả lập có xét nghiệm đông cầm máu bình thường hoàn toàn nhưng vẫn xảy ra chảy máu nặng tại một cơ quan nội tạng:
- Trường hợp 1: Một ổ áp xe lớn nằm sát thành mạch máu.
- Trường hợp 2: Một khối u ác tính phát triển sát động mạch lớn.
Câu 1. Xếp hai trường hợp vào đúng nhóm nguyên nhân bệnh lý của LEC 5 trang 13.
Câu 2. Giải thích cơ chế phá vỡ thành mạch ở từng trường hợp (áp xe và khối u).
Câu 3. Điểm khác nhau về nguyên nhân gốc giữa hai trường hợp này với hemophilia là gì?', 'Câu 1. Cả hai đều thuộc nhóm ''thay đổi bên ngoài mạch'' (áp xe, u).
Câu 2. Ở Trường hợp 1, quá trình viêm hoại tử của ổ áp xe lan ra phá hủy dần vách mạch lân cận. Ở Trường hợp 2, khối u xâm lấn ăn mòn thành mạch. Khi thủng xuyên thành mạch, máu thoát ra mô hoặc vào khoang cơ quan rỗng.
Câu 3. Hemophilia là rối loạn ''trong lòng mạch'' (thiếu yếu tố đông máu toàn thân, có xu hướng chảy máu ở nhiều vị trí sau chấn thương nhẹ). Áp xe/u là tổn thương cơ học – viêm cục bộ từ ''bên ngoài mạch'', các yếu tố cầm máu trong lòng mạch vẫn bình thường.
Dễ nhầm – Luôn tìm kiếm bệnh lý đông máu toàn thân mà bỏ qua nguyên nhân ăn mòn mạch khu trú.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12–13; LEC5_Handout_Co_che_xuat_huyet.docx, mục 04. Hai trường hợp là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-013 · Xuất huyết do tác động từ bên ngoài thành mạch');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-014 · Đối chiếu cơ chế xuất huyết do heparin trên slide LEC 5', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Liên hệ kiến thức']::text[], 'Slide LEC 5 trang 14 nêu heparin là một nguyên nhân xuất huyết do dùng thuốc, thông qua việc gắn với antithrombin ức chế các yếu tố IIa, Xa, XIIa.
Câu 1. Giải thích chuỗi cơ chế từ việc ức chế Xa và IIa đến việc dễ chảy máu.
Câu 2. Nếu bệnh nhân đang dùng heparin không phân đoạn (UFH) liều điều trị, xét nghiệm nào trong bộ PT, aPTT và số lượng tiểu cầu thường kéo dài trực tiếp?
Câu 3. Ngoài ức chế yếu tố đông máu, heparin còn có một tác dụng không mong muốn nào trên tiểu cầu cần cảnh giác (theo LEC 6)?', 'Câu 1. Heparin gắn antithrombin (AT III) làm tăng mạnh khả năng bất hoạt Xa (giảm chuyển prothrombin thành thrombin) và IIa/thrombin (giảm chuyển fibrinogen thành fibrin). Ít fibrin khiến nút tiểu cầu không được gia cố bền vững → tăng nguy cơ xuất huyết.
Câu 2. aPTT thường kéo dài (phản ánh tác dụng ức chế mạnh lên đường nội sinh và đường chung).
Câu 3. Giảm tiểu cầu do heparin (theo LEC 6 trang 6), là tác dụng không mong muốn cần theo dõi vì có thể gây rối loạn cầm máu nghiêm trọng.
Dễ nhầm – Nghĩ rằng heparin tự mình cắt trực tiếp yếu tố đông máu mà không cần trung gian antithrombin.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 14; LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 5–6; LEC5_Handout_Co_che_xuat_huyet.docx, mục 06.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-014 · Đối chiếu cơ chế xuất huyết do heparin trên slide LEC 5');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-015 · Phân biệt xuất huyết mạn do mất máu rỉ rả với tăng huyết áp', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'So sánh']::text[], 'Xét hai tình huống giả lập đều thuộc nhóm bệnh lý nội khoa liên quan đến thành mạch/áp lực máu:
- Tình huống 1: Tăng huyết áp kéo dài không được kiểm soát, xảy ra xuất huyết não đột ngột.
- Tình huống 2: Viêm loét niêm mạc chảy máu từng ít một trong nhiều tháng.
Câu 1. Xếp hai tình huống vào nhóm cấp tính hay mạn tính và giải thích yếu tố nào trong lòng mạch thúc đẩy xuất huyết ở Tình huống 1.
Câu 2. Vì sao Tình huống 1 có thể gây hậu quả nghiêm trọng nhanh chóng dù tổng thể tích máu mất (tính theo mL) có thể chưa đạt mức độ II (750 mL)?
Câu 3. So sánh hướng thay đổi huyết áp và nhịp tim tức thời nếu mất máu lớn trong ổ bụng so với xuất huyết nội sọ nhỏ.', 'Câu 1. Tình huống 1 là xuất huyết cấp tính (đột ngột, nội tạng/não); áp lực trong lòng mạch tăng cao kéo dài làm thành các động mạch nhỏ trong não chịu sức căng lớn, dễ tổn thương và vỡ. Tình huống 2 là xuất huyết mạn tính.
Câu 2. Vì hộp sọ là khoang kín và mô não rất nhạy cảm với chèn ép, thiếu oxy. Một ổ xuất huyết nhỏ trong não (dù chưa tới 750 mL) đã có thể gây nguy hiểm nghiêm trọng tới chức năng thần kinh và tính mạng, khác với đánh giá sốc mất máu thuần túy theo % thể tích.
Câu 3. Mất máu lớn trong ổ bụng gây giảm thể tích tuần hoàn → tăng nhịp tim, hiệu áp hẹp và tụt huyết áp (ở độ III–IV). Xuất huyết não nhỏ không làm giảm mạnh thể tích tuần hoàn toàn thân nên thường không gây biểu hiện sốc giảm thể tích điển hình.
Dễ nhầm – Áp dụng máy móc bảng phân độ thể tích mất máu (750–2.000 mL) để đánh giá mức nguy hiểm của xuất huyết ở khoang kín như não.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 4–9, 10, 12; LEC5_Handout_Co_che_xuat_huyet.docx, mục 01, 04. Hai tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-015 · Phân biệt xuất huyết mạn do mất máu rỉ rả với tăng huyết áp');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-016 · Phân tích hai mốc 15% và 30% trên người thể trạng nhỏ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Tính toán']::text[], 'Một người trưởng thành giả lập nặng 48 kg (lấy hệ số máu 75 mL/kg). Giả sử mất nhanh 1.080 mL máu.
Câu 1. Tính thể tích máu ban đầu ước tính của người này.
Câu 2. Nếu sinh viên dùng thẳng mốc ''750–1.500 mL = mức độ II'' của bảng người 5 L mà không tính tỷ lệ %, sinh viên xếp người này vào độ mấy?
Câu 3. Tính tỷ lệ % thể tích máu mất thực tế trên thể tích máu ban đầu và kiểm tra xem có chạm ranh giới mức độ III (30%) hay không.', 'Câu 1. Thể tích máu ban đầu = 48 kg × 75 mL/kg = 3.600 mL (= 3,6 L).
Câu 2. Theo mốc mL cố định (750–1.500 mL), 1.080 mL rơi vào khoảng mức độ II.
Câu 3. Tỷ lệ % thực tế = (1.080 / 3.600) × 100 = 30%. Mức 30% đã chạm đúng ranh giới giữa mức độ II (15–30%) và mức độ III (30–40%). Với người thể trạng nhỏ, bảng số mL cố định của nền 5 L có thể đánh giá thấp mức độ mất máu.
Dễ nhầm – Nhớ thuộc lòng số 750/1.500/2.000 mL mà quên rằng chúng chỉ đúng với người có thể tích máu nền khoảng 5 L.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 3–7; LEC5_Handout_Co_che_xuat_huyet.docx, mục 02. Số liệu 48 kg và 1.080 mL là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-016 · Phân tích hai mốc 15% và 30% trên người thể trạng nhỏ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-017 · Đối chiếu mâu thuẫn về NSAID giữa LEC 5 và LEC 6', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Phân tích sai số']::text[], 'Đọc hai trích dẫn từ hai bài giảng trong cùng học phần S2.3:
- Trích dẫn A (slide LEC 5, trang 14): ''Thuốc chống viêm Non-Steroid: tăng kết tập tiểu cầu, tăng tạo cục máu đông → giảm tiểu cầu và yếu tố đông máu do tăng sử dụng.''
- Trích dẫn B (slide LEC 6, trang 3–4): ''Aspirin ức chế COX tiểu cầu, giảm thromboxan A₂ → giảm sự kết dính tiểu cầu, tăng thời gian chảy máu.''
Câu 1. Hai trích dẫn trên mâu thuẫn nhau ở điểm cơ chế cốt lõi nào?
Câu 2. Theo kiến thức chuẩn được đối chiếu trong LEC 6 và handout LEC 5, cơ chế nào giải thích đúng việc aspirin và nhiều NSAID thông dụng gây dễ chảy máu?
Câu 3. Nếu một người đang dùng aspirin có số lượng tiểu cầu, PT và aPTT đều bình thường, hãy giải thích giới hạn của bộ xét nghiệm này.', 'Câu 1. Mâu thuẫn ở chiều tác động lên tiểu cầu: Trích dẫn A nói NSAID làm *tăng* kết tập và tiêu thụ tiểu cầu/yếu tố đông máu; Trích dẫn B nói aspirin *giảm* kết tập tiểu cầu do ức chế COX-1 làm giảm tổng hợp thromboxan A₂ (TXA₂).
Câu 2. Cơ chế chuẩn là Trích dẫn B: aspirin (và nhiều NSAID như ibuprofen ở mức độ có hồi phục) ức chế enzym COX-1 của tiểu cầu, làm giảm tạo TXA₂ nên tiểu cầu kết tập kém, khó tạo nút cầm máu ban đầu và kéo dài thời gian chảy máu. Không nên nhầm với cơ chế tiêu thụ tiểu cầu/yếu tố đông máu trong DIC.
Câu 3. Aspirin làm rối loạn *chức năng* tiểu cầu chứ không làm giảm *số lượng* tiểu cầu và không ức chế trực tiếp các yếu tố đông máu huyết tương; do đó PLT, PT và aPTT vẫn có thể bình thường dù người bệnh dễ chảy máu hơn.
Dễ nhầm – Ghi nhớ nguyên văn câu sai trên slide LEC 5 trang 14 mà không đối chiếu chéo với bài dược lý LEC 6.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 14; LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 3–4; LEC5_Handout_Co_che_xuat_huyet.docx, mục 06 (hộp đối chiếu slide 14).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-017 · Đối chiếu mâu thuẫn về NSAID giữa LEC 5 và LEC 6');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-018 · So sánh ba giả thuyết xuất huyết qua bảng xét nghiệm tổng hợp', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'So sánh giả thuyết']::text[], 'Bảng kết quả giả lập ở một bệnh nhân xuất huyết toàn thân:
| Chỉ số | Kết quả | Khoảng tham chiếu (handout) |
|---|---|---|
| Số lượng tiểu cầu (G/L) | 52 | 150–300 |
| PT (giây) | 22,5 | 11–13 |
| aPTT (giây) | 58,0 | 27–35 |
| Fibrinogen (g/L) | 0,9 | 2–5 |
| D-dimer | Tăng rất cao | Bình thường (thấp) |
Ba giả thuyết được đưa ra:
- Giả thuyết 1: Giảm tiểu cầu miễn dịch đơn thuần.
- Giả thuyết 2: Hemophilia A.
- Giả thuyết 3: Tăng tiêu thụ do đông máu rải rác trong lòng mạch (DIC).
Câu 1. Giả thuyết nào phù hợp nhất với toàn bộ bảng kết quả? Giải thích bằng từng chỉ số.
Câu 2. Loại trừ Giả thuyết 1 và Giả thuyết 2 bằng ít nhất hai dữ kiện cụ thể cho mỗi giả thuyết.
Câu 3. Tại sao ở Giả thuyết 3, cơ thể lại có đồng thời fibrinogen giảm và D-dimer tăng rất cao?', 'Câu 1. Giả thuyết 3 (DIC — cơ chế tăng tiêu thụ) phù hợp nhất: đồng thời giảm tiểu cầu (52 G/L), kéo dài cả PT (22,5 giây) và aPTT (58,0 giây), giảm fibrinogen (0,9 g/L) và D-dimer tăng rất cao.
Câu 2. Loại Giả thuyết 1 (giảm tiểu cầu đơn thuần): không giải thích được PT, aPTT kéo dài, fibrinogen giảm và D-dimer tăng cao. Loại Giả thuyết 2 (hemophilia A): không giải thích được tiểu cầu giảm, PT kéo dài, fibrinogen giảm sâu và D-dimer tăng cao (hemophilia A điển hình chỉ kéo dài aPTT đơn độc).
Câu 3. Trong DIC, quá trình đông máu diễn ra lan tỏa làm tiêu thụ mạnh fibrinogen để tạo hàng loạt cục fibrin (khiến fibrinogen máu tụt). Song song, hệ tiêu sợi huyết phản ứng phân giải các mạng fibrin đã liên kết chéo đó, tạo ra lượng lớn D-dimer.
Dễ nhầm – Nhìn tiểu cầu 52 G/L rồi dừng lại ở chẩn đoán giảm tiểu cầu đơn thuần mà bỏ sót bức tranh đông máu tiêu thụ.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12; LEC5_Handout_Co_che_xuat_huyet.docx, mục 05; LEC7_Handout_Bao_quan_benh_pham.docx, mục 04 (fibrinogen và D-dimer). Bảng số liệu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-018 · So sánh ba giả thuyết xuất huyết qua bảng xét nghiệm tổng hợp');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-019 · Nhận diện giới hạn khi kết luận mức độ mất máu lúc mới bù trừ', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Nhận diện giới hạn']::text[], 'Một tình huống giả lập sau tai nạn giao thông (người lớn) ghi nhận tại một thời điểm duy nhất: huyết áp 118/82 mmHg, nhịp tim 96 lần/phút, nhịp thở 18 lần/phút, không thấy vết rách da lớn. Một sinh viên kết luận ngay: ''Huyết áp bình thường và không chảy máu ngoài nên chắc chắn chỉ mất máu độ I, không cần theo dõi thêm.''
Câu 1. Nêu ít nhất hai điểm chưa chặt chẽ (dữ kiện còn thiếu hoặc giới hạn) trong kết luận trên.
Câu 2. Liên hệ với cơ chế co mạch bù trừ (LEC 5 handout), vì sao huyết áp tâm thu bình thường tại một thời điểm chưa bảo đảm an toàn?
Câu 3. Nếu người này thực tế bị chấn thương kín gây vỡ lách và tiếp tục chảy máu, những dấu hiệu nào sẽ thay đổi theo hướng chuyển sang độ II rồi độ III?', 'Câu 1. Hai giới hạn lớn: (1) Không thấy vết rách da không loại trừ xuất huyết nội (ví dụ chấn thương đụng dập vỡ tạng trong ổ bụng); (2) Một lần đo dấu hiệu sinh tồn duy nhất khi cơ thể còn bù trừ chưa phản ánh tốc độ mất máu đang tiếp diễn — cần theo dõi lặp lại mạch, huyết áp, nhịp thở, tri giác, lượng nước tiểu và pH/thông số tưới máu.
Câu 2. Khi mất máu, phản xạ giao cảm làm tăng nhịp tim và co mạch ngoại vi để ưu tiên giữ huyết áp động mạch tạm thời (có thể thấy hiệu áp hơi hẹp: 118 − 82 = 36 mmHg). Khi cơ chế bù mất đi, huyết áp có thể tụt nhanh.
Câu 3. Chuyển sang độ II: nhịp tim 100–120 lần/phút, nhịp thở 20–24 lần/phút, hiệu áp hẹp rõ, da bắt đầu nhợt lạnh. Sang độ III: tụt huyết áp, mạch và nhịp thở tăng hơn nữa, da lạnh nhiều, tri giác xấu đi, toan chuyển hóa (pH giảm) và tăng urê máu.
Dễ nhầm – Xem huyết áp tâm thu bình thường là bằng chứng loại trừ hoàn toàn xuất huyết nội đang tiến triển.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 3, 5–8, 11; LEC5_Handout_Co_che_xuat_huyet.docx, mục 02–03. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-019 · Nhận diện giới hạn khi kết luận mức độ mất máu lúc mới bù trừ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L05-020 · Dự đoán hệ quả nếu thay đổi một mắt xích cầm máu', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC05', 'Dự đoán thay đổi']::text[], 'Xét một tình huống giả lập: bệnh nhân có số lượng tiểu cầu 20 G/L, PT và aPTT bình thường, chảy máu lợi rỉ rả. So sánh hai kịch bản can thiệp sai hướng (giả định thay đổi đơn lẻ):
- Kịch bản 1: Dùng thêm thuốc ức chế yếu tố đông máu đường huyết tương (heparin).
- Kịch bản 2: Dùng thêm thuốc chống kết tập tiểu cầu (aspirin).
Câu 1. Dự đoán xu hướng chảy máu ở Kịch bản 1 và Kịch bản 2; giải thích theo đích tác động của từng thuốc.
Câu 2. So sánh cơ chế làm nặng chảy máu giữa Kịch bản 1 và Kịch bản 2 (khâu cầm máu nào bị tấn công thêm?).
Câu 3. Tại sao ngay cả một vết thương nhỏ ở người này cũng cần đánh giá đủ cả ba thành phần: thành mạch, tiểu cầu và đông máu huyết tương?', 'Câu 1. Cả hai kịch bản đều làm nguy cơ chảy máu nặng lên rõ rệt. Kịch bản 1: heparin tăng hoạt tính antithrombin, ức chế Xa và IIa làm giảm tạo fibrin gia cố lên nút tiểu cầu vốn đã yếu. Kịch bản 2: aspirin ức chế COX-1 làm giảm TXA₂, làm tê liệt thêm chức năng kết tập của số ít tiểu cầu còn lại (20 G/L).
Câu 2. Kịch bản 1 đánh vào khâu đông máu huyết tương (lưới fibrin bảo vệ phía sau) trong khi nút tiểu cầu ban đầu đã thiếu hụt. Kịch bản 2 đánh chồng lên đúng khâu cầm máu ban đầu (chức năng của lượng tiểu cầu ít ỏi còn lại).
Câu 3. Quá trình cầm máu cần phối hợp đồng bộ cả ba thành phần (thành mạch, tiểu cầu và các yếu tố đông máu huyết tương). Khi một thành phần đã suy giảm nặng, bất kỳ yếu tố nào làm tổn thương thêm thành phần đó hoặc các thành phần hỗ trợ còn lại đều làm mất khả năng cầm máu.
Dễ nhầm – Tách rời hoàn toàn nút tiểu cầu và đông máu huyết tương khi suy luận nguy cơ xuất huyết.
Nguồn cho câu 1–3 – LEC 5. Nguyên nhân và cơ chế bệnh sinh của xuất huyết.pdf, trang 12, 14; LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 3–5; LEC5_Handout_Co_che_xuat_huyet.docx, mục 05–06. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L05-020 · Dự đoán hệ quả nếu thay đổi một mắt xích cầm máu');

-- --- LEC06 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-001 · Tính tan, hấp thu và vai trò của vitamin K', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Đọc bảng']::text[], 'Bảng sau tóm tắt hai nhóm vitamin K theo slide LEC 6 trang 1–2:
| Nhóm vitamin K | Tính tan | Điều kiện hấp thu vào máu |
|---|---|---|
| Vitamin K tự nhiên (từ thực vật, vi sinh vật) | Tan trong dầu | Cần có mặt acid mật |
| Vitamin K₃ (muối natri tổng hợp) | Tan trong nước | Hấp thu trực tiếp vào máu |
Câu 1. Nêu vai trò chính của vitamin K trong quá trình đông máu (liệt kê đủ các yếu tố đông máu liên quan trên slide).
Câu 2. Vì sao người bị tắc mật dễ bị thiếu vitamin K tự nhiên từ thức ăn?
Câu 3. Kể tên ít nhất ba dấu hiệu chảy máu khi thiếu vitamin K được ghi trên slide trang 2.', 'Câu 1. Vitamin K (ở dạng khử) là coenzym giúp gan hoạt hóa các tiền chất của bốn yếu tố đông máu: II (prothrombin), VII, IX và X.
Câu 2. Các vitamin K tự nhiên (K₁, K₂) tan trong dầu nên bắt buộc cần có acid mật để hấp thu qua đường tiêu hóa. Khi tắc mật, acid mật không xuống đủ ruột làm giảm hấp thu vitamin K.
Câu 3. Theo slide LEC 6 trang 2, thiếu vitamin K gây bầm máu dưới da, chảy máu đường tiêu hóa, chảy máu răng miệng, đi tiểu ra máu...
Dễ nhầm – Cho rằng mọi dạng vitamin K đều tan trong dầu và đều cần acid mật để hấp thu.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 1–2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-001 · Tính tan, hấp thu và vai trò của vitamin K');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-002 · Đọc quy tắc đường dùng của calci clorid (CaCl₂)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Slide LEC 6 trang 2 và câu hỏi thảo luận trang 10 nhấn mạnh về calci clorid (CaCl₂):
- Uống 2–4 g/ngày (dùng cách quãng 3–4 ngày rồi nghỉ).
- Tiêm tĩnh mạch khi chảy máu: 20 mL dung dịch 5%. Cấm tiêm bắp.
Câu 1. Vai trò của ion Ca²⁺ (yếu tố IV) trong sơ đồ đông máu trên slide LEC 6 là gì?
Câu 2. Vì sao tuyệt đối cấm tiêm bắp CaCl₂?
Câu 3. Nêu ít nhất hai thuốc làm đông máu toàn thân khác giúp tăng sức kháng mao mạch, giảm tính thấm thành mạch được liệt kê trên slide trang 2.', 'Câu 1. Ion Ca²⁺ là yếu tố cần cho các phản ứng hoạt hóa VIII, IX, X và phức hợp prothrombinase chuyển prothrombin thành thrombin.
Câu 2. Dung dịch CaCl₂ ưu trương gây kích ứng mạnh, co mạch cục bộ và có thể gây hoại tử mô tại chỗ nếu tiêm bắp (slide trang 2 ghi rõ ''Cấm tiêm bắp'').
Câu 3. Các thuốc nêu trên slide gồm carbazochrom, ethamsylat, dobesilat calci và vitamin P (flavonoid).
Dễ nhầm – Nghĩ rằng thuốc tiêm tĩnh mạch được thì cũng có thể tiêm bắp an toàn.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 2 và 10; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, bảng 1 và phụ lục câu 2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-002 · Đọc quy tắc đường dùng của calci clorid (CaCl₂)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-003 · Phân nhóm bốn đích tác dụng của thuốc chống kết dính tiểu cầu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Phân loại']::text[], 'Danh sách các thuốc chống kết dính tiểu cầu trích từ slide LEC 6 trang 3–4: aspirin, clopidogrel, ticlopidin, abciximab, eptifibatid, tirofiban, dipyridamol, cilostazol.
Câu 1. Xếp tám thuốc trên vào đúng bốn nhóm cơ chế đích: (1) ức chế COX-1; (2) ức chế thụ thể ADP; (3) ức chế GPIIb/IIIa; (4) ức chế phosphodiesterase (PDE).
Câu 2. Nhóm thuốc nào trong bốn nhóm trên được nêu dùng đường tiêm trong cấp cứu?
Câu 3. Vì sao aspirin lại kéo dài thời gian chảy máu?', 'Câu 1. (1) Ức chế COX-1: aspirin. (2) Ức chế thụ thể ADP: clopidogrel, ticlopidin. (3) Ức chế GPIIb/IIIa: abciximab, eptifibatid, tirofiban. (4) Ức chế phosphodiesterase: dipyridamol, cilostazol.
Câu 2. Nhóm ức chế GPIIb/IIIa (abciximab, eptifibatid, tirofiban) dùng đường tiêm.
Câu 3. Aspirin ức chế COX-1 của tiểu cầu làm giảm tạo thromboxan A₂, ổn định màng tiểu cầu và hạn chế giải phóng ADP, phospholipid → giảm kết dính tiểu cầu nên kéo dài thời gian chảy máu.
Dễ nhầm – Nhầm lẫn clopidogrel là thuốc ức chế COX-1 giống aspirin (thực tế clopidogrel là tiền thuốc kháng thụ thể ADP).
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 3–4.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-003 · Phân nhóm bốn đích tác dụng của thuốc chống kết dính tiểu cầu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-004 · Nhận diện đặc điểm dược động học và thuốc giải độc của heparin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Đọc số liệu']::text[], 'Sinh viên tóm tắt các đặc điểm chính của heparin từ slide LEC 6 trang 5–6:
- Đường dùng: tiêm dưới da, tiêm tĩnh mạch; không tiêm bắp, không uống.
- Bị phân hủy bởi heparinase, thải trừ qua nước tiểu, không qua rau thai.
- Thuốc giải độc đặc hiệu (antidote): protamin.
Câu 1. Vì sao heparin không dùng được bằng đường uống?
Câu 2. Đặc tính ''không qua rau thai'' của heparin có ý nghĩa gì đối với phụ nữ có thai?
Câu 3. Kể tên ít nhất ba tác dụng không mong muốn của heparin được nêu trên slide trang 6.', 'Câu 1. Heparin không hấp thu và bị phân hủy ở đường tiêu hóa nên phải dùng đường tiêm (dưới da hoặc tĩnh mạch).
Câu 2. Có thể sử dụng cho phụ nữ có thai khi có chỉ định vì thuốc không đi qua nhau thai gây hại trực tiếp cho thai nhi (khác với coumarin/warfarin).
Câu 3. Theo slide LEC 6 trang 6: chảy máu, giảm tiểu cầu, dị ứng, nhức đầu/nôn, nốt đau hoặc hoại tử nếu tiêm dưới da dài ngày, loãng xương (nếu dùng kéo dài > 15.000 đơn vị/ngày) và tăng AST/ALT.
Dễ nhầm – Quên theo dõi số lượng tiểu cầu khi dùng heparin hoặc nhầm vitamin K là thuốc giải độc của heparin.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 5–6.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-004 · Nhận diện đặc điểm dược động học và thuốc giải độc của heparin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-005 · Phân biệt các thuốc kháng Xa và kháng thrombin trực tiếp', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Phân biệt']::text[], 'Slide LEC 6 trang 7 chia các nhóm thuốc chống đông hiện đại thành:
- Kháng thrombin trực tiếp (hirudin, argatroban, dabigatran...)
- Kháng Xa gián tiếp (heparin trọng lượng phân tử thấp, fondaparinux, idraparinux)
- Kháng Xa trực tiếp đường uống (rivaroxaban, apixaban, betrixaban, edoxaban)
Câu 1. Điểm khác nhau cơ bản giữa thuốc kháng Xa *gián tiếp* và thuốc kháng Xa *trực tiếp* là có cần trung gian protein nào hay không?
Câu 2. Phân loại đường dùng (uống hay tiêm) của dabigatran và rivaroxaban.
Câu 3. Theo slide LEC 6 trang 7, nhóm kháng Xa trực tiếp có ưu điểm gì về tương tác enzym chuyển hóa thuốc so với nhóm cũ?', 'Câu 1. Kháng Xa gián tiếp (LMWH, fondaparinux...) tác động gián tiếp qua trung gian antithrombin (AT III). Kháng Xa trực tiếp (rivaroxaban, apixaban...) ức chế trực tiếp yếu tố Xa mà không cần AT III.
Câu 2. Cả dabigatran (kháng thrombin trực tiếp) và rivaroxaban (kháng Xa trực tiếp) đều dùng đường uống.
Câu 3. Ít tương tác với hệ enzym CYP hơn (lưu ý trên slide gốc trang 7 gõ nhầm ''út'' thay cho ''ít'').
Dễ nhầm – Xếp rivaroxaban vào nhóm kháng thrombin trực tiếp giống dabigatran.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 7; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, bảng 5 và bảng P1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-005 · Phân biệt các thuốc kháng Xa và kháng thrombin trực tiếp');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-006 · Cơ chế và chống chỉ định của dẫn xuất coumarin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Dẫn xuất coumarin (warfarin, dicoumarol, acenocoumarol) là nhóm thuốc kháng vitamin K đường uống kinh điển.
Câu 1. Nêu tên enzym bị các thuốc này ức chế cạnh tranh trong chu trình vitamin K tại gan.
Câu 2. Kể tên ít nhất ba chống chỉ định của dẫn xuất coumarin theo slide LEC 6 trang 8.
Câu 3. Trả lời câu hỏi ở slide trang 10: tại sao không dùng dẫn xuất coumarin để chống đông trong ống nghiệm?', 'Câu 1. Enzym vitamin K epoxide reductase (cản trở sự khử vitamin K-epoxid về vitamin K dạng khử hoạt động).
Câu 2. Theo slide LEC 6 trang 8: phụ nữ có thai và cho con bú, tăng huyết áp, viêm tụy cấp, loét dạ dày – tá tràng tiến triển, tai biến mạch máu não và tạng chảy máu.
Câu 3. Vì coumarin chỉ tác động gián tiếp tại gan bằng cách ngăn tổng hợp dạng hoạt động của các yếu tố II, VII, IX, X; nó không tác dụng trực tiếp lên các yếu tố đông máu đã có sẵn trong máu nên hoàn toàn vô tác dụng khi máu đã tách ra ống nghiệm.
Dễ nhầm – Cho rằng coumarin gắn trực tiếp với ion Ca²⁺ như citrat hoặc oxalat.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 7–8, 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-006 · Cơ chế và chống chỉ định của dẫn xuất coumarin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-007 · Nguyên tắc ba nhóm chất chống đông trong phòng thí nghiệm', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Phân loại']::text[], 'Slide LEC 6 trang 9 liệt kê các biện pháp giữ máu không đông trong ống nghiệm (in vitro):
- Tráng ống nghiệm bằng parafin, phim silicon, hoặc dùng ống pyrex.
- Natri oxalat, natri fluorid.
- EDTA, tetracenat.
Câu 1. Mục đích của việc tráng parafin/silicon lòng ống nghiệm là gì?
Câu 2. Các muối oxalat/fluorid và EDTA đều ngăn máu đông bằng cách tác động lên yếu tố đông máu nào?
Câu 3. Điểm khác nhau về cách gắn Ca²⁺ giữa nhóm EDTA và nhóm citrat/oxalat là gì?', 'Câu 1. Giảm vỡ tiểu cầu và hạn chế hoạt hóa tiếp xúc trên thành ống.
Câu 2. Tác động lên ion Ca²⁺ (yếu tố IV) — làm mất Ca²⁺ tự do cần cho các phản ứng đông máu.
Câu 3. EDTA (và tetracenat) tạo phức càng cua (chelat) bền chặt với Ca²⁺. Natri oxalat/fluorid tạo muối/ngăn tác dụng của Ca²⁺ (slide trang 9 ghi ngắn gọn ''Na+ ngăn tác dụng của Ca2+''; bản chất chuẩn là anion oxalat/fluorid kết tủa hoặc giữ Ca²⁺).
Dễ nhầm – Nghĩ rằng các chất chống đông ống nghiệm như EDTA hay oxalat có thể tiêm vào người để điều trị huyết khối.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 9; sách/Bai-07-Sinh-ly-mau.md, dòng 744–748.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-007 · Nguyên tắc ba nhóm chất chống đông trong phòng thí nghiệm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-008 · So sánh nguồn gốc, T½ và đường dùng các thuốc tiêu fibrin', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Đọc bảng']::text[], 'Bảng tóm tắt các thuốc tiêu fibrin trích từ slide LEC 6 trang 9:
| Thuốc | Nguồn gốc | Đặc hiệu với fibrin / T½ | Đường dùng |
|---|---|---|---|
| Streptokinase (SK) | Vi khuẩn Streptococci | Thiếu đặc hiệu (gây tiêu fibrinogen) | Toàn thân |
| Urokinase (UK) | Tổng hợp bởi thận (nước tiểu) | Có tiêu fibrinogen (dùng hạn chế) | — |
| Alteplase (rtPA) | Tổng hợp từ tPA người | T½ ≈ 5 phút | Bolus trước, sau đó truyền liên tục |
| Reteplase | Tổng hợp từ gen | Dài hơn rtPA | Tiêm tĩnh mạch |
| Tenecteplase | Tổng hợp từ gen | Dài hơn rtPA | Bolus tĩnh mạch |
Câu 1. Cơ chế chung của toàn bộ các thuốc trên trong sơ đồ tiêu sợi huyết là chuyển chất nào thành chất nào?
Câu 2. So với streptokinase và urokinase, điểm khác biệt về chọn lọc fibrin của nhóm tPA tái tổ hợp (alteplase, tenecteplase) là gì?
Câu 3. Trong ba thuốc alteplase, reteplase và tenecteplase, thuốc nào có thời gian bán hủy ngắn nhất (~5 phút) nên phải truyền liên tục sau liều bolus?', 'Câu 1. Hoạt hóa plasminogen thành plasmin để làm tan sợi fibrin trong cục máu đông.
Câu 2. Streptokinase và urokinase thiếu đặc hiệu với fibrin nên gây tiêu cả fibrinogen lưu hành trong máu. Nhóm tPA tái tổ hợp (đặc biệt alteplase, tenecteplase) có tính chọn lọc với fibrin tốt hơn.
Câu 3. Alteplase (rtPA) có T½ ngắn nhất (~5 phút), nên dùng bolus tĩnh mạch trước rồi truyền liên tục để duy trì nồng độ.
Dễ nhầm – Nhầm reteplase/tenecteplase có nguồn gốc từ vi khuẩn giống streptokinase.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 9 (lưu ý sửa lỗi gõ ''Retaplase'' thành Reteplase).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-008 · So sánh nguồn gốc, T½ và đường dùng các thuốc tiêu fibrin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-009 · So sánh UFH và LMWH về cấu trúc chuỗi và đích ức chế', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'So sánh']::text[], 'Dựa vào sơ đồ so sánh trên slide LEC 6 trang 6 (cả hai đều có đoạn pentasaccharid gắn antithrombin):
- Heparin không phân đoạn (UFH): dược lực học khó xác định, liều tùy từng bệnh nhân, sinh khả dụng thấp hơn, thời gian tác dụng ngắn.
- Heparin trọng lượng phân tử thấp (LMWH): dược lực học dễ xác định, liều cố định, sinh khả dụng cao hơn, thời gian tác dụng lâu hơn.
Câu 1. So sánh đích ức chế chính (Xa và IIa/thrombin) giữa UFH và LMWH.
Câu 2. Vì sao một bệnh nhân thiếu hụt nặng antithrombin III lại giảm đáp ứng với cả UFH lẫn LMWH?
Câu 3. Khi dùng thuốc chống đông đường tiêm cho phụ nữ mang thai hoặc bệnh nhân cần gây tê tủy sống/ngoài màng cứng, cần lưu ý chống chỉ định nào ở slide trang 6?', 'Câu 1. UFH (chuỗi dài) gắn qua AT III và ức chế cả Xa lẫn IIa/thrombin (cùng IXa, XIa, XIIa). LMWH (chuỗi ngắn hơn) gắn AT III qua đoạn pentasaccharid và ức chế chọn lọc mạnh yếu tố Xa (ít tác động lên thrombin hơn).
Câu 2. Vì cả UFH và LMWH đều là thuốc kháng gián tiếp, bản thân chúng cần gắn vào antithrombin III (AT III) để làm tăng tốc độ bất hoạt yếu tố đông máu. Thiếu nặng AT III làm mất chất trung gian nên thuốc kém hiệu quả.
Câu 3. Slide trang 6 nhấn mạnh: không bao giờ được thực hiện gây tê ngoài màng cứng hoặc gây tê tủy sống trong lúc đang sử dụng phác đồ heparin ở liều điều trị (nguy cơ tụ máu chèn ép tủy). Còn về thai kỳ, heparin không qua nhau thai nên dùng được khi có chỉ định.
Dễ nhầm – Cho rằng LMWH không cần antithrombin III để ức chế yếu tố Xa.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 5–6; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, mục 3.2 (bảng 3).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-009 · So sánh UFH và LMWH về cấu trúc chuỗi và đích ức chế');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-010 · Phân tích tương tác thuốc làm tăng hoặc giảm nồng độ coumarin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Bảng sau tóm tắt ba nhóm tương tác thuốc kinh điển với dẫn xuất coumarin (slide LEC 6, trang 8):
| Nhóm tương tác | Thuốc minh họa |
|---|---|
| Đẩy coumarin khỏi protein huyết tương | Clofibrat, phenylbutazon, sulfamid, tolbutamid |
| Ức chế chuyển hóa coumarin ở gan | Allopurinol, chloramphenicol, cimetidin, diazepam |
| Cảm ứng enzym gan (tăng chuyển hóa coumarin) | Barbiturat, rifampicin |
Câu 1. Trả lời câu hỏi ở slide trang 10: khi dùng đồng thời coumarol và clofibrat, nồng độ coumarol tự do tăng hay giảm? Cần theo dõi xét nghiệm nào và hướng điều chỉnh (tăng hay giảm liều)?
Câu 2. Khi phối hợp warfarin với rifampicin kéo dài, nguy cơ lâm sàng nghiêng về chảy máu hay huyết khối? Giải thích.
Câu 3. Tính chất dược động học nào của coumarin khiến nó đặc biệt nhạy với các thuốc đẩy khỏi protein huyết tương?', 'Câu 1. Clofibrat đẩy coumarol khỏi phức hợp protein huyết tương làm nồng độ dạng tự do hoạt động tăng lên → nguy cơ chảy máu. Cần *giảm liều* coumarol (đáp án B ở slide trang 10) và theo dõi chặt xét nghiệm PT/INR (thời gian Quick/Howell theo slide).
Câu 2. Nghiêng về nguy cơ huyết khối (giảm hiệu lực chống đông). Vì rifampicin cảm ứng enzym gan làm tăng tốc độ chuyển hóa và giảm nồng độ coumarin trong huyết tương.
Câu 3. Coumarin gắn protein huyết tương với tỷ lệ rất cao (slide trang 8). Chỉ cần một tỷ lệ nhỏ bị đẩy ra dạng tự do cũng làm nồng độ thuốc có hoạt tính tăng vọt.
Dễ nhầm – Nghĩ rằng mọi tương tác thuốc với warfarin đều làm tăng nguy cơ chảy máu (quên nhóm cảm ứng enzym như rifampicin, barbiturat).
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 8 và 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-010 · Phân tích tương tác thuốc làm tăng hoặc giảm nồng độ coumarin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-011 · Cơ chế tiền thuốc của clopidogrel và yếu tố chủng tộc', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Slide LEC 6 trang 4 ghi nhận ngắn gọn về clopidogrel và ticlopidin: ''Dạng tiền thuốc, hoạt hóa qua CYP → yếu tố chủng tộc''.
Câu 1. So sánh bản chất ''tiền thuốc'' này với cơ chế tác động trực tiếp lên enzym COX-1 của aspirin.
Câu 2. Vì sao đa hình di truyền của enzym CYP ở gan (liên quan yếu tố chủng tộc) lại ảnh hưởng tới hiệu quả chống kết tập tiểu cầu của clopidogrel?
Câu 3. So sánh đích thụ thể của clopidogrel với abciximab trên màng tiểu cầu.', 'Câu 1. Clopidogrel và ticlopidin không có hoạt tính ngay khi uống mà cần chuyển hóa hoạt hóa qua hệ enzym CYP tại gan thành chất chuyển hóa có tác dụng. Aspirin tác động trực tiếp lên COX-1 của tiểu cầu.
Câu 2. Nếu cá thể (hoặc nhóm chủng tộc) mang kiểu gen giảm hoạt tính enzym CYP chịu trách nhiệm hoạt hóa clopidogrel, lượng chất chuyển hóa có hoạt tính tạo ra thấp hơn → giảm hiệu quả ức chế kết tập tiểu cầu.
Câu 3. Clopidogrel ức chế thụ thể ADP (P2Y₁₂), ngăn sự chiêu mộ và hoạt hóa thêm tiểu cầu. Abciximab là kháng thể đơn dòng ức chế thụ thể GPIIb/IIIa (bước gắn kết cuối cùng tạo cầu nối giữa các tiểu cầu), dùng đường tiêm trong cấp cứu.
Dễ nhầm – Cho rằng clopidogrel có hiệu lực giống hệt nhau ở mọi cá thể bất kể hoạt tính enzym chuyển hóa gan.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 3–4; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, bảng 2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-011 · Cơ chế tiền thuốc của clopidogrel và yếu tố chủng tộc');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-012 · So sánh hai thuốc chống đông uống: warfarin và dabigatran', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'So sánh']::text[], 'Bảng đối chiếu giả lập mô tả hai thuốc chống đông đường uống đều dùng dự phòng huyết khối:
| Tiêu chí | Warfarin (coumarin) | Dabigatran |
|---|---|---|
| Đích tác dụng | Ức chế enzym khử vitamin K ở gan | Ức chế trực tiếp vị trí hoạt động của thrombin |
| Khởi phát tác dụng | Chậm (24–36 giờ sau uống) | Nhanh hơn (không chờ cạn yếu tố cũ) |
| Cần trung gian AT III? | Không | Không |
Câu 1. Giải thích vì sao dabigatran không cần chờ 24–36 giờ như warfarin để tạo tác dụng chống đông.
Câu 2. Nếu so với heparin không phân đoạn (UFH), dabigatran và UFH giống và khác nhau như thế nào khi cùng ức chế thrombin (IIa)?
Câu 3. Xét nghiệm nào thường dùng để theo dõi hiệu quả chỉnh liều warfarin theo slide LEC 6 và handout?', 'Câu 1. Dabigatran gắn trực tiếp và ức chế ngay vị trí hoạt động của thrombin đã có sẵn trong máu. Warfarin chỉ ngăn gan tổng hợp mới yếu tố II, VII, IX, X nên phải chờ các yếu tố đã lưu hành sẵn trong huyết tương tiêu hao dần (24–36 giờ hoặc lâu hơn).
Câu 2. Giống nhau: cả hai đều làm giảm hoạt tính thrombin (IIa), cản trở chuyển fibrinogen thành fibrin. Khác nhau: UFH dùng đường tiêm và ức chế thrombin *gián tiếp* qua trung gian antithrombin III (đồng thời ức chế Xa, IXa...); dabigatran dùng đường uống và ức chế *trực tiếp* thrombin (không cần AT III).
Câu 3. Theo dõi warfarin bằng PT / INR (slide trang 8 nhắc thời gian Quick và thời gian Howell; chuẩn thực hành theo dõi INR).
Dễ nhầm – Nhầm lẫn giữa thuốc kháng thrombin trực tiếp (dabigatran) với kháng thrombin gián tiếp (heparin).
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 5, 7–8; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, bảng 5 và mục 3.4.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-012 · So sánh hai thuốc chống đông uống: warfarin và dabigatran');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-013 · Chống chỉ định và nguy cơ khi dùng thuốc tiêu fibrin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Bảng sau tóm tắt ba tình huống giả lập đều có tắc mạch nhưng có kèm yếu tố nguy cơ:
| Tình huống | Yếu tố kèm theo |
|---|---|
| 1 | Vừa phẫu thuật lớn cách đây 4 ngày |
| 2 | Mới sinh con cách đây 2 ngày |
| 3 | Tăng huyết áp nghiêm trọng chưa kiểm soát |
Câu 1. Theo slide LEC 6 trang 9, cả ba tình huống trên đều rơi vào nhóm chống chỉ định nào của thuốc tiêu fibrin (nêu rõ các mốc ngày trong slide)?
Câu 2. Giải thích cơ chế sinh lý vì sao thuốc tiêu fibrin lại nguy hiểm trong Tình huống 1 và 2.
Câu 3. Ngoài tác dụng làm tan cục máu đông trong tắc mạch, slide trang 9 còn nêu ứng dụng tại chỗ nào của thuốc tiêu fibrin đối với ổ mủ/dịch đọng?', 'Câu 1. Cả ba đều chống chỉ định dùng thuốc tiêu fibrin theo slide trang 9: sau phẫu thuật chưa quá 8 ngày (Tình huống 1 mới 4 ngày); mới đẻ hoặc sảy thai chưa quá 4 ngày (Tình huống 2 mới 2 ngày); cao huyết áp nghiêm trọng (Tình huống 3). Ngoài ra còn chống chỉ định với cầm máu bất thường và cơ địa dị ứng.
Câu 2. Sau phẫu thuật hoặc sau sinh mới vài ngày, cơ thể đang cần mạng lưới fibrin để bịt kín các mạch máu vừa tổn thương. Thuốc tiêu fibrin kích hoạt plasmin làm tan cả các cục máu đông đang làm nhiệm vụ cầm máu bình thường đó, dẫn tới nguy cơ chảy máu ồ ạt.
Câu 3. Slide nêu chỉ định: viêm mủ, đọng máu màng phổi hoặc ở các khớp xương, hạch, và bơm vào ống dẫn lưu mủ để tránh tắc.
Dễ nhầm – Nghĩ thuốc tiêu fibrin chỉ hòa tan đúng cục huyết khối bệnh lý mà không phá vỡ cục máu đông cầm máu ở vết mổ.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 9. Ba tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-013 · Chống chỉ định và nguy cơ khi dùng thuốc tiêu fibrin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-014 · So sánh sự khác nhau giữa thuốc chống đông và thuốc tiêu fibrin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'So sánh']::text[], 'Hai nhóm thuốc thường bị sinh viên Y2 nhầm lẫn khi gặp tình huống cục máu đông:
- Nhóm X: Heparin, warfarin, rivaroxaban.
- Nhóm Y: Streptokinase, alteplase, tenecteplase.
Câu 1. Gọi tên đúng hai nhóm thuốc X và Y.
Câu 2. Phân biệt rõ tác dụng của X và Y lên (a) sự hình thành cục máu đông mới; và (b) cục máu đông fibrin đã hình thành sẵn.
Câu 3. Nối đúng mỗi nhóm với đích protein trung tâm (các yếu tố đông máu/AT III/vitamin K hay plasminogen/plasmin).', 'Câu 1. Nhóm X là thuốc chống đông máu. Nhóm Y là thuốc tiêu fibrin (tiêu sợi huyết).
Câu 2. Nhóm X (chống đông) *ngăn chặn* tạo thêm fibrin và ngăn cục máu đông mới hình thành/lan rộng, nhưng không trực tiếp hòa tan cục fibrin đã tạo sẵn. Nhóm Y (tiêu fibrin) trực tiếp thúc đẩy *phá hủy/làm tan* cục máu đông fibrin đã hình thành để tái thông mạch.
Câu 3. Nhóm X tác động lên dòng thác đông máu (AT III với heparin; enzym khử vitamin K với warfarin; yếu tố Xa với rivaroxaban). Nhóm Y tác động lên hệ tiêu sợi huyết (hoạt hóa plasminogen → plasmin để cắt fibrin).
Dễ nhầm – Nói rằng ''heparin làm tan cục máu đông đã có''.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 1, 5–9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-014 · So sánh sự khác nhau giữa thuốc chống đông và thuốc tiêu fibrin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-015 · Phân tích vai trò vitamin K đường tiêm tĩnh mạch và độc tính', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Giải thích cơ chế']::text[], 'Cuối bài giảng LEC 6 có câu hỏi thảo luận: ''Vitamin K có tiêm tĩnh mạch được không?'' đồng thời slide trang 2 cảnh báo các độc tính như thiếu máu tan máu và vàng da tan máu ở trẻ sơ sinh.
Câu 1. Dựa vào handout LEC 6 đối chiếu slide trang 2, vitamin K có thể tiêm tĩnh mạch không và cần lưu ý điều kiện an toàn gì?
Câu 2. Nhóm người bệnh di truyền thiếu enzym nào trên hồng cầu được slide trang 2 cảnh báo có nguy cơ tan máu khi dùng vitamin K?
Câu 3. Chỉ ra hai điểm ghi nhận sai/nhầm đơn vị về vitamin K trên slide gốc trang 2 đã được handout đính chính (về lứa tuổi trẻ sơ sinh và mức liều).', 'Câu 1. Có thể tiêm tĩnh mạch nhưng phải rất thận trọng, tiêm/truyền chậm và chỉ trong tình huống thật sự cấp cứu (ví dụ quá liều coumarin gây chảy máu nặng) vì nguy cơ phản vệ, tụt huyết áp. Thông thường ưu tiên đường uống hoặc dưới da.
Câu 2. Người thiếu enzym G6PD (slide trang 2 ghi rõ: tan máu ở người thiếu G6PD).
Câu 3. Hai đính chính theo handout: (1) Slide ghi ''trẻ sơ sinh < 30 tháng tuổi'' — đúng ra trẻ sơ sinh là ''< 30 ngày tuổi'' (nguy cơ vàng da tan máu cao hơn với vitamin K₃ liều cao); (2) Slide ghi liều ''100–200 mg/ngày'' — rất cao so với thực hành lâm sàng thông thường của vitamin K₁ (cần thận trọng và tra cứu dược thư chuẩn khi kê đơn).
Dễ nhầm – Nghĩ rằng vitamin K vô hại nên có thể tiêm tĩnh mạch nhanh cho mọi trường hợp chảy máu.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 2 và 10; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, mục 1.2.1 (hộp đính chính) và phụ lục câu 4.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-015 · Phân tích vai trò vitamin K đường tiêm tĩnh mạch và độc tính');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-016 · Phân tích thuốc chống đông cầm máu tại chỗ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Phân loại']::text[], 'Slide LEC 6 trang 2 liệt kê bốn nhóm thuốc làm đông máu tại chỗ:
- Enzym làm đông máu: thrombokinase, thrombin.
- Keo cao phân tử: pectin, albumin...
- Gelatin, fibrin dạng xốp.
- Muối kim loại nặng (FeCl₃) và thuốc làm săn (tanin, muối Al, Pb, Zn, KMnO₄ pha loãng).
Câu 1. Giải thích cơ chế cầm máu của gelatin/fibrin dạng xốp.
Câu 2. Phân biệt cơ chế tác dụng tại chỗ của FeCl₃ so với nhóm thuốc làm săn như tanin.
Câu 3. Vì sao các enzym như thrombin hoặc muối FeCl₃ chỉ được dùng tại chỗ mà tuyệt đối không đưa vào lòng mạch toàn thân?', 'Câu 1. Gelatin và fibrin dạng xốp làm tăng diện tích tiếp xúc, kích hoạt và hủy tiểu cầu nhiều hơn tại vùng chảy máu, nhờ đó thúc đẩy đông máu nhanh hơn.
Câu 2. FeCl₃ (muối kim loại nặng) làm biến tính albumin và kết tủa fibrin tại chỗ. Tanin và các thuốc làm săn gây co các mao mạch nhỏ.
Câu 3. Nếu đưa trực tiếp thrombin hoặc FeCl₃ vào tuần hoàn sẽ gây đông máu/kết tủa protein ồ ạt ngay trong lòng mạch (huyết khối lan tỏa, tắc mạch đe dọa tính mạng).
Dễ nhầm – Cho rằng mọi thuốc gắn nhãn ''cầm máu'' đều có thể dùng đường tiêm tĩnh mạch.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-016 · Phân tích thuốc chống đông cầm máu tại chỗ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-017 · Cơ chế tăng đông thoáng qua khi mới khởi trị warfarin', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'So sánh giả thuyết']::text[], 'Một tình huống học tập giả lập nhắc lại khái niệm trong handout LEC 6 (trích từ Huyết học SĐH): trong những ngày đầu mới dùng warfarin (kháng vitamin K) đơn độc, có thể xuất hiện biến chứng tắc mao mạch dưới da gây hoại tử da.
Hai sinh viên giải thích:
- Sinh viên A: ''Vì warfarin trực tiếp kích hoạt tiểu cầu gây tắc mạch.''
- Sinh viên B: ''Vì chất ức chế sinh lý phụ thuộc vitamin K giảm nhanh hơn các yếu tố gây đông.''
Câu 1. Lời giải thích nào đúng cơ chế? Giải thích cụ thể vai trò của các protein liên quan (đối chiếu LEC 4).
Câu 2. Từ đó giải thích vì sao trong thực hành chuyển tiếp, người ta hay dùng gối đầu heparin với coumarin vài ngày đầu (theo handout LEC 6).
Câu 3. Nêu xét nghiệm và cửa sổ theo dõi đích được nêu trong handout LEC 6 khi duy trì warfarin.', 'Câu 1. Sinh viên B đúng. Ngoài các yếu tố gây đông II, VII, IX, X, gan còn cần vitamin K để tổng hợp các chất ức chế đông máu sinh lý là protein C và protein S (như nêu ở LEC 4). Khi mới khởi trị warfarin, protein C và S giảm nhanh hơn so với các yếu tố gây đông T½ dài (như II, IX, X), tạo ra trạng thái tăng đông thoáng qua dẫn đến nguy cơ tắc mao mạch và hoại tử da.
Câu 2. Dùng gối đầu heparin (~3 ngày theo handout) giúp bảo vệ người bệnh bằng tác dụng chống đông tức thời trong giai đoạn các yếu tố gây đông chưa kịp giảm đủ và protein C/S đang tụt nhanh.
Câu 3. Theo dõi bằng PT/INR; cửa sổ đích thông thường nêu trong handout là INR = 2,0–3,0 (nếu INR < 2 nguy cơ huyết khối; INR > 3 nguy cơ chảy máu tăng).
Dễ nhầm – Nghĩ thuốc kháng vitamin K chỉ làm giảm yếu tố gây đông nên không bao giờ có nghịch lý tăng đông sớm.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 7–8; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, mục 3.4 (hộp thực hành) và phụ lục câu 5; LEC 4. Sinh lý đông cầm máu.pdf, trang 11.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-017 · Cơ chế tăng đông thoáng qua khi mới khởi trị warfarin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-018 · Đọc biến đổi xét nghiệm trước và sau dùng hai nhóm thuốc', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Dự đoán thay đổi']::text[], 'Bảng giả lập ghi kết quả xét nghiệm đông máu của hai người khỏe mạnh trước và sau khi nhận hai thuốc khác nhau (không nêu tên thuốc):
| Chỉ số | Người 1 (trước → sau) | Người 2 (trước → sau) | Khoảng tham chiếu |
|---|---|---|---|
| PT (giây) | 12,0 → 12,4 | 12,1 → 27,5 | 11–13 |
| aPTT (giây) | 30,0 → 62,0 | 31,0 → 33,0 | 27–35 |
| Thời gian chảy máu | Không đổi rõ | Không đổi rõ | Bình thường |
| Thời điểm thay đổi | Nhanh sau khi tiêm | Sau 24–36 giờ uống | — |
Câu 1. Nối Người 1 và Người 2 với đúng một trong hai nhóm: heparin không phân đoạn (UFH) hay dẫn xuất coumarin (warfarin). Nêu ít nhất ba dữ kiện quyết định.
Câu 2. Nêu chất giải độc đặc hiệu tương ứng nếu xảy ra quá liều chảy máu ở từng người.
Câu 3. Nếu giả sử xét nghiệm sau khi tiêm ở Người 1 là một thuốc *kháng kết tập tiểu cầu* như aspirin thay vì UFH, bảng kết quả sẽ thay đổi khác đi như thế nào?', 'Câu 1. Người 1 dùng heparin không phân đoạn (UFH): tác dụng nhanh sau tiêm, kéo dài rõ aPTT (62,0 giây > 35 giây) trong khi PT gần như không đổi. Người 2 dùng coumarin/warfarin: khởi phát chậm sau uống (24–36 giờ), kéo dài rõ PT (27,5 giây > 13 giây) trong khi aPTT ít đổi.
Câu 2. Quá liều UFH (Người 1): dùng protamin. Quá liều warfarin/coumarin (Người 2): dùng vitamin K (trong chảy máu nặng cấp tính trên lâm sàng còn cần bổ sung yếu tố đông máu/huyết tương).
Câu 3. Nếu dùng aspirin, PT và aPTT thường vẫn bình thường, nhưng *thời gian chảy máu* sẽ kéo dài do aspirin ức chế COX-1 tiểu cầu làm giảm kết dính/ngưng tập tiểu cầu.
Dễ nhầm – Nghĩ rằng cả aspirin, heparin và warfarin đều làm kéo dài đồng loạt PT và aPTT.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 3–8; LEC 4. Sinh lý đông cầm máu.pdf, trang 12. Dữ liệu bảng trước/sau là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-018 · Đọc biến đổi xét nghiệm trước và sau dùng hai nhóm thuốc');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-019 · So sánh hai giả thuyết gây tăng chảy máu khi phối hợp thuốc', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Nhận diện giới hạn']::text[], 'Một tình huống giả lập mô tả người đang dùng warfarin ổn định nhiều tháng bỗng xuất hiện chảy máu chân răng và bầm da sau khi bắt đầu dùng thêm một loại thuốc mới (chưa rõ tên thuốc) được vài ngày.
Câu 1. Dựa vào slide LEC 6 trang 8, nêu hai cơ chế tương tác dược động học khác nhau có thể khiến thuốc mới làm tăng nồng độ và độc tính của warfarin (kèm ít nhất 2 ví dụ thuốc cho mỗi cơ chế).
Câu 2. Vì sao dữ kiện hiện có chưa đủ để chọn giữa hai cơ chế trên và cần hỏi thêm thông tin gì?
Câu 3. Nêu một tác dụng phụ ngoài xuất huyết liên quan tới dị ứng hoặc huyết học của dẫn xuất coumarin trên slide trang 8.', 'Câu 1. Hai cơ chế trên slide trang 8: (1) Đẩy coumarin ra khỏi phức hợp protein – huyết tương (ví dụ clofibrat, phenylbutazon, sulfamid, tolbutamid); (2) Ức chế enzym chuyển hóa coumarin ở gan (ví dụ allopurinol, chloramphenicol, cimetidin, diazepam). Cả hai đều làm tăng nồng độ coumarin có hoạt tính trong máu.
Câu 2. Chưa đủ vì thiếu tên thuốc mới đã dùng, liều lượng, chức năng gan và xét nghiệm PT/INR tại thời điểm chảy máu (cũng như cần loại trừ nguyên nhân khác như giảm hấp thu thức ăn, thay đổi lượng vitamin K ăn vào hay bệnh lý chảy máu mới).
Câu 3. Theo slide LEC 6 trang 8, coumarin còn có thể gây dị ứng, rụng tóc, viêm gan/thận, tăng bạch cầu ưa acid nhưng lại giảm hoặc mất bạch cầu.
Dễ nhầm – Cho rằng cứ chảy máu khi đang dùng warfarin thì chắc chắn do người bệnh tự uống quá liều warfarin.
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 8. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-019 · So sánh hai giả thuyết gây tăng chảy máu khi phối hợp thuốc');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L06-020 · Phát hiện lỗi học thuật trên slide LEC 6 về đường nội sinh', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC06', 'Phân tích sai số']::text[], 'Khi đối chiếu sơ đồ đông máu trên slide LEC 6 (trang 4–7) với sơ đồ chuẩn của bài sinh lý đông cầm máu (LEC 4, trang 8), sinh viên phát hiện nhãn ''Nội sinh'' trên slide LEC 6 ghi: ''VII, XI, IX'' còn nhãn ''Ngoại sinh'' ghi ''III, VII''.
Câu 1. Chỉ ra yếu tố bị ghi nhầm trong nhãn ''Nội sinh'' ở slide LEC 6 và bổ sung các yếu tố chính xác của con đường nội sinh.
Câu 2. Nếu sinh viên tin vào nhãn sai đó và suy luận rằng ''thiếu yếu tố VII sẽ làm kéo dài aPTT đơn độc'', kết luận đúng phải sửa như thế nào?
Câu 3. Nêu thêm một lỗi thuật ngữ hoặc đánh máy khác trong phần chống đông/tiêu fibrin của slide LEC 6 (từ handout bảng P1) để tránh nhầm khi học.', 'Câu 1. Yếu tố VII bị ghi nhầm vào con đường nội sinh (VII thuộc con đường ngoại sinh, đi cùng yếu tố III/TF). Con đường nội sinh chuẩn gồm: XII, XI, IX, VIII (cùng prekallikrein và HMWK khi khởi phát tiếp xúc).
Câu 2. Sửa đúng: thiếu đơn độc yếu tố VII làm kéo dài *PT* (đường ngoại sinh), trong khi *aPTT* (đường nội sinh) vẫn bình thường.
Câu 3. Các lỗi gõ khác trên slide LEC 6 đã được handout đính chính gồm: ''trirofiban'' → tirofiban; ''abcximab'' → abciximab; ''Phosphodyesterase'' → phosphodiesterase; ''Cylostazol'' → cilostazol; ''idoparinux'' → idraparinux; ''út tương tác với CYP'' → ít tương tác với CYP; ''Retaplase'' → reteplase; ''Natri flourid'' → natri fluorid; ''trẻ sơ sinh < 30 tháng tuổi'' → < 30 ngày tuổi.
Dễ nhầm – Sao chép máy móc sơ đồ có lỗi in nhầm từ một bài giảng mà không đối chiếu chéo với bài sinh lý gốc (LEC 4).
Nguồn cho câu 1–3 – LEC 6. Thuốc chống đông và tiêu sợi huyết.pdf, trang 4–7, 9; LEC 4. Sinh lý đông cầm máu.pdf, trang 8; LEC6_Handout_Thuoc_Chong_Dong_va_Tieu_Soi_Huyet.docx, bảng P1.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L06-020 · Phát hiện lỗi học thuật trên slide LEC 6 về đường nội sinh');

-- --- LEC07 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-001 · Ba nhóm yêu cầu trước khi lấy máu xét nghiệm', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân loại']::text[], 'Trước khi lấy máu cho một người bệnh nội trú, điều dưỡng nhận thấy phiếu chỉ định thiếu thông tin về thuốc đang dùng, chưa kiểm tra hạn dùng ống nghiệm và chỉ đối chiếu mỗi số giường (không hỏi tên, tuổi).
Câu 1. Nêu ba nhóm yêu cầu bắt buộc trước khi lấy máu theo slide LEC 7 trang 2.
Câu 2. Chỉ ra những sai sót cụ thể trong tình huống trên.
Câu 3. Kể tên hai thông tin lâm sàng điển hình cần khai thác trước khi lấy máu theo slide trang 2.', 'Câu 1. Ba nhóm yêu cầu theo slide LEC 7 trang 2: (1) kiểm tra, đối chiếu thông tin hành chính (tên, tuổi, giới, số giường, phòng, yêu cầu xét nghiệm...); (2) kiểm tra dụng cụ (ống nghiệm, bơm tiêm, kim tiêm về hạn dùng, sự nguyên vẹn, loại ống...); (3) khai thác thông tin lâm sàng ảnh hưởng tới kết quả.
Câu 2. Ba sai sót: chỉ nhìn số giường mà không đối chiếu tên/tuổi/giới (dễ nhầm người khi đổi giường); không kiểm tra hạn dùng và độ nguyên vẹn của ống nghiệm; bỏ qua việc khai thác thông tin thuốc/bữa ăn.
Câu 3. Slide nêu rõ hai ví dụ: lấy máu sau ăn không và có đang sử dụng thuốc chống đông không.
Dễ nhầm – Nghĩ số giường và số phòng là đủ để xác nhận đúng danh tính người bệnh.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 2; LEC7_Handout_Bao_quan_benh_pham.docx, mục 01.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-001 · Ba nhóm yêu cầu trước khi lấy máu xét nghiệm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-002 · Phân biệt ba dạng bệnh phẩm: máu toàn phần, huyết tương và huyết thanh', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc bảng']::text[], 'Bảng mô tả ba dạng bệnh phẩm huyết học thường gặp (ký hiệu 1, 2, 3):
| Dạng mẫu | Đặc điểm thành phần | Ví dụ xét nghiệm |
|---|---|---|
| 1 | Tế bào máu vẫn nằm trong phần dịch (có chất chống đông khi đếm tế bào) | Tổng phân tích tế bào máu, điện di hemoglobin |
| 2 | Phần dịch tách từ máu đã chống đông, còn fibrinogen và nhiều yếu tố đông máu | PT, aPTT, fibrinogen |
| 3 | Phần dịch sau khi máu đã đông, phần lớn fibrinogen đã thành fibrin | Điện di protein huyết thanh, một số xét nghiệm kháng thể |
Câu 1. Gọi tên đúng ba dạng mẫu 1, 2 và 3.
Câu 2. Nêu điểm khác nhau cốt lõi về fibrinogen giữa dạng mẫu 2 và dạng mẫu 3.
Câu 3. Giải thích vì sao không thể dùng mẫu 3 để làm xét nghiệm PT hay aPTT.', 'Câu 1. 1: máu toàn phần; 2: huyết tương; 3: huyết thanh.
Câu 2. Huyết tương (mẫu 2) còn fibrinogen và các yếu tố đông máu bị tiêu thụ (như II, V, VIII, XIII). Huyết thanh (mẫu 3) thu sau khi máu đông nên phần lớn fibrinogen đã chuyển thành fibrin và các yếu tố bị tiêu thụ đã mất.
Câu 3. PT và aPTT đo khả năng đông máu huyết tương; nếu dùng huyết thanh đã đông sẵn (mất fibrinogen và một số yếu tố) thì không thể tái lập phản ứng đông máu bình thường.
Dễ nhầm – Gọi nhầm huyết tương và huyết thanh là cùng một loại dịch tách ra từ máu.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 11, 15–16, 26; LEC7_Handout_Bao_quan_benh_pham.docx, mục 01 (bảng phân biệt).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-002 · Phân biệt ba dạng bệnh phẩm: máu toàn phần, huyết tương và huyết thanh');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-003 · Thứ tự lấy ống máu và số lần đảo trộn theo slide LEC 7', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Sắp thứ tự']::text[], 'Trong một lần lấy máu tĩnh mạch, cần điền bốn loại ống: ống EDTA, ống Natri citrat, ống tách huyết thanh, ống Heparin (giả sử có kèm thêm chai cấy máu nếu cần).
Câu 1. Sắp xếp năm loại (chai cấy máu và bốn ống trên) theo đúng thứ tự lấy mẫu từ 1 đến 5 trên slide LEC 7 trang 6.
Câu 2. Ghi số lần lắc/đảo trộn nhẹ được quy định trên hình slide trang 6 cho từng ống: citrat, tách huyết thanh, heparin, EDTA.
Câu 3. Vì sao phải đảo nhẹ nhàng mà không được lắc mạnh ống máu?', 'Câu 1. Thứ tự trên slide LEC 7 trang 6: (1) chai cấy máu (vi khuẩn) → (2) ống citrat → (3) ống tách huyết thanh → (4) ống heparin → (5) ống EDTA (và thứ 6 là ống natri fluorid hoặc kali oxalat cho glucose).
Câu 2. Số lần đảo trộn theo slide 6: chai cấy máu 8–10 lần; ống citrat 3–4 lần; ống tách huyết thanh 5 lần; ống heparin 8–10 lần; ống EDTA 8–10 lần.
Câu 3. Đảo nhẹ để phụ gia phân bố đều trong máu, tránh lắc mạnh gây vỡ hồng cầu (tan máu) làm sai lệch kết quả xét nghiệm.
Dễ nhầm – Lấy ống EDTA trước ống citrat hoặc ống sinh hóa làm nhiễm chéo kali/EDTA.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 6 (bảng màu nắp và số lần lắc trộn); LEC7_Handout_Bao_quan_benh_pham.docx, mục 02.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-003 · Thứ tự lấy ống máu và số lần đảo trộn theo slide LEC 7');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-004 · Yêu cầu bảo quản mẫu máu ngoại vi làm xét nghiệm tế bào', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc số liệu']::text[], 'Phiếu yêu cầu xét nghiệm tổng phân tích tế bào máu ngoại vi và huyết đồ được ghi kèm thông tin mẫu giả lập: ống chống đông EDTA K2, nhiệt độ bảo quản 18 °C, dự kiến chuyển đến phòng xét nghiệm sau 6 giờ.
Câu 1. Phân biệt phạm vi đánh giá giữa tổng phân tích tế bào máu ngoại vi và huyết đồ theo slide LEC 7 trang 11.
Câu 2. Đối chiếu chất chống đông, nhiệt độ và thời gian vận chuyển của mẫu trên với yêu cầu trên slide trang 11.
Câu 3. Nêu hai vị trí lấy máu mao mạch thường dùng (slide trang 3) khi không lấy máu tĩnh mạch.', 'Câu 1. Tổng phân tích tế bào máu ngoại vi đánh giá *số lượng* hồng cầu, bạch cầu và tiểu cầu. Huyết đồ đánh giá cả *số lượng lẫn hình thái* của hồng cầu, bạch cầu và tiểu cầu ở máu ngoại vi.
Câu 2. Đạt yêu cầu theo slide LEC 7 trang 11: chất chống đông EDTA (K2 hoặc K3); nhiệt độ 18 °C nằm trong khoảng 2–26 °C; thời gian 6 giờ nằm trong giới hạn 24 giờ. (Lưu ý thêm từ handout: nếu cần làm huyết đồ xem hình thái thì nên kéo lam sớm.)
Câu 3. Đầu ngón tay và gót chân (ở trẻ sơ sinh).
Dễ nhầm – Nghĩ rằng huyết đồ và tổng phân tích tế bào máu hoàn toàn giống nhau.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 3 và 11; LEC7_Handout_Bao_quan_benh_pham.docx, mục 03. Thông tin mẫu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-004 · Yêu cầu bảo quản mẫu máu ngoại vi làm xét nghiệm tế bào');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-005 · Phân biệt bệnh phẩm tủy đồ và sinh thiết tủy xương', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân biệt']::text[], 'Slide LEC 7 trang 13 trình bày hai loại xét nghiệm tế bào tủy xương: tủy đồ và sinh thiết tủy xương.
Câu 1. So sánh thông tin khảo sát chính thu được từ tủy đồ và sinh thiết tủy xương.
Câu 2. Nêu chất chống đông/cách xử lý, thể tích và điều kiện nhiệt độ–thời gian vận chuyển của từng loại theo slide trang 13.
Câu 3. Trong trường hợp nghi xơ hóa tủy hoặc hút được rất ít dịch tủy, loại mẫu nào giúp bổ sung cấu trúc mô bệnh học?', 'Câu 1. Tủy đồ phân tích số lượng và hình thái các tế bào dịch tủy để thăm dò chức năng tạo máu. Sinh thiết tủy xương khảo sát cấu trúc mô bệnh học, số lượng, hình thái và thành phần các dòng tế bào trong mô tủy.
Câu 2. Tủy đồ: dịch tủy chống đông EDTA K2 hoặc K3, thể tích 1–2 mL, bảo quản và vận chuyển 2–26 °C trong 24 giờ. Sinh thiết tủy xương: mảnh sinh thiết được cố định rồi chuyển đúc parafin; bảo quản và vận chuyển lốc sinh thiết ở 2–26 °C.
Câu 3. Sinh thiết tủy xương (lõi mô giữ nguyên cấu trúc) bổ sung cho mẫu dịch tủy khi hút khó hoặc nghi xơ tủy.
Dễ nhầm – Cho rằng dịch tủy đồ đã đánh giá được đầy đủ cấu trúc mô học của tủy xương.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 13; LEC7_Handout_Bao_quan_benh_pham.docx, mục 03.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-005 · Phân biệt bệnh phẩm tủy đồ và sinh thiết tủy xương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-006 · Yêu cầu ống citrat cho xét nghiệm đông máu', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc số liệu']::text[], 'Thông số bảo quản, vận chuyển mẫu xét nghiệm đông máu trích từ slide LEC 7 trang 16:
- Chất chống đông: Natri citrat 3,2% hoặc 3,8%.
- Thể tích máu: 2 mL (±10%).
- Máu toàn phần: 15–25 °C, gửi trong vòng 2 giờ.
- Huyết tương đã tách: ≤ −20 °C, trong 15 ngày.
Câu 1. Tính khoảng thể tích chấp nhận được (từ cận dưới đến cận trên, đơn vị mL) của ống 2 mL (±10%).
Câu 2. So sánh nhiệt độ và thời gian bảo quản giữa dạng máu toàn phần và dạng huyết tương đã tách.
Câu 3. Kể tên ba xét nghiệm thăm dò tiêu sợi huyết được liệt kê trên slide LEC 7 trang 15.', 'Câu 1. 10% của 2 mL = 2 × 0,10 = 0,2 mL. Vậy khoảng thể tích chấp nhận được là 2 − 0,2 = 1,8 mL đến 2 + 0,2 = 2,2 mL.
Câu 2. Máu toàn phần: giữ ở 15–25 °C, gửi trong vòng 2 giờ. Huyết tương đã tách: giữ ở ≤ −20 °C, thời hạn 15 ngày theo slide.
Câu 3. Nghiệm pháp Von-Kaulla (thời gian tiêu cục máu đông, < 1 giờ gợi ý tiêu sợi huyết), nghiệm pháp rượu (đánh giá chất trung gian thoái hóa fibrinogen và fibrin) và D-dimer (định lượng chất thoái giáng của fibrin).
Dễ nhầm – Cấp đông trực tiếp ống máu toàn phần chưa tách huyết tương ở −20 °C để giữ xét nghiệm đông máu.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 15–16.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-006 · Yêu cầu ống citrat cho xét nghiệm đông máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-007 · Đọc phiếu kết quả đông máu mẫu của giảng viên', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc bảng']::text[], 'Bảng số liệu chép nguyên từ hình phiếu đông máu trên slide LEC 7 trang 17:
| Xét nghiệm | Kết quả | Khoảng tham chiếu, đơn vị |
|---|---|---|
| Fibrinogen | 3,94 | 2,0–4,0 g/L |
| PT (s) | 13,0 | giây (PT chứng: 12,7 giây) |
| PT % | 96 | 70–140% |
| INR | 1,03 | 0,85–1,25 |
| APTT (s) | 33,4 | giây |
| APTTr (bệnh/chứng) | 1,00 | 0,80–1,20 |
| TT (s) | 15,8 | giây |
| TTr (bệnh/chứng) | 0,96 | 0,85–1,25 |
Câu 1. Tính tỷ số PT bệnh/chứng (làm tròn 2 chữ số thập phân) và so sánh với INR ghi trên phiếu.
Câu 2. Nhận xét từng chỉ số Fibrinogen, PT%, INR, APTTr và TTr có nằm trong khoảng tham chiếu ghi trên phiếu hay không.
Câu 3. Nếu cần lưu ý một chỉ số nằm sát giới hạn trên dù vẫn bình thường, đó là chỉ số nào?', 'Câu 1. Tỷ số PT bệnh/chứng = 13,0 / 12,7 ≈ 1,02 (khác rất nhẹ so với INR = 1,03 vì INR còn tính đến độ nhạy của thuốc thử).
Câu 2. Tất cả các chỉ số có khoảng tham chiếu đều nằm trong giới hạn bình thường: Fibrinogen 3,94 g/L (2,0–4,0); PT% 96% (70–140%); INR 1,03 (0,85–1,25); APTTr 1,00 (0,80–1,20); TTr 0,96 (0,85–1,25).
Câu 3. Fibrinogen = 3,94 g/L nằm rất sát giới hạn trên (4,0 g/L), chỉ thấp hơn 0,06 g/L.
Dễ nhầm – Nhầm lẫn giữa tỷ số PT đơn thuần (bệnh/chứng) với INR (chuẩn hóa quốc tế phụ thuộc thuốc thử).
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 17 (ảnh phiếu đông máu gốc); LEC7_Handout_Bao_quan_benh_pham.docx, mục 05.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-007 · Đọc phiếu kết quả đông máu mẫu của giảng viên');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-008 · Nhận diện loại ống cho sinh hóa, nhóm máu và hai loại điện di', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân loại']::text[], 'Một sinh viên nhận bốn chỉ định xét nghiệm riêng biệt:
1. Định lượng sắt huyết thanh, ferritin, vitamin B12, acid folic.
2. Định nhóm máu ABO, Rh và tìm kháng thể bất thường.
3. Điện di huyết sắc tố (hemoglobin).
4. Điện di protein huyết thanh.
Câu 1. Ghi loại ống/bệnh phẩm yêu cầu theo slide LEC 7 (trang 18, 20, 23, 26) cho từng chỉ định 1–4.
Câu 2. Ghi nhiệt độ và thời gian bảo quản/vận chuyển theo slide cho nhóm 1 (sinh hóa) và nhóm 2 (nhóm máu).
Câu 3. Phân biệt ngắn gọn đối tượng nằm ở phần tế bào hay phần dịch trong hai loại điện di (3 và 4).', 'Câu 1. (1) Sinh hóa: ống Lithium Heparin, thể tích 2–3 mL. (2) Nhóm máu: 1 mẫu EDTA K2/K3 và 1 mẫu không chống đông. (3) Điện di Hb: ống EDTA K2/K3, thể tích 1,5–2 mL. (4) Điện di protein huyết thanh: ống không chống đông (Serum HTM), thể tích 1,5–2 mL.
Câu 2. Nhóm 1 (sinh hóa, slide 18): 2–8 °C, vận chuyển trong 48 giờ. Nhóm 2 (nhóm máu, slide 20): ≤ 25 °C trong 24 giờ hoặc 2–8 °C trong 48 giờ.
Câu 3. Điện di huyết sắc tố phân tích các loại hemoglobin nằm bên trong hồng cầu (phải giữ hồng cầu). Điện di protein huyết thanh phân tích các nhóm protein trong phần dịch sau đông (albumin, globulin — không còn fibrinogen).
Dễ nhầm – Gửi cùng một ống huyết thanh không chống đông cho cả điện di protein lẫn điện di hemoglobin.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 18, 20, 23, 26.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-008 · Nhận diện loại ống cho sinh hóa, nhóm máu và hai loại điện di');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-009 · Phát hiện sai sót trên phiếu mẫu ống citrat lấy thiếu máu', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân tích sai số']::text[], 'Phòng xét nghiệm nhận một ống Natri citrat 3,2% loại 2 mL để đo PT và aPTT. Phiếu ghi: ''Đã lấy được 1,0 mL máu vì ven khó, bảo quản ở nhiệt độ 20 °C, gửi sau 1 giờ.'' Kết quả trả về ghi nhận cả PT và aPTT đều kéo dài nhẹ.
Câu 1. Chỉ ra thông số nào đạt và thông số nào sai sót trên phiếu mẫu (so với yêu cầu 2 mL ±10%, 15–25 °C, gửi trong 2 giờ).
Câu 2. Giải thích cơ chế sinh hóa vì sao ống citrat lấy thiếu máu (tỷ lệ chuẩn là 9 phần máu : 1 phần citrat) lại làm PT và aPTT có thể kéo dài giả.
Câu 3. Phòng xét nghiệm có nên trả ngay kết quả này để bác sĩ kết luận bệnh nhân thiếu yếu tố đông máu hay không? Cần làm gì?', 'Câu 1. Đạt: nhiệt độ 20 °C (trong 15–25 °C) và thời gian gửi 1 giờ (≤ 2 giờ). Sai sót: thể tích máu chỉ đạt 1,0 mL (50%), thấp hơn rất nhiều so với giới hạn dưới chấp nhận là 1,8 mL (2 mL − 10%).
Câu 2. Khi lấy thiếu máu, lượng dung dịch natri citrat có sẵn trong ống trở nên dư tương đối so với huyết tương. Lúc xét nghiệm bổ sung Ca²⁺ chuẩn để khởi động phản ứng đông máu, citrat dư giữ lại nhiều Ca²⁺ hơn dự kiến nên làm chậm phản ứng → PT và aPTT kéo dài giả.
Câu 3. Không nên kết luận bệnh lý từ mẫu không đạt chất lượng. Cần từ chối mẫu/đề nghị lấy lại mẫu mới đúng thể tích vạch định mức (9 phần máu : 1 phần citrat) rồi mới diễn giải kết quả.
Dễ nhầm – Nhìn nhiệt độ và thời gian gửi đều đúng rồi bỏ qua lỗi thể tích máu trong ống citrat.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 16; LEC7_Handout_Bao_quan_benh_pham.docx, mục 05. Tình huống phiếu mẫu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-009 · Phát hiện sai sót trên phiếu mẫu ống citrat lấy thiếu máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-010 · Hậu quả của việc lấy sai thứ tự ống (EDTA trước sinh hóa)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân tích sai số']::text[], 'Một tình huống giả lập khi lấy máu liên tiếp nhiều ống: điều dưỡng lấy ống EDTA K2 trước, rồi chuyển sang lấy ống sinh hóa (Heparin) đo kali và calci máu. Kết quả sinh hóa bất ngờ trả về: kali máu tăng rất cao, calci máu giảm sâu, trong khi người bệnh không có triệu chứng tương xứng.
Câu 1. Đối chiếu thứ tự lấy mẫu trên slide LEC 7 trang 6, điều dưỡng đã sai ở bước nào?
Câu 2. Giải thích cơ chế hóa học vì sao lẫn một lượng rất nhỏ phụ gia EDTA K2 từ ống trước lại gây kali tăng giả và calci giảm giả.
Câu 3. Để hạn chế rủi ro này, ngoài việc nhớ màu nắp ống, nhân viên y tế cần kiểm tra gì trên ống?', 'Câu 1. Đã đảo ngược thứ tự: theo slide LEC 7 trang 6, ống heparin (thứ tự 4) phải lấy TRƯỚC ống EDTA (thứ tự 5).
Câu 2. EDTA K2 là muối kali tạo phức càng cua (chelat) rất mạnh với ion Ca²⁺. Khi lẫn sang ống sau, thành phần kali (K⁺) trong EDTA làm đo kali tăng giả, còn gốc EDTA gắn chặt ion Ca²⁺ tự do làm đo calci giảm giả.
Câu 3. Cần đọc trực tiếp nhãn chất phụ gia/chống đông ghi trên thân ống thay vì chỉ dựa vào màu nắp (vì màu nắp có thể khác nhau tùy nhà sản xuất).
Dễ nhầm – Cho rằng thứ tự các ống chỉ là quy ước hành chính, không ảnh hưởng tới kết quả hóa sinh.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 6; LEC7_Handout_Bao_quan_benh_pham.docx, mục 02. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-010 · Hậu quả của việc lấy sai thứ tự ống (EDTA trước sinh hóa)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-011 · Đọc kết quả định nhóm ABO trên tấm nhựa và cột gel card', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc hình ảnh bằng lời']::text[], 'Dựa vào hình minh họa định nhóm máu ở slide LEC 7 trang 21–22 (định nhóm xuôi trên phiến và gel card):
- Mẫu X trên phiến: Anti-A có đám ngưng kết rõ (+), Anti-B đồng nhất không ngưng kết (−), Anti-A,B có đám ngưng kết rõ (+).
- Mẫu Y trên gel card (cột A, B, AB, D, ctl, DAT): A = 4+, B = −, AB = 4+, D = 4+, ctl = −, DAT = −.
(Chú thích: ctl là chứng âm; DAT là nghiệm pháp Coombs trực tiếp.)
Câu 1. Kết luận sơ bộ nhóm máu ABO của Mẫu X (và lưu ý cần làm thêm phương pháp nào để xác nhận chắc chắn).
Câu 2. Đọc đầy đủ ý nghĩa từng cột của Mẫu Y trên gel card (nhóm ABO, RhD, độ tin cậy chứng âm, và Coombs trực tiếp).
Câu 3. Nếu cột chứng âm (ctl) lại dương tính thì kết quả định nhóm có được chấp nhận ngay không?', 'Câu 1. Mẫu X gợi ý nhóm máu A (có ngưng kết với Anti-A và Anti-A,B, không ngưng kết với Anti-B). Cần làm song song định nhóm ngược (phương pháp hồng cầu mẫu Simonin) để xác nhận chính xác.
Câu 2. Mẫu Y: A = 4+ và AB = 4+, B = − → có kháng nguyên A, không có B (gợi ý nhóm A); D = 4+ → Rh(D) dương tính; ctl = − → chứng âm hợp lệ, phản ứng không bị nhiễu tự ngưng kết; DAT = − → chưa phát hiện kháng thể/bổ thể gắn sẵn trên hồng cầu người bệnh.
Câu 3. Không được chấp nhận ngay vì chứng âm dương tính báo hiệu có yếu tố gây nhiễu/tự ngưng kết, cần kiểm tra và xử lý trước khi kết luận nhóm máu.
Dễ nhầm – Nhầm cột thứ ba (Anti-A,B) ở slide 21 là Anti-D.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 21–22 (mô tả hình gel card gốc); LEC7_Handout_Bao_quan_benh_pham.docx, mục 06 (hình 4). Mẫu X là trích từ dòng A slide 21.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-011 · Đọc kết quả định nhóm ABO trên tấm nhựa và cột gel card');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-012 · Phân biệt hai loại heparin dùng trong sinh hóa và nhiễm sắc thể đồ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'So sánh']::text[], 'Khi rà soát các xét nghiệm sử dụng ống chống đông heparin trong bài LEC 7, sinh viên nhận thấy có hai loại muối heparin khác nhau được ghi ở hai mục:
- Mục 3.3 (sinh hóa huyết học, trang 18): Lithium Heparin.
- Mục 3.6 (công thức nhiễm sắc thể, trang 27): Sodium Heparin.
Câu 1. Liệt kê các xét nghiệm cụ thể thuộc hai mục 3.3 và 3.6 (kể cả xét nghiệm tìm đột biến gen) cùng loại ống đúng theo slide.
Câu 2. Trong nhóm xét nghiệm sinh hóa trang 18, nếu đo hoạt tính enzym G6PD thì có thể tách bỏ hết hồng cầu và chỉ gửi huyết tương không? Giải thích (dựa vào handout).
Câu 3. Một sinh viên gộp chung ''mọi ống heparin đều giống nhau và dùng thay thế nhau cho di truyền lẫn sinh hóa''. Nhận xét đúng hay sai?', 'Câu 1. Mục 3.3 (sinh hóa huyết học): định lượng G6PD, sắt huyết thanh, ferritin, transferrin, vitamin B12, acid folic, IgA/IgG/IgM/IgE — dùng Lithium Heparin (2–3 mL). Mục 3.6 (di truyền huyết học): công thức nhiễm sắc thể dùng Sodium Heparin (2 mL ±10%); tìm đột biến gen dùng EDTA (1,5–2 mL).
Câu 2. Không. G6PD là enzym nằm bên trong hồng cầu, nên đo hoạt tính G6PD cần có hồng cầu (máu toàn phần). Nếu chỉ gửi huyết tương đã tách sẽ mất đối tượng cần đo.
Câu 3. Sai. Phải chọn đúng loại muối heparin và đúng loại mẫu theo từng xét nghiệm (ví dụ lithium heparin cho sinh hóa tránh nhiễu natri, sodium heparin cho nuôi cấy tế bào làm công thức NST, EDTA cho đột biến gen).
Dễ nhầm – Nghĩ rằng chỉ cần là ống ''heparin'' thì dùng chung cho mọi xét nghiệm sinh hóa và di truyền.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 18 và 27; LEC7_Handout_Bao_quan_benh_pham.docx, mục 06 và 09.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-012 · Phân biệt hai loại heparin dùng trong sinh hóa và nhiễm sắc thể đồ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-013 · Phân biệt Coombs trực tiếp (DAT) và Coombs gián tiếp (IAT)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'So sánh']::text[], 'Bảng sau tóm tắt hai ứng dụng giả lập cần dùng nghiệm pháp Coombs (nhắc tới ở slide LEC 7 trang 20):
- Mục tiêu A: Phát hiện kháng thể hoặc bổ thể đã bám sẵn lên hồng cầu của người bệnh ngay trong cơ thể.
- Mục tiêu B: Phát hiện kháng thể tự do lưu hành trong huyết thanh/huyết tương (phục vụ sàng lọc kháng thể bất thường trước truyền máu).
Câu 1. Gọi tên đúng nghiệm pháp (Coombs trực tiếp hay gián tiếp) cho Mục tiêu A và Mục tiêu B.
Câu 2. Theo slide LEC 7 trang 20, cần lấy những loại ống máu nào để phục vụ nhóm xét nghiệm huyết thanh học nhóm máu (kèm nhiệt độ và thời gian bảo quản)?
Câu 3. Nếu Coombs trực tiếp dương tính đơn độc (không có dữ kiện thiếu máu/tăng bilirubin), đã đủ khẳng định người bệnh đang tan máu chưa?', 'Câu 1. Mục tiêu A: Coombs trực tiếp (DAT). Mục tiêu B: Coombs gián tiếp (IAT).
Câu 2. Cần 1 mẫu chống đông EDTA K2/K3 (để lấy hồng cầu) và 1 mẫu không chống đông (để lấy huyết thanh). Bảo quản ≤ 25 °C trong 24 giờ hoặc 2–8 °C trong 48 giờ theo slide.
Câu 3. Chưa đủ. DAT dương tính đơn độc chỉ cho biết có IgG hoặc bổ thể bám trên hồng cầu, chưa tự chứng minh đang có tan máu — cần phối hợp lâm sàng và các bằng chứng phá hủy hồng cầu.
Dễ nhầm – Nhầm lẫn giữa tìm kháng thể bám trên hồng cầu (DAT) và tìm kháng thể tự do trong huyết thanh (IAT).
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 20; LEC7_Handout_Bao_quan_benh_pham.docx, mục 07 (bảng Coombs).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-013 · Phân biệt Coombs trực tiếp (DAT) và Coombs gián tiếp (IAT)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-014 · Đọc ký hiệu nhiễm sắc thể 46,XY,t(8;21) và kết quả phân tử riêng lẻ', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Đọc số liệu']::text[], 'Trong bài giảng LEC 7 có hai hình kết quả xét nghiệm di truyền huyết học độc lập:
- Slide 28: Công thức nhiễm sắc thể `46,XY,t(8;21)`.
- Slide 29: Kết quả xét nghiệm phân tử ghi nhận `PML/RARA` dương tính và `FLT3-ITD` dương tính.
Câu 1. Giải thích ý nghĩa từng phần trong ký hiệu `46,XY,t(8;21)`.
Câu 2. Vì sao đếm đủ tổng số 46 nhiễm sắc thể vẫn có thể bỏ sót bất thường di truyền này?
Câu 3. Một sinh viên gộp hai slide 28 và 29 lại thành ''cùng một người bệnh vừa mang t(8;21) vừa mang PML/RARA''. Vì sao cách gộp đó sai nguyên tắc?', 'Câu 1. `46` là tổng số nhiễm sắc thể trong tế bào; `XY` là cặp nhiễm sắc thể giới tính nam; `t(8;21)` là chuyển đoạn (translocation) liên quan đến nhiễm sắc thể số 8 và số 21.
Câu 2. Chuyển đoạn là bất thường *cấu trúc* giữa hai nhiễm sắc thể, tổng số lượng chiếc vẫn có thể giữ nguyên là 46. Nếu chỉ đếm số lượng mà không khảo sát từng cặp và băng nhiễm sắc thể sẽ bỏ sót.
Câu 3. Hai slide 28 và 29 là hai phiếu minh họa *riêng biệt* cho hai kỹ thuật khác nhau (công thức NST quy ước và xét nghiệm tìm đột biến gen/phân tử), không có dữ kiện khẳng định chúng thuộc về cùng một bệnh nhân.
Dễ nhầm – Mặc nhiên ghép nhiều hình minh họa từ các slide kế tiếp nhau thành kết quả của một người bệnh duy nhất.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 28–29; LEC7_Handout_Bao_quan_benh_pham.docx, mục 08.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-014 · Đọc ký hiệu nhiễm sắc thể 46,XY,t(8;21) và kết quả phân tử riêng lẻ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-015 · Giải thích sự khác nhau giữa ống EDTA và ống citrat ở hai mẫu bệnh phẩm', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'So sánh']::text[], 'Bảng sau tóm tắt hai chỉ định thường gặp cùng hai loại ống chống đông:
| Chỉ định | Ống chuẩn theo slide | Thời gian vận chuyển/bảo quản tối đa |
|---|---|---|
| Tổng phân tích tế bào máu | EDTA K2 hoặc K3 | 24 giờ (2–26 °C) |
| Đông máu (PT, aPTT, fibrinogen) | Natri citrat 3,2% hoặc 3,8% | 2 giờ (15–25 °C với máu toàn phần) |
Câu 1. Giải thích vì sao máu đếm tế bào cần ống EDTA giữ nguyên trạng thái tế bào rời rạc, còn xét nghiệm đông máu chọn natri citrat.
Câu 2. Nếu một mẫu máu toàn phần làm PT được lấy lúc 08:00 nhưng đến 11:30 mới chuyển tới phòng xét nghiệm (để ở nhiệt độ phòng 22 °C), mẫu có còn đạt mốc thời gian trên slide không?
Câu 3. Nếu người bệnh dùng thuốc chống đông nhưng trên phiếu xét nghiệm đông máu không ghi nhận điều này, kết quả xét nghiệm có thể bị diễn giải sai thế nào?', 'Câu 1. EDTA tạo phức bền với Ca²⁺ giúp giữ máu không đông và bảo tồn tương đối số lượng/hình thái tế bào để đếm tế bào. Natri citrat cũng giữ Ca²⁺ nhưng theo tỷ lệ chuẩn (9:1) có thể *đảo ngược* bằng cách thêm lại Ca²⁺ trong phòng xét nghiệm để khởi động và đo thời gian đông máu.
Câu 2. Không đạt. Từ 08:00 đến 11:30 là 3 giờ 30 phút, vượt quá mốc gửi mẫu 2 giờ cho máu toàn phần đông máu theo slide trang 16 (dù nhiệt độ 22 °C vẫn nằm trong 15–25 °C).
Câu 3. Kết quả PT/aPTT kéo dài có thể bị hiểu nhầm là rối loạn/thiếu yếu tố đông máu bệnh lý bẩm sinh hay mắc phải thay vì tác dụng của thuốc chống đông người bệnh đang dùng.
Dễ nhầm – Dùng ống EDTA lấy máu làm PT/aPTT vì nghĩ ''cũng là chất chống đông gắn Ca²⁺''.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 2, 11, 16; LEC7_Handout_Bao_quan_benh_pham.docx, mục 01, 04–05.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-015 · Giải thích sự khác nhau giữa ống EDTA và ống citrat ở hai mẫu bệnh phẩm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-016 · Giải tình huống lâm sàng cuối bài LEC 7 (nghi bệnh lý tủy và chảy máu)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Tình huống thực hành']::text[], 'Dựa vào tình huống ở slide LEC 7 trang 30–31: Nam 67 tuổi, sốt cao 39 °C khoảng 10 ngày, hoa mắt chóng mặt, chấm nốt xuất huyết rải rác toàn thân, chảy máu chân răng rỉ rả không cầm; xét nghiệm tuyến tỉnh ghi bạch cầu ngoại vi tăng cao.
Câu 1. Cần ưu tiên các xét nghiệm tế bào nào (bắt đầu từ máu ngoại vi trước hay tủy xương) và nêu yêu cầu bệnh phẩm tương ứng?
Câu 2. Có cần chỉ định thăm dò đông cầm máu không? Yêu cầu đối với ống bệnh phẩm đông máu?
Câu 3. Vì sao chưa đủ căn cứ để kết luận chắc chắn chẩn đoán bệnh bạch cầu cấp hay chỉ định truyền máu ngay từ các dòng thông tin trên?', 'Câu 1. Ưu tiên làm tổng phân tích tế bào máu kèm phân loại bạch cầu và huyết đồ (lam máu ngoại vi) trước; dùng ống EDTA K2/K3, bảo quản 2–26 °C (theo slide tối đa 24 giờ, nhưng vì chảy máu cần chuyển làm khẩn). Nếu nghi bệnh lý tủy, bác sĩ cân nhắc tủy đồ (dịch tủy EDTA 1–2 mL) và sinh thiết tủy (lõi mô cố định parafin) sau khi đánh giá nguy cơ chảy máu.
Câu 2. Có. Xuất huyết da và niêm mạc gợi ý rối loạn cầm máu ban đầu nhưng vẫn cần đánh giá cả đông máu huyết tương (PT, aPTT, fibrinogen, có thể bổ sung TT/D-dimer). Lấy riêng ống natri citrat 3,2% hoặc 3,8%, đúng vạch 2 mL (±10%), giữ 15–25 °C và gửi trong vòng 2 giờ.
Câu 3. Đề chưa cung cấp giá trị cụ thể của Hb, số lượng tiểu cầu, công thức bạch cầu chi tiết, hình thái tế bào non hay tình trạng huyết động/đông máu nên chưa thể kết luận bệnh bạch cầu cấp hay truyền máu ngay.
Dễ nhầm – Nhìn bạch cầu tăng cao kèm sốt và chảy máu là vội khẳng định chẩn đoán mà bỏ qua các xét nghiệm huyết đồ và đông máu cơ bản.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 11, 13, 16, 30–31; LEC7_Handout_Bao_quan_benh_pham.docx, mục 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-016 · Giải tình huống lâm sàng cuối bài LEC 7 (nghi bệnh lý tủy và chảy máu)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-017 · Phát hiện mâu thuẫn kỹ thuật khi cấp đông mẫu nhiễm sắc thể đồ', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Phân tích sai số']::text[], 'Slide LEC 7 trang 27 ghi về hai xét nghiệm di truyền huyết học:
- Công thức nhiễm sắc thể: máu ngoại vi hoặc dịch tủy chống đông Sodium heparin, 2 mL (±10%), bảo quản `≤ −20 °C trong 6 tháng`.
- Tìm đột biến gen: máu hoặc dịch tủy chống đông EDTA, 1,5–2 mL, bảo quản `≤ −20 °C trong 6 tháng`.
Câu 1. Đối chiếu lưu ý kỹ thuật trong handout LEC 7 (mục 08–09), vì sao *không được cấp đông* mẫu máu/tủy tươi dùng cho xét nghiệm công thức nhiễm sắc thể quy ước?
Câu 2. Phân biệt sự khác nhau về đối tượng khảo sát giữa công thức nhiễm sắc thể (cần tế bào ở pha nào?) và xét nghiệm đột biến gen (cần phân tử nào?).
Câu 3. Nêu lưu ý đối với mẫu làm xét nghiệm tìm đột biến gen (phân biệt mẫu ban đầu với DNA/RNA đã tách).', 'Câu 1. Công thức nhiễm sắc thể (karyotype) quy ước cần nuôi cấy *tế bào còn sống* để phân tích bộ nhiễm sắc thể khi tế bào đang phân chia. Nếu cấp đông mẫu tươi ở −20 °C, tế bào bị vỡ/chết và không thể phân chia để làm tiêu bản nhiễm sắc thể đồ.
Câu 2. Công thức nhiễm sắc thể cần tế bào sống còn khả năng phân chia để quan sát toàn bộ cấu trúc và số lượng NST. Xét nghiệm đột biến gen phân tích vật liệu di truyền (DNA/RNA) nên không đòi hỏi tế bào còn sống sau khi đã tách chiết bảo quản phù hợp.
Câu 3. Cần phân biệt rõ mẫu máu/dịch tủy tươi ban đầu với vật liệu DNA/RNA đã tách chiết và luôn tra quy định bảo quản riêng của phòng xét nghiệm thực hiện cho từng đích gen.
Dễ nhầm – Áp dụng máy móc dòng ''≤ −20 °C trong 6 tháng'' trên slide 27 để đem cấp đông ống máu tươi làm nhiễm sắc thể đồ.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 27; LEC7_Handout_Bao_quan_benh_pham.docx, mục 08 (hộp lưu ý slide 27) và mục 09.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-017 · Phát hiện mâu thuẫn kỹ thuật khi cấp đông mẫu nhiễm sắc thể đồ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-018 · Đánh giá sai lệch thể tích citrat khi hematocrit rất cao', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Dự đoán thay đổi']::text[], 'Giả sử ống Natri citrat chuẩn được thiết kế theo tỷ lệ 9 phần máu : 1 phần dung dịch citrat cho người có hematocrit (Hct) bình thường.
Xét hai mẫu máu đều lấy *đúng vạch 2,0 mL* (đạt tiêu chuẩn thể tích ±10%):
- Mẫu A: Hct = 40% (0,40).
- Mẫu B: Hct = 65% (0,65).
Câu 1. Tính thể tích huyết tương ước tính (mL) có trong 2,0 mL máu toàn phần của Mẫu A và Mẫu B.
Câu 2. Vì sao dù Mẫu B lấy đúng vạch 2,0 mL, nồng độ citrat tự do trên mỗi mL huyết tương ở Mẫu B vẫn tăng vọt so với Mẫu A? Hậu quả lên PT và aPTT?
Câu 3. Theo handout LEC 7 (mục 05), từ ngưỡng Hct nào trở lên phòng xét nghiệm cần xem xét điều chỉnh lượng citrat?', 'Câu 1. Công thức: Thể tích huyết tương = Thể tích máu × (1 − Hct).
Mẫu A: 2,0 × (1 − 0,40) = 1,20 mL huyết tương. Mẫu B: 2,0 × (1 − 0,65) = 0,70 mL huyết tương.
Câu 2. Citrat chỉ nằm và gắn Ca²⁺ trong phần *huyết tương*. Với cùng lượng dung dịch citrat cố định trong ống, Mẫu B chỉ có 0,70 mL huyết tương (thấp hơn gần một nửa so với 1,20 mL của A) nên nồng độ citrat tương đối trở nên dư thừa mạnh, giữ lại nhiều Ca²⁺ hơn khi xét nghiệm → có thể làm PT và aPTT *kéo dài giả*.
Câu 3. Khi Hct > 55%, phòng xét nghiệm cần xem xét điều chỉnh lượng citrat theo quy trình chuẩn.
Dễ nhầm – Nghĩ rằng cứ lấy máu đủ tới vạch định mức là đảm bảo đúng tỷ lệ huyết tương – citrat ở mọi bệnh nhân.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 16; LEC7_Handout_Bao_quan_benh_pham.docx, mục 05 (trường hợp đặc biệt Hct > 55%); sách/Bai-07-Sinh-ly-mau.md, dòng 52 (định nghĩa Hct). Dữ liệu Mẫu A, B là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-018 · Đánh giá sai lệch thể tích citrat khi hematocrit rất cao');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-019 · Nhận diện giới hạn và sai thuật ngữ trong nhóm xét nghiệm đông máu', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Nhận diện giới hạn']::text[], 'Một phiếu kiểm tra nội bộ phòng xét nghiệm ghi nhận ba vấn đề:
1. Tài liệu tóm tắt chép từ slide LEC 7 trang 15 viết tắt APTT là ''Thời gian prothrombin hoạt hóa từng phần''.
2. Một mẫu xét nghiệm ghi kết quả D-dimer tăng cao; người đọc kết luận ngay: ''Chắc chắn người bệnh đang bị thuyên tắc phổi.''
3. Một mẫu máu EDTA dùng cho tổng phân tích tế bào máu bị để 20 giờ ở 25 °C trước khi kéo lam làm huyết đồ.
Câu 1. Đính chính thuật ngữ APTT ở vấn đề (1) và phân biệt rõ PT và aPTT cùng khảo sát thêm con đường nào.
Câu 2. Giải thích vì sao kết luận từ D-dimer ở vấn đề (2) vượt quá bằng chứng dữ kiện.
Câu 3. Ở vấn đề (3), dù mốc vận chuyển trên slide là 24 giờ (2–26 °C), tại sao handout vẫn lưu ý cần kéo lam sớm khi làm huyết đồ?', 'Câu 1. Chữ T đầu tiên trong aPTT là *thromboplastin* (thời gian thromboplastin từng phần hoạt hóa), không phải prothrombin (prothrombin là của PT). Ngoài đường nội sinh (aPTT) và ngoại sinh (PT), cả hai đều khảo sát thêm *con đường đông máu chung*.
Câu 2. D-dimer tăng chỉ cho thấy đã có quá trình tạo fibrin liên kết chéo và plasmin phân giải fibrin đó; riêng chỉ số D-dimer không đặc hiệu để xác định nguyên nhân hay vị trí (có thể do nhiều tình huống huyết khối, DIC, sau chấn thương/phẫu thuật...).
Câu 3. Mốc vận chuyển 24 giờ cho máy đếm tế bào không đảm bảo mọi đặc điểm hình thái tế bào còn nguyên vẹn trên tiêu bản đến cuối thời hạn; để quá lâu có thể làm biến đổi hình thái tế bào và khó đánh giá huyết đồ chính xác.
Dễ nhầm – Xem D-dimer dương tính là bằng chứng khẳng định duy nhất cho một vị trí huyết khối cụ thể.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 11, 15; LEC7_Handout_Bao_quan_benh_pham.docx, mục 03 (huyết đồ) và mục 04 (hộp sửa thuật ngữ slide 15, D-dimer). Ba tình huống kiểm tra là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-019 · Nhận diện giới hạn và sai thuật ngữ trong nhóm xét nghiệm đông máu');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L07-020 · Rà soát kế hoạch lấy mẫu đa xét nghiệm cho một bệnh nhân', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC07', 'Dự đoán thay đổi']::text[], 'Một bệnh nhân cần lấy máu trong cùng một lần cho năm chỉ định:
(a) Tổng phân tích tế bào máu và đếm tế bào dòng chảy;
(b) PT, aPTT, fibrinogen;
(c) Điện di protein huyết thanh;
(d) Định lượng sắt huyết thanh và ferritin;
(e) Định nhóm máu ABO, Rh trước khi có thể truyền máu.
Câu 1. Liệt kê số lượng và loại ống tối thiểu cần chuẩn bị cho cả năm chỉ định trên (theo slide LEC 7).
Câu 2. Sắp xếp thứ tự lấy các ống vừa liệt kê theo đúng quy tắc slide trang 6 để tránh nhiễm chéo phụ gia.
Câu 3. Nếu người lập kế hoạch lỡ dùng ống *huyết tương heparin* thay cho *huyết thanh* ở chỉ định (c) điện di protein huyết thanh, dải băng bất thường nào có nguy cơ xuất hiện gây nhầm lẫn?', 'Câu 1. Chuẩn bị theo các loại ống của slide LEC 7: (1) 1 ống Natri citrat (3,2% hoặc 3,8%, 2 mL) cho (b); (2) 2 ống không chống đông (hoặc kiểm tra lượng đủ cho (c) Serum HTM 1,5–2 mL và phần huyết thanh của (e)); (3) 1 ống Lithium heparin (2–3 mL) cho (d); (4) các ống EDTA K2/K3 (cho (a) máu ngoại vi + dòng chảy 1,5–2 mL và phần hồng cầu của (e) — cần tuân theo thể tích và yêu cầu tách mẫu riêng của từng khoa xét nghiệm, đặc biệt ngân hàng máu luôn yêu cầu ống định nhóm riêng ghi nhãn chuẩn).
Câu 2. Theo slide LEC 7 trang 6: ống Citrat → ống tách huyết thanh (không chống đông) → ống Heparin → ống EDTA.
Câu 3. Trong huyết tương vẫn còn *fibrinogen* (khác huyết thanh đã đông). Khi điện di protein huyết thanh bằng mẫu huyết tương, fibrinogen còn lại có thể tạo thêm một dải băng dễ gây nhầm lẫn trên điện di đồ.
Dễ nhầm – Tiện tay gom cả ống điện di protein huyết thanh lẫn định nhóm máu vào một ống heparin hoặc dùng huyết tương thay huyết thanh.
Nguồn cho câu 1–3 – LEC 7. Bảo quản bệnh phẩm.pdf, trang 6, 11, 16, 18, 20, 23, 26; LEC7_Handout_Bao_quan_benh_pham.docx, mục 07 (điện di protein).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L07-020 · Rà soát kế hoạch lấy mẫu đa xét nghiệm cho một bệnh nhân');

-- --- LEC08 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-001 · Phân loại cơ quan bạch huyết trung ương và ngoại vi', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Phân loại']::text[], 'Danh sách bảy cơ quan/cấu trúc thuộc hệ bạch huyết – miễn dịch trích từ slide LEC 8 trang 5: tủy xương, tuyến ức, nang bạch huyết, mảng Peyer, bạch hạch (hạch bạch huyết), lách, các cơ quan lympho – biểu mô (hạnh nhân).
Câu 1. Xếp bảy cơ quan/cấu trúc trên thành hai nhóm: cơ quan bạch huyết trung ương và cơ quan bạch huyết ngoại vi.
Câu 2. Nêu vai trò chính của hai cơ quan bạch huyết trung ương.
Câu 3. Dựa vào slide trang 4, mô bạch huyết được cấu tạo từ hai thành phần chính nào?', 'Câu 1. Trung ương: tủy xương, tuyến ức. Ngoại vi: nang bạch huyết, mảng Peyer, bạch hạch, lách, cơ quan lympho – biểu mô (vòng Waldeyer/hạnh nhân).
Câu 2. Tủy xương sinh những tế bào tiền thân của lympho bào và đại thực bào (đồng thời nơi phát triển chính dòng B ở người). Tuyến ức là nơi lympho T phát triển và trưởng thành.
Câu 3. Mô võng và những tế bào tự do (lympho bào, tương bào, đại thực bào, tế bào trình diện kháng nguyên).
Dễ nhầm – Xếp lách hoặc hạch bạch huyết vào cơ quan bạch huyết trung ương vì chúng rất giàu lympho bào.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 4–5.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-001 · Phân loại cơ quan bạch huyết trung ương và ngoại vi');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-002 · Phân biệt ba kích thước lympho bào, tương bào và đại thực bào', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Đọc bảng']::text[], 'Bảng mô tả ba loại lympho bào theo slide LEC 8 trang 9:
| Loại lympho | Đường kính (µm) | Đặc điểm nhân và bào tương |
|---|---|---|
| Nhỏ | 4–7 | Nhân nhỏ đậm đặc, viền bào tương rất hẹp, ít bào quan |
| Trung bình | 7–11 | Nhân tương đối lớn, hạt nhân rõ, bào tương bắt màu base đậm |
| Lớn | 11–15 | Nhân lớn nhạt màu, 1–2 hạt nhân, bào tương nhiều, giàu bào quan |
Câu 1. So sánh độ phát triển bào quan (bộ Golgi, lưới nội chất có hạt/RER, ti thể) giữa lympho nhỏ và lympho lớn.
Câu 2. Mô tả đặc điểm nhân và bào tương điển hình giúp nhận diện *tương bào* (slide trang 12), kèm chức năng chính.
Câu 3. Nguồn gốc trực tiếp của đại thực bào là từ loại bạch cầu nào và hai chức năng chính của nó?', 'Câu 1. Lympho nhỏ có bào quan kém phát triển (Golgi nhỏ, ít ti thể và lysosom, không có RER). Lympho lớn có bào quan phát triển (Golgi lớn, nhiều ti thể, lysosom và RER).
Câu 2. Tương bào (10–20 µm) có nhân nằm lệch về một phía, chất nhiễm sắc xếp hình nan hoa bánh xe; bào tương bắt màu base mạnh (lưới nội chất hạt rất phát triển), có thể thấy thể Russell. Chức năng chính là tiết kháng thể (vào khoảng gian bào; riêng ở lách tiết trực tiếp vào máu).
Câu 3. Đại thực bào có nguồn gốc từ bạch cầu đơn nhân (mono). Chức năng: ẩm bào/thực bào vật lạ và trình diện kháng nguyên.
Dễ nhầm – Nghĩ có thể nhìn kích thước lympho nhỏ hay lớn trên lam thường để phân biệt tế bào B và T.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 9, 12–13.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-002 · Phân biệt ba kích thước lympho bào, tương bào và đại thực bào');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-003 · Cấu tạo ba vùng của nang bạch huyết (trung tâm sinh sản)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Đọc bảng']::text[], 'Nang bạch huyết là khối lympho bào (0,2–1 mm) thường gặp ở hạch, lách, niêm mạc đường hô hấp, tiêu hóa (như mảng Peyer), tiết niệu. Slide LEC 8 trang 26 chia trung tâm sinh sản thành vùng tối, vùng chuyển tiếp và vùng sáng.
Câu 1. Phân biệt mật độ tế bào và hình ảnh gián phân (phân bào) giữa vùng tối và vùng sáng.
Câu 2. Dòng lympho nào chiếm ưu thế và hoạt động tăng sinh mạnh tại trung tâm sinh sản sau khi tiếp xúc kháng nguyên?
Câu 3. Theo slide trang 27, mỗi trung tâm sinh sản có tương bào tạo kháng thể mang tính đặc hiệu như thế nào?', 'Câu 1. Vùng tối: chứa nguyên bào lympho, lympho nhiều kích thước, đại thực bào và có *hình ảnh gián phân*. Vùng sáng: mật độ tế bào tự do thưa hơn, ít đại thực bào, *không có hình ảnh gián phân*, nổi bật tế bào võng.
Câu 2. Lympho B (slide trang 27: nơi lympho B hoạt động tăng sinh sau khi tiếp xúc với kháng nguyên).
Câu 3. Mỗi trung tâm sinh sản tạo tương bào sản xuất các kháng thể *đơn đặc hiệu*.
Dễ nhầm – Nhầm lẫn vùng sáng của trung tâm sinh sản với vùng tủy nhạt của tuyến ức.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 25–27.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-003 · Cấu tạo ba vùng của nang bạch huyết (trung tâm sinh sản)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-004 · Đường máu đi và hàng rào máu – tủy xương', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Sắp thứ tự']::text[], 'Dựa vào slide LEC 8 trang 15–16, hệ thống mạch máu ở tủy xương dẫn máu nuôi dưỡng khoang tạo máu và đưa tế bào máu ra tuần hoàn.
Câu 1. Sắp xếp đúng đường đi của máu qua tủy xương từ động mạch dinh dưỡng đến tĩnh mạch trung tâm (slide trang 15).
Câu 2. Kể tên ba thành phần của hàng rào máu – tủy xương (tính từ lòng xoang ra ngoài) theo slide trang 16.
Câu 3. Tủy xương có hệ thống mạch bạch huyết riêng hay không?', 'Câu 1. Động mạch dinh dưỡng → động mạch trung tâm → xoang mạch → tiểu tĩnh mạch → tĩnh mạch trung tâm.
Câu 2. (1) Lớp tế bào nội mô có lỗ nội mô (cửa sổ); (2) màng đáy không liên tục; (3) tế bào ngoại mạc.
Câu 3. Theo slide LEC 8 trang 16, tủy xương *không có* hệ thống mạch bạch huyết.
Dễ nhầm – Cho rằng mọi cơ quan tạo máu hoặc cơ quan bạch huyết đều có màng đáy xoang liên tục và mạch bạch huyết dày đặc.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 15–16.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-004 · Đường máu đi và hàng rào máu – tủy xương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-005 · Đặc điểm mô học phân biệt vùng vỏ và vùng tủy tuyến ức', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Phân biệt']::text[], 'Bảng đối chiếu mô học một tiểu thùy tuyến ức (0,5–2 mm) trích từ slide LEC 8 trang 20–24:
| Đặc điểm | Vùng vỏ | Vùng tủy |
|---|---|---|
| Mật độ tế bào | Dày đặc | Thưa hơn |
| Hàng rào máu – tuyến ức | Có | Không |
| Cấu trúc đặc trưng hình vòng đồng tâm | Không | ? |
Câu 1. Điền tên cấu trúc đặc trưng ở vùng tủy tuyến ức.
Câu 2. Kể tên năm lớp cấu tạo nên hàng rào máu – tuyến ức ở vùng vỏ (slide trang 22).
Câu 3. Kể tên ba hormon chính của tuyến ức được nêu trên slide trang 24 (ghi rõ nguồn tế bào tiết).', 'Câu 1. Tiểu thể Hassall.
Câu 2. Năm lớp (slide trang 22): (1) tế bào nội mô; (2) màng đáy mạch; (3) khoảng quanh mao mạch; (4) lá đáy của tế bào võng (biểu mô); (5) bào tương của tế bào võng (biểu mô).
Câu 3. Tế bào biểu mô tuyến ức tiết *thymulin* (xúc tác gắn thụ thể trên lympho T chưa trưởng thành) và *thymopoietin* (thúc đẩy biệt hóa tế bào tuyến ức). Tế bào võng – biểu mô tiết *thymosin* (kích thích biệt hóa, sinh sản lympho T ở tuyến ức và cơ quan BH ngoại vi).
Dễ nhầm – Nghĩ tuyến ức có nang bạch huyết có trung tâm sinh sản giống hạch bạch huyết.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 20–24.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-005 · Đặc điểm mô học phân biệt vùng vỏ và vùng tủy tuyến ức');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-006 · Ba thành phần cấu tạo và ba vùng mô bạch huyết của hạch', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Đọc bảng']::text[], 'Slide LEC 8 trang 28–32 mô tả cấu tạo vi thể của bạch hạch (hạch bạch huyết, đường kính thường 3–5 mm, hình trứng/thận).
Câu 1. Nêu ba thành phần cấu tạo lớn của một hạch (slide trang 29).
Câu 2. Ghi loại lympho bào chiếm ưu thế ở vùng vỏ (trong nang) và vùng cận vỏ của hạch.
Câu 3. Tiểu tĩnh mạch sau mao mạch có tế bào nội mô cao nằm ở vùng nào của hạch?', 'Câu 1. Mô chống đỡ (vỏ xơ, vách xơ, dây xơ và lưới nền mô võng), xoang bạch huyết (dưới vỏ, quanh nang, tủy) và mô bạch huyết trong hạch (vỏ, cận vỏ, tủy).
Câu 2. Vùng vỏ (trung tâm sinh sản trong nang): ưu thế lympho B. Vùng cận vỏ: ưu thế lympho T.
Câu 3. Nằm ở vùng cận vỏ (ranh giới giữa vùng vỏ và vùng tủy).
Dễ nhầm – Nghĩ rằng vùng vỏ của hạch là vùng ưu thế lympho T.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 28–32.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-006 · Ba thành phần cấu tạo và ba vùng mô bạch huyết của hạch');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-007 · Phân biệt tủy trắng và tủy đỏ trên lát cắt lách', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Phân biệt']::text[], 'Trên mặt cắt tươi của lách có hai phần nổi bật: những điểm trắng (tiểu thể Malpighi) và phần mô đỏ thẫm (tủy đỏ).
Câu 1. Xác định vị trí ưu thế của lympho T và lympho B bên trong tủy trắng lách (slide trang 36).
Câu 2. Tủy đỏ lách gồm hai cấu trúc chính nào xen kẽ nhau (slide trang 37)?
Câu 3. Nêu bốn chức năng chính của lách theo slide trang 44.', 'Câu 1. Áo bạch huyết quanh động mạch (PALS) tập trung lympho T (tương đương vùng cận vỏ của hạch). Trung tâm sinh sản (thường lệch vị trí so với động mạch trung tâm) tập trung lympho B.
Câu 2. Xoang tĩnh mạch (mao mạch kiểu xoang ngoằn ngoèo) xen kẽ các dây tế bào (dây lách / dây Billroth).
Câu 3. (1) Tạo tế bào máu (phôi thai tạo HC/BC hạt; sau sinh tủy trắng tạo lympho bào); (2) bảo vệ, làm sạch dòng máu; (3) tiêu hủy hồng cầu và tế bào khác già yếu; (4) tích trữ máu.
Dễ nhầm – Cho rằng lách có cấu trúc chia thành vỏ, cận vỏ và tủy giống hạch bạch huyết.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 34, 36–37, 44.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-007 · Phân biệt tủy trắng và tủy đỏ trên lát cắt lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-008 · Thành phần vòng Waldeyer và phân biệt hai hạnh nhân biểu mô lát tầng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Đọc bảng']::text[], 'Vòng bạch huyết quanh họng (vòng Waldeyer) gồm các cơ quan lympho – biểu mô: hạnh nhân lưỡi, hạnh nhân khẩu cái, hạnh nhân họng và hạnh nhân vòi.
Câu 1. Hai loại hạnh nhân nào có biểu mô phủ là biểu mô lát tầng không sừng hóa (slide trang 46–47)?
Câu 2. Nêu hai điểm khác nhau giúp phân biệt hạnh nhân lưỡi và hạnh nhân khẩu cái trên tiêu bản (số khe và đường mở của tuyến nước bọt).
Câu 3. Biểu mô phủ của hạnh nhân họng thường là loại biểu mô nào (khác hai hạnh nhân trên)?', 'Câu 1. Hạnh nhân lưỡi và hạnh nhân khẩu cái.
Câu 2. (1) Hạnh nhân khẩu cái có 10–15 khe sâu chia nhánh/hạnh nhân và có vách liên kết chia thùy; hạnh nhân lưỡi có các khe sâu ở gốc lưỡi sau V lưỡi. (2) Ở hạnh nhân lưỡi, ống bài xuất tuyến nước bọt mở thẳng vào đáy các khe biểu mô; ở hạnh nhân khẩu cái, tuyến nước bọt có đường bài xuất riêng.
Câu 3. Biểu mô đường hô hấp (trụ giả tầng có lông chuyển và tế bào đài, kèm nếp gấp/hố nông theo handout).
Dễ nhầm – Nghĩ tất cả các hạnh nhân của vòng Waldeyer đều phủ biểu mô lát tầng không sừng hóa.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 45–47; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 11 (bảng phân biệt).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-008 · Thành phần vòng Waldeyer và phân biệt hai hạnh nhân biểu mô lát tầng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-009 · Lần theo đường đi của bạch huyết qua hạch và chức năng lọc', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Sơ đồ']::text[], 'Một vi sinh vật xâm nhập vào mô ở vùng họng và theo dịch bạch huyết đi tới hạch bạch huyết cổ lân cận.
Câu 1. Sắp xếp đúng đường đi của dòng bạch huyết xuyên qua hạch: mạch bạch huyết đến → ... → mạch bạch huyết đi ở rốn hạch (slide trang 28, 31).
Câu 2. Mô tả cấu trúc thành và lòng xoang bạch huyết (màng đáy, tế bào võng, đại thực bào) giúp hạch giữ và lọc hiệu quả vật lạ.
Câu 3. Dựa vào sự khác nhau giữa mạch bạch huyết và tuần hoàn máu, nếu có tác nhân lạ lưu hành chủ yếu *trong máu* thì cơ quan ngoại vi nào sẽ lọc trực tiếp thay vì hạch?', 'Câu 1. Mạch bạch huyết đến (qua bao xơ ở mặt lồi) → xoang dưới vỏ → xoang quanh nang (dọc bè/vách xơ) → xoang tủy → mạch bạch huyết đi (rời hạch tại rốn hạch).
Câu 2. Lòng xoang có các tế bào võng hình sao đan ngang làm chậm và sàng lọc dòng dịch; thành xoang lót tế bào nội mô, không thấy màng đáy liên tục và có đại thực bào mang nhiều vi nhung mao, nhánh bào tương nhỏ nhô vào lòng xoang để bắt giữ vật lạ.
Câu 3. Lách, vì lách là cơ quan bạch huyết nằm trên đường tuần hoàn máu (hạch nằm trên đường mạch bạch huyết).
Dễ nhầm – Nghĩ rằng mạch bạch huyết đi và đến cùng đi vào qua rốn hạch hoặc nghĩ xoang hạch dẫn máu như xoang lách.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 28, 31, 33; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 07.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-009 · Lần theo đường đi của bạch huyết qua hạch và chức năng lọc');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-010 · Phối hợp tế bào B và T trong hạch khi đáp ứng miễn dịch', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Giải thích cơ chế']::text[], 'Khi bị viêm nhiễm tại vùng dẫn lưu, một hạch cổ to lên rõ và trên tiêu bản thấy nhiều trung tâm sinh sản phát triển trong vùng vỏ.
Câu 1. Theo slide LEC 8 trang 11, phân biệt hai nhánh biệt hóa chính của lympho bào T (miễn dịch tế bào) và lympho bào B (miễn dịch dịch thể).
Câu 2. Vì sao các lympho bào từ máu đi vào hạch lại tập trung đi qua tiểu tĩnh mạch sau mao mạch có tế bào nội mô cao (HEV) ở vùng cận vỏ?
Câu 3. Khi đáp ứng miễn dịch lắng xuống, tương bào trong dây tủy và trung tâm sinh sản ở vùng vỏ thay đổi ra sao?', 'Câu 1. Dòng T (qua tuyến ức) khi gặp kháng nguyên tạo nguyên bào T → tế bào hiệu ứng T (T gây độc tế bào, T tiết lymphokin, T hỗ trợ) và tế bào nhớ — đảm nhiệm miễn dịch tế bào. Dòng B khi gặp kháng nguyên tạo nguyên bào B → tương bào (tiết kháng thể) và tế bào nhớ — đảm nhiệm miễn dịch dịch thể.
Câu 2. Vùng cận vỏ giàu lympho T và tế bào trình diện kháng nguyên; HEV là cửa ngõ để lympho bào từ dòng máu rời mạch vào mô hạch, thuận tiện cho sự gặp gỡ giữa tế bào trình diện kháng nguyên, T và B.
Câu 3. Trung tâm sinh sản có tính động: xuất hiện và phát triển mạnh khi lympho B tăng sinh đáp ứng kháng nguyên, rồi thu nhỏ/biến mất dần khi đáp ứng miễn dịch kết thúc (slide trang 27).
Dễ nhầm – Nghĩ rằng mọi lympho bào trong hạch đều đi vào qua mạch bạch huyết đến.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 11, 27, 32; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 06 và 08.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-010 · Phối hợp tế bào B và T trong hạch khi đáp ứng miễn dịch');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-011 · Liên hệ cấu trúc xoang tĩnh mạch lách với lọc hồng cầu già', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Giải thích cơ chế']::text[], 'Slide LEC 8 trang 40–42 mô tả xoang tĩnh mạch lách có các tế bào nội mô hình thoi dài ~100 µm xếp song song trục mạch, cách nhau bởi khe hẹp 2–3 µm, màng đáy không liên tục dạng dải mảnh và không có lớp cơ trơn.
Câu 1. Theo mô hình tuần hoàn *mở* (trong ba giả thiết ở slide trang 42), hồng cầu đi từ mao mạch tận qua đâu để vào lại xoang tĩnh mạch?
Câu 2. Giải thích vì sao cấu trúc khe hẹp 2–3 µm lại giúp lách chọn lọc giữ lại hồng cầu già hoặc kém mềm dẻo.
Câu 3. So sánh màng đáy của xoang tĩnh mạch lách với màng đáy của tĩnh mạch tủy lách (slide trang 40–41).', 'Câu 1. Theo tuần hoàn mở, máu từ mao mạch tận đổ vào các dây lách (dây Billroth); sau đó hồng cầu phải chui qua các khe hẹp giữa tế bào nội mô để đi vào lòng xoang tĩnh mạch rồi về tĩnh mạch tủy.
Câu 2. Hồng cầu bình thường hình đĩa lõm mềm dẻo có thể biến dạng để lọt qua khe 2–3 µm (nhỏ hơn đường kính hồng cầu bình thường). Hồng cầu già hoặc bất thường kém biến dạng bị mắc kẹt lại ở dây lách và bị đại thực bào thực bào tiêu hủy.
Câu 3. Xoang tĩnh mạch có màng đáy *không liên tục* (thu lại thành các dải mảnh quây quanh mạch) và không có cơ trơn; tĩnh mạch tủy có màng đáy *liên tục* và có 1 lớp cơ trơn bên ngoài.
Dễ nhầm – Nghĩ rằng tĩnh mạch tủy và xoang tĩnh mạch lách có cùng cấu trúc thành mạch.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 37, 40–42; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-011 · Liên hệ cấu trúc xoang tĩnh mạch lách với lọc hồng cầu già');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-012 · Đường đi của máu động mạch trong nhu mô lách và vỏ Schweigger–Seidel', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Sắp thứ tự']::text[], 'Dựa vào slide LEC 8 trang 38–39 và 41, sinh viên lần theo đường tuần hoàn máu qua lách từ lúc đi vào đến lúc rời khỏi rốn lách.
Câu 1. Sắp xếp đúng thứ tự nhánh động mạch đi vào lách: nhánh động mạch lách (qua rốn lách) → ... → mao mạch tận (slide trang 38).
Câu 2. Mô tả cấu tạo của vỏ Schweigger–Seidel quanh mao mạch có vỏ bọc hình thoi và vai trò của nó.
Câu 3. Sắp xếp đường tĩnh mạch rời khỏi lách: xoang tĩnh mạch → ... → nhánh tĩnh mạch lách ra khỏi rốn lách (slide trang 41).', 'Câu 1. Nhánh động mạch lách (qua rốn lách) → động mạch trung tâm (Ø 0,2 mm) → tiểu động mạch bút lông (40–50 µm, dài 1 mm) → mao mạch có vỏ bọc / không có vỏ bọc → mao mạch tận.
Câu 2. Vỏ Schweigger–Seidel là lớp tế bào võng và đại thực bào đứng quây quanh mao mạch có vỏ bọc (nơi nội mô nhiều khe, màng đáy không liên tục). Hồng cầu và bạch cầu có hạt chuyển qua vỏ bọc này vào tủy đỏ, nơi đại thực bào có thể lọc giữ các phần tử lạ.
Câu 3. Xoang tĩnh mạch → tĩnh mạch tủy → tĩnh mạch bè xơ → nhánh của tĩnh mạch lách ra khỏi rốn lách.
Dễ nhầm – Nhầm lẫn rằng mạch bạch huyết phân bố khắp tủy đỏ lách (slide trang 43: mạch bạch huyết chỉ thấy trong vỏ xơ, bè xơ lớn và bè xơ vùng rốn lách).
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 38–39, 41, 43.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-012 · Đường đi của máu động mạch trong nhu mô lách và vỏ Schweigger–Seidel');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-013 · Vị trí ba dòng tế bào trong khoang tạo máu tủy xương', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Giải thích cơ chế']::text[], 'Slide LEC 8 trang 19 mô tả các tế bào đang phát triển trong khoang tạo huyết có vị trí nhất định:
- Dòng hồng cầu: tạo đảo nguyên hồng cầu, gần tế bào võng/đại thực bào trung tâm.
- Mẫu tiểu cầu: nằm sát thành xoang mạch.
- Dòng bạch cầu: tế bào đầu dòng nằm giữa khoang tạo huyết.
Câu 1. Liên hệ vị trí nằm sát thành xoang mạch của mẫu tiểu cầu với quá trình phóng thích tiểu cầu (kết nối LEC 1).
Câu 2. Giải thích vì sao nền khoang tạo máu (fibronectin, laminin, sợi võng) và tế bào mỡ lại liên quan đến tạo huyết (slide trang 18).
Câu 3. Nêu sự khác nhau về đặc điểm khi đói của tế bào mỡ trong tủy xương so với tế bào mỡ ngoài tủy xương (slide trang 18).', 'Câu 1. Nằm sát thành xoang mạch giúp các tua bào tương của mẫu tiểu cầu có hạt vươn thuận lợi qua khe thành xoang để tách và giải phóng trực tiếp tiểu cầu vào dòng máu (nhân trơ còn lại thoái hóa).
Câu 2. Sợi võng và glycoprotein cấu trúc (fibronectin, laminin) tạo khung bám dính cho tế bào tạo máu; tế bào võng sản xuất các yếu tố điều tiết tăng sinh, biệt hóa các dòng tế bào máu và có khả năng thực bào.
Câu 3. Theo slide LEC 8 trang 18, tế bào mỡ tủy xương nhỏ hơn tế bào mỡ ngoài tủy xương, bị kích thích bởi glucocorticoid và *khi đói không gây tách lipid*.
Dễ nhầm – Nghĩ rằng các dòng hồng cầu, bạch cầu và mẫu tiểu cầu sắp xếp hoàn toàn ngẫu nhiên không có vị trí ưu tiên quanh xoang mạch.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 18–19; LEC 1. Sản sinh máu.pdf, trang 12.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-013 · Vị trí ba dòng tế bào trong khoang tạo máu tủy xương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-014 · Vì sao tuyến ức không phụ thuộc kháng nguyên ngoại lai khi sinh sản lympho T', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'So sánh']::text[], 'Bảng đối chiếu tuyến ức với hạch bạch huyết dựa trên slide LEC 8 trang 20–23 và 28–32:
| Đặc điểm | Tuyến ức | Hạch bạch huyết |
|---|---|---|
| Vai trò phân loại | Trung ương | Ngoại vi |
| Khung đỡ chính | Tế bào võng – biểu mô | Lưới sợi võng (và mô võng) |
| Nang bạch huyết / tạo kháng thể | Không | Có (nang B và tương bào) |
| Sinh sản lympho | Không phụ thuộc kích thích KN ngoại lai | Phụ thuộc tiếp xúc KN |
Câu 1. Dựa vào bảng, nêu ba dấu hiệu mô học chắc chắn giúp phân biệt tuyến ức với hạch bạch huyết trên tiêu bản.
Câu 2. Giải thích vì sao vùng vỏ tuyến ức cần có hàng rào máu – tuyến ức còn vùng tủy thì không.
Câu 3. Theo slide trang 20, tuyến ức đạt trọng lượng lớn nhất ở thời kỳ nào (ước tính bao nhiêu gam) rồi biến đổi ra sao sau đó?', 'Câu 1. Tuyến ức: có tế bào võng – biểu mô (không có sợi võng), không có nang bạch huyết/trung tâm sinh sản, và có tiểu thể Hassall ở vùng tủy. Hạch: có mạng sợi võng, có nang bạch huyết (trung tâm sinh sản) ở vỏ, xoang bạch huyết và dây tủy.
Câu 2. Vùng vỏ là nơi tập trung dày đặc lympho T non đang tăng sinh và trải qua bước chọn lọc sớm; hàng rào máu – tuyến ức giúp hạn chế kháng nguyên lưu hành trong máu tiếp xúc tùy tiện với tế bào đang phát triển (bảo đảm sinh sản không phụ thuộc kháng nguyên ngoại lai).
Câu 3. Lớn nhất vào tuổi dậy thì (~30–40 g), sau đó *thoái hóa sinh lý* (nhu mô giảm dần, thay thế dần bằng mô mỡ).
Dễ nhầm – Nhầm tiểu thể Hassall ở tuyến ức với một nang bạch huyết thu nhỏ.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 20–24, 28–32; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 04–05.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-014 · Vì sao tuyến ức không phụ thuộc kháng nguyên ngoại lai khi sinh sản lympho T');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-015 · Vai trò bốn loại tế bào võng trong hệ bạch huyết', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Phân loại']::text[], 'Slide LEC 8 trang 7 liệt kê bốn dạng tế bào võng: tế bào võng dạng nguyên bào sợi, dạng mô bào, dạng xòe ngón và dạng nhánh.
Câu 1. Gắn mỗi nhóm chức năng chính — (a) nâng đỡ/tạo sợi võng, (b) thực bào, (c) trình diện kháng nguyên — với tên loại tế bào võng phù hợp (theo handout LEC 8 mục 08).
Câu 2. Phân biệt vai trò của tế bào tua vùng T (trong cận vỏ hạch) và tế bào tua nang (trong trung tâm sinh sản) khi hỗ trợ hai dòng lympho.
Câu 3. Nhấn mạnh điểm khác nhau giữa khung mô võng (nơi có sợi võng) ở hạch/lách và khung biểu mô ở tuyến ức.', 'Câu 1. (a) Nâng đỡ: tế bào võng dạng nguyên bào sợi. (b) Thực bào: tế bào võng dạng mô bào. (c) Trình diện kháng nguyên: tế bào võng dạng xòe ngón và dạng nhánh.
Câu 2. Tế bào tua ở vùng T (cận vỏ) trình diện các mảnh kháng nguyên cho lympho T. Tế bào tua nang (trong vùng sáng trung tâm sinh sản) giữ kháng nguyên còn nguyên dạng trên bề mặt để lympho B nhận diện.
Câu 3. Hạch và lách dùng khung mô võng có sợi võng (và tế bào võng); tuyến ức không có sợi võng mà dùng mạng tế bào võng – biểu mô nối nhánh bào tương với nhau làm khung.
Dễ nhầm – Xem mọi tế bào có nhánh trong hạch là cùng một loại có cùng chức năng.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 7, 20, 26, 30, 32; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 04, 06, 08.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-015 · Vai trò bốn loại tế bào võng trong hệ bạch huyết');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-016 · Tương ứng cấu trúc – chức năng giữa hạch và lách', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'So sánh']::text[], 'Bảng ghép cặp tương đương chức năng giữa hạch bạch huyết và lách:
| Chức năng / Thành phần | Tại hạch bạch huyết | Tại lách |
|---|---|---|
| Vùng ưu thế lympho T | ? (1) | Áo bạch huyết quanh động mạch (PALS) |
| Vùng tăng sinh lympho B | Trung tâm sinh sản (vùng vỏ) | ? (2) |
| Dịch lưu thông trong xoang | ? (3) | Máu |
| Đường vào của kháng nguyên | Mạch bạch huyết đến | ? (4) |
Câu 1. Điền đúng nội dung vào (1), (2), (3) và (4).
Câu 2. Dựa vào sự tương đồng trên, nếu cả hai cơ quan đều có trung tâm sinh sản thì vì sao động mạch ở nang lách lại thường nằm *lệch tâm*?
Câu 3. So sánh nơi tiết kháng thể của tương bào tại hạch và tại lách (slide trang 12).', 'Câu 1. (1) Vùng cận vỏ. (2) Trung tâm sinh sản trong tủy trắng lách. (3) Bạch huyết. (4) Dòng tuần hoàn máu (qua động mạch lách).
Câu 2. Trung tâm sinh sản (lympho B) phát triển về một phía bên cạnh áo bạch huyết quanh động mạch trung tâm, khiến mặt cắt động mạch trung tâm bị đẩy lệch sang một bên so với nang (slide trang 36).
Câu 3. Theo slide LEC 8 trang 12, ở hạch/mô liên kết tương bào tiết kháng thể vào *khoảng gian bào*; còn ở lách tương bào tiết kháng thể *trực tiếp vào máu*.
Dễ nhầm – Nhầm lẫn vị trí động mạch trung tâm luôn nằm đúng chính giữa nang lympho ở lách.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 12, 31–33, 36–37.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-016 · Tương ứng cấu trúc – chức năng giữa hạch và lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-017 · Dự đoán hậu quả khi dòng bạch huyết đến hạch bị gián đoạn', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Dự đoán thay đổi']::text[], 'Xét ba kịch bản giả lập làm thay đổi lưu thông hoặc cấu trúc ở một cơ quan bạch huyết:
- Kịch bản 1: Tắc hoàn toàn các mạch bạch huyết đến của một nhóm hạch cổ (dòng máu qua động/tĩnh mạch hạch bình thường).
- Kịch bản 2: Mất chức năng lớp đại thực bào lót xoang bạch huyết trong hạch.
- Kịch bản 3: Tăng áp lực tĩnh mạch lách/hệ cửa kéo dài làm máu ứ lại trong tủy đỏ lách.
Câu 1. Dự đoán sự thay đổi khả năng lọc kháng nguyên từ mô và đáp ứng miễn dịch tại hạch ở Kịch bản 1 và 2.
Câu 2. Ở Kịch bản 3, vì sao xoang tĩnh mạch lách có thể giãn rộng rõ rệt khi máu ứ lại (liên hệ đặc điểm thành xoang ở slide trang 40)?
Câu 3. Trong Kịch bản 1, các lympho bào từ máu vẫn có thể đi vào vùng cận vỏ hạch qua cấu trúc mạch nào?', 'Câu 1. Kịch bản 1: kháng nguyên/vi sinh vật từ mô vùng dẫn lưu không tới được xoang dưới vỏ và quanh nang của hạch đó, làm suy giảm khả năng lọc dịch mô và khởi phát đáp ứng tại chỗ của nhóm hạch này. Kịch bản 2: dịch bạch huyết vẫn chảy qua hạch nhưng khả năng bắt giữ, thực bào và làm sạch các phần tử lạ trong xoang bị giảm mạnh, dễ để lọt tác nhân sang mạch bạch huyết đi.
Câu 2. Thành xoang tĩnh mạch lách mỏng và *không có lớp cơ trơn*, đường kính phụ thuộc trực tiếp vào thể tích máu chứa bên trong (slide trang 40). Khi ứ máu tĩnh mạch cửa/lách, thể tích máu tăng làm các xoang giãn rộng, góp phần gây lách to.
Câu 3. Vẫn có thể đi vào vùng cận vỏ qua các tiểu tĩnh mạch sau mao mạch có tế bào nội mô cao (HEV) (đường máu độc lập với mạch bạch huyết đến).
Dễ nhầm – Nghĩ rằng cắt đứt mạch bạch huyết đến cũng cắt luôn đường vào của toàn bộ lympho bào từ máu.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 28, 31–32, 40; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 08 và 10. Ba kịch bản là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-017 · Dự đoán hậu quả khi dòng bạch huyết đến hạch bị gián đoạn');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-018 · Nhận diện giới hạn khi kết luận cơ quan từ một hình ảnh nang lympho', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Nhận diện giới hạn']::text[], 'Một sinh viên chỉ được xem một mảnh vi ảnh phóng rất lớn cho thấy đúng duy nhất một nang bạch huyết có trung tâm sinh sản (vùng tối, vùng sáng, vành áo lympho nhỏ) và kết luận ngay: ''Đây chắc chắn là tiêu bản hạch bạch huyết.''
Câu 1. Giải thích vì sao kết luận trên vượt quá bằng chứng hình thái đã cho.
Câu 2. Kể tên ít nhất ba cơ quan/cấu trúc khác ngoài hạch cũng có thể chứa nang bạch huyết tương tự (slide trang 25).
Câu 3. Nêu các dấu hiệu cấu trúc bao quanh mà sinh viên cần quan sát ở độ phóng đại nhỏ hơn để phân biệt chắc chắn giữa (a) hạch, (b) lách, (c) mảng Peyer/hạnh nhân.', 'Câu 1. Nang bạch huyết (0,2–1 mm) chỉ là một đơn vị cấu trúc mô lympho xuất hiện ở *nhiều* cơ quan bạch huyết ngoại vi khác nhau, không phải đặc trưng độc quyền của hạch.
Câu 2. Ba vị trí khác: lách (tủy trắng), niêm mạc đường tiêu hóa/hô hấp/tiết niệu (như mảng Peyer ở ruột), và các hạnh nhân của vòng Waldeyer.
Câu 3. (a) Hạch: có vỏ xơ, xoang dưới vỏ, không có biểu mô phủ khe/nếp, chia vỏ–cận vỏ–tủy có dây và xoang tủy. (b) Lách: có động mạch trung tâm lệch tâm trong nang tủy trắng, xung quanh là tủy đỏ (dây Billroth và xoang chứa máu). (c) Mảng Peyer/hạnh nhân: nằm ngay sát lớp *biểu mô* niêm mạc (hạnh nhân còn có khe hoặc nếp gấp sâu đặc trưng), không có vỏ xơ hoàn chỉnh và xoang dưới vỏ như hạch.
Dễ nhầm – Thấy trung tâm sinh sản là mặc nhiên gọi tên tiêu bản là hạch bạch huyết.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 25, 29–32, 36–37, 45–47; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 06 và 12. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-018 · Nhận diện giới hạn khi kết luận cơ quan từ một hình ảnh nang lympho');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-019 · So sánh hai giả thuyết về suy giảm lympho theo cơ quan trung ương', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'So sánh giả thuyết']::text[], 'Một mô hình thực nghiệm giả lập ghi nhận giảm mạnh số lượng và chức năng của lympho bào T ở cả vùng cận vỏ hạch lẫn áo bạch huyết quanh động mạch (PALS) ở lách, trong khi các nang lympho B ở vùng vỏ hạch và tương bào vẫn còn rõ.
Câu 1. Đề xuất giả thuyết cơ quan bạch huyết trung ương nào bị tổn thương phù hợp hơn (tuyến ức hay tủy xương)? Giải thích.
Câu 2. Dựa vào mô học tuyến ức (slide trang 22–24), nêu hai nhóm cơ chế tại tuyến ức có thể gây giảm biệt hóa lympho T (gợi ý liên quan tế bào biểu mô/hormon và chọn lọc).
Câu 3. Vì sao tổn thương nặng ngay ở tiền thân tạo máu tại tủy xương sẽ không tạo ra kiểu giảm đơn độc như trên?', 'Câu 1. Giả thuyết tổn thương *tuyến ức* phù hợp hơn. Vùng cận vỏ hạch và áo bạch huyết quanh động mạch (PALS) ở lách đều là các vùng cư trú chính của lympho T (có nguồn gốc phát triển tại tuyến ức), trong khi dòng B (chủ yếu phát triển ở tủy xương) còn bảo tồn.
Câu 2. Hai nhóm cơ chế: (1) giảm chế tiết các hormon của tuyến ức như thymulin, thymopoietin (tế bào biểu mô) và thymosin (tế bào võng – biểu mô) làm suy yếu sự gắn thụ thể, biệt hóa và sinh sản lympho T; (2) rối loạn hàng rào máu – tuyến ức hoặc quá trình chọn lọc tế bào T trong vùng vỏ/vùng tủy khiến nhiều tế bào bị chết hoặc không trưởng thành bình thường.
Câu 3. Tủy xương là nơi sinh ra tế bào tiền thân của *cả* lympho B, lympho T, đại thực bào (cũng như các dòng tế bào máu khác). Nếu tổn thương sớm ở tủy xương thì cả dòng B lẫn dòng T (và các dòng máu khác) đều có xu hướng giảm.
Dễ nhầm – Nghĩ rằng cả lympho T và B đều hoàn tất trưởng thành ban đầu ở cùng một cơ quan trung ương là tuyến ức.
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 5, 11, 20–24, 32, 36; LEC8_Handout_He_bach_huyet_mien_dich.docx, mục 01, 05, 08–09. Mô hình là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-019 · So sánh hai giả thuyết về suy giảm lympho theo cơ quan trung ương');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L08-020 · Liên hệ cấu trúc lách với hai biểu hiện khi giảm chức năng lách', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC08', 'Dự đoán thay đổi']::text[], 'Giả sử một người trưởng thành bị mất hoàn toàn chức năng lách (ví dụ sau cắt lách). Dựa vào các chức năng và cấu tạo của lách trong bài giảng LEC 8 (và liên hệ LEC 1 về phân bố tiểu cầu).
Câu 1. Dự đoán sự thay đổi ngắn hạn về số lượng *tiểu cầu* lưu hành ở máu ngoại vi (tăng hay giảm) và giải thích từ tỷ lệ phân bố máu/lách.
Câu 2. Dự đoán sự thay đổi khả năng dọn dẹp các hồng cầu già/biến dạng kém và loại bỏ tác nhân lạ lưu hành trong dòng máu.
Câu 3. Hạch bạch huyết còn nguyên vẹn có thay thế hoàn toàn được vai trò lọc trực tiếp *dòng máu* của tủy đỏ lách hay không? Giải thích từ vị trí giải phẫu tuần hoàn.', 'Câu 1. Số lượng tiểu cầu lưu hành ở máu ngoại vi có xu hướng *tăng* (tăng nhẹ đến vừa), vì bình thường lách tích tụ khoảng 1/3 tổng lượng tiểu cầu (chỉ 2/3 lưu hành ở máu theo LEC 1). Khi mất kho tích tụ này, tỷ lệ tiểu cầu lưu hành tăng lên.
Câu 2. Khả năng loại bỏ hồng cầu già/kém mềm dẻo giảm đi (vì mất hệ thống dây Billroth và khe nội mô 2–3 µm của xoang tĩnh mạch lách), đồng thời suy giảm chức năng lọc làm sạch dòng máu và đáp ứng miễn dịch với kháng nguyên đi trong máu.
Câu 3. Không thay thế hoàn toàn được. Hạch bạch huyết nằm trên đường đi của *mạch bạch huyết* (lọc dịch bạch huyết từ mô), không có hệ xoang máu mở và dây Billroth trực tiếp lọc từng hồng cầu trên *đường tuần hoàn máu* như lách.
Dễ nhầm – Cho rằng cắt lách luôn làm giảm tiểu cầu máu ngoại vi (nhầm với lách to tăng bắt giữ tiểu cầu).
Nguồn cho câu 1–3 – LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 33, 37, 40, 44; LEC 1. Sản sinh máu.pdf, trang 13 (1/3 tiểu cầu tích tụ ở lách).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L08-020 · Liên hệ cấu trúc lách với hai biểu hiện khi giảm chức năng lách');

-- --- LEC09 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-001 · Phân biệt các nhóm hạch cổ và vùng dẫn lưu tương ứng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Đọc bảng']::text[], 'Dựa vào bản đồ hạch cổ ở bài giảng LEC 9 (slide 5), có sáu nhóm hạch từ I đến VI. Xét ba vị trí hạch to giả lập:
- Hạch A: nhóm I (dưới hàm và dưới cằm).
- Hạch B: nhóm V (tam giác cổ sau).
- Hạch C: nhóm VI (cổ trước, cạnh khí quản).
Câu 1. Liệt kê các vùng cơ thể dẫn lưu tương ứng tới từng nhóm hạch A, B và C theo slide 5.
Câu 2. Nếu cần siêu âm hạch cổ nông so với hạch sâu trong ổ bụng, loại tần số đầu dò nào phù hợp hơn cho từng vị trí (slide 7)?
Câu 3. Giải thích ngắn gọn vì sao đầu dò tần số cao lại ưu tiên cho khám nông.', 'Câu 1. Nhóm I (dưới hàm, dưới cằm): khoang miệng, hốc mũi, vùng mặt và tuyến nước bọt dưới hàm. Nhóm V (tam giác cổ sau): hầu, da đầu phía sau và tuyến giáp. Nhóm VI (cổ trước, cạnh khí quản): tuyến giáp, hạ hầu (và cấu trúc cạnh khí quản).
Câu 2. Theo slide LEC 9 trang 7: đầu dò 5 hoặc 7 MHz cho khám nông (hạch cổ); đầu dò 3,5 MHz cho khám sâu (hạch ổ bụng).
Câu 3. Đầu dò tần số cao cho độ phân giải hình ảnh chi tiết ở vùng nông gần đầu dò, còn đầu dò tần số thấp (3,5 MHz) xuyên sâu hơn để khảo sát các cấu trúc trong ổ bụng.
Dễ nhầm – Dùng một loại đầu dò tần số duy nhất để giải thích chất lượng hình ảnh cho cả hạch nông lẫn hạch sâu sau phúc mạc.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 5 và 7; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 02.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-001 · Phân biệt các nhóm hạch cổ và vùng dẫn lưu tương ứng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-002 · Tính tỷ số L/S và so sánh mốc trục ngắn hạch cổ', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Tính toán']::text[], 'Slide LEC 9 trang 8 nêu mốc trục ngắn (S) tham khảo của hạch cổ bình thường: nhóm IB và II là 8 mm; nhóm IA, III, IV và V là 5 mm. Hình bầu dục bình thường có tỷ số trục dài/trục ngắn (L/S) > 2.
Bảng ghi số đo giả lập của hai hạch cổ:
| Hạch | Vị trí | Trục dài L (mm) | Trục ngắn S (mm) |
|---|---|---|---|
| 1 | Nhóm II | 18 | 6 |
| 2 | Nhóm III | 16 | 10 |
Câu 1. Tính tỷ số L/S của Hạch 1 và Hạch 2.
Câu 2. So sánh trục ngắn S (không dùng trục dài L) của từng hạch với mốc tham khảo ở slide 8.
Câu 3. Hạch nào có hình thái bầu dục dẹt và hạch nào có khuynh hướng tròn hơn?', 'Câu 1. Hạch 1: L/S = 18 / 6 = 3,0. Hạch 2: L/S = 16 / 10 = 1,6.
Câu 2. Hạch 1 (nhóm II): S = 6 mm < mốc 8 mm (trong mốc tham khảo). Hạch 2 (nhóm III): S = 10 mm > mốc 5 mm (vượt mốc tham khảo).
Câu 3. Hạch 1 có hình bầu dục dẹt (L/S = 3,0 > 2). Hạch 2 có khuynh hướng tròn (L/S = 1,6 < 2).
Dễ nhầm – Đem trục dài (L = 18 mm) đi so sánh với mốc 8 mm rồi kết luận nhầm Hạch 1 vượt ngưỡng.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 8 và 15; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 03. Số liệu hai hạch là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-002 · Tính tỷ số L/S và so sánh mốc trục ngắn hạch cổ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-003 · Sáu tiêu chí mô tả hạch trên siêu âm bình thường', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Đọc bảng']::text[], 'Một sinh viên ghi kết quả siêu âm một hạch cổ giả lập chỉ với một dòng: ''Hạch nhỏ, có vẻ bình thường.''
Câu 1. Kể đủ sáu tiêu chí đánh giá hạch bình thường trên siêu âm theo slide LEC 9 trang 8.
Câu 2. Mô tả đặc điểm hồi âm vùng vỏ và vùng rốn của một hạch lành tính điển hình (slide 15).
Câu 3. Trên Doppler màu, phân bố mạch máu của hạch bình thường nằm ở vị trí nào và không thấy ở đâu?', 'Câu 1. Sáu tiêu chí (slide 8): (1) kích thước (trục ngắn); (2) hình dạng (tỷ số trục dài/trục ngắn); (3) hồi âm (vỏ hạch và rốn hạch); (4) phân bố mạch máu hạch (Doppler); (5) vị trí hạch; (6) số lượng hạch.
Câu 2. Vùng vỏ mỏng, hồi âm mỏng (giảm âm); vùng rốn hồi âm dày (tăng âm), rõ.
Câu 3. Trên Doppler màu, vùng rốn hạch có thể thấy tín hiệu mạch máu hoặc không; bình thường *không thấy* mạch máu ở ngoại vi (vùng vỏ/bao ngoài).
Dễ nhầm – Chỉ ghi duy nhất một chiều kích thước mà bỏ sót hồi âm vỏ–rốn, hình dạng và Doppler.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 8 và 15.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-003 · Sáu tiêu chí mô tả hạch trên siêu âm bình thường');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-004 · Nhận diện năm phương pháp chẩn đoán hình ảnh thăm khám lách', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân loại']::text[], 'Slide LEC 9 trang 29 liệt kê năm phương pháp thăm khám hình ảnh lách: X-quang bụng không chuẩn bị, siêu âm, cắt lớp vi tính (CT), cộng hưởng từ (MRI) và chụp mạch.
Câu 1. Phương pháp nào được bài giảng đánh giá là ''ít giá trị'' để khảo sát trực tiếp nhu mô lách (slide 30)?
Câu 2. Phương pháp nào thường dùng để khảo sát ban đầu, không dùng tia X và đo được kích thước/nhu mô lách?
Câu 3. Trong ba phương pháp CT, MRI và chụp mạch, phương pháp nào là thăm khám xâm lấn (qua ống thông) đánh giá trực tiếp các nhánh động mạch?', 'Câu 1. X-quang bụng không chuẩn bị (slide 30 ghi ''Ít giá trị'').
Câu 2. Siêu âm (kèm Doppler màu).
Câu 3. Chụp mạch qua ống thông.
Dễ nhầm – Cho rằng X-quang bụng không chuẩn bị đo được chính xác kích thước và cấu trúc nhu mô lách.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 29–30; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 06.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-004 · Nhận diện năm phương pháp chẩn đoán hình ảnh thăm khám lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-005 · Thông số kỹ thuật và mốc kích thước lách bình thường trên siêu âm', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Đọc số liệu']::text[], 'Sinh viên chuẩn bị thực hành siêu âm lách ở người lớn.
Câu 1. Ghi đúng mốc kích thước lách bình thường theo thứ tự *bề dày – bề rộng – chiều dài* trên slide LEC 9 trang 34 và 46.
Câu 2. Kể tên hai cấu trúc giải phẫu chứa hơi gần lách có thể gây khó khăn khi siêu âm (slide 31) và tư thế/động tác thở giúp bộc lộ lách tốt hơn (slide 32–33).
Câu 3. Mô tả hình dạng và đường bờ của lách bình thường trên siêu âm (slide 34).', 'Câu 1. Theo thứ tự bề dày – bề rộng – chiều dài: 4 cm – 8 cm – 12 cm (người lớn tham khảo).
Câu 2. Đại tràng góc lách và bờ cong lớn dạ dày (chứa hơi che khuất). Nên dùng đầu dò 3,5–5 MHz, cho người bệnh nằm ngửa hoặc nghiêng phải (± nghiêng trái/ngồi), cắt qua khoảng liên sườn IX, X, XI (bắt đầu song song xương sườn XI) và yêu cầu người bệnh *hít vào sâu*.
Câu 3. Hình lưỡi liềm; cực trên, cực dưới và mặt ngoài lồi áp sát cơ hoành và thành bụng; mặt trong lõm có rốn lách với các mạch máu; đường bờ nét và đều đặn.
Dễ nhầm – Ghi đảo thứ tự thành 12–8–4 cm hoặc đo chéo mặt cắt khiến chiều dài đo được bị ngắn giả.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 31–34 và 46.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-005 · Thông số kỹ thuật và mốc kích thước lách bình thường trên siêu âm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-006 · Phân biệt bất thường bẩm sinh của lách: vô lách, đa lách, lách phụ, lách lạc chỗ', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân loại']::text[], 'Bảng mô tả bốn bất thường bẩm sinh của lách (ký hiệu 1–4) dựa trên slide LEC 9 trang 40–43:
| Ký hiệu | Đặc điểm mô tả |
|---|---|
| 1 | Nốt 1–2 cm, thường đơn độc, 3/4 ở rốn lách, hồi âm giống lách chính |
| 2 | Lách nằm ngoài vị trí giải phẫu bình thường |
| 3 | Không thấy lách, hay kèm bất thường tim, xoay ruột, tụy |
| 4 | Nhiều lách nhỏ ở hạ sườn trái, thường kèm tụy ngắn |
Câu 1. Gọi tên đúng từng bất thường 1, 2, 3 và 4.
Câu 2. Dấu hiệu nào ở bất thường 1 giúp phân biệt nó với hạch cạnh rốn lách?
Câu 3. Nêu thêm một bất thường hình thái lành tính của lách từ slide 45.', 'Câu 1. 1: lách phụ; 2: lách lạc chỗ; 3: vô lách; 4: đa lách.
Câu 2. Lách phụ có cấu trúc hồi âm hoàn toàn giống nhu mô lách chính (thường kèm viền tăng âm nhẹ, 3/4 nằm ở rốn lách).
Câu 3. Lách hình thùy múi (tồn tại thùy múi từ thời kỳ bào thai, lõm nhiều hay ít vào bờ lách).
Dễ nhầm – Nhầm lách phụ ở rốn lách là hạch ổ bụng hoặc nhầm lách hình thùy múi với đường vỡ lách cũ/mới.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 40–43 và 45.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-006 · Phân biệt bất thường bẩm sinh của lách: vô lách, đa lách, lách phụ, lách lạc chỗ');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-007 · Phân loại các tổn thương lách khu trú lành tính và ác tính', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân loại']::text[], 'Slide LEC 9 trang 53 liệt kê các tổn thương lách khu trú: nang lách, u máu, áp xe, vôi hóa, lymphangioma, lymphoma, di căn.
Câu 1. Xếp bảy tổn thương trên vào hai nhóm: lành tính và ác tính.
Câu 2. Kể tên ít nhất ba nguyên nhân gây nang lách theo slide trang 54.
Câu 3. Kể tên ít nhất ba nguyên nhân/bối cảnh gợi ý áp xe lách theo slide trang 58.', 'Câu 1. Lành tính: nang lách, u máu, áp xe, vôi hóa, lymphangioma. Ác tính: lymphoma, di căn.
Câu 2. Theo slide 54: bệnh đa nang, nang sau chấn thương (tiêu ổ máu tụ), nang sán chó, nang di căn (ví dụ buồng trứng).
Câu 3. Theo slide 58: nhiễm khuẩn máu, nhiễm khuẩn amip, nhiễm khuẩn nấm (như Candida ở AIDS), sau chấn thương, lao/micro áp xe ở AIDS.
Dễ nhầm – Cho rằng mọi ổ giảm âm khu trú trong lách đều là di căn ác tính.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 53–54, 58.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-007 · Phân loại các tổn thương lách khu trú lành tính và ác tính');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-008 · Nhận diện bốn bất thường mạch máu lách trên bài giảng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Đọc bảng']::text[], 'Slide LEC 9 trang 70–76 đề cập bốn bất thường mạch máu lách: nhồi máu lách, huyết khối tĩnh mạch, phình động mạch và giả phình động mạch.
Câu 1. Dấu hiệu siêu âm Doppler nào giúp phân biệt phình động mạch hoặc giả phình động mạch với nang lách/nang giả tụy?
Câu 2. Ở phình động mạch lách, bài giảng lưu ý kích thước nào (> bao nhiêu cm) có nguy cơ vỡ, chảy máu cao (slide 75)?
Câu 3. Trong huyết khối tĩnh mạch lách, tổn thương này thường kết hợp với huyết khối tĩnh mạch nào và có thể gặp dấu hiệu gì ở rốn lách?', 'Câu 1. Siêu âm Doppler màu giúp phát hiện tín hiệu dòng máu bên trong túi phình/giả phình, khác với nang đơn thuần (không có dòng chảy).
Câu 2. Theo slide LEC 9 trang 75, túi phình > 2 cm có nguy cơ vỡ, chảy máu (lưu ý từ handout: không coi túi nhỏ hơn 2 cm là tuyệt đối an toàn).
Câu 3. Thường kết hợp huyết khối tĩnh mạch cửa (thường do viêm tụy, huyết khối do u), có thể thấy lách to và giãn tĩnh mạch (varices) ở rốn lách.
Dễ nhầm – Chẩn đoán một cấu trúc dạng nang gần rốn lách/đuôi tụy mà không bật Doppler màu kiểm tra dòng máu.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 70, 74–76; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 11.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-008 · Nhận diện bốn bất thường mạch máu lách trên bài giảng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-009 · So sánh hạch lành tính và hạch nghi ngờ ác tính trên siêu âm', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'So sánh']::text[], 'Bảng mô tả siêu âm giả lập hai hạch cổ nhóm III (mốc trục ngắn 5 mm):
| Tiêu chí | Hạch A | Hạch B |
|---|---|---|
| Kích thước L × S (mm) | 14 × 6 | 17 × 14 |
| Vỏ và rốn hạch | Vỏ mỏng đều giảm âm; rốn tăng âm rõ | Vỏ dày lệch tâm; mất rốn sáng |
| Doppler màu | Tín hiệu mạch đi vào từ rốn | Tín hiệu mạch ở ngoại vi |
| Số lượng | 1 hạch đơn độc | Cụm nhiều hạch |
Câu 1. Tính tỷ số L/S của Hạch A và Hạch B.
Câu 2. Dựa vào toàn bộ tiêu chí (slide 8 và 15), hạch nào gợi ý hạch phản ứng lành tính và hạch nào đáng nghi ác tính hơn?
Câu 3. Liên hệ mô học từ LEC 8, giải thích vì sao tăng sinh tế bào bất thường ở vỏ hạch lại làm rốn hạch bị đẩy lệch hoặc mất.', 'Câu 1. Hạch A: L/S = 14 / 6 ≈ 2,33 (> 2). Hạch B: L/S = 17 / 14 ≈ 1,21 (< 2).
Câu 2. Hạch A gợi ý lành tính/phản ứng hơn (dù trục ngắn 6 mm nhỉnh hơn mốc 5 mm, nhưng vẫn dẹt L/S > 2, vỏ mỏng đều, rốn sáng rõ, mạch ở rốn, đơn độc). Hạch B đáng nghi ác tính hơn (S = 14 mm rất lớn, tròn L/S < 2, vỏ dày lệch tâm, mất rốn sáng, mạch ngoại vi, nhiều hạch).
Câu 3. Vùng vỏ hạch (từ LEC 8) giàu mô lympho bao quanh phía ngoài. Khi tế bào bất thường tích tụ không đều ở một phần vỏ, vỏ dày lên lệch tâm và ép lệch/lấp dần vùng rốn hạch.
Dễ nhầm – Nhìn S = 6 mm (> 5 mm) ở Hạch A rồi vội kết luận ác tính mà bỏ qua hình dạng, vỏ–rốn và Doppler.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 8 và 15; LEC 8. Hệ bạch huyết-miễn dịch.pdf, trang 32; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 03. Dữ liệu hai hạch là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-009 · So sánh hạch lành tính và hạch nghi ngờ ác tính trên siêu âm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-010 · Phân biệt dấu hiệu động mạch chủ nổi và dấu hiệu bánh sandwich', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'So sánh']::text[], 'Mô tả hai hình ảnh hạch ổ bụng giả lập dựa trên slide LEC 9 trang 18–23:
- Mô tả 1: Khối mô mềm giảm âm sau phúc mạc chen giữa động mạch chủ bụng và cột sống, đẩy động mạch chủ ra phía trước mà không chèn ép lòng mạch.
- Mô tả 2: Hai lớp hạch mạc treo dày kẹp hai bên các mạch máu mạc treo bắt thuốc chạy ở giữa.
Câu 1. Gọi tên đúng hai dấu hiệu hình ảnh ứng với Mô tả 1 và Mô tả 2.
Câu 2. Dấu hiệu 1 có đặc hiệu tuyệt đối cho lymphoma không? Kể thêm hai loại u sau phúc mạc khác cũng có thể tạo hình ảnh này (slide 19).
Câu 3. Dựa vào slide 17, tỷ lệ gặp hạch cạnh động mạch chủ bụng ở bệnh nhân Hodgkin và non-Hodgkin được nêu là bao nhiêu phần trăm?', 'Câu 1. Mô tả 1: dấu hiệu động mạch chủ nổi (floating aorta sign). Mô tả 2: dấu hiệu bánh sandwich (sandwich sign).
Câu 2. Không đặc hiệu tuyệt đối cho lymphoma. Theo slide 19, các u khác cũng có thể gây dấu hiệu động mạch chủ nổi gồm lymphangioma (u nang bạch huyết) và ganglioneuroma (u hạch thần kinh).
Câu 3. Slide 17 nêu khoảng 25% ở bệnh nhân Hodgkin và 50% ở bệnh nhân non-Hodgkin.
Dễ nhầm – Nhầm lẫn tên hai dấu hiệu hoặc xem dấu hiệu động mạch chủ nổi là đặc hiệu 100% của lymphoma.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 17–21.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-010 · Phân biệt dấu hiệu động mạch chủ nổi và dấu hiệu bánh sandwich');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-011 · Nhận diện cạm bẫy dễ nhầm với hạch trên siêu âm bụng', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân tích sai số']::text[], 'Trong lúc siêu âm ổ bụng, sinh viên phát hiện một cấu trúc tròn, trống âm nằm cạnh động mạch chủ bụng và định ghi ngay là ''hạch lymphoma rất giảm âm''.
Câu 1. Kể tên ít nhất bốn cấu trúc bình thường hoặc bệnh lý có thể bị nhầm với hạch ổ bụng theo slide LEC 9 trang 25.
Câu 2. Nêu hai kỹ thuật cơ bản khắc phục cạm bẫy khi làm siêu âm (slide 26).
Câu 3. Phân biệt nhanh trên siêu âm giữa một *mạch máu cắt ngang* và một *hạch tròn giảm âm* bằng cách đổi mặt cắt và dùng Doppler.', 'Câu 1. Theo slide 25: nang (nhất là dễ nhầm với hạch lymphoma giảm âm/trống âm), tĩnh mạch/dãn tĩnh mạch/phình động mạch, máu tụ khu trú, tăng sinh hồng cầu ngoài tủy, ruột (tá tràng đoạn D3) và lách phụ.
Câu 2. Cắt theo nhiều mặt phẳng với kỹ thuật đè ép phù hợp, và dùng siêu âm Doppler màu (slide 26).
Câu 3. Khi đổi hướng mặt cắt (từ ngang sang dọc), mạch máu sẽ kéo dài thành cấu trúc dạng ống liên tục, còn hạch giữ hình tròn/bầu dục rời; trên Doppler màu, mạch máu có tín hiệu dòng chảy trong lòng.
Dễ nhầm – Kết luận hạch to chỉ từ một mặt cắt ngang tĩnh duy nhất không bật Doppler.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 25–26; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 02 và 05.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-011 · Nhận diện cạm bẫy dễ nhầm với hạch trên siêu âm bụng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-012 · Phân biệt lách phụ bẩm sinh và mô lách tự ghép (splenosis)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'So sánh']::text[], 'Hai trường hợp giả lập đều phát hiện các nốt mô mềm có hồi âm giống nhu mô lách:
- Trường hợp X: Một nốt đơn độc 1,5 cm ở rốn lách, không có tiền sử chấn thương hay phẫu thuật.
- Trường hợp Y: Nhiều nốt nhỏ nằm trên bề mặt vòm hoành, mạc nối và phúc mạc; tiền sử từng bị chấn thương vỡ lách phải cắt lách.
Câu 1. Chẩn đoán định hướng hình ảnh nào phù hợp hơn với Trường hợp X và Trường hợp Y?
Câu 2. Giải thích cơ chế hình thành của Trường hợp Y (slide 44 và ghi chú giảng viên).
Câu 3. Vì sao Trường hợp Y trên hình ảnh dễ bị nhầm với các bệnh lý ổ bụng đáng ngại khác (kể tên hai ví dụ)?', 'Câu 1. X gợi ý lách phụ bẩm sinh. Y gợi ý mô lách tự ghép mắc phải (splenosis).
Câu 2. Sau chấn thương vỡ lách hoặc phẫu thuật cắt lách, các mảnh mô lách vỡ phát tán (''gieo mầm'') và định cư ở các bề mặt khác trong ổ bụng/màng phổi (vòm hoành, gan, mạc nối, màng bụng...), có thể phát triển dần theo thời gian.
Câu 3. Do nằm ở các vị trí bất thường và nhiều nốt, splenosis dễ bị nhầm với hạch ổ bụng hoặc các nốt di căn phúc mạc (lành tính nhưng phải hỏi kỹ tiền sử để tránh nhầm).
Dễ nhầm – Nghĩ rằng mọi nốt giống nhu mô lách trong ổ bụng sau cắt lách đều là di căn ác tính.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 42 và 44 (kèm phần ghi chú). Hai trường hợp là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-012 · Phân biệt lách phụ bẩm sinh và mô lách tự ghép (splenosis)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-013 · Bốn nhóm cơ chế gây lách to và dữ kiện phân biệt', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Giải thích cơ chế']::text[], 'Bảng mô tả ba trường hợp giả lập đều có lách to hơn mốc 4–8–12 cm:
| Trường hợp | Bối cảnh chính |
|---|---|
| 1 | Xơ gan kèm tăng áp lực tĩnh mạch cửa |
| 2 | Bệnh thalassemia (thiếu máu tan máu mạn) |
| 3 | U lympho không Hodgkin kèm hạch ổ bụng |
Câu 1. Giải thích cơ chế chính làm tăng thể tích lách ở từng trường hợp 1, 2 và 3 (kết nối handout LEC 9 mục 09).
Câu 2. Kể thêm hai nhóm nguyên nhân gây lách to khác có trên slide 47 ngoài ba ví dụ trên.
Câu 3. Có phải mọi trường hợp thiếu máu (như thiếu sắt đơn thuần) đều gây lách to không? Giải thích.', 'Câu 1. (1) Xơ gan tăng sức cản qua gan → tăng áp lực hệ cửa → ứ máu trong lách. (2) Thalassemia: lách tăng bắt giữ và loại bỏ hồng cầu bất thường ở tủy đỏ, cộng thêm có thể có sinh máu ngoài tủy. (3) U lympho không Hodgkin: thâm nhiễm/tích tụ tế bào lympho ác tính trong lách.
Câu 2. Slide 47 còn nêu: nhiễm trùng hệ thống cấp/mạn (viêm gan, AIDS...), rối loạn tăng sinh tủy/ung thư máu, các rối loạn dự trữ và các rối loạn miễn dịch.
Câu 3. Không. Thiếu máu thiếu sắt đơn thuần thường không gây lách to; lách to liên quan đến tan máu/bệnh huyết sắc tố do tăng loại bỏ hồng cầu bất thường và/hoặc sinh máu ngoài tủy.
Dễ nhầm – Cho rằng mọi nguyên nhân thiếu máu đều dẫn tới lách to.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 46–51; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 09. Ba trường hợp là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-013 · Bốn nhóm cơ chế gây lách to và dữ kiện phân biệt');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-014 · Đặc điểm siêu âm và cơ chế của nhồi máu lách hình nêm', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Giải thích cơ chế']::text[], 'Một tình huống giả lập: bệnh nhân đau hạ sườn trái, có tiền sử viêm nội tâm mạc nhiễm khuẩn. Siêu âm ghi nhận một ổ giảm âm hình tam giác (hình nêm/chữ V), đáy rộng hướng ra ngoại vi bao lách, đỉnh hướng về rốn lách; Doppler màu thấy vùng này giảm tưới máu rõ.
Câu 1. Tổn thương hình ảnh trên gợi ý bệnh lý mạch máu nào của lách (slide 71–72)?
Câu 2. Giải thích vì sao tổn thương điển hình lại có hình nêm đáy sát bao lách, đỉnh hướng rốn lách.
Câu 3. Nếu theo dõi lâu dài sau khi vùng tổn thương xơ hóa dần, độ hồi âm của ổ này trên siêu âm sẽ thay đổi từ giảm âm sang thế nào? Và ở giai đoạn *rất sớm* của nhồi máu, siêu âm có thể ra sao?', 'Câu 1. Nhồi máu lách (do tắc một hay nhiều nhánh động mạch lách).
Câu 2. Động mạch lách chia nhánh hình quạt từ rốn lách tỏa ra ngoại vi. Khi một nhánh bị tắc, toàn bộ vùng nhu mô phía sau chỗ tắc bị thiếu máu, tạo vùng có đáy rộng áp sát bao lách và đỉnh hướng về rốn lách.
Câu 3. Về sau khi xơ hóa dần, tổn thương chuyển sang *tăng âm*. Ở giai đoạn rất sớm (đặc biệt nhồi máu động mạch lách), hình thái lách có thể trông *bình thường* trên siêu âm (slide 72).
Dễ nhầm – Nghĩ rằng siêu âm ban đầu bình thường là loại trừ hoàn toàn nhồi máu lách cấp.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 71–72; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 11. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-014 · Đặc điểm siêu âm và cơ chế của nhồi máu lách hình nêm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-015 · Phân biệt bốn tổn thương dạng dịch hoặc có vôi hóa trong lách', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Đọc bảng']::text[], 'Bảng mô tả ba hình ảnh tổn thương khu trú giả lập trong lách:
| Tổn thương | Đặc điểm siêu âm & bối cảnh |
|---|---|
| 1 | Trống âm, thành mỏng, bờ rõ, tăng âm phía sau; tiền sử chấn thương cũ |
| 2 | Nhiều vi ổ ở cả gan và lách; bối cảnh suy giảm miễn dịch/AIDS kèm sốt |
| 3 | Nốt tăng âm đậm kèm bóng cản (vôi hóa); không triệu chứng cấp |
Câu 1. Nêu hướng nhận diện phù hợp nhất cho Tổn thương 1, 2 và 3 (dựa vào slide 54–62).
Câu 2. Giải thích ý nghĩa vật lý siêu âm của dấu hiệu ''tăng âm phía sau'' ở Tổn thương 1.
Câu 3. Kể tên hai nhóm bệnh lý khác có thể gây vôi hóa lách theo slide 61–62.', 'Câu 1. 1: nang lách sau chấn thương (tiêu ổ máu tụ). 2: vi áp xe lách (ví dụ do nấm Candida hoặc lao ở người AIDS/suy giảm miễn dịch). 3: vôi hóa lách cũ.
Câu 2. Dịch trong nang ít làm suy giảm chùm sóng siêu âm nên mô phía sau nang nhận nhiều năng lượng sóng hơn và hiện sáng hơn mô bên cạnh cùng độ sâu.
Câu 3. Thành ổ áp xe cũ, bệnh u hạt (granulomatosis) và các nhiễm khuẩn mạn tính khác (như lao).
Dễ nhầm – Nhầm lẫn giữa nang đơn thuần (tăng âm phía sau) với nốt vôi hóa (tạo bóng cản phía sau) hoặc khối đặc giảm âm.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 54–55, 58–62; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 01 và 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-015 · Phân biệt bốn tổn thương dạng dịch hoặc có vôi hóa trong lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-016 · Dấu hiệu siêu âm trong chấn thương lách', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân loại']::text[], 'Sau va đập mạnh vùng hạ sườn trái, một người được chỉ định siêu âm bụng khảo sát lách.
Câu 1. Kể tên ít nhất bốn dấu hiệu chấn thương lách cần tìm trên siêu âm theo slide LEC 9 trang 77.
Câu 2. Ngay sau chấn thương, đường vỡ lách thường có độ hồi âm như thế nào trên slide 77?
Câu 3. Nếu siêu âm ban đầu không thấy dịch tự do trong ổ bụng, có loại trừ hoàn toàn tổn thương lách hay không? (Liên hệ handout mục 11 và phương pháp hình ảnh tiếp theo nếu huyết động ổn định).', 'Câu 1. Slide 77 nêu: đường vỡ, vùng chảy máu, vùng đụng giập, tụ dịch/máu dưới bao, dịch quanh lách và dịch tự do ổ bụng (kèm Doppler tìm phình/giả phình mạch lách).
Câu 2. Đường vỡ thường *tăng âm* ngay sau chấn thương.
Câu 3. Không loại trừ hoàn toàn. Siêu âm không thấy dịch vẫn chưa loại trừ tổn thương nhu mô lách hoặc chảy máu ít/khu trú; nếu người bệnh ổn định huyết động và nghi ngờ cao, CT có tiêm cản quang giúp đánh giá chi tiết toàn bụng và tưới máu lách.
Dễ nhầm – Thấy không có dịch tự do ổ bụng liền khẳng định lách hoàn toàn không bị chấn thương.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 77; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 11.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-016 · Dấu hiệu siêu âm trong chấn thương lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-017 · Nhận diện giới hạn khi kết luận lymphoma hay di căn từ kích thước lách', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Nhận diện giới hạn']::text[], 'Hai báo cáo siêu âm giả lập:
- Báo cáo 1: Lách kích thước 4 × 8 × 11,5 cm (bình thường), nhưng có hai ổ giảm âm nhỏ rải rác trong nhu mô và hạch to thượng vị.
- Báo cáo 2: Lách to rõ, có một ổ giảm âm đơn độc, không ghi nhận tiền sử bệnh và không có mô tả hạch hay cơ quan khác.
Câu 1. Ở Báo cáo 1, một sinh viên nói ''lách không to nên loại trừ hoàn toàn lymphoma lách''. Dựa vào slide LEC 9 trang 64–66, nhận định đó đúng hay sai?
Câu 2. Ở Báo cáo 2, vì sao chỉ dựa vào một ổ giảm âm đơn độc chưa thể phân biệt được giữa lymphoma, di căn từ u đặc (melanoma, phổi, vú, buồng trứng...) hay áp xe/nhồi máu?
Câu 3. Nêu rõ tiêu chuẩn cuối cùng cần có để chẩn đoán xác định lymphoma (không thể chỉ dựa vào siêu âm).', 'Câu 1. Sai. Slide 65 minh họa rõ hai bệnh cảnh của lymphoma: *lách không to* và *lách to*. Do đó kích thước lách bình thường không loại trừ tổn thương xâm nhập do lymphoma (nhất là khi có ổ giảm âm và hạch ổ bụng kèm theo).
Câu 2. Hình ảnh siêu âm của các tổn thương khu trú (lymphoma, di căn u đặc, áp xe, nhồi máu sớm) chồng lấp rất nhiều (đều có thể là ổ giảm âm). Dữ kiện còn thiếu gồm: bệnh cảnh lâm sàng (sốt, nhiễm trùng, suy giảm miễn dịch), tiền sử ung thư nguyên phát, tình trạng hạch ổ bụng và tổn thương gan/thận, đặc điểm Doppler, CT/MRI đối chiếu.
Câu 3. Chẩn đoán xác định lymphoma phải dựa vào *mô bệnh học* (giải phẫu bệnh), không thể chỉ dựa vào kích thước hay độ hồi âm trên siêu âm.
Dễ nhầm – Loại trừ lymphoma chỉ vì lách chưa vượt quá 12 cm chiều dài.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 64–69; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 04 và 10. Hai báo cáo là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-017 · Nhận diện giới hạn khi kết luận lymphoma hay di căn từ kích thước lách');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-018 · Đánh giá mâu thuẫn mô tả độ hồi âm lách và dấu sandwich', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Phân tích sai số']::text[], 'Khi đọc slide LEC 9 đối chiếu với handout, sinh viên ghi nhận hai điểm cần thận trọng:
- Điểm 1 (slide 34): mô tả ''cấu trúc âm lách đều, *ít âm hơn* nhu mô gan''.
- Điểm 2 (slide 21): gọi dấu hiệu bánh sandwich là ''*đặc hiệu* cho lymphoma mạc treo''.
Câu 1. Nêu lưu ý đính chính đối với Điểm 1 (khi so sánh độ sáng của lách với gan bình thường và với gan nhiễm mỡ).
Câu 2. Nêu cách diễn giải thận trọng hơn đối với Điểm 2 theo handout LEC 9.
Câu 3. Giải thích vì sao một kết luận ''lách tối hơn gan → lách bệnh lý'' có thể dẫn tới sai lầm nếu không kiểm tra bản thân gan.', 'Câu 1. Theo handout LEC 9 (hộp đối chiếu slide 34), các tổng quan siêu âm thường mô tả nhu mô lách *đồng âm hoặc tăng âm nhẹ* so với gan bình thường (không nhất thiết kém âm hơn gan). Nếu bệnh nhân có gan nhiễm mỡ, gan trở nên sáng hơn rõ rệt nên lách trông tối hơn gan dù lách vẫn bình thường.
Câu 2. Thay vì nói ''đặc hiệu tuyệt đối'', cách diễn giải thận trọng hơn là dấu hiệu bánh sandwich *rất gợi ý* lymphoma mạc treo, vì một số tình huống khác (như bệnh tăng sinh lympho sau ghép) cũng có thể tạo hình ảnh tương tự.
Câu 3. So sánh độ hồi âm luôn là phép so sánh tương đối giữa hai cơ quan. Nếu gan đang bất thường (ví dụ nhiễm mỡ tăng âm), việc lấy gan làm mốc chuẩn sẽ làm đánh giá sai nhu mô lách bình thường.
Dễ nhầm – Dựa đơn độc vào sự chênh sáng tối giữa lách và gan để kết luận bệnh lý lách.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 21 và 34; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 05 và 07.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-018 · Đánh giá mâu thuẫn mô tả độ hồi âm lách và dấu sandwich');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-019 · Phối hợp vị trí hạch ổ bụng và hướng tìm tổn thương nguyên phát', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'So sánh giả thuyết']::text[], 'Bảng sau tóm tắt ba vị trí hạch nghi ngờ di căn trên siêu âm giả lập (theo slide LEC 9 trang 24):
- Vị trí 1: Hạch quanh động mạch thân tạng và tụy.
- Vị trí 2: Hạch quanh rốn thận.
- Vị trí 3: Hạch vùng bẹn.
Câu 1. Dựa vào slide 24, kể tên các cơ quan/ung thư nguyên phát thường dẫn lưu gợi ý tới từng vị trí 1, 2 và 3.
Câu 2. Một sinh viên thấy một hạch cổ tròn, giảm âm, không thấy rốn sáng liền kết luận ''100% là di căn ung thư''. Nêu ít nhất hai nhóm nguyên nhân lành tính/viêm khác có thể tạo hình ảnh hạch chồng lấp (slide 11, 13, 24).
Câu 3. Dữ kiện nào ở mô học/giải phẫu bệnh (chứ không phải siêu âm đơn độc) giúp phân biệt chắc chắn hạch lao, hạch phản ứng viêm mạn và hạch ác tính?', 'Câu 1. (1) Quanh ĐM thân tạng/tụy: ung thư dạ dày, ung thư tụy. (2) Quanh rốn thận: ung thư thận, ung thư tinh hoàn. (3) Vùng bẹn: sarcoma chi dưới, ung thư biểu mô tế bào vảy âm hộ, ung thư dương vật, ung thư 1/3 dưới âm đạo, ung thư hậu môn.
Câu 2. Có thể là hạch phản ứng viêm mạn tính (ví dụ slide 11 minh họa ca hạch dưới hàm tròn dù GPB là viêm mạn), hạch lao (slide 13 — có thể dính đám, hoại tử, vôi hóa), hoặc viêm do vi trùng sinh mủ / bệnh lý phản ứng (sarcoidose, viêm gan, AIDS...).
Câu 3. Phải sinh thiết/làm giải phẫu bệnh (mô bệnh học) và các xét nghiệm đặc hiệu nguyên nhân (như tìm vi khuẩn lao khi nghi lao), không thể dựa riêng vào hình dáng tròn hay mất rốn trên siêu âm.
Dễ nhầm – Cho rằng mọi hạch có tỷ số L/S < 2 đều chắc chắn là ung thư di căn.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 11, 13, 24; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 04.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-019 · Phối hợp vị trí hạch ổ bụng và hướng tìm tổn thương nguyên phát');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L09-020 · Chọn kỹ thuật hình ảnh phù hợp theo từng câu hỏi chẩn đoán lách', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC09', 'Dự đoán thay đổi']::text[], 'Xét bốn câu hỏi hình ảnh khác nhau về lách trong học tập (chọn trong năm phương pháp: X-quang không chuẩn bị, Siêu âm/Doppler, CT, MRI, Chụp mạch):
- Câu hỏi A: Sàng lọc ban đầu xem lách có to không, không dùng tia X.
- Câu hỏi B: Đánh giá toàn ổ bụng, mức độ lan rộng hạch sâu, nhồi máu hoặc rách lách phối hợp sau chấn thương ở người ổn định huyết động.
- Câu hỏi C: Phân biệt bản chất mô mềm của một tổn thương lách chưa rõ trên siêu âm/CT mà không dùng tia X.
- Câu hỏi D: Xác định chính xác nhánh động mạch nào đang chảy máu/bất thường (có thể kết hợp can thiệp).
Câu 1. Chọn phương pháp phù hợp nhất cho từng câu hỏi A–D và nêu lý do ngắn gọn.
Câu 2. Nếu ở Câu hỏi A, bệnh nhân chướng hơi đại tràng góc lách nhiều che khuất lách, kết quả siêu âm có còn đáng tin cậy không? Cần thay đổi tư thế/đường cắt hay phương tiện gì?
Câu 3. Giải thích vì sao đo chiều dài lách ở mặt cắt *chéo* không đi qua hai cực sẽ dẫn tới sai lệch kích thước theo chiều nào (cao giả hay thấp giả)?', 'Câu 1. A: Siêu âm (và Doppler) — sàng lọc đầu tay, không dùng tia X, nhanh. B: CT có cản quang — thấy từng lớp toàn bụng, đánh giá hạch sâu, rách lách và tưới máu (có tia X). C: MRI — phân giải mô mềm tốt, không dùng tia X. D: Chụp mạch qua ống thông — xâm lấn, xác định trực tiếp nhánh mạch bất thường/đang chảy máu.
Câu 2. Kết quả siêu âm sẽ bị hạn chế/khó quan sát do hơi cản âm. Cần thay đổi tư thế (nghiêng phải), cắt qua khoảng liên sườn IX–XI song song xương sườn XI, bảo người bệnh hít sâu; nếu vẫn không đánh giá được đầy đủ thì cân nhắc phương tiện khác như CT.
Câu 3. Mặt cắt chéo không chứa trục dài nhất nối hai cực của lách sẽ cho số đo chiều dài *thấp giả* (đo thiếu), dễ bỏ sót lách to nhẹ.
Dễ nhầm – Cho rằng một phương pháp duy nhất (như siêu âm hay CT) luôn tối ưu cho mọi câu hỏi lâm sàng.
Nguồn cho câu 1–3 – Lec9. S2.3. Kĩ thuật chẩn đoán hình ảnh phát hiện lách to, hạch to (2) - Copy (1).pptx, slide 29–35; LEC9_Handout_Chan_doan_hinh_anh_lach_to_hach_to.docx, mục 06–07.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L09-020 · Chọn kỹ thuật hình ảnh phù hợp theo từng câu hỏi chẩn đoán lách');

-- --- LEC10 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-001 · Đọc bảng phản ứng ngưng kết định nhóm ABO song song', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc bảng']::text[], 'Bảng phản ứng ngưng kết giả lập của bốn mẫu máu (1–4) khi thực hiện song song phương pháp huyết thanh mẫu (Beth–Vincent) và hồng cầu mẫu (Simonin):
| Mẫu | Anti-A | Anti-B | HC mẫu A | HC mẫu B |
|---|---|---|---|---|
| 1 | + | − | − | + |
| 2 | − | + | + | − |
| 3 | + | + | − | − |
| 4 | − | − | + | + |
(Ghi chú: `+` là có ngưng kết; `−` là không ngưng kết.)
Câu 1. Kết luận nhóm máu ABO của từng mẫu 1, 2, 3 và 4.
Câu 2. Nêu rõ phương pháp Beth–Vincent dùng gì để tìm gì, và phương pháp Simonin dùng gì để tìm gì (slide 11).
Câu 3. Vì sao trên lâm sàng phải tiến hành song song cả hai phương pháp thay vì chỉ làm một phương pháp?', 'Câu 1. Mẫu 1: nhóm A (có KN A, có KT anti-B). Mẫu 2: nhóm B (có KN B, có KT anti-A). Mẫu 3: nhóm AB (có cả KN A và B, không có anti-A/B). Mẫu 4: nhóm O (không có KN A/B, có cả anti-A và anti-B).
Câu 2. Beth–Vincent (huyết thanh mẫu) dùng huyết thanh mang kháng thể đặc hiệu đã biết để tìm kháng nguyên trên hồng cầu. Simonin (hồng cầu mẫu) dùng hồng cầu mẫu đã biết kháng nguyên để tìm kháng thể trong huyết thanh.
Câu 3. Tiến hành song song giúp kiểm chứng chéo kháng nguyên và kháng thể, phát hiện sớm sai sót kỹ thuật hoặc bất thường nhóm máu (như kháng nguyên yếu, tự kháng thể...), đảm bảo an toàn truyền máu.
Dễ nhầm – Nhầm lẫn giữa cột huyết thanh mẫu (tìm kháng nguyên) và cột hồng cầu mẫu (tìm kháng thể).
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 11; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, bảng 3. Bốn mẫu là ví dụ minh họa.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-001 · Đọc bảng phản ứng ngưng kết định nhóm ABO song song');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-002 · Phân bố kháng nguyên ABH trong cơ thể và thời điểm xuất hiện', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Phân loại']::text[], 'Dựa vào bài giảng LEC 10 trang 5, kháng nguyên hệ ABO (A, B, H) không chỉ có trên hồng cầu.
Câu 1. Nêu mốc thời gian kháng nguyên A, B, H (a) bắt đầu hiện diện ở phôi thai; (b) thể hiện đầy đủ sau sinh; (c) thay đổi khi về già.
Câu 2. Kể tên ít nhất bốn loại tế bào/tổ chức khác ngoài hồng cầu cũng có kháng nguyên ABH.
Câu 3. Kể tên đúng ba tế bào/tổ chức *không có* kháng nguyên ABH được nêu rõ trên slide trang 5.', 'Câu 1. (a) Bắt đầu hiện diện ở phôi thai 37 ngày tuổi; (b) thể hiện đầy đủ khi trẻ 3 tuổi; (c) giảm khi về già.
Câu 2. Tiểu cầu, bạch cầu, biểu bì, tinh trùng, tế bào nội mô mạch máu, tế bào tụy tạng, tế bào ống tiêu hóa...
Câu 3. Tế bào thần kinh, xương và võng mạc.
Dễ nhầm – Nghĩ rằng kháng nguyên ABO chỉ xuất hiện duy nhất trên màng hồng cầu.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 5.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-002 · Phân bố kháng nguyên ABH trong cơ thể và thời điểm xuất hiện');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-003 · Cơ sở hóa sinh và tương tác hai gen tạo kháng nguyên A, B, H', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Giải thích cơ chế']::text[], 'Kháng nguyên A, B, H là chuỗi glycoprotein trên màng hồng cầu với đầu tự do gắn các gốc đường monosaccharid quyết định tính đặc hiệu, được tạo thành nhờ tương tác giữa gen H (NST 19) và gen ABO (NST 9).
Câu 1. Kể tên enzym do gen A và gen B mã hóa (slide trang 7).
Câu 2. Vì sao gen O không làm thay đổi kháng nguyên H?
Câu 3. Gốc đường nào được gắn thêm vào chất nền H để tạo kháng nguyên A và gốc đường nào tạo kháng nguyên B (theo handout LEC 10)?', 'Câu 1. Gen A mã hóa enzym N-acetylgalactosaminyltransferase. Gen B mã hóa enzym D-galactosyltransferase.
Câu 2. Gen O không mã hóa cho một enzym chức năng nào nên giữ nguyên kháng nguyên H không bị biến đổi.
Câu 3. Gắn thêm N-acetyl-D-galactosamin tạo kháng nguyên A; gắn thêm D-galactose tạo kháng nguyên B (chất nền H có L-fucose).
Dễ nhầm – Đảo ngược tên hai enzym hoặc hai gốc đường giữa nhóm A và nhóm B.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 6–7; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 1.1–1.2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-003 · Cơ sở hóa sinh và tương tác hai gen tạo kháng nguyên A, B, H');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-004 · So sánh kháng thể tự nhiên (IgM) và kháng thể miễn dịch (IgG)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'So sánh']::text[], 'Bảng đối chiếu hai loại kháng thể anti-A, anti-B trong slide LEC 10 trang 9:
| Đặc điểm | Kháng thể tự nhiên | Kháng thể miễn dịch |
|---|---|---|
| Bản chất miễn dịch | IgM | IgG |
| Khả năng qua rau thai | ? (1) | Qua được rau thai |
| Bị bất hoạt ở 70 °C? | Bị bất hoạt | ? (2) |
| Mức độ gây vỡ hồng cầu | Yếu hơn (ngưng kết là chính) | Gây vỡ hồng cầu mạnh |
Câu 1. Điền đúng nội dung vào (1) và (2).
Câu 2. Kháng thể tự nhiên bắt đầu sinh ra từ lúc nào và đạt mức tối đa ở độ tuổi nào (slide trang 9)?
Câu 3. Ngoài máu, kháng thể tự nhiên anti-A/anti-B còn có trong những dịch tiết nào?', 'Câu 1. (1) Không qua rau thai. (2) Không bị bất hoạt ở 70 °C.
Câu 2. Sinh ra khi 6–8 tháng tuổi, đạt tối đa khi 8–10 tuổi, sau đó giảm dần.
Câu 3. Có trong sữa, nước bọt, nước mắt.
Dễ nhầm – Nghĩ rằng cả hai loại kháng thể anti-A/anti-B đều là IgM và đều bị bất hoạt ở 70 °C.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 9.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-004 · So sánh kháng thể tự nhiên (IgM) và kháng thể miễn dịch (IgG)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-005 · Đọc bảng phân bố nhóm máu ABO ở người Việt Nam và người da trắng', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc bảng']::text[], 'Bảng phân bố nhóm máu ABO trích từ slide LEC 10 trang 12:
| Nhóm máu | Người da trắng (%) | Việt Nam (%) |
|---|---|---|
| A | 41 | 21,5 |
| B | 10 | 29 |
| O | 45 | 45 |
| AB | 4 | 4,5 |
Câu 1. Kiểm tra tổng tỷ lệ phần trăm ở mỗi cột.
Câu 2. So sánh hai nhóm máu A và B giữa người da trắng và người Việt Nam (nhóm nào cao hơn gần gấp 3 lần ở người Việt Nam?).
Câu 3. Nếu giả sử chọn ngẫu nhiên 1.000 người Việt Nam theo đúng tỷ lệ trên bảng của slide, ước tính có bao nhiêu người thuộc nhóm máu O và bao nhiêu người nhóm AB?', 'Câu 1. Người da trắng: 41 + 10 + 45 + 4 = 100%. Việt Nam: 21,5 + 29 + 45 + 4,5 = 100%.
Câu 2. Ở người Việt Nam, nhóm B cao hơn (29% so với 10% ở người da trắng — gấp 2,9 lần, gần gấp 3 lần), còn nhóm A thấp hơn (21,5% so với 41%).
Câu 3. Nhóm O: 1.000 × 45% = 450 người. Nhóm AB: 1.000 × 4,5% = 45 người.
(Ghi chú đối chiếu: Bài 7 Sinh lý máu ghi tỷ lệ VN hơi khác: O 45%, B 28,3%, A 21,2%, AB 5,5%.)
Dễ nhầm – Nghĩ rằng ở mọi quần thể người nhóm A đều nhiều hơn nhóm B.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 12; đối chiếu sách/Bai-07-Sinh-ly-mau.md, dòng 328.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-005 · Đọc bảng phân bố nhóm máu ABO ở người Việt Nam và người da trắng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-006 · Nguyên tắc truyền máu ABO theo sơ đồ Ottenberg (1913)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc sơ đồ']::text[], 'Sơ đồ truyền máu Ottenberg (1913) trên slide LEC 10 trang 14 có các mũi tên chỉ chiều truyền hồng cầu về mặt lý thuyết ABO: O → O, A, B, AB; A → A, AB; B → B, AB; AB → AB.
Câu 1. Nêu nguyên tắc truyền máu cốt lõi trên slide trang 13.
Câu 2. Vì sao theo lý thuyết ABO, hồng cầu người nhóm O không bị ngưng kết bởi kháng thể anti-A hay anti-B trong máu người nhận nhóm A, B hay AB?
Câu 3. Tại sao thực hành hiện nay vẫn *ưu tiên truyền cùng nhóm máu* và không khuyến khích gọi máu toàn phần O là ''người cho chung'' (đối chiếu LEC 11/handout)?', 'Câu 1. Không được để hồng cầu người cho bị ngưng kết bởi kháng thể có trong máu người nhận.
Câu 2. Vì màng hồng cầu nhóm O không có kháng nguyên A và không có kháng nguyên B, nên anti-A/anti-B trong máu người nhận không gắn lên hồng cầu người cho để gây ngưng kết.
Câu 3. Huyết tương của máu toàn phần nhóm O vẫn chứa sẵn anti-A và anti-B (thậm chí một số người có kháng thể miễn dịch IgG hiệu giá cao) có thể làm tổn thương hồng cầu người nhận nhóm A, B hoặc AB. Ngoài ra còn phải xét hệ Rh(D) và các hệ nhóm máu khác.
Dễ nhầm – Nghĩ rằng có thể truyền thoải mái máu toàn phần nhóm O cho mọi bệnh nhân trong mọi hoàn cảnh.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 13–14; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 20; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 1.5.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-006 · Nguyên tắc truyền máu ABO theo sơ đồ Ottenberg (1913)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-007 · Đặc điểm kháng nguyên, kiểu gen và phân bố hệ nhóm máu Rh(D)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc bảng']::text[], 'Bảng phân bố nhóm máu Rh(D) trích từ slide LEC 10 trang 17–18:
| Quần thể | Rh(D) dương tính (%) | Rh(D) âm tính (%) |
|---|---|---|
| Da trắng | 86 | 14 |
| Mỹ gốc Phi | 95 | 5 |
| Phương Đông | > 99 | < 1 |
| Việt Nam (slide 17) | 99,93 | 0,07 |
Câu 1. Nêu các kiểu gen tương ứng với kiểu hình Rh(D) dương tính và Rh(D) âm tính (slide 17).
Câu 2. Bản chất miễn dịch của kháng thể anti-Rh (anti-D) là kháng thể tự nhiên IgM hay kháng thể miễn dịch IgG?
Câu 3. Nếu một quần thể có 10.000 người Việt Nam theo tỷ lệ slide 17, ước tính có bao nhiêu người mang nhóm Rh(D) âm tính?', 'Câu 1. Gen D trội, gen d lặn. Kiểu gen DD, Dd (hoặc dD) biểu hiện Rh(D) dương tính (+). Chỉ kiểu gen dd mới biểu hiện Rh(D) âm tính (−).
Câu 2. Là kháng thể *miễn dịch*, bản chất IgG (bình thường không có sẵn, chỉ sinh ra sau khi người Rh(−) tiếp xúc với kháng nguyên Rh(+)).
Câu 3. 10.000 × 0,07% = 10.000 × 0,0007 = 7 người Rh(D) âm tính.
(Đối chiếu: Bài 7 Sinh lý máu ghi Rh⁺ ở người VN là 99,92%, tức Rh⁻ ~0,08%.)
Dễ nhầm – Nghĩ rằng người Rh(−) bẩm sinh đã luôn có sẵn kháng thể anti-D trong máu giống hệ ABO.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 17–18; sách/Bai-07-Sinh-ly-mau.md, dòng 406.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-007 · Đặc điểm kháng nguyên, kiểu gen và phân bố hệ nhóm máu Rh(D)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-008 · Xác định kiểu hình và kiểu gen con từ bảng lai ABO đơn giản', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc bảng']::text[], 'Dựa vào bảng di truyền ABO trên slide LEC 10 trang 10, xét ba cặp kiểu hình bố × mẹ:
- Cặp 1: AB × O
- Cặp 2: O × O
- Cặp 3: AB × AB
Câu 1. Liệt kê tất cả các kiểu hình (kèm kiểu gen) có thể có ở con của từng cặp 1, 2 và 3.
Câu 2. Cặp nào trong ba cặp trên *không thể* sinh con nhóm O (bình thường, không xét đột biến/Bombay)?
Câu 3. Cặp nào có thể sinh con mang nhóm máu A (AA), B (BB) hoặc AB (AB)?', 'Câu 1. Cặp 1 (AB × OO): con chỉ có thể là A (AO) hoặc B (BO). Cặp 2 (OO × OO): con chỉ có thể là O (OO). Cặp 3 (AB × AB): con có thể là AB (AB), A (AA) hoặc B (BB).
Câu 2. Cặp 1 (AB × O) và Cặp 3 (AB × AB) đều không thể sinh con nhóm O.
Câu 3. Cặp 3 (AB × AB).
Dễ nhầm – Nghĩ rằng bố mẹ AB × O vẫn có thể sinh con giống hệt bố (AB) hoặc mẹ (O).
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 10.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-008 · Xác định kiểu hình và kiểu gen con từ bảng lai ABO đơn giản');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-009 · Phát hiện kết quả bất thường giữa định nhóm xuôi và ngược', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Phân tích sai số']::text[], 'Bảng định nhóm máu ABO giả lập cho một bệnh nhân:
| Anti-A | Anti-B | HC mẫu A | HC mẫu B |
|---|---|---|---|
| + (rất yếu) | − | + | + |
Câu 1. Đọc kết quả phần định nhóm xuôi (Beth–Vincent) và phần định nhóm ngược (Simonin) riêng rẽ.
Câu 2. Chỉ ra điểm không phù hợp (bất đồng) giữa hai phương pháp.
Câu 3. Dựa vào slide LEC 10 trang 8, nếu nghi ngờ nhóm A yếu (kháng nguyên ít, phân bố không đều), phòng xét nghiệm có thể sử dụng phương pháp gì để xác định chắc chắn hơn?', 'Câu 1. Định nhóm xuôi (Anti-A +, rất yếu; Anti-B −) gợi ý có kháng nguyên A rất yếu trên hồng cầu (nhóm A yếu). Định nhóm ngược (HC mẫu A +; HC mẫu B +) gợi ý trong huyết thanh có cả anti-A lẫn anti-B (giống nhóm O).
Câu 2. Bất đồng ở phản ứng với HC mẫu A: nếu bệnh nhân thực sự mang kháng nguyên A bình thường thì bình thường không nên có anti-A làm ngưng kết HC mẫu A. Hoặc đây là kháng nguyên A rất yếu (như phân nhóm A₂/A yếu có thể kèm anti-A₁), hoặc nhầm mẫu/nhiễu phản ứng.
Câu 3. Theo slide 8, dùng *phương pháp cố định và tách kháng thể* (hấp phụ – tách): trộn kháng thể với hồng cầu thử, rửa bỏ phần kháng thể thừa ở trên, rồi tách kháng thể đã cố định trên hồng cầu xem có kháng thể đó không.
Dễ nhầm – Bỏ qua định nhóm ngược hoặc cố gắng chọn đại một nhóm máu khi hai chiều mâu thuẫn nhau.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 8 và 11. Dữ liệu bảng là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-009 · Phát hiện kết quả bất thường giữa định nhóm xuôi và ngược');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-010 · Phân biệt phân nhóm A₁, A₂ và ý nghĩa lâm sàng', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Phân biệt']::text[], 'Slide LEC 10 trang 8 nêu hai alen A₁ và A₂ tạo hai phân nhóm A₁, A₂ (và A₁B, A₂B) với mật độ kháng nguyên A₁ >> A₂.
Câu 1. Khi mở rộng thêm phân nhóm A₁ và A₂ (kết nối LEC 11 PDF trang 14), hệ ABO có bao nhiêu kiểu gen và bao nhiêu kiểu hình?
Câu 2. So sánh phản ứng của nhóm A₁ và nhóm A₂ với huyết thanh kháng A₁ và huyết thanh kháng A₁, A₂.
Câu 3. Nếu một mẫu A₂ yếu khó phát hiện kháng nguyên trên hồng cầu trong phản ứng thường quy, nó có nguy cơ bị định nhầm sang nhóm máu nào (nếu chỉ nhìn định nhóm xuôi)?', 'Câu 1. 10 kiểu gen và 6 kiểu hình (A₁, A₂, B, A₁B, A₂B, O).
Câu 2. A₁ (Iᴬ¹Iᴬ¹, Iᴬ¹Iᴬ², Iᴬ¹i) ngưng kết với cả kháng A₁ và kháng A₁,A₂. A₂ (Iᴬ²Iᴬ², Iᴬ²i) *không* ngưng kết với kháng A₁, nhưng có phản ứng với kháng A₁,A₂.
Câu 3. Nếu kháng nguyên A quá yếu và bị bỏ sót trên phản ứng định nhóm xuôi, mẫu A₂/A yếu có thể bị nhầm là nhóm O (hoặc mẫu A₂B bị nhầm là nhóm B).
Dễ nhầm – Cho rằng mọi người nhóm máu A đều có mật độ kháng nguyên A giống hệt nhau trên màng hồng cầu.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 8; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 14.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-010 · Phân biệt phân nhóm A₁, A₂ và ý nghĩa lâm sàng');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-011 · Đính chính ví dụ bất đồng mẹ – con ABO trên slide LEC 10', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Phân tích sai số']::text[], 'Slide LEC 10 trang 9 viết: ''Một số người có kháng thể miễn dịch IgG do truyền máu khác nhóm hoặc khác nhóm máu mẹ/con (VD mẹ nhóm A, con nhóm O).''
Câu 1. Giải thích vì sao ví dụ ''(mẹ nhóm A, con nhóm O)'' lại bị ghi *ngược chiều* về mặt miễn dịch.
Câu 2. Viết lại một cặp mẹ – con đúng có khả năng kích thích mẹ tạo kháng thể miễn dịch IgG anti-A hoặc anti-B qua nhau thai.
Câu 3. Vì sao kháng thể IgG này lại nguy hiểm hơn IgM đối với thai nhi/trẻ sơ sinh?', 'Câu 1. Hồng cầu con nhóm O không mang kháng nguyên A hay B trên bề mặt nên khi lọt vào máu mẹ nhóm A sẽ không thể kích thích mẹ sinh kháng thể miễn dịch anti-A hay anti-B chống lại hồng cầu con.
Câu 2. Ví dụ đúng là *mẹ nhóm O, con nhóm A (hoặc B)* (theo LEC 11 PDF trang 39 và handout LEC 10). Lúc này hồng cầu con có kháng nguyên A (hoặc B) có thể kích thích mẹ nhóm O sinh kháng thể miễn dịch IgG anti-A (hoặc anti-B).
Câu 3. IgG có kích thước nhỏ hơn nên đi qua được hàng rào rau thai vào tuần hoàn thai nhi, hoạt động mạnh ở 37 °C và có khả năng gây vỡ hồng cầu mạnh; còn IgM tự nhiên quá lớn không qua được nhau thai.
Dễ nhầm – Ghi nhớ máy móc ví dụ sai trên slide mà không kiểm tra xem hồng cầu con có mang kháng nguyên lạ với mẹ hay không.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 9; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 39; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 1.3 (hộp đính chính slide 9).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-011 · Đính chính ví dụ bất đồng mẹ – con ABO trên slide LEC 10');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-012 · Cơ chế tai biến truyền máu khác nhóm Rh(D) ở lần thứ hai', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Chuỗi nguyên nhân']::text[], 'Một người nhóm máu Rh(D) âm tính giả lập chưa từng tiếp xúc máu Rh(+) trước đây. Do bỏ sót định nhóm Rh, người này được truyền máu Rh(D) dương tính trong hai đợt cách nhau nhiều tháng.
Câu 1. Giải thích vì sao trong *lần đầu tiên* nhận máu Rh(+), người này thường không xảy ra tai biến tan máu cấp ngay lập tức.
Câu 2. Điều gì xảy ra trong hệ miễn dịch của người nhận sau lần đầu? Tỷ lệ người Rh(−) tạo anti-D khi tiếp xúc máu Rh(+) theo slide LEC 10 trang 19 là bao nhiêu?
Câu 3. Điều gì xảy ra ở *lần thứ hai* truyền máu Rh(+) và vì sao cần cẩn trọng ngay cả khi Rh(−) rất hiếm ở người Việt Nam (0,07%)?', 'Câu 1. Vì trong máu người Rh(−) bình thường *không có sẵn* kháng thể anti-D tự nhiên, nên hồng cầu Rh(+) không bị ngưng kết tức thì ở lần tiếp xúc đầu tiên.
Câu 2. Tiếp xúc với kháng nguyên D trên hồng cầu Rh(+) kích thích hệ miễn dịch người Rh(−) sản xuất kháng thể miễn dịch IgG anti-D. Theo slide LEC 10 trang 19 là khoảng 80% (lưu ý sách Truyền máu SĐH nêu khoảng 50% — đều rất cao).
Câu 3. Ở lần thứ hai, lượng anti-D đã có sẵn và cao sẽ tấn công, gây ngưng kết và tai biến tan máu nặng. Tuy Rh(−) hiếm ở Việt Nam (0,07%) nhưng càng hiếm lại càng dễ chủ quan bỏ sót nếu không định nhóm Rh bắt buộc trước truyền máu.
Dễ nhầm – Cho rằng truyền nhầm Rh lần đầu cũng gây tan máu cấp giống truyền nhầm ABO, hoặc nghĩ vì người Việt ít Rh(−) nên không cần xét nghiệm Rh.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 17 và 19; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 47.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-012 · Cơ chế tai biến truyền máu khác nhóm Rh(D) ở lần thứ hai');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-013 · Đọc kết quả phản ứng truyền máu giả lập theo cả ABO lẫn Rh(D)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc bảng']::text[], 'Bảng sau ghi các đơn vị *khối hồng cầu* có sẵn trong tủ máu giả lập và thông tin một người nhận:
- Người nhận: nhóm máu **B, Rh(−)**.
- Các túi hồng cầu dự kiến: (1) O, Rh(−); (2) B, Rh(+); (3) A, Rh(−); (4) AB, Rh(−); (5) B, Rh(−).
Câu 1. Túi nào là lựa chọn *ưu tiên số một*?
Câu 2. Phân tích từng túi còn lại (1, 2, 3, 4) có được phép truyền cho người nhận này hay không (ghi rõ lý do theo hệ ABO và Rh).
Câu 3. Ngoài định nhóm ABO và Rh, cần thực hiện bước kiểm tra bắt buộc nào trước khi truyền thực tế?', 'Câu 1. Túi (5) B, Rh(−) là ưu tiên số một vì cùng cả hệ ABO lẫn hệ Rh(D).
Câu 2. Túi (1) O, Rh(−): có thể dùng trong tình huống cấp cứu/thiếu máu cùng nhóm (vì là *khối hồng cầu* không có KN A, B và Rh(−) không có D). Túi (2) B, Rh(+): không được vì người nhận Rh(−) sẽ có nguy cơ sinh anti-D/tan máu. Túi (3) A, Rh(−): chống chỉ định vì người nhận nhóm B có anti-A sẽ ngưng kết hồng cầu A. Túi (4) AB, Rh(−): chống chỉ định vì có kháng nguyên A bị anti-A người nhận ngưng kết.
Câu 3. Cần sàng lọc kháng thể bất thường và làm phản ứng hòa hợp (phản ứng chéo) giữa máu người nhận và đơn vị máu dự kiến truyền.
Dễ nhầm – Nhầm lẫn chiều truyền ngược của hệ Rh (lấy túi Rh(+) truyền cho người nhận Rh(−)).
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 13–14, 19; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 20, 45, 47. Bối cảnh túi máu là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-013 · Đọc kết quả phản ứng truyền máu giả lập theo cả ABO lẫn Rh(D)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-014 · Vì sao độ tuổi ảnh hưởng tới cường độ phản ứng Simonin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Giải thích cơ chế']::text[], 'So sánh mẫu máu giả lập của hai cá thể cùng nhóm máu A:
- Cá thể 1: Trẻ sơ sinh 2 tháng tuổi.
- Cá thể 2: Trẻ em 9 tuổi khỏe mạnh.
Câu 1. Dựa vào slide LEC 10 trang 5 và trang 9, so sánh mức độ biểu hiện kháng nguyên A trên hồng cầu và kháng thể tự nhiên anti-B trong huyết thanh của hai cá thể.
Câu 2. Nếu thực hiện định nhóm ngược (Simonin) với HC mẫu B, mẫu nào có nguy cơ cho phản ứng yếu hoặc âm tính giả?
Câu 3. Ở người cao tuổi, cả kháng nguyên ABH lẫn kháng thể tự nhiên biến đổi theo xu hướng nào?', 'Câu 1. Cá thể 1 (2 tháng tuổi): kháng nguyên A đã có nhưng chưa đầy đủ (đầy đủ lúc 3 tuổi); kháng thể tự nhiên anti-B *chưa hình thành đầy đủ* (chỉ sinh ra khi 6–8 tháng tuổi). Cá thể 2 (9 tuổi): kháng nguyên A đã đầy đủ và kháng thể tự nhiên anti-B đạt mức *tối đa* (đỉnh 8–10 tuổi).
Câu 2. Cá thể 1 (2 tháng tuổi) dễ có phản ứng Simonin yếu hoặc âm tính giả do chưa tự tạo đủ IgM anti-B.
Câu 3. Khi về già, cả mật độ kháng nguyên ABH lẫn hiệu giá kháng thể tự nhiên đều giảm dần.
Dễ nhầm – Nghĩ rằng trẻ sơ sinh đã có đầy đủ anti-A/anti-B tự nhiên ngay khi chào đời.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 5 và 9. Hai cá thể là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-014 · Vì sao độ tuổi ảnh hưởng tới cường độ phản ứng Simonin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-015 · Dự phòng bất đồng Rh(D) trong thai kỳ bằng anti-D immunoglobulin', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Giải thích cơ chế']::text[], 'Slide LEC 10 trang 19 nêu: ''Anti-D được tạo ra trong khi mang thai với thai nhi có Rh(D) dương tính. Mức độ nhạy cảm có thể được bảo vệ khi sử dụng anti-D immunoglobulin trước và sau sinh.''
Câu 1. Điều kiện nhóm máu của mẹ và thai nhi để có nguy cơ tạo anti-D là gì?
Câu 2. Giải thích cơ chế vì sao tiêm anti-D immunoglobulin (trong vòng 72 giờ sau sinh theo handout) lại bảo vệ được *các lần mang thai sau*.
Câu 3. Nêu lưu ý đối với phụ nữ Rh(D) âm tính trong độ tuổi sinh đẻ nếu cần truyền các chế phẩm máu.', 'Câu 1. Mẹ Rh(D) âm tính (dd) mang thai con Rh(D) dương tính (DD hoặc Dd).
Câu 2. Khi hồng cầu Rh(+) của thai tràn vào máu mẹ (nhất là lúc chuyển dạ), anti-D immunoglobulin được tiêm vào sẽ gắn và trung hòa/loại bỏ sớm các hồng cầu Rh(+) này trước khi hệ miễn dịch của mẹ kịp nhận diện và tự sinh ra kháng thể miễn dịch IgG anti-D bền vững. Nhờ đó thai Rh(+) lần sau không bị anti-D của mẹ tấn công.
Câu 3. Theo slide 19, phụ nữ Rh(D) âm tính (nhất là đang mang thai) không nên tiếp xúc với các sản phẩm từ máu có nhóm máu Rh(D) dương tính.
Dễ nhầm – Nghĩ rằng tiêm anti-D nhằm phá hủy kháng thể của đứa con hiện tại hoặc phải truyền máu Rh(+) cho mẹ.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 19; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 2.2.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-015 · Dự phòng bất đồng Rh(D) trong thai kỳ bằng anti-D immunoglobulin');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-016 · Thí nghiệm cổ điển Landsteiner – Wiener phát hiện hệ Rh (1940)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Đọc sơ đồ']::text[], 'Đọc tóm tắt thí nghiệm năm 1940 trên slide LEC 10 trang 16: lấy hồng cầu của khỉ *Macacus Rhesus* tiêm cho thỏ → sau đó lấy huyết thanh thỏ trộn với hồng cầu người → một số mẫu bị ngưng kết, một số mẫu không ngưng kết.
Câu 1. Trong thí nghiệm trên, thỏ đóng vai trò tạo ra thành phần miễn dịch gì trong huyết thanh?
Câu 2. Nhóm người có hồng cầu bị huyết thanh thỏ làm ngưng kết được gọi là nhóm nào và nhóm không bị ngưng kết là nhóm nào?
Câu 3. Vì sao hệ Rh được gọi là hệ phức tạp (trên slide 16 ghi bao nhiêu loại kháng thể)?', 'Câu 1. Thỏ được gây miễn dịch bởi hồng cầu khỉ Rhesus nên tạo ra *kháng thể chống lại kháng nguyên Rhesus (anti-Rh)* trong huyết thanh.
Câu 2. Hồng cầu bị ngưng kết: Rh(+). Hồng cầu không bị ngưng kết: Rh(−).
Câu 3. Vì hệ Rh có trên 45 loại kháng nguyên/kháng thể khác nhau (lưu ý slide gốc trang 16 gõ thiếu chữ h thành ''R'', tên đúng là Rh).
Dễ nhầm – Cho rằng thí nghiệm lấy trực tiếp hồng cầu người trộn với hồng cầu khỉ mà không qua bước gây miễn dịch ở thỏ.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 16.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-016 · Thí nghiệm cổ điển Landsteiner – Wiener phát hiện hệ Rh (1940)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-017 · Phát hiện kiểu hình hiếm Bombay từ bảng phản ứng ngưng kết', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'So sánh giả thuyết']::text[], 'Một bảng phản ứng ngưng kết giả lập mở rộng thêm cột **HC mẫu O** (mang kháng nguyên H):
| Anti-A | Anti-B | HC mẫu A | HC mẫu B | HC mẫu O |
|---|---|---|---|---|
| − | − | + | + | + |
Câu 1. Nếu chỉ làm bốn cột đầu (không có HC mẫu O), mẫu này sẽ bị định nhầm thành nhóm máu nào?
Câu 2. Phản ứng dương tính (+) với HC mẫu O chứng tỏ trong huyết tương người này có thêm kháng thể gì? Kháng nguyên H có trên hồng cầu người này không?
Câu 3. Nếu giả sử truyền khối hồng cầu nhóm O thông thường cho người này thì điều gì sẽ xảy ra? Nêu tên kiểu hình và kiểu gen ở locus Hh.', 'Câu 1. Sẽ bị định nhầm thành nhóm máu **O thông thường** (vì Anti-A −, Anti-B −, HC mẫu A +, HC mẫu B +).
Câu 2. Phản ứng ngưng kết (+) với HC mẫu O chứng tỏ huyết tương có thêm kháng thể *anti-H*. Điều này suy ra trên hồng cầu người này *không có* kháng nguyên H.
Câu 3. Nếu truyền hồng cầu nhóm O thông thường (có mang kháng nguyên H), anti-H trong huyết tương người nhận sẽ ngưng kết và phá hủy hồng cầu nhóm O đó (tai biến tan máu). Đây là kiểu hình **Bombay**, mang kiểu gen **hh** (đồng hợp lặn tại locus H trên NST 19).
Dễ nhầm – Tin rằng mọi mẫu âm tính với anti-A/anti-B đều an toàn khi nhận khối hồng cầu nhóm O.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 7; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 25–26 (bảng so sánh O và Bombay); LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 1.2. Bảng giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-017 · Phát hiện kiểu hình hiếm Bombay từ bảng phản ứng ngưng kết');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-018 · Nhận diện giới hạn kết luận và kiểm tra nhiệt độ bất hoạt IgM/IgG', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Dự đoán thay đổi']::text[], 'Trong phòng thí nghiệm giả lập, sinh viên có hai mẫu huyết thanh đều ngưng kết hồng cầu mẫu A:
- Mẫu X: sau khi gia nhiệt ở 70 °C (theo điều kiện mô tả trong bài giảng), *mất hoàn toàn* khả năng ngưng kết.
- Mẫu Y: sau khi gia nhiệt ở 70 °C, *vẫn còn* khả năng ngưng kết rõ.
Câu 1. Dự đoán bản chất lớp kháng thể (IgM tự nhiên hay IgG miễn dịch) chiếm ưu thế ở Mẫu X và Mẫu Y. Giải thích từ dữ kiện.
Câu 2. Trong thai kỳ, mẫu nào có nguy cơ cao hơn gây tan máu cho thai nhi mang kháng nguyên A?
Câu 3. Nếu bệnh nhân mang Mẫu Y cần truyền máu, tại sao việc chỉ dựa vào kết quả định nhóm xuôi thường quy vẫn chưa đủ an toàn?', 'Câu 1. Mẫu X chủ yếu là kháng thể tự nhiên **IgM** (kháng thể lạnh, bị bất hoạt ở 70 °C theo slide trang 9). Mẫu Y có kháng thể miễn dịch **IgG** (không bị bất hoạt ở 70 °C).
Câu 2. Mẫu Y nguy hiểm hơn vì kháng thể IgG qua được rau thai và gây vỡ hồng cầu mạnh; IgM tự nhiên không qua được rau thai.
Câu 3. Định nhóm xuôi chỉ kiểm tra kháng nguyên trên hồng cầu người bệnh, không phát hiện được kháng thể miễn dịch IgG lưu hành trong huyết thanh (nguy cơ ''người cho nguy hiểm'' hoặc kháng thể bất thường). Cần làm đủ định nhóm ngược, sàng lọc kháng thể bất thường và phản ứng hòa hợp.
Dễ nhầm – Đánh đồng mọi phản ứng ngưng kết kháng A đều chỉ do kháng thể IgM lạnh.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 9, 11, 13; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, bảng 1 và mục 1.5. Thí nghiệm X, Y là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-018 · Nhận diện giới hạn kết luận và kiểm tra nhiệt độ bất hoạt IgM/IgG');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-019 · So sánh giả thuyết khi phát hiện người Việt Nam nhóm A Rh(−) hiếm', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Tính toán']::text[], 'Dựa vào tỷ lệ phân bố độc lập trong slide LEC 10 (trang 12 và 17) ở người Việt Nam:
- Nhóm A = 21,5%; Rh(D) âm tính = 0,07%.
Câu 1. Ước tính xác suất một người Việt Nam chọn ngẫu nhiên đồng thời có nhóm máu **A, Rh(−)** (giả định hai hệ di truyền độc lập).
Câu 2. Đổi xác suất đó ra tỷ lệ ''khoảng 1 người trên bao nhiêu người'' (làm tròn đến hàng nghìn).
Câu 3. Nêu một ứng dụng trong an toàn truyền máu và một ứng dụng trong quản lý thai kỳ khi phát hiện phụ nữ mang kiểu hình hiếm này.', 'Câu 1. Xác suất = P(A) × P(Rh−) = 0,215 × 0,0007 = 0,0001505 (= 0,01505%).
Câu 2. Nghịch đảo: 1 / 0,0001505 ≈ 6.645 ≈ khoảng 1 người trong 6.600–7.000 người (nếu làm tròn hàng nghìn là khoảng 1/7.000).
Câu 3. Trong truyền máu: ưu tiên truyền nhóm A, Rh(−) (tuyệt đối không truyền Rh(+) lặp lại để tránh sinh anti-D và tan máu nặng). Trong thai kỳ: nếu chồng Rh(+), cần theo dõi sát nguy cơ bất đồng Rh và dự phòng tiêm anti-D immunoglobulin trước/sau sinh (trong 72 giờ) để bảo vệ các lần mang thai sau.
Dễ nhầm – Nhầm phần trăm 0,07% thành số thập phân 0,07 (tính nhầm thành 7%).
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 12, 17, 19; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 34 (NST 1) và 4 (NST 9, độc lập).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-019 · So sánh giả thuyết khi phát hiện người Việt Nam nhóm A Rh(−) hiếm');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L10-020 · Liên hệ biểu hiện kháng nguyên ABH trong ghép cơ quan', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC10', 'Dự đoán thay đổi']::text[], 'Slide LEC 10 trang 5 nêu kháng nguyên A, B, H còn có trên *tế bào nội mô mạch máu*. Sách Bài 7 và handout LEC 10 liên hệ điều này với ghép cơ quan (ví dụ ghép thận).
Xét một cặp giả lập: người cho thận nhóm máu **A**, người nhận thận nhóm máu **O**.
Câu 1. Vì sao dù không truyền hồng cầu, việc ghép thận nhóm A cho người nhóm O vẫn có nguy cơ phản ứng miễn dịch tức thì dữ dội?
Câu 2. Dựa vào danh sách mô không có kháng nguyên ABH (slide trang 5), nêu ba mô/tổ chức không mang ABH.
Câu 3. Vì sao quy luật ghép cơ quan và truyền máu không chỉ phụ thuộc duy nhất vào ABO (gợi ý kết nối LEC 11 về HLA)?', 'Câu 1. Tế bào nội mô mạch máu của quả thận người cho mang kháng nguyên A. Khi nối mạch máu, kháng thể tự nhiên *anti-A* có sẵn trong huyết tương người nhận nhóm O sẽ tấn công trực tiếp lên nội mô mạch thận, có thể gây phản ứng thải ghép tức thì.
Câu 2. Tế bào thần kinh, xương và võng mạc (slide trang 5).
Câu 3. Ngoài hệ ABO (trên hồng cầu và nội mô), cơ thể còn có hệ thống kháng nguyên bạch cầu người (**HLA**, nằm trên NST 6p21.3) có tính đa hình rất cao trên hầu hết tế bào có nhân, giữ vai trò chủ yếu trong đánh giá phù hợp mô/cơ quan khi cấy ghép.
Dễ nhầm – Cho rằng chỉ cần rửa sạch hồng cầu trong thận hiến là loại bỏ được hoàn toàn kháng nguyên ABO.
Nguồn cho câu 1–3 – Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 5; LEC10_Handout_Sinh_Ly_Nhom_Mau_Hong_Cau.docx, mục 1.5; LEC 11. Sinh học di truyền nhóm máu.pdf, trang 42–43.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L10-020 · Liên hệ biểu hiện kháng nguyên ABH trong ghép cơ quan');

-- --- LEC11 (20 cases) ---
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-001 · Bốn đặc tính di truyền cốt lõi của hệ nhóm máu ABO', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Phân loại']::text[], 'Slide LEC 11 (PDF trang 31) tóm tắt bốn đặc tính di truyền chính của hệ nhóm máu ABO:
1. Trội – lặn
2. Đồng trội
3. Đa alen / đa hình di truyền
4. Át chế lặn (recessive epistasis)
Câu 1. Nêu cặp alen minh họa cho đặc tính (1) trội – lặn và đặc tính (2) đồng trội.
Câu 2. Ở mức cơ bản 3 alen (Iᴬ, Iᴮ, i), locus ABO tạo ra bao nhiêu kiểu gen và bao nhiêu kiểu hình?
Câu 3. Nêu cặp gen/alen minh họa cho đặc tính (4) át chế lặn (liên quan kiểu hình Bombay).', 'Câu 1. Trội – lặn: Iᴬ trội hoàn toàn so với i (và Iᴮ trội so với i). Đồng trội: Iᴬ và Iᴮ đồng trội với nhau (cùng biểu hiện → nhóm AB).
Câu 2. 6 kiểu gen (IᴬIᴬ, Iᴬi, IᴮIᴮ, Iᴮi, IᴬIᴮ, ii) và 4 kiểu hình (A, B, AB, O).
Câu 3. Kiểu gen đồng hợp lặn hh ở locus H (NST 19) át chế (che dấu) biểu hiện của alen Iᴬ và Iᴮ ở locus ABO (NST 9), tạo kiểu hình Bombay.
Dễ nhầm – Cho rằng Iᴬ và Iᴮ chỉ là hai alen duy nhất hoặc nhầm hiện tượng át chế với trội – lặn thông thường tại cùng 1 locus.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 13, 25, 31.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-001 · Bốn đặc tính di truyền cốt lõi của hệ nhóm máu ABO');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-002 · Cơ sở di truyền phân tử phân biệt ba alen Iᴬ, Iᴮ và i', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc số liệu']::text[], 'Dựa vào slide LEC 11 (PDF trang 21–22) về sinh học phân tử gen ABO (gồm 7 exon, dài > 18 kb):
- Alen A và alen B khác nhau 7 nucleotid, trong đó có 4 nucleotid làm thay đổi acid amin.
- Alen O giống alen A về trình tự DNA, ngoại trừ mất 1 base đơn (guanin) tại vị trí 258.
Câu 1. Đột biến mất 1 base guanin ở vị trí 258 trong alen O gây kiểu đột biến gì và dẫn đến hậu quả gì lên sản phẩm protein?
Câu 2. Khác biệt 4 acid amin giữa sản phẩm của alen A và alen B làm thay đổi tính đặc hiệu với chất nền đường nào?
Câu 3. Kỹ thuật sinh học phân tử nào (1992) được nêu để xác định kiểu gen ABO (và tại sao không dùng RFLP)?', 'Câu 1. Gây đột biến *lệch khung*, tạo ra sản phẩm protein ngắn hơn bị phân hủy (không có hoạt tính enzym transferase).
Câu 2. Cả hai đều là transferase nhưng đặc hiệu chất nền khác nhau: enzym A gắn N-acetylgalactosamin; enzym B gắn galactose.
Câu 3. Dùng kỹ thuật **PCR sử dụng cặp mồi đặc hiệu alen**. Không dùng RFLP vì không tìm thấy vị trí RFLP tương quan với nhóm máu ABO.
Dễ nhầm – Nghĩ rằng alen O bị mất toàn bộ gen ABO (thực tế chỉ mất 1 nucleotid guanin ở vị trí 258).
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 21–22.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-002 · Cơ sở di truyền phân tử phân biệt ba alen Iᴬ, Iᴮ và i');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-003 · So sánh locus gen tiết (Se/se) với người không tiết (sese)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc bảng']::text[], 'Bảng tóm tắt locus Se/se nằm trên NST số 19 (liên kết chặt với locus Hh), trích từ slide LEC 11 (PDF trang 29–30, PPTX slide 12):
| Kiểu gen | Tần suất / tên gọi | Vị trí biểu hiện kháng nguyên ABO |
|---|---|---|
| SeSe hoặc Sese | ~80% dân số (người tiết) | Hồng cầu, mô, dịch cơ thể, chất tiết (nước bọt, sữa, dịch vị, tinh dịch) |
| sese | ~20% dân số (không tiết) | Chỉ có trên hồng cầu |
Câu 1. Locus Se/se nằm trên nhiễm sắc thể số mấy và liên kết chặt với locus nào?
Câu 2. Nếu muốn tìm kháng nguyên ABO hòa tan trong nước bọt của một người, người đó phải mang kiểu gen nào tại locus Se/se?
Câu 3. Một người mang kiểu gen sese, Hh, Iᴬi có kháng nguyên A trên màng hồng cầu không?', 'Câu 1. Nằm trên NST số 19, liên kết chặt với locus Hh.
Câu 2. Phải là người tiết (kiểu gen SeSe hoặc Sese).
Câu 3. Có. Người không tiết (sese) vẫn biểu hiện đầy đủ kháng nguyên ABO trên màng hồng cầu (với điều kiện có gen H); chỉ là không tiết dạng hòa tan ra nước bọt và các dịch tiết.
Dễ nhầm – Nhầm lẫn người không tiết (sese) với người kiểu hình Bombay (hh).
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 29–30; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 4 và 12.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-003 · So sánh locus gen tiết (Se/se) với người không tiết (sese)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-004 · Cơ sở di truyền phân tử hệ nhóm máu Rh (RHD và RHCE)', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc số liệu']::text[], 'Dựa vào slide LEC 11 (PDF trang 34–35, 38) về hệ Rh trên nhánh ngắn NST số 1:
- Gồm hai gen tương đồng: gen D (mã hóa polypeptid D, dài 417 acid amin, ~45,5 kDa) và gen CE (mã hóa cặp C/c và E/e).
- Hai gen giống nhau 92% trình tự (chỉ khác 36 acid amin).
Câu 1. Kiểu gen Rh(−) ở mức độ phân tử đại diện cho biến đổi gì ở hai gen trên?
Câu 2. Hai cặp kháng nguyên C/c và E/e khác nhau nhờ thay đổi hai acid amin nào trên vòng ngoài màng của protein CE (slide 35)?
Câu 3. Kỹ thuật nào có thể dùng để phát hiện trình tự gen D của thai nhi từ DNA sinh thiết nhung mao màng đệm hoặc chọc ối (slide 38)?', 'Câu 1. Đại diện cho sự *vắng mặt (mất) của gen D* và chỉ còn hiện diện 1 gen cấu trúc là CE.
Câu 2. C = Ser, c = Pro; và E = Pro, e = Ala.
Câu 3. Kỹ thuật PCR.
Dễ nhầm – Nghĩ gen D và gen CE nằm trên hai nhiễm sắc thể khác nhau.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 34–35 và 38.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-004 · Cơ sở di truyền phân tử hệ nhóm máu Rh (RHD và RHCE)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-005 · Di truyền hệ nhóm máu Duffy và liên hệ bệnh sốt rét', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc bảng']::text[], 'Bảng kiểu gen và kiểu hình hệ nhóm máu Duffy (3 alen: Fyᵃ, Fyᵇ đồng trội; Fy lặn) trích từ LEC 11 (PDF trang 40, PPTX slide 17):
| Kiểu gen | Kiểu hình |
|---|---|
| FyᵃFyᵃ, FyᵃFy | Fy(a+ b−) |
| FyᵃFyᵇ | Fy(a+ b+) |
| FyᵇFyᵇ, FyᵇFy | Fy(a− b+) |
| FyFy | Fy(a− b−) |
Câu 1. Hệ nhóm máu Duffy là hệ nhóm máu đầu tiên được định vị trên nhiễm sắc thể số mấy (PPTX slide 3)?
Câu 2. Dựa vào PPTX slide 17, vì sao những người mang kiểu hình Fy(a− b−) lại giảm tỷ lệ mắc bệnh sốt rét?
Câu 3. Một cặp vợ chồng giả lập có kiểu gen FyᵃFy × FyᵇFy có thể sinh con mang tối đa bao nhiêu loại kiểu hình Duffy? (Liệt kê đủ.)', 'Câu 1. Nhiễm sắc thể số 1.
Câu 2. Vì kháng nguyên Duffy (Fy) đóng vai trò là thụ thể (receptor) để ký sinh trùng sốt rét xâm nhập vào hồng cầu; người không có kháng nguyên Fy làm giảm khả năng xâm nhập đó.
Câu 3. Sơ đồ lai FyᵃFy × FyᵇFy cho 4 kiểu gen với tỷ lệ bằng nhau (1/4 mỗi loại): FyᵃFyᵇ → Fy(a+ b+); FyᵃFy → Fy(a+ b−); FyᵇFy → Fy(a− b+); FyFy → Fy(a− b−). Vậy sinh được tối đa đủ cả 4 loại kiểu hình Duffy.
Dễ nhầm – Nhầm Fyᵃ trội hoàn toàn so với Fyᵇ (thực tế Fyᵃ và Fyᵇ đồng trội).
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 40; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 3 và 17.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-005 · Di truyền hệ nhóm máu Duffy và liên hệ bệnh sốt rét');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-006 · Di truyền hệ nhóm máu MN–MNSs trong y pháp', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Tính toán']::text[], 'Hệ nhóm máu MN (slide LEC 11 PDF trang 41) gồm 2 alen đồng trội M và N (liên kết thêm cặp S, s). Số liệu mẫu ghi trên slide: MM (31,53%), MN (46,5%), NN (21,97%).
Câu 1. Xét một cặp bố mẹ giả lập có kiểu hình **M × MN**, liệt kê các kiểu gen, kiểu hình và xác suất (%) có thể có ở con.
Câu 2. Xét cặp **M × N**, con có thể mang kiểu hình nào?
Câu 3. Nếu mẹ nhóm M, con nhóm N, người đàn ông nhóm M có thể là cha ruột không? Giải thích ngắn gọn.', 'Câu 1. MM × MN → 1/2 MM (nhóm M, 50%) và 1/2 MN (nhóm MN, 50%).
Câu 2. MM × NN → 100% MN (nhóm MN).
Câu 3. Không thể (bình thường). Vì mẹ MM chỉ truyền alen M; con nhóm N (NN) bắt buộc phải nhận 1 alen N từ cha. Người đàn ông nhóm M (MM) không có alen N để truyền.
Dễ nhầm – Quên rằng M và N là hai alen đồng trội nên người nhóm MN có cả hai kháng nguyên và sinh được giao tử M lẫn N.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 41; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 3 và 18.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-006 · Di truyền hệ nhóm máu MN–MNSs trong y pháp');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-007 · Cấu trúc ba lớp của phức hợp HLA trên nhiễm sắc thể 6p21.3', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc bảng']::text[], 'Hệ thống kháng nguyên bạch cầu người (HLA) nằm trên nhánh ngắn nhiễm sắc thể số 6 (6p21.3), gồm ba lớp gen (đã chuyển mã Unicode sạch từ LEC 11 PDF trang 42–43):
- Lớp I: HLA-B, HLA-C, HLA-A (theo thứ tự từ tâm ra ngoài), gồm 8 exon và 7 intron.
- Lớp II (HLA-D): chia thành DR, DQ, DP, gồm 5 exon và 4 intron.
- Lớp III: nằm giữa Lớp I và Lớp II, mã hóa các gen của bổ thể (xen giữa có CYP21A và CYP21B).
Câu 1. Sắp xếp đúng thứ tự ba gen chính Lớp I tính từ tâm ra xa.
Câu 2. Theo slide, hai loại tế bào có nhân nào *không* biểu hiện kháng nguyên HLA?
Câu 3. Nêu ba ứng dụng chính của nghiên cứu HLA theo slide trang 43.', 'Câu 1. Từ tâm ra xa: HLA-B → HLA-C → HLA-A.
Câu 2. Tinh trùng và tế bào trophoblast rau thai.
Câu 3. Ba ứng dụng: (1) cấy ghép mô/cơ quan (nghiên cứu kháng nguyên phù hợp); (2) y pháp (xác định quan hệ huyết thống); (3) nhân chủng học (chỉ số sinh học).
Dễ nhầm – Nhầm lẫn cấu trúc 8 exon/7 intron (Lớp I) với 5 exon/4 intron (Lớp II) hoặc ghi thứ tự Lớp I là A–B–C từ tâm.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 42–43; LEC11_Handout_Di_Truyen_Nhom_Mau.docx, mục 2.3 (bảng 5).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-007 · Cấu trúc ba lớp của phức hợp HLA trên nhiễm sắc thể 6p21.3');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-008 · Sử dụng bảng loại trừ khả năng bố theo hệ ABO', 'hematology', 'basic', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Đọc bảng']::text[], 'Bảng loại trừ khả năng bố theo hệ ABO (dựa trên quy luật di truyền bình thường, LEC 11 PDF trang 23):
Xét ba cặp mẹ – con giả lập:
- Cặp 1: Mẹ O, Con O.
- Cặp 2: Mẹ A, Con AB.
- Cặp 3: Mẹ B, Con A.
Câu 1. Đối chiếu quy luật alen, xác định nhóm máu nào người bố *không thể* có ở từng cặp 1, 2 và 3.
Câu 2. Trong Cặp 2, alen nào con bắt buộc phải nhận từ bố?
Câu 3. Nếu một người đàn ông không bị loại trừ ở bảng trên, có thể khẳng định chắc chắn 100% ông ta là cha ruột chỉ bằng nhóm máu ABO không?', 'Câu 1. Cặp 1 (Mẹ O, Con O): bố không thể là AB (vì con OO cần 1 alen i từ bố). Cặp 2 (Mẹ A, Con AB): bố không thể là A hoặc O (bố phải có Iᴮ). Cặp 3 (Mẹ B, Con A): bố không thể là B hoặc O (bố phải có Iᴬ).
Câu 2. Alen Iᴮ (vì mẹ nhóm A không có alen Iᴮ).
Câu 3. Không thể khẳng định 100%. Nhóm máu ABO chỉ giúp *loại trừ* người không thể là cha ruột, không đủ để khẳng định huyết thống tuyệt đối (muốn khẳng định cần xét nghiệm DNA).
Dễ nhầm – Nghĩ rằng ''không bị loại trừ'' đồng nghĩa ''chắc chắn là cha ruột''.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 23; LEC11_Handout_Di_Truyen_Nhom_Mau.docx, mục 3.1 (bảng 6).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-008 · Sử dụng bảng loại trừ khả năng bố theo hệ ABO');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-009 · Tính xác suất kiểu hình ABO và Rh từ hai cặp dị hợp', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Tính toán']::text[], 'Một cặp vợ chồng giả lập có kiểu gen biết chắc như sau:
- Chồng: **Iᴬi, Dd** (nhóm A, Rh+)
- Vợ: **Iᴮi, Dd** (nhóm B, Rh+)
(Hai locus ABO trên NST 9 và Rh trên NST 1 phân ly độc lập; giả sử đều mang alen H đủ hoạt động.)
Câu 1. Liệt kê tất cả các kiểu hình (kèm xác suất phân số) ở đời con riêng cho hệ ABO.
Câu 2. Liệt kê các kiểu hình (kèm xác suất phân số) ở đời con riêng cho hệ Rh(D).
Câu 3. Tính xác suất cặp vợ chồng này sinh một người con mang nhóm máu **O, Rh(−)** và một người con mang nhóm máu **AB, Rh(+)**.', 'Câu 1. Iᴬi × Iᴮi → 1/4 IᴬIᴮ (AB), 1/4 Iᴬi (A), 1/4 Iᴮi (B), 1/4 ii (O).
Câu 2. Dd × Dd → 1/4 DD + 2/4 Dd = 3/4 Rh(+); 1/4 dd = 1/4 Rh(−).
Câu 3. Vì hai gen phân ly độc lập, ta nhân xác suất:
- P(O, Rh−) = P(O) × P(Rh−) = (1/4) × (1/4) = 1/16 (= 6,25%).
- P(AB, Rh+) = P(AB) × P(Rh+) = (1/4) × (3/4) = 3/16 (= 18,75%).
Dễ nhầm – Cộng hai xác suất thay vì nhân khi tính xác suất đồng thời hai tính trạng độc lập.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 13, 34, 37; Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 10 và 17. Cặp vợ chồng là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-009 · Tính xác suất kiểu hình ABO và Rh từ hai cặp dị hợp');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-010 · Suy luận kiểu gen bố mẹ từ các con có nhóm O và AB', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Suy luận phả hệ']::text[], 'Một gia đình giả lập (giả định không có đột biến hay kiểu hình Bombay):
- Bố nhóm máu A.
- Mẹ nhóm máu B.
- Người con thứ nhất nhóm máu O.
Câu 1. Xác định chính xác kiểu gen ABO của bố và mẹ. Giải thích từng bước từ dữ kiện con nhóm O.
Câu 2. Cặp bố mẹ này có thể sinh người con thứ hai nhóm máu AB không? Tính xác suất.
Câu 3. Nêu điều kiện giả định quan trọng ta đã dùng khi kết luận chắc chắn kiểu gen bố là Iᴬi và mẹ là Iᴮi.', 'Câu 1. Bố là **Iᴬi**, mẹ là **Iᴮi**. Vì con nhóm O (kiểu gen ii) phải nhận 1 alen i từ bố và 1 alen i từ mẹ; kết hợp kiểu hình bố là A (có Iᴬ) và mẹ là B (có Iᴮ) nên suy ra duy nhất Iᴬi và Iᴮi.
Câu 2. Có thể. Từ Iᴬi × Iᴮi, xác suất sinh con IᴬIᴮ (nhóm AB) = 1/4 (= 25%).
Câu 3. Giả định không có đột biến mới, không phải kiểu hình Bombay (hh che lấp gen A/B làm biểu hiện giả O) và quan hệ huyết thống bố mẹ sinh học là đúng.
Dễ nhầm – Nghĩ rằng bố A và mẹ B chỉ có thể sinh con A, B hoặc AB mà không thể sinh con O.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 13, 25; Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 10. Gia đình là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-010 · Suy luận kiểu gen bố mẹ từ các con có nhóm O và AB');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-011 · Giải thích phả hệ gia đình có kiểu hình hiếm Bombay', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Suy luận phả hệ']::text[], 'Dựa trên phả hệ gia đình Bombay trong tài liệu LEC 11 (PDF trang 30):
- Mẹ (II-5): biểu hiện kiểu hình giả ''O'', kiểu gen `(hh, Iᴮi, Sese)`.
- Bố (giả định Hh, Iᴬi) sinh được người con (III-1) mang kiểu gen `(Hh, IᴬIᴮ, sese)`.
Câu 1. Vì sao mẹ II-5 mang alen Iᴮ nhưng xét nghiệm ABO thông thường lại biểu hiện giả nhóm ''O''?
Câu 2. Người con III-1 có kiểu hình nhóm máu ABO gì và là người tiết hay không tiết?
Câu 3. Giải thích cơ chế tương tác gen nào giúp alen Iᴮ từ mẹ bỗng ''hiện hình'' trở lại ở đời con III-1.', 'Câu 1. Mẹ II-5 mang kiểu gen đồng hợp lặn **hh** ở locus H (NST 19) nên không tổng hợp được kháng nguyên H (tiền chất bắt buộc). Do đó enzym của alen Iᴮ không có chất nền để gắn thêm đường tạo kháng nguyên B → biểu hiện giả nhóm ''O'' (áp chế/át chế lặn).
Câu 2. Con III-1 có kiểu hình nhóm máu **AB** (vì có mặt H, lại có cả Iᴬ và Iᴮ). Do mang kiểu gen **sese**, con là người *không tiết* (kháng nguyên AB chỉ có trên hồng cầu).
Câu 3. Con III-1 nhận được alen trội **H** từ bố nên tái lập khả năng tạo tiền chất H; khi kết hợp với alen Iᴮ nhận từ mẹ và Iᴬ từ bố, cả hai kháng nguyên A và B đều được biểu hiện đầy đủ (nhóm AB).
Dễ nhầm – Nhìn mẹ giả ''O'' sinh con AB liền vội kết luận sai quan hệ huyết thống mẹ – con.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 25–26, 29–30; LEC11_Handout_Di_Truyen_Nhom_Mau.docx, mục 1.4 (hình 2).'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-011 · Giải thích phả hệ gia đình có kiểu hình hiếm Bombay');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-012 · Tính xác suất sinh con nhóm máu khác biệt ở cặp lai A₁/A₂', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Tính toán']::text[], 'Dựa vào bảng 10 kiểu gen – 6 kiểu hình mở rộng A₁, A₂ trên slide LEC 11 (PDF trang 14):
- `Iᴬ¹` trội so với `Iᴬ²` và `i`; `Iᴬ²` trội so với `i`; cả hai đồng trội với `Iᴮ`.
Xét một cặp vợ chồng giả lập: chồng `Iᴬ¹Iᴬ²` (nhóm A₁) × vợ `Iᴬ²Iᴮ` (nhóm A₂B).
Câu 1. Liệt kê tất cả các kiểu gen có thể có ở đời con (kèm tỷ lệ phân số).
Câu 2. Xác định kiểu hình tương ứng (trong 6 kiểu hình: A₁, A₂, B, A₁B, A₂B, O) cho từng kiểu gen.
Câu 3. Tính xác suất sinh một người con mang kiểu hình **A₂**.', 'Câu 1. Phép lai `Iᴬ¹Iᴬ² × Iᴬ²Iᴮ` tạo 4 tổ hợp bằng nhau (1/4 mỗi loại): `Iᴬ¹Iᴬ²`, `Iᴬ¹Iᴮ`, `Iᴬ²Iᴬ²`, `Iᴬ²Iᴮ`.
Câu 2. `Iᴬ¹Iᴬ²` → **A₁**; `Iᴬ¹Iᴮ` → **A₁B**; `Iᴬ²Iᴬ²` → **A₂**; `Iᴬ²Iᴮ` → **A₂B**.
Câu 3. Xác suất sinh con kiểu hình **A₂** là **1/4** (= 25%).
Dễ nhầm – Xếp `Iᴬ¹Iᴬ²` vào kiểu hình A₂ (thực tế A₁ trội so với A₂ nên biểu hiện kiểu hình A₁).
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 14; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 7. Cặp vợ chồng là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-012 · Tính xác suất sinh con nhóm máu khác biệt ở cặp lai A₁/A₂');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-013 · So sánh hai kiểu bất đồng mẹ – con ABO và Rh', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'So sánh']::text[], 'Slide LEC 11 (PDF trang 36, 39, 48) đối chiếu hai tình huống bất đồng nhóm máu mẹ – con:
- Tình huống 1: Mẹ A, thai B; hoặc mẹ O, thai A/B.
- Tình huống 2: Mẹ Rh(−), bố Rh(+), con thứ nhất Rh(+), con thứ hai Rh(+).
Câu 1. Vì sao trong Tình huống 1, cặp mẹ A – thai B hầu như ít nguy hiểm hơn cặp mẹ O – thai A/B?
Câu 2. Trong Tình huống 2, giải thích vì sao con thứ nhất Rh(+) thường ít tai biến nhưng con thứ hai Rh(+) lại nguy cơ rất cao.
Câu 3. Kể tên ít nhất ba dấu hiệu ở thai nhi hoặc trẻ sơ sinh bị tan máu do bất đồng Rh theo slide PDF trang 36.', 'Câu 1. Ở cặp mẹ A – thai B, kháng thể anti-B thường thuộc loại IgM, kích thước quá lớn không đi qua được màng nhau thai. Ở cặp mẹ O – thai A/B, một số trường hợp có kháng thể miễn dịch IgG đi qua nhau thai (có thể gây sẩy thai sớm hoặc tan máu nhẹ).
Câu 2. Lần mang thai đầu, mẹ Rh(−) chưa có sẵn anti-D; lúc mang thai/chuyển dạ, hồng cầu con Rh(+) kích thích mẹ sinh kháng thể IgG anti-D. Sang lần mang thai thứ hai với thai Rh(+), IgG anti-D đã có sẵn qua nhau thai làm ngưng kết và phá hủy hồng cầu thai.
Câu 3. Theo slide PDF trang 36: trên thai nhi có gan lách to, tim to, dịch ổ bụng; ở trẻ sơ sinh có thiếu máu, vàng da (tăng bilirubin), gan lách to, phù nề toàn thân nặng, khó thở.
Dễ nhầm – Nghĩ rằng bất đồng mẹ – con ABO luôn nặng tương đương bất đồng Rh.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 36, 39, 48.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-013 · So sánh hai kiểu bất đồng mẹ – con ABO và Rh');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-014 · Xác suất thai nhi Rh(+) ở cặp bố Rh(+) dị hợp và mẹ Rh(−)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Tính toán']::text[], 'Xét hai gia đình giả lập có nguy cơ bất đồng hệ Rh(D):
- Gia đình 1: Bố có kiểu gen **DD** (Rh+), mẹ **dd** (Rh−).
- Gia đình 2: Bố có kiểu gen **Dd** (Rh+), mẹ **dd** (Rh−).
Câu 1. Tính xác suất mang thai con **Rh(+)** ở mỗi lần sinh tại Gia đình 1 và Gia đình 2.
Câu 2. Ở Gia đình 2, nếu đã sinh 2 người con, tính xác suất để *cả hai người con đều là Rh(−)* (biến cố độc lập).
Câu 3. Tại sao khi chỉ biết kiểu hình ''bố Rh(+)'', ta chưa thể tính chính xác ngay 100% hay 50% nếu chưa biết kiểu gen DD hay Dd của bố?', 'Câu 1. Gia đình 1 (DD × dd): 100% con Dd → Rh(+). Gia đình 2 (Dd × dd): 1/2 Dd (Rh+) và 1/2 dd (Rh−) → xác suất con Rh(+) là 50% (1/2).
Câu 2. Ở Gia đình 2, mỗi lần sinh con Rh(−) có xác suất 1/2. Xác suất cả hai con đều Rh(−) = (1/2) × (1/2) = 1/4 (= 25%).
Câu 3. Vì kiểu hình Rh(+) ứng với cả hai kiểu gen **DD** (sinh 100% con Rh+) và **Dd** (sinh 50% con Rh+). Cần xét nghiệm di truyền/phả hệ để phân biệt DD và Dd (nhưng với thai nhi có thể xác định gen RHD bằng PCR theo slide 38).
Dễ nhầm – Mặc định mọi người bố Rh(+) đều mang kiểu gen đồng hợp trội DD.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 37–38, 48. Hai gia đình là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-014 · Xác suất thai nhi Rh(+) ở cặp bố Rh(+) dị hợp và mẹ Rh(−)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-015 · Ứng dụng liên kết gen của hệ HLA vùng Lớp III (CYP21A/B)', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Giải thích cơ chế']::text[], 'Slide LEC 11 (PDF trang 42–43) mô tả vùng gen HLA nằm trên 6p21.3 gồm ba lớp:
- Lớp I (HLA-B, C, A): chi phối biểu hiện kháng nguyên trên tế bào T (và tế bào có nhân).
- Lớp II (HLA-D: DR, DQ, DP): chi phối biểu hiện kháng nguyên trên tế bào B (tế bào trình diện kháng nguyên).
- Lớp III: nằm giữa Lớp I và II, chứa gen bổ thể và xen giữa có **CYP21A** và **CYP21B** mã hóa enzym tổng hợp hormon thượng thận.
Câu 1. Nêu điểm khác nhau về vị trí tế bào biểu hiện chính giữa sản phẩm Lớp I và Lớp II theo slide trang 42.
Câu 2. Vì sao tinh trùng và tế bào trophoblast rau thai *không* biểu hiện HLA lại mang ý nghĩa bảo vệ sinh học quan trọng (liên hệ handout)?
Câu 3. Kể tên hai hệ nhóm máu phụ ở PPTX slide 3 có *liên kết* với hệ thống HLA.', 'Câu 1. Theo slide trang 42, gen Lớp I biểu hiện trên hầu hết tế bào có nhân (tế bào T); gen Lớp II (HLA-D) biểu hiện trên tế bào B (và tế bào trình diện kháng nguyên).
Câu 2. Giúp bảo vệ phôi/thai (mang một nửa vật liệu di truyền từ cha) tránh bị hệ miễn dịch của mẹ nhận diện là lạ và thải loại trong thai kỳ.
Câu 3. Hệ nhóm máu **Chido** (Harris, 1967) và **Rodgers** (Longster & Giles, 1976).
Dễ nhầm – Cho rằng mọi gen trong vùng HLA 6p21.3 đều chỉ mã hóa kháng nguyên trên màng bạch cầu.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 42–43; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 3 và 19–20; LEC11_Handout_Di_Truyen_Nhom_Mau.docx, mục 2.3.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-015 · Ứng dụng liên kết gen của hệ HLA vùng Lớp III (CYP21A/B)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-016 · Giải thích số lượng tổ hợp haplotyp và kiểu gen phức hợp Rh', 'hematology', 'medium', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Tính toán']::text[], 'Slide LEC 11 (PDF trang 34, PPTX slide 16) liệt kê 8 tổ hợp haplotyp cơ bản của ba cặp kháng nguyên liên kết chặt D/d, C/c, E/e: `DCE, DCe, DcE, dCE, Dce, dce, dCe, dcE`.
Câu 1. Kiểm chứng bằng công thức tổ hợp lặp `n(n+1)/2` với `n = 8` để ra con số **36 kiểu gen** ghi trên slide.
Câu 2. Tại sao trên thực tế, khi tính thêm các biến thể alen yếu/hiếm (Dᵘ, Dʷ; Cʷ, Cˣ, Cᵘ, Cᵍ; Eʷ, Eᵘ, Eᵀ...), số lượng kiểu gen có thể lên tới khoảng 100?
Câu 3. Trong 8 tổ hợp haplotyp trên, có bao nhiêu tổ hợp quy định kiểu hình **Rh(D) dương tính** nếu đứng ở trạng thái đồng hợp hoặc kết hợp với d?', 'Câu 1. Với n = 8 haplotyp, số kiểu gen lưỡng bội (không phân biệt thứ tự bố/mẹ) = 8 × (8 + 1) / 2 = 8 × 9 / 2 = 36 kiểu gen — khớp chính xác với con số 36 trên slide.
Câu 2. Do locus phức hợp có thêm nhiều biến thể alen của D, C, E làm tăng số tổ hợp haplotyp (n tăng lên), kéo theo số kiểu gen tăng nhanh.
Câu 3. Có 4 tổ hợp mang gen **D**: `DCE`, `DCe`, `DcE` và `Dce` (4 tổ hợp còn lại `dCE, dCe, dcE, dce` không có D nên là d).
Dễ nhầm – Tính 8 × 8 = 64 mà quên gộp các cặp giống nhau về thành phần (như DCe/dce và dce/DCe là cùng 1 kiểu gen).
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 34; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 16.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-016 · Giải thích số lượng tổ hợp haplotyp và kiểu gen phức hợp Rh');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-017 · Bài toán phả hệ tích hợp hai hệ ABO và Rh(D)', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Suy luận phả hệ']::text[], 'Xét một phả hệ gia đình giả lập qua 3 thế hệ (giả định không có đột biến và tất cả đều mang ít nhất một alen H):
- Ông nội: nhóm A, Rh(+); Bà nội: nhóm O, Rh(+).
- Bố (con của ông bà nội): nhóm A, Rh(−).
- Mẹ: nhóm AB, Rh(+); biết bố ruột của mẹ có nhóm máu Rh(−).
Câu 1. Liệt kê chính xác kiểu gen (cả ABO và Rh) của **Bố** và **Mẹ** từ các dữ kiện phả hệ trên.
Câu 2. Tính xác suất để cặp Bố × Mẹ này sinh một người con mang nhóm máu **B, Rh(−)**.
Câu 3. Cặp Bố × Mẹ này có thể sinh con nhóm máu **O** hay không? Giải thích ngắn gọn.', 'Câu 1. **Bố**: do bà nội nhóm O (ii) nên bố (nhóm A) bắt buộc có kiểu gen **Iᴬi**; bố Rh(−) nên kiểu gen **dd**. Vậy bố: **Iᴬi, dd**.
**Mẹ**: nhóm AB nên kiểu gen **IᴬIᴮ**; mẹ Rh(+) nhưng nhận 1 alen d từ bố ruột của mẹ (dd) nên mẹ có kiểu gen **Dd**. Vậy mẹ: **IᴬIᴮ, Dd**.
Câu 2. Riêng hệ ABO (`Iᴬi × IᴬIᴮ`): các kiểu gen con là `IᴬIᴬ` (A), `IᴬIᴮ` (AB), `Iᴬi` (A), `Iᴮi` (B) → P(B) = 1/4.
Riêng hệ Rh (`dd × Dd`): `Dd` (Rh+) và `dd` (Rh−) → P(Rh−) = 1/2.
Xác suất con **B, Rh(−)** = (1/4) × (1/2) = **1/8 (= 12,5%)**.
Câu 3. Không thể sinh con nhóm O. Vì mẹ là `IᴬIᴮ` không có alen `i` để truyền cho con.
Dễ nhầm – Quên khai thác dữ kiện ''bà nội nhóm O'' và ''bố của mẹ Rh(−)'' để xác định trạng thái dị hợp của bố và mẹ.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 13, 34, 37; Lec10S2.3MD_NhomMauHongCau_N.pptx (1).pdf, trang 10 và 17. Phả hệ là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-017 · Bài toán phả hệ tích hợp hai hệ ABO và Rh(D)');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-018 · Giám định y pháp kết hợp cả hai hệ ABO và MN', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'So sánh giả thuyết']::text[], 'Trong một tình huống giám định huyết thống giả lập (không xét đột biến hay Bombay):
- Mẹ: nhóm máu **A, M**.
- Đứa trẻ: nhóm máu **O, MN**.
- Hai người đàn ông bị nghi ngờ: Ông X (**B, M**) và Ông Y (**O, MN**).
Câu 1. Nếu chỉ dùng *duy nhất* hệ ABO (bảng loại trừ bố trang 23), có loại trừ được Ông X hay Ông Y không? Giải thích.
Câu 2. Khi phối hợp thêm hệ **MN** (alen đồng trội M, N), kết luận loại trừ thay đổi như thế nào?
Câu 3. Ngay cả khi Ông Y không bị loại trừ ở cả hai hệ ABO và MN, có thể khẳng định 100% Ông Y là cha ruột không? Nêu giới hạn và xét nghiệm hiện đại hơn (kết nối LEC 11).', 'Câu 1. Riêng hệ ABO: Mẹ A, Con O → bố có thể là A, B hoặc O (chỉ loại AB). Cả Ông X (nhóm B, có thể Iᴮi) và Ông Y (nhóm O, ii) đều *không bị loại trừ*.
Câu 2. Phối hợp hệ MN: Mẹ M (MM) chỉ truyền alen M; con MN phải nhận alen **N** từ cha. Ông X (MM) *không có alen N* nên bị **loại trừ**. Ông Y (MN) có alen N nên không bị loại trừ.
Câu 3. Vẫn *chưa thể khẳng định 100%* Ông Y là cha ruột, vì nhiều người đàn ông khác trong quần thể cũng mang nhóm O, MN (hoặc B, MN; A, MN...). Các hệ nhóm máu kinh điển dùng để loại trừ; muốn khẳng định huyết thống cần phân tích dấu ấn đa hình cao hơn như HLA hoặc xét nghiệm DNA phân tử.
Dễ nhầm – Kết luận quá sớm chỉ từ một hệ ABO hoặc xem ''không bị loại trừ'' là ''khẳng định 100%''.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 23, 41, 43. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-018 · Giám định y pháp kết hợp cả hai hệ ABO và MN');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-019 · Phát hiện giả định ẩn khi con nhóm AB xuất hiện ở cặp B × O', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Nhận diện giới hạn']::text[], 'Bảng loại trừ bố trên slide LEC 11 (PDF trang 23) ghi: nếu con nhóm **AB** và mẹ nhóm **O** thì bình thường không xảy ra. Xét một tình huống giả lập: Mẹ được ghi trên phiếu là nhóm **O**, bố nhóm **A**, con sinh ra nhóm **AB**.
Câu 1. Nếu chấp nhận hai giả định cổ điển (phiếu định nhóm ABO thường quy đúng hoàn toàn và không có tương tác gen khác), tại sao cặp Mẹ O × Bố A lại không giải thích được con nhóm AB?
Câu 2. Dựa vào kiến thức tương tác gen Hh (LEC 11 PDF trang 25–30), nêu một giả thuyết di truyền hợp lý giúp chính người mẹ sinh học đó ''trông như nhóm O'' nhưng thực tế vẫn truyền alen **Iᴮ** cho con.
Câu 3. Nêu xét nghiệm huyết thanh học bổ sung (trên huyết tương mẹ) để kiểm chứng giả thuyết trên.', 'Câu 1. Theo di truyền cổ điển 1 locus, mẹ O (ii) không có alen Iᴮ và bố A (IᴬIᴬ hoặc Iᴬi) cũng không có alen Iᴮ, nên con không có nguồn nhận alen Iᴮ để tạo nhóm AB.
Câu 2. Giả thuyết kiểu hình **Bombay** ở mẹ: mẹ mang kiểu gen đồng hợp lặn **hh** (NST 19) kèm mang alen **Iᴮ** (ví dụ hh, Iᴮi hoặc hh, IᴬIᴮ). Vì thiếu H nên mẹ biểu hiện giả nhóm ''O'' khi định nhóm ABO thường quy; khi kết hợp với bố (H_, Iᴬ_), con nhận được alen **H** từ bố, **Iᴬ** từ bố và **Iᴮ** từ mẹ → biểu hiện nhóm **AB** bình thường.
Câu 3. Thử phản ứng huyết thanh mẹ với **hồng cầu mẫu O** (mang kháng nguyên H): nếu mẹ thuộc kiểu hình Bombay sẽ xuất hiện *ngưng kết dương tính* do có kháng thể anti-H (ngoài anti-A và anti-B). Ngoài ra có thể kiểm tra di truyền phân tử locus Hh và ABO.
Dễ nhầm – Vội quy kết sai huyết thống hoặc nhầm mẫu mà bỏ quên cơ chế át chế lặn Bombay.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 23, 25–26, 30. Tình huống là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-019 · Phát hiện giả định ẩn khi con nhóm AB xuất hiện ở cặp B × O');
INSERT INTO public.case_bank (title, specialty, difficulty, tags, case_content, answer_key)
SELECT 'S23-L11-020 · Dự đoán xác suất mắc và liên hệ di truyền bệnh từ hai alen liên kết', 'hematology', 'expert', ARRAY['Y học cơ sở', 'S2.3', 'LEC11', 'Dự đoán thay đổi']::text[], 'Xét một tình huống giả lập kết hợp hai hệ gen được nêu trong LEC 11:
- Cặp vợ chồng có kiểu gen **FyᵃFy × FyᵃFyᵇ** (hệ Duffy trên NST 1) và **Iᴬi × ii** (hệ ABO trên NST 9).
- Giả sử cả hai cùng có Hh đủ hoạt động và bố mẹ có kiểu hình **H_**. Tuy nhiên ở một kịch bản biến đổi đơn lẻ, cả bố và mẹ đều mang kiểu gen **Hh**.
Câu 1. Trong điều kiện mặc định (đủ H), tính xác suất để cặp vợ chồng sinh một người con mang **kiểu hình A, Fy(a− b+)**.
Câu 2. Trong kịch bản cả bố và mẹ đều là **Hh** (hai locus Hh và ABO phân ly độc lập), tính xác suất sinh con mang **kiểu hình Bombay (hh)**.
Câu 3. Từ xác suất đó, tính lại xác suất con biểu hiện đồng thời **nhóm máu A (có H) và Fy(a− b+)** khi cả bố và mẹ đều là Hh.', 'Câu 1. Riêng hệ ABO (`Iᴬi × ii`): 1/2 Iᴬi (A), 1/2 ii (O) → P(A) = 1/2.
Riêng hệ Duffy (`FyᵃFy × FyᵃFyᵇ`): các tổ hợp con là `FyᵃFyᵃ` (a+b−), `FyᵃFyᵇ` (a+b+), `FyᵃFy` (a+b−), `FyᵇFy` (a−b+) → P(Fy(a−b+)) = 1/4.
Nhân xác suất (độc lập NST 9 và NST 1): P(A, Fy(a−b+)) = (1/2) × (1/4) = **1/8 (= 12,5%)**.
Câu 2. `Hh × Hh` → 1/4 HH + 2/4 Hh (= 3/4 có H) và **1/4 hh** (kiểu hình Bombay = 25%).
Câu 3. Để biểu hiện nhóm A thật (không bị át chế Bombay), con cần cả `H_` (3/4), `Iᴬi` (1/2) và `FyᵇFy` (1/4):
P = (3/4) × (1/2) × (1/4) = **3/32 (= 9,375%)**.
Dễ nhầm – Quên nhân thêm yếu tố P(H_) = 3/4 khi bài chuyển sang kịch bản bố mẹ dị hợp Hh × Hh.
Nguồn cho câu 1–3 – LEC 11. Sinh học di truyền nhóm máu.pdf, trang 13, 25, 31, 40; S2.3 - LEC11 - Di truyền nhóm máu.pptx, slide 4 và 17. Tình huống lai là giả lập.'
WHERE NOT EXISTS (SELECT 1 FROM public.case_bank WHERE title = 'S23-L11-020 · Dự đoán xác suất mắc và liên hệ di truyền bệnh từ hai alen liên kết');

COMMIT;

-- Kiểm tra số lượng đã nhập:
SELECT specialty, difficulty, COUNT(*) AS total FROM public.case_bank WHERE title LIKE 'S23-L%' GROUP BY specialty, difficulty ORDER BY difficulty;