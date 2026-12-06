:- encoding(utf8).
:- ensure_loaded(lexicon).

% Văn phạm từng bước để học và chạy thử DCG.
% Nhận nội động từ, ngoại động từ có tân ngữ và động từ nhận bổ ngữ VP,
% có thể có phó từ thời/thể đứng trước động từ.
% NP có định từ, số từ, đơn vị, tính từ, chỉ định từ và danh từ xưng hô.
% Có thời gian đầu câu và một cụm nơi chốn cuối câu (hai cách gắn).
% Có phủ định trước động từ. Cần đánh giá thêm bằng dữ liệu phái sinh
% và bộ kiểm thử riêng, ngoài các câu hạt giống H1–H5.

% Cụm nơi chốn có thể nằm trong VP hoặc là con cuối của S.
% Khi PP gắn vào S, dùng vp_core để không nhận thêm PP trong VP.
s(s(NP, VP)) -->
    np(NP), vp(VP).
s(s(NP, VP, PP)) -->
    np(NP), vp_core(VP), pp(PP).
s(s(TIME, ',', NP, VP)) -->
    advp_time(TIME), [','], np(NP), vp(VP).
s(s(TIME, ',', NP, VP, PP)) -->
    advp_time(TIME), [','], np(NP), vp_core(VP), pp(PP).

% NP: danh từ riêng/đại từ, cụm danh từ cơ sở, hoặc cụm có tiền tố.
% Tiền tố đọc token trước khi gọi np_core nên không có đệ quy trái.
np(np(PN)) -->
    pn(PN).
np(np(DET, NP)) -->
    det(DET), np_core(NP, _).
np(np(n(T), NP)) -->
    title_noun(n(T)), np_core(NP, person_noun).
np(NP) -->
    np_core(NP, _).

% Danh từ không có đơn vị: các thành phần nằm phẳng trong np.
% Cụm tính từ luôn đứng trước chỉ định từ khi có cả hai.
np_core(np(N), Lop) -->
    n(N, Lop).
np_core(np(N, ADJP), Lop) -->
    n(N, Lop), adjp(ADJP).
np_core(np(N, DEM), Lop) -->
    n(N, Lop), dem(DEM).
np_core(np(N, ADJP, DEM), Lop) -->
    n(N, Lop), adjp(ADJP), dem(DEM).

% Cụm có đơn vị: giữ NP trong, thêm NP ngoài khi có tính từ/chỉ định.
np_core(NP, unit_object) -->
    np_unit(NP).
np_core(np(NP, ADJP), unit_object) -->
    np_unit(NP), adjp(ADJP).
np_core(np(NP, DEM), unit_object) -->
    np_unit(NP), dem(DEM).
np_core(np(NP, ADJP, DEM), unit_object) -->
    np_unit(NP), adjp(ADJP), dem(DEM).

% Cặp đơn vị–danh từ phải có trong từ vựng gốc.
np_unit(np(un(U), n(N))) -->
    un(un(U)), n(n(N), object_noun), { unit_for(U, N) }.

adjp(adjp(ADJ)) -->
    adj(ADJ).
adjp(adjp(adv(A), ADJ)) -->
    degree_adv(adv(A)), adj(ADJ).

% VP cơ sở chưa có nơi chốn, hoặc VP được thêm đúng một PP.
% Tách các con của VP cơ sở và thêm PP vào cuối để giữ cây phẳng.
vp(VP) -->
    vp_core(VP).
vp(VP) -->
    vp_core(Core), pp(PP),
    { Core =.. [vp|Children],
      append(Children, [PP], WithPP),
      VP =.. [vp|WithPP] }.

% Nội động từ không nhận tân ngữ.
vp_core(vp(ADVP, V)) -->
    advp(ADVP), v(V, intransitive).
vp_core(vp(V)) -->
    v(V, intransitive).

% Ngoại động từ phải có tân ngữ NP.
% Tham số khung động từ được hợp nhất khi tra từ vựng.
vp_core(vp(ADVP, V, NP)) -->
    advp(ADVP), v(V, transitive), np(NP).
vp_core(vp(V, NP)) -->
    v(V, transitive), np(NP).

% Động từ thuộc lớp vp_complement_verb nhận một VP làm bổ ngữ.
vp_core(vp(ADVP, V, VP)) -->
    advp(ADVP), v(V, vp_complement_verb), vp_complement(VP).
vp_core(vp(V, VP)) -->
    v(V, vp_complement_verb), vp_complement(VP).

% Phó từ mức độ (rất) chỉ đứng trước động từ thuộc lớp này.
% Động từ đó vẫn có thể dùng khung transitive, như "rất thích sách".
vp_core(vp(advp(ADV), v(W), NP)) -->
    degree_adv(ADV), v(v(W), transitive),
    { entry(W, vp_complement_verb) }, np(NP).
vp_core(vp(advp(ADV), V, VP)) -->
    degree_adv(ADV), v(V, vp_complement_verb), vp_complement(VP).

% Phủ định đứng ngay trước động từ, là con trực tiếp của VP.
% Nội động từ có phủ định, có hoặc không có phó từ thời/thể.
vp_core(vp(NEG, V)) -->
    neg(NEG), v(V, intransitive).
vp_core(vp(ADVP, NEG, V)) -->
    advp(ADVP), neg(NEG), v(V, intransitive).

% Ngoại động từ phủ định vẫn phải có tân ngữ NP.
vp_core(vp(NEG, V, NP)) -->
    neg(NEG), v(V, transitive), np(NP).
vp_core(vp(ADVP, NEG, V, NP)) -->
    advp(ADVP), neg(NEG), v(V, transitive), np(NP).

% Động từ phủ định nhận bổ ngữ VP, giữ khung vp_complement_verb.
vp_core(vp(NEG, V, VP)) -->
    neg(NEG), v(V, vp_complement_verb), vp_complement(VP).
vp_core(vp(ADVP, NEG, V, VP)) -->
    advp(ADVP), neg(NEG), v(V, vp_complement_verb), vp_complement(VP).

% Nhánh có phó từ mức độ vẫn bị giới hạn bởi lớp động từ.
vp_core(vp(advp(ADV), NEG, v(W), NP)) -->
    degree_adv(ADV), neg(NEG), v(v(W), transitive),
    { entry(W, vp_complement_verb) }, np(NP).
vp_core(vp(advp(ADV), NEG, V, VP)) -->
    degree_adv(ADV), neg(NEG), v(V, vp_complement_verb), vp_complement(VP).

% Theo conventions.pdf, VP bổ ngữ không có phó từ, phủ định hoặc PP.
% Cây của nó chỉ có dạng vp(V) hoặc vp(V, NP).
vp_complement(vp(V)) -->
    v(V, intransitive).
vp_complement(vp(V, NP)) -->
    v(V, transitive), np(NP).

% PP nơi chốn dùng danh từ thuộc lớp place_noun.
pp(pp(P, NP)) -->
    p(P), np_place(NP).

np_place(np(DET, NP)) -->
    det(DET), np_core(NP, place_noun).
np_place(NP) -->
    np_core(NP, place_noun).

% ADVP -> ADV.
advp(advp(ADV)) -->
    adv(ADV).

% Các luật từ vựng đọc một token và tra lớp trong lexicon.pl.
% Điều kiện trong { ... } không đọc thêm token.
pn(pn(W)) -->
    [W], { entry(W, proper_name) }.
pn(pn(W)) -->
    [W], { entry(W, pronoun) }.

% Lop được truyền vào np_core để danh từ xưng hô chỉ đi với người.
n(n(W), person_noun) -->
    [W], { entry(W, person_noun) }.
n(n(W), object_noun) -->
    [W], { entry(W, object_noun) }.
n(n(W), place_noun) -->
    [W], { entry(W, place_noun) }.

title_noun(n(W)) -->
    [W], { entry(W, title_noun) }.

un(un(W)) -->
    [W], { entry(W, unit_noun) }.

det(det(W)) -->
    [W], { entry(W, determiner) }.
det(det(cd(W))) -->
    [W], { entry(W, cardinal) }.

adj(adj(W)) -->
    [W], { entry(W, adjective) }.

degree_adv(adv(W)) -->
    [W], { entry(W, degree_adverb) }.

dem(dem(W)) -->
    [W], { entry(W, demonstrative) }.

% v//2 có hai tham số phụ: cây và khung động từ.
% VP truyền intransitive, transitive hoặc vp_complement_verb vào Khung.
v(v(W), Khung) -->
    [W], { entry(W, Khung) }.

adv(adv(W)) -->
    [W], { entry(W, aspect_adverb) }.

p(p(W)) -->
    [W], { entry(W, preposition) }.

advp_time(advp_time(W)) -->
    [W], { entry(W, time_adverb) }.

neg(neg(W)) -->
    [W], { entry(W, negation) }.

% Truy vấn chạy trong terminal Prolog, không bỏ dấu % ở các dòng dưới:
% phrase(s(Cay), ['lan', 'đang', 'mỉm cười']).
% phrase(s(Cay), ['nam', 'nghỉ']).
% phrase(s(Cay), ['lan', 'đang', 'đọc', 'sách']).
% phrase(s(Cay), ['nam', 'học', 'bài']).
% phrase(s(Cay), ['minh', 'mượn', 'hai', 'cuốn', 'sách', 'mới']).
% phrase(s(Cay), ['nam', 'đang', 'đọc', 'một', 'cuốn', 'sách', 'rất', 'hay']).
% phrase(s(Cay), ['anh', 'sinh viên', 'đó', 'rất', 'thích', 'đọc', 'sách']).
% phrase(s(Cay), ['lan', 'thích', 'mỉm cười']).
% phrase(s(Cay), ['lan', 'không', 'đọc', 'sách']).
% phrase(s(Cay), ['minh', 'chưa', 'trả', 'sách']).
% findall(Cay, phrase(s(Cay), ['hoa', 'đang', 'học', 'ở', 'nhà']), CacCay).
% findall(Cay, phrase(s(Cay), ['sáng nay', ',', 'nam', 'học', 'bài', 'ở', 'thư viện']), CacCay).
% phrase(s(_), ['hoa', 'nghỉ', 'sách']).  % false: nội động từ có tân ngữ.
% phrase(s(_), ['nam', 'mượn', 'tờ', 'sách']).  % false: sai cặp đơn vị.
% findall(Cay, phrase(s(Cay), ['lan', 'đang', 'mỉm cười']), CacCay).
