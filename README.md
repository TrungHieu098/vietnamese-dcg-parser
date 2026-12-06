# Bộ phân tích cú pháp tiếng Việt bằng DCG

Đồ án học phần Ngôn ngữ học máy tính, sử dụng SWI-Prolog để phân tích một tập con câu tiếng Việt và dựng cây cú pháp theo quy ước của học phần.

Văn phạm xử lý H1–H5: nội động từ, động từ có bổ ngữ, cụm danh từ mở rộng, trạng ngữ thời gian và nơi chốn, cùng phủ định. Đây là bộ phân tích cho từ vựng và cấu trúc giới hạn của đồ án, không nhận mọi câu tiếng Việt.

## Nội dung

| Tệp | Vai trò |
| --- | --- |
| `grammar.pl` | Văn phạm DCG, ký hiệu bắt đầu `s//1`. |
| `lexicon.pl` | Từ vựng gốc: 60 token, 62 sự kiện `entry/2`, 4 cặp `unit_for/2`. |
| `corpus_seed.pl` | 20 câu hạt giống với 24 cây chuẩn. |
| `derived.pl` | 60 câu phái sinh, 10 câu mỗi phép, tổng cộng 81 cây chuẩn. |
| `tests.pl` | 15 ca kiểm thử: 3 câu mơ hồ và 6 cặp sai–đúng. |
| `bao_cao/report.pdf` | Báo cáo và bảng đối chiếu kết quả. |
| `bao_cao/report.html` | Bản nguồn báo cáo để chỉnh sửa. |
| `bao_cao/ket_qua_kiem_thu.json` | Kết quả chi tiết và SHA-256 của các tệp Prolog đã kiểm tra. |
| `bao_cao/ket_qua_kiem_thu.txt` | Bảng kết quả dạng văn bản. |
| `bao_cao/Bo_do_an_DCG.zip` | Bộ 6 tệp gồm báo cáo và 5 tệp Prolog. |

Hai tệp `lexicon.pl` và `corpus_seed.pl` giữ nguyên nội dung được cung cấp. `.gitattributes` tắt chuyển đổi dấu xuống dòng để các tệp giữ nguyên từng byte khi clone trên Windows, đồng thời giữ đúng các giá trị SHA-256 đã ghi trong kết quả kiểm thử.

## Chạy bằng SWI-Prolog

Đã kiểm tra bằng SWI-Prolog 11.0.1 trên Windows 64 bit. Mở terminal trong thư mục chứa các tệp `.pl` và chạy:

```powershell
swipl
```

Tại dấu nhắc Prolog, nạp các tệp:

```prolog
[grammar, corpus_seed, derived, tests].
```

Trong VS Code có tiện ích VSC-Prolog, cũng có thể mở `grammar.pl`, nhấn **Ctrl + Shift + P** và chọn **Prolog: load document**. Các truy vấn dưới đây nhập vào terminal Prolog, không nhập ở dấu nhắc PowerShell. Sau khi sửa tệp đã nạp, dùng `make.` để nạp lại.

### Phân tích một câu

```prolog
phrase(s(Cay), ['lan', 'không', 'đọc', 'sách']).
```

Cây kết quả:

```prolog
Cay = s(np(pn(lan)), vp(neg(không), v(đọc), np(n(sách)))).
```

### Liệt kê hai cách gắn cụm nơi chốn

```prolog
findall(Cay,
        phrase(s(Cay), ['hoa', 'đang', 'học', 'ở', 'nhà']),
        CacCay),
length(CacCay, N).
```

Kết quả có `N = 2`: PP gắn vào VP hoặc vào S.

### Kiểm tra số câu phái sinh

```prolog
findall(Id, derived(Id, _, _, _, _), IDs), length(IDs, N).
```

Kết quả có `N = 60`.

### Đối chiếu toàn bộ ba tập

Sau khi nạp đủ bốn tệp ở trên, chạy nguyên truy vấn sau:

```prolog
forall(
    ( ( seed(Id, _, Tokens, Main),
        findall(Alt, seed_alternative(Id, Alt), Alternatives),
        Gold = [Main | Alternatives]
      )
    ; derived(_, _, _, Tokens, Gold)
    ; test_case(_, Tokens, Gold)
    ),
    ( call_with_time_limit(3,
          findall(T, phrase(s(T), Tokens), Trees)),
      msort(Gold, Expected),
      msort(Trees, Actual),
      Actual == Expected
    )
).
```

Kết quả `true` xác nhận mọi ca của ba tập khớp toàn bộ cây kỳ vọng. `msort/2` chỉ sắp thứ tự, không xóa cây trùng.

## Kết quả đã kiểm tra

| Tập | Số ca | Số ca đạt | Cây kỳ vọng | Cây trả về |
| --- | ---: | ---: | ---: | ---: |
| Hạt giống | 20 | 20 | 24 | 24 |
| Phái sinh | 60 | 60 | 81 | 81 |
| Kiểm thử riêng | 15 | 15 | 12 | 12 |
| Tổng | 95 | 95 | 117 | 117 |

Không có cây thiếu, thừa hoặc trùng trong ba tập này. Tập kiểm tra riêng chưa công bố của giảng viên chưa được đánh giá.

## Báo cáo

Họ tên, MSSV, lớp và đóng góp thực tế của hai thành viên còn cần điền trong báo cáo. Báo cáo ghi rõ nguồn dữ liệu và việc sử dụng công cụ hỗ trợ; cần đối chiếu quy định học phần trước khi sử dụng làm bài nộp.
