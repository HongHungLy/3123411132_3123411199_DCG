:- encoding(utf8).
:- ensure_loaded(lexicon).

% ============================================================================
% Bộ phân tích cú pháp DCG cho tiếng Việt (Nhóm: 3123411132 - 3123411199)
% Lưu ý theo requirements.pdf (Mục 2.4):
%   - Ký hiệu khởi đầu là s//1: phrase(s(T), Tokens).
%   - Đặt các luật của cùng một ký hiệu liền nhau (tránh cảnh báo discontiguous).
%   - Không định nghĩa thêm từ; chỉ dùng entry/2 và unit_for/2 từ lexicon.pl.
%   - Không viết mã phụ trợ, không đọc corpus_seed.pl, không hardcode câu.
% ============================================================================

% --- PHẦN THÀNH VIÊN 1 (3123411132): S, VP, PP, ADVP, ADVP_TIME, NEG, V, P (H1, H2, H4, H5) ---
% TODO: Viết các luật DCG cho s//1, vp//..., pp//..., advp//..., advp_time//..., neg//..., v//..., p//...

s(s(NP, VP))                    --> np(NP, _), vp(VP).
s(s(NP, VP, PP))                --> np(NP, _), vp(VP), pp(PP).
s(s(Time, ',', NP, VP))         --> advp_time(Time), [','], np(NP, _), vp(VP).
s(s(Time, ',', NP, VP, PP))     --> advp_time(Time), [','], np(NP, _), vp(VP), pp(PP).

vp(vp(V))                       --> v(V, intransitive).
vp(vp(ADVP, V))                 --> advp(ADVP, aspect), v(V, intransitive).
vp(vp(V, PP))                   --> v(V, intransitive), pp(PP).
vp(vp(ADVP, V, PP))             --> advp(ADVP, aspect), v(V, intransitive), pp(PP).

vp(vp(V, Obj))                  --> v(V, transitive), np(Obj, _).
vp(vp(ADVP, V, Obj))            --> advp(ADVP, aspect), v(V, transitive), np(Obj, _).
vp(vp(V, Obj, PP))              --> v(V, transitive), np(Obj, _), pp(PP).
vp(vp(ADVP, V, Obj, PP))        --> advp(ADVP, aspect), v(V, transitive), np(Obj, _), pp(PP).

vp(vp(NEG, V))                  --> neg(NEG), v(V, intransitive).
vp(vp(NEG, V, PP))              --> neg(NEG), v(V, intransitive), pp(PP).
vp(vp(NEG, V, Obj))             --> neg(NEG), v(V, transitive), np(Obj, _).
vp(vp(NEG, V, Obj, PP))         --> neg(NEG), v(V, transitive), np(Obj, _), pp(PP).
vp(vp(ADVP, NEG, V))            --> advp(ADVP, aspect), neg(NEG), v(V, intransitive).
vp(vp(ADVP, NEG, V, PP))        --> advp(ADVP, aspect), neg(NEG), v(V, intransitive), pp(PP).
vp(vp(ADVP, NEG, V, Obj))       --> advp(ADVP, aspect), neg(NEG), v(V, transitive), np(Obj, _).
vp(vp(ADVP, NEG, V, Obj, PP))   --> advp(ADVP, aspect), neg(NEG), v(V, transitive), np(Obj, _), pp(PP).

vp(vp(ADVP, v('thích'), Obj))     --> advp(ADVP, degree), v(v('thích'), transitive), np(Obj, _).
vp(vp(ADVP, v('thích'), Obj, PP)) --> advp(ADVP, degree), v(v('thích'), transitive), np(Obj, _), pp(PP).

vp(vp(V, Comp))                 --> v(V, vp_complement_verb), vp_comp(Comp).
vp(vp(V, Comp, PP))             --> v(V, vp_complement_verb), vp_comp(Comp), pp(PP).
vp(vp(ADVP, V, Comp))           --> advp(ADVP, _), v(V, vp_complement_verb), vp_comp(Comp).
vp(vp(ADVP, V, Comp, PP))       --> advp(ADVP, _), v(V, vp_complement_verb), vp_comp(Comp), pp(PP).
vp(vp(NEG, V, Comp))            --> neg(NEG), v(V, vp_complement_verb), vp_comp(Comp).
vp(vp(NEG, V, Comp, PP))        --> neg(NEG), v(V, vp_complement_verb), vp_comp(Comp), pp(PP).

vp_comp(vp(V))                  --> v(V, intransitive).
vp_comp(vp(V, Obj))             --> v(V, transitive), np(Obj, _).


advp(advp(adv(W)), aspect)      --> [W], { entry(W, aspect_adverb) }.
advp(advp(adv(W)), degree)      --> [W], { entry(W, degree_adverb) }.

v(v(W), intransitive)           --> [W], { entry(W, intransitive) }.
v(v(W), transitive)             --> [W], { entry(W, transitive) }.
v(v(W), vp_complement_verb)     --> [W], { entry(W, vp_complement_verb) }.

advp_time(advp_time(W))         --> [W], { entry(W, time_adverb) }.
neg(neg(W))                     --> [W], { entry(W, negation) }.
p(p(W))                         --> [W], { entry(W, preposition) }.
pp(pp(P, NP))                   --> p(P), np(NP, _).

% --- PHẦN THÀNH VIÊN 2 (3123411199): NP, ADJP, DET, CD, UN, N, PN, DEM (H3) ---
% TODO: Viết các luật DCG cho np//..., adjp//..., det//..., cd//..., un//..., n//..., pn//..., dem//...
np(np(PN), proper)              --> pn(PN).
np(np(N), common)               --> n(N).
pn(pn(W))                       --> [W], { entry(W, proper_name) }.
pn(pn(W))                       --> [W], { entry(W, pronoun) }.
n(n(W))                         --> [W], { entry(W, person_noun) }.
n(n(W))                         --> [W], { entry(W, place_noun) }.
n(n(W))                         --> [W], { entry(W, object_noun) }.

