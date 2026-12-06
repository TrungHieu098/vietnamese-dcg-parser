:- encoding(utf8).

% Cây kỳ vọng được viết theo conventions.pdf, trước khi chạy văn phạm.
% Ba câu mơ hồ và sáu cặp sai–đúng (15 bản ghi).
% Trong mỗi cặp, câu đúng nằm ngay sau chuỗi sai.
% Không dùng lại các ca t01–t03 minh họa trong yêu cầu đồ án.

% ===== Ba câu mơ hồ: PP gắn vào VP hoặc S =====

% Minh đang xem tạp chí ở lớp.
test_case(amb01,
    ['minh', 'đang', 'xem', 'tạp chí', 'ở', 'lớp'],
    [s(np(pn('minh')),
       vp(advp(adv('đang')), v('xem'), np(n('tạp chí')),
          pp(p('ở'), np(n('lớp'))))),
     s(np(pn('minh')),
       vp(advp(adv('đang')), v('xem'), np(n('tạp chí'))),
       pp(p('ở'), np(n('lớp'))))]).

% Tối qua, Lan chưa trả báo tại thư viện.
test_case(amb02,
    ['tối qua', ',', 'lan', 'chưa', 'trả', 'báo', 'tại', 'thư viện'],
    [s(advp_time('tối qua'), ',', np(pn('lan')),
       vp(neg('chưa'), v('trả'), np(n('báo')),
          pp(p('tại'), np(n('thư viện'))))),
     s(advp_time('tối qua'), ',', np(pn('lan')),
       vp(neg('chưa'), v('trả'), np(n('báo'))),
       pp(p('tại'), np(n('thư viện'))))]).

% Anh ấy rất thích đọc sách trong nhà.
test_case(amb03,
    ['anh ấy', 'rất', 'thích', 'đọc', 'sách', 'trong', 'nhà'],
    [s(np(pn('anh ấy')),
       vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách'))),
          pp(p('trong'), np(n('nhà'))))),
     s(np(pn('anh ấy')),
       vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách')))),
       pp(p('trong'), np(n('nhà'))))]).

% ===== Cặp 1: sai cặp đơn vị–danh từ; thay cuốn bằng tờ =====
test_case(unit_bad,
    ['an', 'mượn', 'cuốn', 'báo'], []).
test_case(unit_good,
    ['an', 'mượn', 'tờ', 'báo'],
    [s(np(pn('an')), vp(v('mượn'), np(un('tờ'), n('báo'))))]).

% ===== Cặp 2: nội động từ có tân ngữ; thay nghỉ bằng nộp =====
test_case(frame_bad,
    ['minh', 'nghỉ', 'bài'], []).
test_case(frame_good,
    ['minh', 'nộp', 'bài'],
    [s(np(pn('minh')), vp(v('nộp'), np(n('bài'))))]).

% ===== Cặp 3: rất không đứng trước xem; thay rất bằng đang =====
test_case(degree_bad,
    ['hoa', 'rất', 'xem', 'báo'], []).
test_case(degree_good,
    ['hoa', 'đang', 'xem', 'báo'],
    [s(np(pn('hoa')), vp(advp(adv('đang')), v('xem'), np(n('báo'))))]).

% ===== Cặp 4: thiếu dấu phẩy sau thời gian; thêm một token ',' =====
test_case(comma_bad,
    ['hôm nay', 'hoa', 'nghỉ'], []).
test_case(comma_good,
    ['hôm nay', ',', 'hoa', 'nghỉ'],
    [s(advp_time('hôm nay'), ',', np(pn('hoa')), vp(v('nghỉ')))]).

% ===== Cặp 5: sai vị trí phủ định; chuyển không ra trước động từ =====
test_case(neg_order_bad,
    ['lan', 'đọc', 'không', 'báo'], []).
test_case(neg_order_good,
    ['lan', 'không', 'đọc', 'báo'],
    [s(np(pn('lan')), vp(neg('không'), v('đọc'), np(n('báo'))))]).

% ===== Cặp 6: từ ngoài từ vựng; thay truyện bằng sách =====
% truyện cố ý không có trong lexicon.pl; không bổ sung từ này vào từ vựng.
test_case(unknown_bad,
    ['nam', 'mượn', 'truyện'], []).
test_case(unknown_good,
    ['nam', 'mượn', 'sách'],
    [s(np(pn('nam')), vp(v('mượn'), np(n('sách'))))]).
