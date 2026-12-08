:- style_check(-discontiguous).
:- dynamic contact/2.

geq(A,B) :- nonvar(A), nonvar(B), !, A >= B.
leq(A,B) :- nonvar(A), nonvar(B), !, A =< B.

add(A,B,C) :- nonvar(A), nonvar(B), number(A), number(B), C is A+B.
add(A,B,C) :- nonvar(A), nonvar(C), number(A), number(C), B is C-A.
add(A,B,C) :- nonvar(C), nonvar(B), number(B), number(C), A is C-B.

mult(A,B,C) :- nonvar(A), nonvar(B), number(A), number(B), C is A*B.
mult(A,B,C) :- nonvar(A), nonvar(C), number(A), number(C), \+(A=0.0), \+(A=0), B is C/A.
mult(A,B,C) :- nonvar(C), nonvar(B), number(B), number(C), \+(B=0.0), \+(B=0), A is C/B.


color(p0_0, red).
color(p0_1, green).
color(p0_2, blue).
color(p0_3, blue).
color(p10_0, green).
color(p11_0, green).
color(p11_1, green).
color(p12_0, red).
color(p12_1, blue).
color(p13_0, green).
color(p13_1, blue).
color(p13_2, blue).
color(p14_0, blue).
color(p14_1, green).
color(p14_2, red).
color(p14_3, red).
color(p14_4, green).
color(p15_0, green).
color(p15_1, red).
color(p15_2, red).
color(p15_3, green).
color(p15_4, green).
color(p16_0, red).
color(p16_1, blue).
color(p16_2, green).
color(p16_3, blue).
color(p17_0, blue).
color(p17_1, blue).
color(p17_2, red).
color(p17_3, blue).
color(p18_0, blue).
color(p18_1, red).
color(p18_2, green).
color(p19_0, blue).
color(p19_1, green).
color(p19_2, green).
color(p19_3, blue).
color(p1_0, red).
color(p1_1, blue).
color(p20_0, green).
color(p20_1, blue).
color(p21_0, blue).
color(p21_1, red).
color(p22_0, red).
color(p22_1, green).
color(p22_2, blue).
color(p22_3, green).
color(p22_4, green).
color(p23_0, blue).
color(p24_0, blue).
color(p25_0, red).
color(p25_1, blue).
color(p25_2, green).
color(p25_3, red).
color(p25_4, green).
color(p26_0, green).
color(p27_0, green).
color(p27_1, red).
color(p27_2, blue).
color(p28_0, red).
color(p28_1, red).
color(p28_2, red).
color(p28_3, blue).
color(p29_0, red).
color(p29_1, blue).
color(p29_2, red).
color(p29_3, blue).
color(p2_0, blue).
color(p2_1, red).
color(p2_2, green).
color(p30_0, red).
color(p31_0, blue).
color(p32_0, blue).
color(p33_0, red).
color(p34_0, blue).
color(p35_0, red).
color(p35_1, red).
color(p35_2, red).
color(p36_0, red).
color(p37_0, red).
color(p38_0, red).
color(p39_0, blue).
color(p39_1, green).
color(p39_2, green).
color(p3_0, green).
color(p3_1, red).
color(p40_0, red).
color(p40_1, green).
color(p41_0, red).
color(p42_0, blue).
color(p43_0, green).
color(p44_0, blue).
color(p44_1, red).
color(p45_0, red).
color(p46_0, red).
color(p47_0, blue).
color(p47_1, green).
color(p48_0, red).
color(p49_0, red).
color(p49_1, blue).
color(p4_0, red).
color(p4_1, red).
color(p50_0, blue).
color(p51_0, red).
color(p51_1, blue).
color(p52_0, green).
color(p52_1, green).
color(p52_2, blue).
color(p53_0, green).
color(p53_1, blue).
color(p54_0, red).
color(p55_0, red).
color(p55_1, red).
color(p56_0, green).
color(p56_1, blue).
color(p57_0, blue).
color(p57_1, blue).
color(p58_0, blue).
color(p59_0, red).
color(p59_1, blue).
color(p59_2, blue).
color(p59_3, green).
color(p5_0, green).
color(p5_1, green).
color(p6_0, green).
color(p7_0, green).
color(p7_1, blue).
color(p7_2, blue).
color(p8_0, red).
color(p8_1, red).
color(p8_2, green).
color(p8_3, blue).
color(p8_4, green).
color(p9_0, red).
color(p9_1, blue).
color(p9_2, red).
color(p9_3, blue).
contact(p0_0, p0_3).
contact(p0_3, p0_0).
contact(p15_0, p15_4).
contact(p15_1, p15_3).
contact(p15_3, p15_1).
contact(p15_4, p15_0).
contact(p16_0, p16_1).
contact(p16_1, p16_0).
contact(p17_2, p17_3).
contact(p17_3, p17_2).
contact(p8_1, p8_4).
contact(p8_4, p8_1).
orientation(p0_0, strange).
orientation(p0_1, upright).
orientation(p0_2, lhs).
orientation(p0_3, upright).
orientation(p10_0, strange).
orientation(p11_0, strange).
orientation(p11_1, rhs).
orientation(p12_0, lhs).
orientation(p12_1, lhs).
orientation(p13_0, lhs).
orientation(p13_1, lhs).
orientation(p13_2, lhs).
orientation(p14_0, lhs).
orientation(p14_1, upright).
orientation(p14_2, upright).
orientation(p14_3, lhs).
orientation(p14_4, strange).
orientation(p15_0, upright).
orientation(p15_1, strange).
orientation(p15_2, upright).
orientation(p15_3, strange).
orientation(p15_4, rhs).
orientation(p16_0, lhs).
orientation(p16_1, upright).
orientation(p16_2, lhs).
orientation(p16_3, rhs).
orientation(p17_0, rhs).
orientation(p17_1, lhs).
orientation(p17_2, lhs).
orientation(p17_3, lhs).
orientation(p18_0, rhs).
orientation(p18_1, strange).
orientation(p18_2, rhs).
orientation(p19_0, upright).
orientation(p19_1, lhs).
orientation(p19_2, upright).
orientation(p19_3, upright).
orientation(p1_0, upright).
orientation(p1_1, rhs).
orientation(p20_0, lhs).
orientation(p20_1, rhs).
orientation(p21_0, lhs).
orientation(p21_1, rhs).
orientation(p22_0, rhs).
orientation(p22_1, upright).
orientation(p22_2, upright).
orientation(p22_3, upright).
orientation(p22_4, lhs).
orientation(p23_0, strange).
orientation(p24_0, rhs).
orientation(p25_0, strange).
orientation(p25_1, strange).
orientation(p25_2, rhs).
orientation(p25_3, upright).
orientation(p25_4, upright).
orientation(p26_0, upright).
orientation(p27_0, strange).
orientation(p27_1, upright).
orientation(p27_2, upright).
orientation(p28_0, lhs).
orientation(p28_1, rhs).
orientation(p28_2, upright).
orientation(p28_3, strange).
orientation(p29_0, rhs).
orientation(p29_1, rhs).
orientation(p29_2, rhs).
orientation(p29_3, lhs).
orientation(p2_0, upright).
orientation(p2_1, rhs).
orientation(p2_2, upright).
orientation(p30_0, lhs).
orientation(p31_0, rhs).
orientation(p32_0, lhs).
orientation(p33_0, lhs).
orientation(p34_0, lhs).
orientation(p35_0, strange).
orientation(p35_1, rhs).
orientation(p35_2, strange).
orientation(p36_0, lhs).
orientation(p37_0, upright).
orientation(p38_0, upright).
orientation(p39_0, upright).
orientation(p39_1, lhs).
orientation(p39_2, lhs).
orientation(p3_0, rhs).
orientation(p3_1, strange).
orientation(p40_0, rhs).
orientation(p40_1, strange).
orientation(p41_0, lhs).
orientation(p42_0, strange).
orientation(p43_0, lhs).
orientation(p44_0, strange).
orientation(p44_1, rhs).
orientation(p45_0, rhs).
orientation(p46_0, lhs).
orientation(p47_0, rhs).
orientation(p47_1, rhs).
orientation(p48_0, strange).
orientation(p49_0, rhs).
orientation(p49_1, rhs).
orientation(p4_0, lhs).
orientation(p4_1, upright).
orientation(p50_0, upright).
orientation(p51_0, lhs).
orientation(p51_1, strange).
orientation(p52_0, lhs).
orientation(p52_1, lhs).
orientation(p52_2, rhs).
orientation(p53_0, rhs).
orientation(p53_1, upright).
orientation(p54_0, upright).
orientation(p55_0, upright).
orientation(p55_1, upright).
orientation(p56_0, strange).
orientation(p56_1, strange).
orientation(p57_0, strange).
orientation(p57_1, upright).
orientation(p58_0, lhs).
orientation(p59_0, strange).
orientation(p59_1, upright).
orientation(p59_2, lhs).
orientation(p59_3, upright).
orientation(p5_0, upright).
orientation(p5_1, rhs).
orientation(p6_0, lhs).
orientation(p7_0, lhs).
orientation(p7_1, rhs).
orientation(p7_2, rhs).
orientation(p8_0, lhs).
orientation(p8_1, upright).
orientation(p8_2, rhs).
orientation(p8_3, rhs).
orientation(p8_4, lhs).
orientation(p9_0, strange).
orientation(p9_1, rhs).
orientation(p9_2, strange).
orientation(p9_3, rhs).
piece(0, p0_0).
piece(0, p0_1).
piece(0, p0_2).
piece(0, p0_3).
piece(1, p1_0).
piece(1, p1_1).
piece(10, p10_0).
piece(11, p11_0).
piece(11, p11_1).
piece(12, p12_0).
piece(12, p12_1).
piece(13, p13_0).
piece(13, p13_1).
piece(13, p13_2).
piece(14, p14_0).
piece(14, p14_1).
piece(14, p14_2).
piece(14, p14_3).
piece(14, p14_4).
piece(15, p15_0).
piece(15, p15_1).
piece(15, p15_2).
piece(15, p15_3).
piece(15, p15_4).
piece(16, p16_0).
piece(16, p16_1).
piece(16, p16_2).
piece(16, p16_3).
piece(17, p17_0).
piece(17, p17_1).
piece(17, p17_2).
piece(17, p17_3).
piece(18, p18_0).
piece(18, p18_1).
piece(18, p18_2).
piece(19, p19_0).
piece(19, p19_1).
piece(19, p19_2).
piece(19, p19_3).
piece(2, p2_0).
piece(2, p2_1).
piece(2, p2_2).
piece(20, p20_0).
piece(20, p20_1).
piece(21, p21_0).
piece(21, p21_1).
piece(22, p22_0).
piece(22, p22_1).
piece(22, p22_2).
piece(22, p22_3).
piece(22, p22_4).
piece(23, p23_0).
piece(24, p24_0).
piece(25, p25_0).
piece(25, p25_1).
piece(25, p25_2).
piece(25, p25_3).
piece(25, p25_4).
piece(26, p26_0).
piece(27, p27_0).
piece(27, p27_1).
piece(27, p27_2).
piece(28, p28_0).
piece(28, p28_1).
piece(28, p28_2).
piece(28, p28_3).
piece(29, p29_0).
piece(29, p29_1).
piece(29, p29_2).
piece(29, p29_3).
piece(3, p3_0).
piece(3, p3_1).
piece(30, p30_0).
piece(31, p31_0).
piece(32, p32_0).
piece(33, p33_0).
piece(34, p34_0).
piece(35, p35_0).
piece(35, p35_1).
piece(35, p35_2).
piece(36, p36_0).
piece(37, p37_0).
piece(38, p38_0).
piece(39, p39_0).
piece(39, p39_1).
piece(39, p39_2).
piece(4, p4_0).
piece(4, p4_1).
piece(40, p40_0).
piece(40, p40_1).
piece(41, p41_0).
piece(42, p42_0).
piece(43, p43_0).
piece(44, p44_0).
piece(44, p44_1).
piece(45, p45_0).
piece(46, p46_0).
piece(47, p47_0).
piece(47, p47_1).
piece(48, p48_0).
piece(49, p49_0).
piece(49, p49_1).
piece(5, p5_0).
piece(5, p5_1).
piece(50, p50_0).
piece(51, p51_0).
piece(51, p51_1).
piece(52, p52_0).
piece(52, p52_1).
piece(52, p52_2).
piece(53, p53_0).
piece(53, p53_1).
piece(54, p54_0).
piece(55, p55_0).
piece(55, p55_1).
piece(56, p56_0).
piece(56, p56_1).
piece(57, p57_0).
piece(57, p57_1).
piece(58, p58_0).
piece(59, p59_0).
piece(59, p59_1).
piece(59, p59_2).
piece(59, p59_3).
piece(6, p6_0).
piece(7, p7_0).
piece(7, p7_1).
piece(7, p7_2).
piece(8, p8_0).
piece(8, p8_1).
piece(8, p8_2).
piece(8, p8_3).
piece(8, p8_4).
piece(9, p9_0).
piece(9, p9_1).
piece(9, p9_2).
piece(9, p9_3).
position(p0_0, 4.11, 3.77).
position(p0_1, 5.26, 8.66).
position(p0_2, 2.85, 5.29).
position(p0_3, 4.636021707450103, 0.21199009626400853).
position(p10_0, 4.627043202102538, 1.1255887648661198).
position(p11_0, 6.84, 1.11).
position(p11_1, 0.5370776215450361, 0.12080194102874019).
position(p12_0, 7.45, 7.79).
position(p12_1, 1.75, 2.03).
position(p13_0, 3.93, 1.34).
position(p13_1, 7.03, 0.15).
position(p13_2, 0.75, 1.77).
position(p14_0, 6.81, 5.18).
position(p14_1, 6.37, 9.42).
position(p14_2, 9.71, 5.52).
position(p14_3, 1.97, 0.26).
position(p14_4, 3.58, 4.77).
position(p15_0, 4.01, 5.51).
position(p15_1, 5.27, 9.85).
position(p15_2, 5.74, 0.64).
position(p15_3, 4.85, 9.32).
position(p15_4, 5.51, 4.86).
position(p16_0, 6.13, 5.49).
position(p16_1, 7.26, 6.49).
position(p16_2, 4.37, 0.93).
position(p16_3, 2.49, 5.42).
position(p17_0, 2.27, 7.01).
position(p17_1, 9.99, 5.76).
position(p17_2, 4.39, 7.97).
position(p17_3, 5.75, 8.93).
position(p18_0, 6.72, 2.65).
position(p18_1, 3.29, 1.05).
position(p18_2, 3.02, 3.12).
position(p19_0, 7.44, 4.37).
position(p19_1, 3.21, 2.0).
position(p19_2, 5.23, 5.47).
position(p19_3, 1.84, 9.59).
position(p1_0, 7.91, 1.77).
position(p1_1, 2.69, 4.98).
position(p20_0, 1.78, 0.73).
position(p20_1, 9.52, 9.22).
position(p21_0, 7.96, 5.91).
position(p21_1, 5.13, 2.83).
position(p22_0, 9.68, 0.86).
position(p22_1, 5.78, 2.6).
position(p22_2, 1.37, 9.18).
position(p22_3, 5.74, 9.63).
position(p22_4, 4.78, 4.03).
position(p23_0, 4.83, 7.46).
position(p24_0, 5.97, 9.03).
position(p25_0, 2.2, 9.24).
position(p25_1, 9.72, 3.53).
position(p25_2, 6.96, 3.52).
position(p25_3, 4.32, 9.21).
position(p25_4, 2.168828040298504, 1.0630327103735915).
position(p26_0, 4.78, 1.45).
position(p27_0, 8.08, 9.47).
position(p27_1, 7.14, 6.28).
position(p27_2, 3.44, 4.82).
position(p28_0, 6.84, 9.29).
position(p28_1, 5.396766735650707, 0.08588908852349572).
position(p28_2, 8.23, 5.44).
position(p28_3, 1.1, 4.95).
position(p29_0, 5.21, 2.65).
position(p29_1, 6.72, 8.27).
position(p29_2, 1.780726518817509, 1.4730803357502391).
position(p29_3, 8.44, 0.55).
position(p2_0, 1.63, 4.36).
position(p2_1, 7.0, 1.3).
position(p2_2, 7.81, 5.95).
position(p30_0, 7.17, 6.89).
position(p31_0, 6.56, 5.34).
position(p32_0, 0.0, 8.67).
position(p33_0, 6.68, 1.47).
position(p34_0, 5.38, 4.56).
position(p35_0, 6.04, 0.53).
position(p35_1, 3.9, 4.22).
position(p35_2, 8.31, 1.86).
position(p36_0, 7.52, 6.99).
position(p37_0, 5.05, 8.72).
position(p38_0, 8.0, 4.44).
position(p39_0, 5.69, 3.62).
position(p39_1, 7.56, 7.16).
position(p39_2, 1.63, 9.0).
position(p3_0, 1.51, 8.71).
position(p3_1, 4.33, 6.53).
position(p40_0, 0.99, 6.65).
position(p40_1, 5.35, 9.66).
position(p41_0, 8.59, 8.3).
position(p42_0, 8.06, 4.9).
position(p43_0, 5.47, 7.25).
position(p44_0, 5.92, 9.86).
position(p44_1, 2.48, 7.33).
position(p45_0, 7.91, 7.13).
position(p46_0, 2.32, 7.25).
position(p47_0, 4.45, 8.8).
position(p47_1, 6.33, 6.39).
position(p48_0, 8.66, 5.75).
position(p49_0, 2.59, 4.78).
position(p49_1, 0.78, 5.74).
position(p4_0, 0.41720214890464014, 4.43131435568185).
position(p4_1, 7.76, 9.81).
position(p50_0, 5.45, 1.09).
position(p51_0, 4.11, 6.74).
position(p51_1, 9.94, 0.95).
position(p52_0, 8.39, 1.5).
position(p52_1, 8.02, 4.56).
position(p52_2, 5.73, 5.63).
position(p53_0, 10.0, 0.86).
position(p53_1, 5.64, 8.91).
position(p54_0, 2.24, 8.03).
position(p55_0, 3.26, 4.07).
position(p55_1, 5.12, 4.93).
position(p56_0, 8.67, 6.07).
position(p56_1, 0.14, 6.32).
position(p57_0, 3.75, 9.3).
position(p57_1, 7.92, 8.11).
position(p58_0, 9.54, 2.4).
position(p59_0, 4.97, 6.89).
position(p59_1, 2.99, 8.1).
position(p59_2, 6.8, 5.93).
position(p59_3, 7.7, 7.91).
position(p5_0, 7.04, 7.55).
position(p5_1, 0.5186928219933875, 2.304060881284039).
position(p6_0, 2.2383612763724, 3.947975040774161).
position(p7_0, 2.6, 6.24).
position(p7_1, 5.97, 4.24).
position(p7_2, 0.6308355102092736, 0.13179300978828948).
position(p8_0, 8.19, 7.61).
position(p8_1, 0.21, 0.8).
position(p8_2, 1.68, 7.04).
position(p8_3, 8.55, 2.48).
position(p8_4, 0.29, 0.54).
position(p9_0, 9.24, 5.99).
position(p9_1, 8.42, 2.45).
position(p9_2, 6.51, 3.83).
position(p9_3, 4.39, 0.52).
rotation(p0_0, 4.18).
rotation(p0_1, 3.09).
rotation(p0_2, 3.31).
rotation(p0_3, 0.46).
rotation(p10_0, 1.69).
rotation(p11_0, 3.19).
rotation(p11_1, 1.48).
rotation(p12_0, 1.8415973811859945).
rotation(p12_1, 4.09).
rotation(p13_0, 3.47).
rotation(p13_1, 1.8578044624670333).
rotation(p13_2, 1.23).
rotation(p14_0, 3.74).
rotation(p14_1, 3.41).
rotation(p14_2, 0.73).
rotation(p14_3, 0.9882507532105151).
rotation(p14_4, 2.44).
rotation(p15_0, 2.18).
rotation(p15_1, 3.05).
rotation(p15_2, 0.39).
rotation(p15_3, 0.94).
rotation(p15_4, 2.042241045650657).
rotation(p16_0, 1.1948522111394562).
rotation(p16_1, 3.34).
rotation(p16_2, 1.22).
rotation(p16_3, 6.19).
rotation(p17_0, 3.38).
rotation(p17_1, 2.184811877746735).
rotation(p17_2, 4.49).
rotation(p17_3, 4.09).
rotation(p18_0, 2.020795407332068).
rotation(p18_1, 3.41).
rotation(p18_2, 2.21).
rotation(p19_0, 1.7738993244979455).
rotation(p19_1, 3.42).
rotation(p19_2, 3.24).
rotation(p19_3, 3.07).
rotation(p1_0, 1.26).
rotation(p1_1, 2.9832857548581684).
rotation(p20_0, 2.078178476738027).
rotation(p20_1, 4.85).
rotation(p21_0, 1.4818026072007886).
rotation(p21_1, 1.67).
rotation(p22_0, 6.27).
rotation(p22_1, 2.98).
rotation(p22_2, 3.7).
rotation(p22_3, 3.67).
rotation(p22_4, 3.4650979304529157).
rotation(p23_0, 3.618400080191669).
rotation(p24_0, 2.1818755196195383).
rotation(p25_0, 4.58).
rotation(p25_1, 0.42).
rotation(p25_2, 0.73).
rotation(p25_3, 5.91).
rotation(p25_4, 4.35).
rotation(p26_0, 1.1069536215711577).
rotation(p27_0, 3.127698851854303).
rotation(p27_1, 1.6).
rotation(p27_2, 1.61).
rotation(p28_0, 1.0).
rotation(p28_1, 4.63).
rotation(p28_2, 4.54).
rotation(p28_3, 5.51).
rotation(p29_0, 4.42).
rotation(p29_1, 1.24).
rotation(p29_2, 5.24).
rotation(p29_3, 5.03).
rotation(p2_0, 5.95).
rotation(p2_1, 2.632682019670164).
rotation(p2_2, 1.99).
rotation(p30_0, 5.35).
rotation(p31_0, 5.78).
rotation(p32_0, 5.84).
rotation(p33_0, 0.4).
rotation(p34_0, 4.84).
rotation(p35_0, 0.06).
rotation(p35_1, 4.35).
rotation(p35_2, 5.4).
rotation(p36_0, 5.73).
rotation(p37_0, 5.88).
rotation(p38_0, 6.19).
rotation(p39_0, 6.05).
rotation(p39_1, 0.71).
rotation(p39_2, 0.29).
rotation(p3_0, 5.07).
rotation(p3_1, 2.8867619340200665).
rotation(p40_0, 0.7).
rotation(p40_1, 0.49).
rotation(p41_0, 4.38).
rotation(p42_0, 0.01).
rotation(p43_0, 0.75).
rotation(p44_0, 5.65).
rotation(p44_1, 4.31).
rotation(p45_0, 5.91).
rotation(p46_0, 0.28).
rotation(p47_0, 4.55).
rotation(p47_1, 4.89).
rotation(p48_0, 4.53).
rotation(p49_0, 0.75).
rotation(p49_1, 6.13).
rotation(p4_0, 5.45).
rotation(p4_1, 5.37).
rotation(p50_0, 4.61).
rotation(p51_0, 0.11).
rotation(p51_1, 5.3).
rotation(p52_0, 4.57).
rotation(p52_1, 5.04).
rotation(p52_2, 5.36).
rotation(p53_0, 4.65).
rotation(p53_1, 0.44).
rotation(p54_0, 0.15).
rotation(p55_0, 0.79).
rotation(p55_1, 5.18).
rotation(p56_0, 5.67).
rotation(p56_1, 6.07).
rotation(p57_0, 0.67).
rotation(p57_1, 6.22).
rotation(p58_0, 4.52).
rotation(p59_0, 5.63).
rotation(p59_1, 4.84).
rotation(p59_2, 4.38).
rotation(p59_3, 5.34).
rotation(p5_0, 0.78).
rotation(p5_1, 4.16).
rotation(p6_0, 5.11).
rotation(p7_0, 6.27).
rotation(p7_1, 4.24).
rotation(p7_2, 4.33).
rotation(p8_0, 5.83).
rotation(p8_1, 2.1706121335654647).
rotation(p8_2, 1.71).
rotation(p8_3, 5.36).
rotation(p8_4, 3.46).
rotation(p9_0, 5.92).
rotation(p9_1, 2.032519000609857).
rotation(p9_2, 5.04).
rotation(p9_3, 2.79).
size(p0_0, 1.26).
size(p0_1, 2.57).
size(p0_2, 9.19).
size(p0_3, 1.09).
size(p10_0, 7.01).
size(p11_0, 1.6).
size(p11_1, 8.95).
size(p12_0, 3.61).
size(p12_1, 8.62).
size(p13_0, 3.23).
size(p13_1, 7.38).
size(p13_2, 0.97).
size(p14_0, 7.38).
size(p14_1, 3.1).
size(p14_2, 0.47).
size(p14_3, 1.57).
size(p14_4, 0.94).
size(p15_0, 7.53).
size(p15_1, 8.11).
size(p15_2, 4.83).
size(p15_3, 2.54).
size(p15_4, 3.5).
size(p16_0, 5.42).
size(p16_1, 6.1).
size(p16_2, 3.35).
size(p16_3, 3.76).
size(p17_0, 8.1).
size(p17_1, 8.58).
size(p17_2, 4.1).
size(p17_3, 9.66).
size(p18_0, 4.71).
size(p18_1, 7.65).
size(p18_2, 3.88).
size(p19_0, 8.35).
size(p19_1, 9.42).
size(p19_2, 6.2).
size(p19_3, 4.91).
size(p1_0, 2.29).
size(p1_1, 0.74).
size(p20_0, 2.68).
size(p20_1, 4.72).
size(p21_0, 3.02).
size(p21_1, 4.68).
size(p22_0, 9.53).
size(p22_1, 7.01).
size(p22_2, 9.55).
size(p22_3, 9.39).
size(p22_4, 5.56).
size(p23_0, 8.38).
size(p24_0, 9.16).
size(p25_0, 9.2).
size(p25_1, 7.15).
size(p25_2, 3.55).
size(p25_3, 0.2).
size(p25_4, 5.7).
size(p26_0, 4.63).
size(p27_0, 5.7).
size(p27_1, 8.03).
size(p27_2, 4.12).
size(p28_0, 3.33).
size(p28_1, 9.97).
size(p28_2, 1.23).
size(p28_3, 7.59).
size(p29_0, 7.01).
size(p29_1, 3.12).
size(p29_2, 0.51).
size(p29_3, 5.16).
size(p2_0, 2.26).
size(p2_1, 7.64).
size(p2_2, 4.35).
size(p30_0, 6.46).
size(p31_0, 8.07).
size(p32_0, 5.68).
size(p33_0, 8.61).
size(p34_0, 4.99).
size(p35_0, 6.78).
size(p35_1, 4.8).
size(p35_2, 2.46).
size(p36_0, 2.1).
size(p37_0, 7.26).
size(p38_0, 8.45).
size(p39_0, 5.76).
size(p39_1, 6.08).
size(p39_2, 8.63).
size(p3_0, 8.18).
size(p3_1, 9.68).
size(p40_0, 0.29).
size(p40_1, 1.04).
size(p41_0, 9.0).
size(p42_0, 9.19).
size(p43_0, 7.71).
size(p44_0, 6.99).
size(p44_1, 1.71).
size(p45_0, 1.55).
size(p46_0, 4.58).
size(p47_0, 4.07).
size(p47_1, 2.66).
size(p48_0, 6.13).
size(p49_0, 4.29).
size(p49_1, 6.21).
size(p4_0, 3.84).
size(p4_1, 8.34).
size(p50_0, 8.35).
size(p51_0, 7.6).
size(p51_1, 5.41).
size(p52_0, 2.44).
size(p52_1, 5.37).
size(p52_2, 0.28).
size(p53_0, 2.19).
size(p53_1, 9.69).
size(p54_0, 6.58).
size(p55_0, 2.89).
size(p55_1, 2.35).
size(p56_0, 4.7).
size(p56_1, 2.54).
size(p57_0, 5.32).
size(p57_1, 0.66).
size(p58_0, 7.51).
size(p59_0, 4.72).
size(p59_1, 9.87).
size(p59_2, 9.69).
size(p59_3, 6.98).
size(p5_0, 6.35).
size(p5_1, 8.22).
size(p6_0, 1.58).
size(p7_0, 9.61).
size(p7_1, 4.26).
size(p7_2, 6.79).
size(p8_0, 8.17).
size(p8_1, 1.6).
size(p8_2, 0.99).
size(p8_3, 9.85).
size(p8_4, 8.71).
size(p9_0, 5.21).
size(p9_1, 0.45).
size(p9_2, 8.84).
size(p9_3, 3.0).
