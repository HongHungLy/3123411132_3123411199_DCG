:- encoding(utf8).

% ============================================================================
% Bộ kiểm thử của nhóm (Nhóm: 3123411132 - 3123411199)
% Định dạng (requirements.pdf, Mục 4.1):
%   test_case(Id, Tokens, ExpectedTrees).
% Yêu cầu:
%   - Ít nhất 3 câu mơ hồ (>= 2 cây kỳ vọng).
%   - Ít nhất 3 chuỗi bị bác bỏ (ExpectedTrees = []), ngay sau mỗi chuỗi là
%     1 câu đối chứng đúng ngữ pháp khác biệt tối thiểu.
%   - Không tính các ca ví dụ t01, t02, t03 trong đề.
% ============================================================================

% --- PHẦN THÀNH VIÊN 1 (3123411132): Câu mơ hồ (t04-t06) & cặp đối chứng phó từ (t07-t08) ---

% t04: Câu mơ hồ (thời gian + phủ định + nội động từ + PP cuối câu) -> 2 cây (PP gắn VP hoặc S)
test_case(t04, ['tối qua', ',', 'hoa', 'không', 'học', 'ở', 'nhà'],
    [s(advp_time('tối qua'), ',', np(pn('hoa')),
       vp(neg('không'), v('học'), pp(p('ở'), np(n('nhà'))))),
     s(advp_time('tối qua'), ',', np(pn('hoa')),
       vp(neg('không'), v('học')), pp(p('ở'), np(n('nhà'))))]).

% t05: Câu mơ hồ (NP mở rộng H3 + ngoại động từ + PP cuối câu) -> 2 cây (PP gắn VP hoặc S)
test_case(t05, ['an', 'đang', 'xem', 'một', 'cuốn', 'tạp chí', 'cũ', 'tại', 'thư viện'],
    [s(np(pn('an')),
       vp(advp(adv('đang')), v('xem'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ')))),
          pp(p('tại'), np(n('thư viện'))))),
     s(np(pn('an')),
       vp(advp(adv('đang')), v('xem'),
          np(det(cd('một')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ'))))),
       pp(p('tại'), np(n('thư viện'))))]).

% t06: Câu mơ hồ (nội động từ + phó từ + PP cuối câu) -> 2 cây (PP gắn VP hoặc S)
test_case(t06, ['nam', 'đang', 'làm việc', 'trong', 'lớp'],
    [s(np(pn('nam')),
       vp(advp(adv('đang')), v('làm việc'), pp(p('trong'), np(n('lớp'))))),
     s(np(pn('nam')),
       vp(advp(adv('đang')), v('làm việc')), pp(p('trong'), np(n('lớp'))))]).

% Cặp tối thiểu t07/t08: ràng buộc phó từ mức độ 'rất' chỉ đi trước 'thích'
% t07: bị bác bỏ vì 'rất' đứng trước ngoại động từ thường 'đọc'
test_case(t07, ['lan', 'rất', 'đọc', 'sách'], []).

% t08: câu đối chứng đúng (chỉ đổi 1 từ 'đọc' -> 'thích')
test_case(t08, ['lan', 'rất', 'thích', 'sách'],
    [s(np(pn('lan')), vp(advp(adv('rất')), v('thích'), np(n('sách'))))]).


% --- PHẦN THÀNH VIÊN 2 (3123411199): Cặp chuỗi bị bác bỏ - câu đối chứng (>= 3 cặp) ---

% Cap 1: unit_for/2
test_case(t10, ['lan', 'đọc', 'tờ', 'sách'], []).
test_case(t11, ['lan', 'đọc', 'tờ', 'báo'],
          [s(np(pn('lan')), vp(v('đọc'), np(un('tờ'), n('báo'))))]).

% Cap 2: title_noun chi di voi danh tu chi nguoi
test_case(t12, ['anh', 'lan', 'đọc', 'sách'], []).
test_case(t13, ['anh', 'sinh viên', 'đọc', 'sách'],
          [s(np(n('anh'), np(n('sinh viên'))), vp(v('đọc'), np(n('sách'))))]).

% Cap 3: trat tu ADJP truoc DEM
test_case(t14, ['lan', 'đọc', 'sách', 'này', 'mới'], []).
test_case(t15, ['lan', 'đọc', 'sách', 'mới', 'này'],
          [s(np(pn('lan')), vp(v('đọc'), np(n('sách'), adjp(adj('mới')), dem('này'))))]).

% Mo ho: PP gan VP hoac gan S
test_case(t16, ['lan', 'đọc', 'sách', 'mới', 'ở', 'thư viện'],
          [s(np(pn('lan')), vp(v('đọc'), np(n('sách'), adjp(adj('mới'))),
                               pp(p('ở'), np(n('thư viện'))))),
           s(np(pn('lan')), vp(v('đọc'), np(n('sách'), adjp(adj('mới')))),
             pp(p('ở'), np(n('thư viện'))))]).
