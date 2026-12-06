:- encoding(utf8).

% Corpus phái sinh mở rộng: 60 câu, 10 câu cho mỗi phép biến đổi.
% Mỗi bản ghi biến đổi đúng một lần từ câu hạt giống, không từ câu phái sinh.
% Cây chuẩn dựng từ cây hạt giống và quy ước, không từ kết quả grammar.pl.
% Giữ đủ cả hai cây khi câu gốc đã mơ hồ hoặc phép loc thêm nơi chốn.
% s16_neg_chua dùng chưa, khác ví dụ s16_neg dùng không trong đề.
% Không dùng hai bản ghi ví dụ s16_neg và s03_loc để tính số lượng.

% ===== subst: 10 câu, 10 câu gốc khác nhau =====

% s01_subst — câu gốc s01.
derived(s01_subst, s01, subst,
    ['minh', 'đang', 'mỉm cười'],
    [
      s(np(pn('minh')), vp(advp(adv('đang')), v('mỉm cười')))
    ]).

% s03_subst — câu gốc s03.
derived(s03_subst, s03, subst,
    ['lan', 'đang', 'đọc', 'báo'],
    [
      s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('báo'))))
    ]).

% s04_subst — câu gốc s04.
derived(s04_subst, s04, subst,
    ['minh', 'mượn', 'hai', 'cuốn', 'sách', 'cũ'],
    [
      s(
        np(pn('minh')),
        vp(v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('cũ')))))
      )
    ]).

% s06_subst — câu gốc s06.
derived(s06_subst, s06, subst,
    ['anh', 'sinh viên', 'này', 'rất', 'thích', 'đọc', 'sách'],
    [
      s(
        np(n('anh'), np(n('sinh viên'), dem('này'))),
        vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách'))))
      )
    ]).

% s07_subst — câu gốc s07.
derived(s07_subst, s07, subst,
    ['nam', 'đang', 'đọc', 'một', 'quyển', 'sách', 'rất', 'hay'],
    [
      s(
        np(pn('nam')),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(det(cd('một')), np(np(un('quyển'), n('sách')), adjp(adv('rất'), adj('hay'))))
        )
      )
    ]).

% s08_subst — câu gốc s08.
derived(s08_subst, s08, subst,
    ['anh ấy', 'đang', 'tìm', 'một', 'cuốn', 'sách', 'cũ'],
    [
      s(
        np(pn('anh ấy')),
        vp(
          advp(adv('đang')),
          v('tìm'),
          np(det(cd('một')), np(np(un('cuốn'), n('sách')), adjp(adj('cũ'))))
        )
      )
    ]).

% s09_subst — câu gốc s09.
derived(s09_subst, s09, subst,
    ['tối qua', ',', 'nam', 'học', 'bài', 'ở', 'thư viện'],
    [
      s(
        advp_time('tối qua'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài'))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('tối qua'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài')), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s11_subst — câu gốc s11.
derived(s11_subst, s11, subst,
    ['an', 'đang', 'học', 'ở', 'nhà'],
    [
      s(np(pn('an')), vp(advp(adv('đang')), v('học')), pp(p('ở'), np(n('nhà')))),
      s(np(pn('an')), vp(advp(adv('đang')), v('học'), pp(p('ở'), np(n('nhà')))))
    ]).

% s13_subst — câu gốc s13.
derived(s13_subst, s13, subst,
    ['lan', 'chưa', 'đọc', 'sách'],
    [
      s(np(pn('lan')), vp(neg('chưa'), v('đọc'), np(n('sách'))))
    ]).

% s20_subst — câu gốc s20.
derived(s20_subst, s20, subst,
    ['nam', 'không', 'xem', 'tờ', 'báo'],
    [
      s(np(pn('nam')), vp(neg('không'), v('xem'), np(un('tờ'), n('báo'))))
    ]).

% ===== neg: 10 câu, 7 câu gốc khác nhau =====

% s04_neg — câu gốc s04.
derived(s04_neg, s04, neg,
    ['minh', 'không', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [
      s(
        np(pn('minh')),
        vp(
          neg('không'),
          v('mượn'),
          np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))
        )
      )
    ]).

% s17_neg — câu gốc s17.
derived(s17_neg, s17, neg,
    ['sinh viên', 'này', 'chưa', 'mượn', 'một', 'cuốn', 'sách'],
    [
      s(
        np(n('sinh viên'), dem('này')),
        vp(neg('chưa'), v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách'))))
      )
    ]).

% s18_neg — câu gốc s18.
derived(s18_neg, s18, neg,
    ['an', 'không', 'tìm', 'ba', 'quyển', 'sách', 'cũ'],
    [
      s(
        np(pn('an')),
        vp(
          neg('không'),
          v('tìm'),
          np(det(cd('ba')), np(np(un('quyển'), n('sách')), adjp(adj('cũ'))))
        )
      )
    ]).

% s09_neg — câu gốc s09.
derived(s09_neg, s09, neg,
    ['sáng nay', ',', 'nam', 'chưa', 'học', 'bài', 'ở', 'thư viện'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(neg('chưa'), v('học'), np(n('bài'))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(neg('chưa'), v('học'), np(n('bài')), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s10_neg — câu gốc s10.
derived(s10_neg, s10, neg,
    ['hôm qua', ',', 'minh', 'không', 'mượn', 'sách', 'ở', 'thư viện'],
    [
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(neg('không'), v('mượn'), np(n('sách'))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(neg('không'), v('mượn'), np(n('sách')), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s19_neg — câu gốc s19.
derived(s19_neg, s19, neg,
    ['tuần trước', ',', 'minh', 'chưa', 'trả', 'tạp chí'],
    [
      s(
        advp_time('tuần trước'),
        ',',
        np(pn('minh')),
        vp(neg('chưa'), v('trả'), np(n('tạp chí')))
      )
    ]).

% s16_neg_chua — câu gốc s16.
derived(s16_neg_chua, s16, neg,
    ['hôm nay', ',', 'nam', 'chưa', 'nghỉ'],
    [
      s(advp_time('hôm nay'), ',', np(pn('nam')), vp(neg('chưa'), v('nghỉ')))
    ]).

% s04_neg_chua — câu gốc s04.
derived(s04_neg_chua, s04, neg,
    ['minh', 'chưa', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [
      s(
        np(pn('minh')),
        vp(
          neg('chưa'),
          v('mượn'),
          np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))
        )
      )
    ]).

% s17_neg_khong — câu gốc s17.
derived(s17_neg_khong, s17, neg,
    ['sinh viên', 'này', 'không', 'mượn', 'một', 'cuốn', 'sách'],
    [
      s(
        np(n('sinh viên'), dem('này')),
        vp(neg('không'), v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách'))))
      )
    ]).

% s18_neg_chua — câu gốc s18.
derived(s18_neg_chua, s18, neg,
    ['an', 'chưa', 'tìm', 'ba', 'quyển', 'sách', 'cũ'],
    [
      s(
        np(pn('an')),
        vp(
          neg('chưa'),
          v('tìm'),
          np(det(cd('ba')), np(np(un('quyển'), n('sách')), adjp(adj('cũ'))))
        )
      )
    ]).

% ===== time: 10 câu, 10 câu gốc khác nhau =====

% s01_time — câu gốc s01.
derived(s01_time, s01, time,
    ['hôm nay', ',', 'lan', 'đang', 'mỉm cười'],
    [
      s(advp_time('hôm nay'), ',', np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')))
    ]).

% s05_time — câu gốc s05.
derived(s05_time, s05, time,
    ['tối qua', ',', 'hoa', 'đã', 'trả', 'sách'],
    [
      s(
        advp_time('tối qua'),
        ',',
        np(pn('hoa')),
        vp(advp(adv('đã')), v('trả'), np(n('sách')))
      )
    ]).

% s17_time — câu gốc s17.
derived(s17_time, s17, time,
    ['sáng nay', ',', 'sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(n('sinh viên'), dem('này')),
        vp(v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách'))))
      )
    ]).

% s02_time — câu gốc s02.
derived(s02_time, s02, time,
    ['tối qua', ',', 'các', 'sinh viên', 'đang', 'làm', 'bài'],
    [
      s(
        advp_time('tối qua'),
        ',',
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('làm'), np(n('bài')))
      )
    ]).

% s03_time — câu gốc s03.
derived(s03_time, s03, time,
    ['hôm qua', ',', 'lan', 'đang', 'đọc', 'sách'],
    [
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('lan')),
        vp(advp(adv('đang')), v('đọc'), np(n('sách')))
      )
    ]).

% s04_time — câu gốc s04.
derived(s04_time, s04, time,
    ['sáng nay', ',', 'minh', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('minh')),
        vp(v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới')))))
      )
    ]).

% s06_time — câu gốc s06.
derived(s06_time, s06, time,
    ['tuần trước', ',', 'anh', 'sinh viên', 'đó', 'rất', 'thích', 'đọc', 'sách'],
    [
      s(
        advp_time('tuần trước'),
        ',',
        np(n('anh'), np(n('sinh viên'), dem('đó'))),
        vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách'))))
      )
    ]).

% s08_time — câu gốc s08.
derived(s08_time, s08, time,
    ['hôm nay', ',', 'anh ấy', 'đang', 'tìm', 'một', 'cuốn', 'tạp chí', 'cũ'],
    [
      s(
        advp_time('hôm nay'),
        ',',
        np(pn('anh ấy')),
        vp(
          advp(adv('đang')),
          v('tìm'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ'))))
        )
      )
    ]).

% s11_time — câu gốc s11.
derived(s11_time, s11, time,
    ['sáng nay', ',', 'hoa', 'đang', 'học', 'ở', 'nhà'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('hoa')),
        vp(advp(adv('đang')), v('học')),
        pp(p('ở'), np(n('nhà')))
      ),
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('hoa')),
        vp(advp(adv('đang')), v('học'), pp(p('ở'), np(n('nhà'))))
      )
    ]).

% s20_time — câu gốc s20.
derived(s20_time, s20, time,
    ['tối qua', ',', 'nam', 'không', 'mượn', 'tờ', 'báo'],
    [
      s(
        advp_time('tối qua'),
        ',',
        np(pn('nam')),
        vp(neg('không'), v('mượn'), np(un('tờ'), n('báo')))
      )
    ]).

% ===== loc: 10 câu, 10 câu gốc khác nhau =====

% s01_loc — câu gốc s01.
derived(s01_loc, s01, loc,
    ['lan', 'đang', 'mỉm cười', 'ở', 'nhà'],
    [
      s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười'), pp(p('ở'), np(n('nhà'))))),
      s(np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')), pp(p('ở'), np(n('nhà'))))
    ]).

% s05_loc — câu gốc s05.
derived(s05_loc, s05, loc,
    ['hoa', 'đã', 'trả', 'sách', 'tại', 'lớp'],
    [
      s(
        np(pn('hoa')),
        vp(advp(adv('đã')), v('trả'), np(n('sách')), pp(p('tại'), np(n('lớp'))))
      ),
      s(
        np(pn('hoa')),
        vp(advp(adv('đã')), v('trả'), np(n('sách'))),
        pp(p('tại'), np(n('lớp')))
      )
    ]).

% s17_loc — câu gốc s17.
derived(s17_loc, s17, loc,
    ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'trong', 'thư viện'],
    [
      s(
        np(n('sinh viên'), dem('này')),
        vp(
          v('mượn'),
          np(det(cd('một')), np(un('cuốn'), n('sách'))),
          pp(p('trong'), np(n('thư viện')))
        )
      ),
      s(
        np(n('sinh viên'), dem('này')),
        vp(v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách')))),
        pp(p('trong'), np(n('thư viện')))
      )
    ]).

% s02_loc — câu gốc s02.
derived(s02_loc, s02, loc,
    ['các', 'sinh viên', 'đang', 'làm', 'bài', 'tại', 'lớp'],
    [
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('làm'), np(n('bài'))),
        pp(p('tại'), np(n('lớp')))
      ),
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('làm'), np(n('bài')), pp(p('tại'), np(n('lớp'))))
      )
    ]).

% s04_loc — câu gốc s04.
derived(s04_loc, s04, loc,
    ['minh', 'mượn', 'hai', 'cuốn', 'sách', 'mới', 'trong', 'thư viện'],
    [
      s(
        np(pn('minh')),
        vp(v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))),
        pp(p('trong'), np(n('thư viện')))
      ),
      s(
        np(pn('minh')),
        vp(
          v('mượn'),
          np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới')))),
          pp(p('trong'), np(n('thư viện')))
        )
      )
    ]).

% s06_loc — câu gốc s06.
derived(s06_loc, s06, loc,
    ['anh', 'sinh viên', 'đó', 'rất', 'thích', 'đọc', 'sách', 'ở', 'nhà'],
    [
      s(
        np(n('anh'), np(n('sinh viên'), dem('đó'))),
        vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách')))),
        pp(p('ở'), np(n('nhà')))
      ),
      s(
        np(n('anh'), np(n('sinh viên'), dem('đó'))),
        vp(
          advp(adv('rất')),
          v('thích'),
          vp(v('đọc'), np(n('sách'))),
          pp(p('ở'), np(n('nhà')))
        )
      )
    ]).

% s07_loc — câu gốc s07.
derived(s07_loc, s07, loc,
    ['nam', 'đang', 'đọc', 'một', 'cuốn', 'sách', 'rất', 'hay', 'tại', 'thư viện'],
    [
      s(
        np(pn('nam')),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(det(cd('một')), np(np(un('cuốn'), n('sách')), adjp(adv('rất'), adj('hay'))))
        ),
        pp(p('tại'), np(n('thư viện')))
      ),
      s(
        np(pn('nam')),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(det(cd('một')), np(np(un('cuốn'), n('sách')), adjp(adv('rất'), adj('hay')))),
          pp(p('tại'), np(n('thư viện')))
        )
      )
    ]).

% s08_loc — câu gốc s08.
derived(s08_loc, s08, loc,
    ['anh ấy', 'đang', 'tìm', 'một', 'cuốn', 'tạp chí', 'cũ', 'ở', 'lớp'],
    [
      s(
        np(pn('anh ấy')),
        vp(
          advp(adv('đang')),
          v('tìm'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ'))))
        ),
        pp(p('ở'), np(n('lớp')))
      ),
      s(
        np(pn('anh ấy')),
        vp(
          advp(adv('đang')),
          v('tìm'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ')))),
          pp(p('ở'), np(n('lớp')))
        )
      )
    ]).

% s13_loc — câu gốc s13.
derived(s13_loc, s13, loc,
    ['lan', 'không', 'đọc', 'sách', 'trong', 'thư viện'],
    [
      s(
        np(pn('lan')),
        vp(neg('không'), v('đọc'), np(n('sách'))),
        pp(p('trong'), np(n('thư viện')))
      ),
      s(
        np(pn('lan')),
        vp(neg('không'), v('đọc'), np(n('sách')), pp(p('trong'), np(n('thư viện'))))
      )
    ]).

% s16_loc — câu gốc s16.
derived(s16_loc, s16, loc,
    ['hôm nay', ',', 'nam', 'nghỉ', 'ở', 'nhà'],
    [
      s(advp_time('hôm nay'), ',', np(pn('nam')), vp(v('nghỉ')), pp(p('ở'), np(n('nhà')))),
      s(advp_time('hôm nay'), ',', np(pn('nam')), vp(v('nghỉ'), pp(p('ở'), np(n('nhà')))))
    ]).

% ===== dem: 10 câu, 10 câu gốc khác nhau =====

% s03_dem — câu gốc s03.
derived(s03_dem, s03, dem,
    ['lan', 'đang', 'đọc', 'sách', 'này'],
    [
      s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))))
    ]).

% s04_dem — câu gốc s04.
derived(s04_dem, s04, dem,
    ['minh', 'mượn', 'hai', 'cuốn', 'sách', 'mới', 'đó'],
    [
      s(
        np(pn('minh')),
        vp(
          v('mượn'),
          np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới')), dem('đó')))
        )
      )
    ]).

% s05_dem — câu gốc s05.
derived(s05_dem, s05, dem,
    ['hoa', 'đã', 'trả', 'sách', 'đó'],
    [
      s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('đó'))))
    ]).

% s07_dem — câu gốc s07.
derived(s07_dem, s07, dem,
    ['nam', 'đang', 'đọc', 'một', 'cuốn', 'sách', 'rất', 'hay', 'đó'],
    [
      s(
        np(pn('nam')),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(
            det(cd('một')),
            np(np(un('cuốn'), n('sách')), adjp(adv('rất'), adj('hay')), dem('đó'))
          )
        )
      )
    ]).

% s08_dem — câu gốc s08.
derived(s08_dem, s08, dem,
    ['anh ấy', 'đang', 'tìm', 'một', 'cuốn', 'tạp chí', 'cũ', 'này'],
    [
      s(
        np(pn('anh ấy')),
        vp(
          advp(adv('đang')),
          v('tìm'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ')), dem('này')))
        )
      )
    ]).

% s09_dem — câu gốc s09.
derived(s09_dem, s09, dem,
    ['sáng nay', ',', 'nam', 'học', 'bài', 'này', 'ở', 'thư viện'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài'), dem('này'))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài'), dem('này')), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s10_dem — câu gốc s10.
derived(s10_dem, s10, dem,
    ['hôm qua', ',', 'minh', 'mượn', 'sách', 'đó', 'ở', 'thư viện'],
    [
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(v('mượn'), np(n('sách'), dem('đó'))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(v('mượn'), np(n('sách'), dem('đó')), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s12_dem — câu gốc s12.
derived(s12_dem, s12, dem,
    ['các', 'sinh viên', 'đang', 'đọc', 'sách', 'này', 'trong', 'thư viện'],
    [
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))),
        pp(p('trong'), np(n('thư viện')))
      ),
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(n('sách'), dem('này')),
          pp(p('trong'), np(n('thư viện')))
        )
      )
    ]).

% s14_dem — câu gốc s14.
derived(s14_dem, s14, dem,
    ['minh', 'chưa', 'trả', 'sách', 'này'],
    [
      s(np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('sách'), dem('này'))))
    ]).

% s20_dem — câu gốc s20.
derived(s20_dem, s20, dem,
    ['nam', 'không', 'mượn', 'tờ', 'báo', 'đó'],
    [
      s(np(pn('nam')), vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), dem('đó'))))
    ]).

% ===== adjp: 10 câu, 10 câu gốc khác nhau =====

% s02_adjp — câu gốc s02.
derived(s02_adjp, s02, adjp,
    ['các', 'sinh viên', 'đang', 'làm', 'bài', 'khó'],
    [
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('làm'), np(n('bài'), adjp(adj('khó'))))
      )
    ]).

% s03_adjp — câu gốc s03.
derived(s03_adjp, s03, adjp,
    ['lan', 'đang', 'đọc', 'sách', 'mới'],
    [
      s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('sách'), adjp(adj('mới')))))
    ]).

% s17_adjp — câu gốc s17.
derived(s17_adjp, s17, adjp,
    ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'hay'],
    [
      s(
        np(n('sinh viên'), dem('này')),
        vp(v('mượn'), np(det(cd('một')), np(np(un('cuốn'), n('sách')), adjp(adj('hay')))))
      )
    ]).

% s05_adjp — câu gốc s05.
derived(s05_adjp, s05, adjp,
    ['hoa', 'đã', 'trả', 'sách', 'hay'],
    [
      s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), adjp(adj('hay')))))
    ]).

% s09_adjp — câu gốc s09.
derived(s09_adjp, s09, adjp,
    ['sáng nay', ',', 'nam', 'học', 'bài', 'khó', 'ở', 'thư viện'],
    [
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài'), adjp(adj('khó')))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('sáng nay'),
        ',',
        np(pn('nam')),
        vp(v('học'), np(n('bài'), adjp(adj('khó'))), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s10_adjp — câu gốc s10.
derived(s10_adjp, s10, adjp,
    ['hôm qua', ',', 'minh', 'mượn', 'sách', 'mới', 'ở', 'thư viện'],
    [
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(v('mượn'), np(n('sách'), adjp(adj('mới')))),
        pp(p('ở'), np(n('thư viện')))
      ),
      s(
        advp_time('hôm qua'),
        ',',
        np(pn('minh')),
        vp(v('mượn'), np(n('sách'), adjp(adj('mới'))), pp(p('ở'), np(n('thư viện'))))
      )
    ]).

% s12_adjp — câu gốc s12.
derived(s12_adjp, s12, adjp,
    ['các', 'sinh viên', 'đang', 'đọc', 'sách', 'hay', 'trong', 'thư viện'],
    [
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(advp(adv('đang')), v('đọc'), np(n('sách'), adjp(adj('hay')))),
        pp(p('trong'), np(n('thư viện')))
      ),
      s(
        np(det('các'), np(n('sinh viên'))),
        vp(
          advp(adv('đang')),
          v('đọc'),
          np(n('sách'), adjp(adj('hay'))),
          pp(p('trong'), np(n('thư viện')))
        )
      )
    ]).

% s13_adjp — câu gốc s13.
derived(s13_adjp, s13, adjp,
    ['lan', 'không', 'đọc', 'sách', 'cũ'],
    [
      s(np(pn('lan')), vp(neg('không'), v('đọc'), np(n('sách'), adjp(adj('cũ')))))
    ]).

% s19_adjp — câu gốc s19.
derived(s19_adjp, s19, adjp,
    ['tuần trước', ',', 'minh', 'trả', 'tạp chí', 'mới'],
    [
      s(
        advp_time('tuần trước'),
        ',',
        np(pn('minh')),
        vp(v('trả'), np(n('tạp chí'), adjp(adj('mới'))))
      )
    ]).

% s20_adjp — câu gốc s20.
derived(s20_adjp, s20, adjp,
    ['nam', 'không', 'mượn', 'tờ', 'báo', 'mới'],
    [
      s(
        np(pn('nam')),
        vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), adjp(adj('mới'))))
      )
    ]).
