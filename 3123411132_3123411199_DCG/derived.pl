:- encoding(utf8).

% ============================================================================
% Dữ liệu câu phái sinh (Nhóm: 3123411132 - 3123411199)
% Định dạng (requirements.pdf, Mục 3.4):
%   derived(Id, ParentId, Transform, Tokens, GoldTrees).
% Yêu cầu:
%   - Tối thiểu 18 câu: 6 phép biến đổi (subst, neg, time, loc, dem, adjp),
%     mỗi phép >= 3 câu lấy từ 3 câu gốc khác nhau trong s01..s20.
%   - Không tính 2 ví dụ mẫu 's16_neg' và 's03_loc'.
%   - GoldTrees luôn là danh sách [...]; viết tay độc lập theo conventions.pdf.
% ============================================================================

% --- PHẦN THÀNH VIÊN 1 (3123411132): neg, time, loc (9 câu) ---

% 1. Phép neg (3 câu từ s04, s17, s19)
derived('s04_neg', 's04', neg,
    ['minh', 'không', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
    [s(np(pn('minh')),
       vp(neg('không'), v('mượn'),
          np(det(cd('hai')),
             np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))))]).

derived('s17_neg', 's17', neg,
    ['sinh viên', 'này', 'chưa', 'mượn', 'một', 'cuốn', 'sách'],
    [s(np(n('sinh viên'), dem('này')),
       vp(neg('chưa'), v('mượn'),
          np(det(cd('một')), np(un('cuốn'), n('sách')))))]).

derived('s19_neg', 's19', neg,
    ['tuần trước', ',', 'minh', 'không', 'trả', 'tạp chí'],
    [s(advp_time('tuần trước'), ',', np(pn('minh')),
       vp(neg('không'), v('trả'), np(n('tạp chí'))))]).

% 2. Phép time (3 câu từ s01, s05, s13)
derived('s01_time', 's01', time,
    ['sáng nay', ',', 'lan', 'đang', 'mỉm cười'],
    [s(advp_time('sáng nay'), ',', np(pn('lan')),
       vp(advp(adv('đang')), v('mỉm cười')))]).

derived('s05_time', 's05', time,
    ['hôm qua', ',', 'hoa', 'đã', 'trả', 'sách'],
    [s(advp_time('hôm qua'), ',', np(pn('hoa')),
       vp(advp(adv('đã')), v('trả'), np(n('sách'))))]).

derived('s13_time', 's13', time,
    ['tối qua', ',', 'lan', 'không', 'đọc', 'sách'],
    [s(advp_time('tối qua'), ',', np(pn('lan')),
       vp(neg('không'), v('đọc'), np(n('sách'))))]).

% 3. Phép loc (3 câu từ s05, s14, s16 — mỗi câu đủ 2 cây chuẩn)
derived('s05_loc', 's05', loc,
    ['hoa', 'đã', 'trả', 'sách', 'ở', 'thư viện'],
    [s(np(pn('hoa')),
       vp(advp(adv('đã')), v('trả'), np(n('sách')),
          pp(p('ở'), np(n('thư viện'))))),
     s(np(pn('hoa')),
       vp(advp(adv('đã')), v('trả'), np(n('sách'))),
       pp(p('ở'), np(n('thư viện'))))]).

derived('s14_loc', 's14', loc,
    ['minh', 'chưa', 'trả', 'sách', 'tại', 'thư viện'],
    [s(np(pn('minh')),
       vp(neg('chưa'), v('trả'), np(n('sách')),
          pp(p('tại'), np(n('thư viện'))))),
     s(np(pn('minh')),
       vp(neg('chưa'), v('trả'), np(n('sách'))),
       pp(p('tại'), np(n('thư viện'))))]).

derived('s16_loc', 's16', loc,
    ['hôm nay', ',', 'nam', 'nghỉ', 'ở', 'nhà'],
    [s(advp_time('hôm nay'), ',', np(pn('nam')),
       vp(v('nghỉ'), pp(p('ở'), np(n('nhà'))))),
     s(advp_time('hôm nay'), ',', np(pn('nam')),
       vp(v('nghỉ')),
       pp(p('ở'), np(n('nhà'))))]).

% --- PHẦN THÀNH VIÊN 2 (3123411199): subst, dem, adjp (9 câu) ---

% 4. Phép subst (3 câu từ s03, s04, s20)
derived('s03_subst', 's03', subst,
    ['lan', 'đang', 'đọc', 'báo'],
    [s(np(pn('lan')),
       vp(advp(adv('đang')), v('đọc'), np(n('báo'))))]).

derived('s04_subst', 's04', subst,
    ['minh', 'mượn', 'hai', 'quyển', 'sách', 'mới'],
    [s(np(pn('minh')),
       vp(v('mượn'),
          np(det(cd('hai')),
             np(np(un('quyển'), n('sách')), adjp(adj('mới'))))))]).

derived('s20_subst', 's20', subst,
    ['lan', 'không', 'mượn', 'tờ', 'báo'],
    [s(np(pn('lan')),
       vp(neg('không'), v('mượn'), np(un('tờ'), n('báo'))))]).

% 5. Phép dem (3 câu từ s03, s05, s17)
derived('s03_dem', 's03', dem,
    ['lan', 'đang', 'đọc', 'sách', 'này'],
    [s(np(pn('lan')),
       vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))))]).

derived('s05_dem', 's05', dem,
    ['hoa', 'đã', 'trả', 'sách', 'này'],
    [s(np(pn('hoa')),
       vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('này'))))]).

derived('s17_dem', 's17', dem,
    ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'đó'],
    [s(np(n('sinh viên'), dem('này')),
       vp(v('mượn'),
          np(det(cd('một')), np(np(un('cuốn'), n('sách')), dem('đó')))))]).

% 6. Phép adjp (3 câu từ s03, s05, s20)
derived('s03_adjp', 's03', adjp,
    ['lan', 'đang', 'đọc', 'sách', 'mới'],
    [s(np(pn('lan')),
       vp(advp(adv('đang')), v('đọc'), np(n('sách'), adjp(adj('mới')))))]).

derived('s05_adjp', 's05', adjp,
    ['hoa', 'đã', 'trả', 'sách', 'cũ'],
    [s(np(pn('hoa')),
       vp(advp(adv('đã')), v('trả'), np(n('sách'), adjp(adj('cũ')))))]).

derived('s20_adjp', 's20', adjp,
    ['nam', 'không', 'mượn', 'tờ', 'báo', 'mới'],
    [s(np(pn('nam')),
       vp(neg('không'), v('mượn'),
          np(np(un('tờ'), n('báo')), adjp(adj('mới')))))]).
