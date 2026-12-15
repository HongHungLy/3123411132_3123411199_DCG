% TV2 - derived/5: subst, dem, adjp (moi phep 3 cau tu 3 cau goc khac nhau).

derived('s03_subst', 's03', subst, ['lan', 'đang', 'đọc', 'báo'],
  [s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('báo'))))]).
derived('s04_subst', 's04', subst, ['minh', 'mượn', 'hai', 'quyển', 'sách', 'mới'],
  [s(np(pn('minh')), vp(v('mượn'),
     np(det(cd('hai')), np(np(un('quyển'), n('sách')), adjp(adj('mới'))))))]).
derived('s20_subst', 's20', subst, ['lan', 'không', 'mượn', 'tờ', 'báo'],
  [s(np(pn('lan')), vp(neg('không'), v('mượn'), np(un('tờ'), n('báo'))))]).

derived('s03_dem', 's03', dem, ['lan', 'đang', 'đọc', 'sách', 'này'],
  [s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))))]).
derived('s05_dem', 's05', dem, ['hoa', 'đã', 'trả', 'sách', 'này'],
  [s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('này'))))]).
derived('s17_dem', 's17', dem, ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'đó'],
  [s(np(n('sinh viên'), dem('này')), vp(v('mượn'),
     np(det(cd('một')), np(np(un('cuốn'), n('sách')), dem('đó')))))]).

derived('s03_adjp', 's03', adjp, ['lan', 'đang', 'đọc', 'sách', 'mới'],
  [s(np(pn('lan')), vp(advp(adv('đang')), v('đọc'), np(n('sách'), adjp(adj('mới')))))]).
derived('s05_adjp', 's05', adjp, ['hoa', 'đã', 'trả', 'sách', 'cũ'],
  [s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), adjp(adj('cũ')))))]).
derived('s20_adjp', 's20', adjp, ['nam', 'không', 'mượn', 'tờ', 'báo', 'mới'],
  [s(np(pn('nam')), vp(neg('không'), v('mượn'),
     np(np(un('tờ'), n('báo')), adjp(adj('mới')))))]).
