% 200 input/output pairs for acd.pl -- generated and independently
% checked by scripts/gen.py (exact Python reference).
% t(Id, Category, Goal).

t(1, lift, (lift(0,0,Ys), eqlist(Ys,[1]))).
t(2, lift, (lift(0,3,Ys), eqlist(Ys,[1,0,0,0]))).
t(3, lift, (lift(0,6,Ys), eqlist(Ys,[1,0,0,0,0,0,0]))).
t(4, lift, (lift(1,1,Ys), eqlist(Ys,[1,1]))).
t(5, lift, (lift(1,4,Ys), eqlist(Ys,[1,1,1,1,1]))).
t(6, lift, (lift(1,5,Ys), eqlist(Ys,[1,1,1,1,1,1]))).
t(7, lift, (lift((-1),0,Ys), eqlist(Ys,[1]))).
t(8, lift, (lift((-1),3,Ys), eqlist(Ys,[1,(-1),1,(-1)]))).
t(9, lift, (lift((-1),6,Ys), eqlist(Ys,[1,(-1),1,(-1),1,(-1),1]))).
t(10, lift, (lift(2,1,Ys), eqlist(Ys,[1,2]))).
t(11, lift, (lift(2,4,Ys), eqlist(Ys,[1,2,4,8,16]))).
t(12, lift, (lift(2,5,Ys), eqlist(Ys,[1,2,4,8,16,32]))).
t(13, lift, (lift(1/2,0,Ys), eqlist(Ys,[1]))).
t(14, lift, (lift(1/2,3,Ys), eqlist(Ys,[1,1/2,1/4,1/8]))).
t(15, lift, (lift(1/2,6,Ys), eqlist(Ys,[1,1/2,1/4,1/8,1/16,1/32,1/64]))).
t(16, lift, (lift((-2/3),1,Ys), eqlist(Ys,[1,(-2/3)]))).
t(17, lift, (lift((-2/3),4,Ys), eqlist(Ys,[1,(-2/3),4/9,(-8/27),16/81]))).
t(18, lift, (lift((-2/3),5,Ys), eqlist(Ys,[1,(-2/3),4/9,(-8/27),16/81,(-32/243)]))).
t(19, lift, (lift(3/5,0,Ys), eqlist(Ys,[1]))).
t(20, lift, (lift(3/5,3,Ys), eqlist(Ys,[1,3/5,9/25,27/125]))).
t(21, lift, (lift(3/5,6,Ys), eqlist(Ys,[1,3/5,9/25,27/125,81/625,243/3125,729/15625]))).
t(22, lift, (lift((-7/4),1,Ys), eqlist(Ys,[1,(-7/4)]))).
t(23, lift, (lift((-7/4),4,Ys), eqlist(Ys,[1,(-7/4),49/16,(-343/64),2401/256]))).
t(24, lift, (lift((-7/4),5,Ys), eqlist(Ys,[1,(-7/4),49/16,(-343/64),2401/256,(-16807/1024)]))).
t(25, lift, (lift(5,0,Ys), eqlist(Ys,[1]))).
t(26, lift, (lift(5,3,Ys), eqlist(Ys,[1,5,25,125]))).
t(27, lift, (lift(5,6,Ys), eqlist(Ys,[1,5,25,125,625,3125,15625]))).
t(28, lift, (lift(1/10,1,Ys), eqlist(Ys,[1,1/10]))).
t(29, lift, (lift(1/10,4,Ys), eqlist(Ys,[1,1/10,1/100,1/1000,1/10000]))).
t(30, lift, (lift(1/10,5,Ys), eqlist(Ys,[1,1/10,1/100,1/1000,1/10000,1/100000]))).
t(31, acd, (acd(exp,1/2,1/10,D), D =:= 3)).
t(32, acd, (acd(exp,1/2,1/100,D), D =:= 4)).
t(33, acd, (acd(exp,1/2,1/1000,D), D =:= 5)).
t(34, acd, (acd(exp,1/2,1/1000000,D), D =:= 8)).
t(35, acd, (acd(exp,1/2,1/1000000000,D), D =:= 10)).
t(36, acd, (acd(exp,1,1/10,D), D =:= 5)).
t(37, acd, (acd(exp,1,1/100,D), D =:= 6)).
t(38, acd, (acd(exp,1,1/1000,D), D =:= 7)).
t(39, acd, (acd(exp,1,1/1000000,D), D =:= 10)).
t(40, acd, (acd(exp,1,1/1000000000,D), D =:= 13)).
t(41, acd, (acd(exp,2,1/10,D), D =:= 8)).
t(42, acd, (acd(exp,2,1/100,D), D =:= 10)).
t(43, acd, (acd(exp,2,1/1000,D), D =:= 11)).
t(44, acd, (acd(exp,2,1/1000000,D), D =:= 15)).
t(45, acd, (acd(exp,2,1/1000000000,D), D =:= 18)).
t(46, acd, (acd(sin,1/2,1/10,D), D =:= 3)).
t(47, acd, (acd(sin,1/2,1/100,D), D =:= 4)).
t(48, acd, (acd(sin,1/2,1/1000,D), D =:= 5)).
t(49, acd, (acd(sin,1/2,1/1000000,D), D =:= 8)).
t(50, acd, (acd(sin,1/2,1/1000000000,D), D =:= 10)).
t(51, acd, (acd(sin,1,1/10,D), D =:= 4)).
t(52, acd, (acd(sin,1,1/100,D), D =:= 5)).
t(53, acd, (acd(sin,1,1/1000,D), D =:= 7)).
t(54, acd, (acd(sin,1,1/1000000,D), D =:= 10)).
t(55, acd, (acd(sin,1,1/1000000000,D), D =:= 13)).
t(56, acd, (acd(sin,3,1/10,D), D =:= 9)).
t(57, acd, (acd(sin,3,1/100,D), D =:= 11)).
t(58, acd, (acd(sin,3,1/1000,D), D =:= 13)).
t(59, acd, (acd(sin,3,1/1000000,D), D =:= 17)).
t(60, acd, (acd(sin,3,1/1000000000,D), D =:= 21)).
t(61, acd, (acd(cos,1/4,1/10,D), D =:= 2)).
t(62, acd, (acd(cos,1/4,1/100,D), D =:= 3)).
t(63, acd, (acd(cos,1/4,1/1000,D), D =:= 4)).
t(64, acd, (acd(cos,1/4,1/1000000,D), D =:= 6)).
t(65, acd, (acd(cos,1/4,1/1000000000,D), D =:= 8)).
t(66, acd, (acd(cos,1,1/10,D), D =:= 4)).
t(67, acd, (acd(cos,1,1/100,D), D =:= 5)).
t(68, acd, (acd(cos,1,1/1000,D), D =:= 7)).
t(69, acd, (acd(cos,1,1/1000000,D), D =:= 10)).
t(70, acd, (acd(cos,1,1/1000000000,D), D =:= 13)).
t(71, acd, (acd(cos,2,1/10,D), D =:= 6)).
t(72, acd, (acd(cos,2,1/100,D), D =:= 8)).
t(73, acd, (acd(cos,2,1/1000,D), D =:= 10)).
t(74, acd, (acd(cos,2,1/1000000,D), D =:= 14)).
t(75, acd, (acd(cos,2,1/1000000000,D), D =:= 17)).
t(76, acd, (acd(geom,1/10,1/10,D), D =:= 2)).
t(77, acd, (acd(geom,1/10,1/100,D), D =:= 3)).
t(78, acd, (acd(geom,1/10,1/1000,D), D =:= 4)).
t(79, acd, (acd(geom,1/10,1/1000000,D), D =:= 7)).
t(80, acd, (acd(geom,1/10,1/1000000000,D), D =:= 10)).
t(81, acd, (acd(geom,1/2,1/10,D), D =:= 5)).
t(82, acd, (acd(geom,1/2,1/100,D), D =:= 8)).
t(83, acd, (acd(geom,1/2,1/1000,D), D =:= 11)).
t(84, acd, (acd(geom,1/2,1/1000000,D), D =:= 21)).
t(85, acd, (acd(geom,1/2,1/1000000000,D), D =:= 31)).
t(86, acd, (acd(geom,9/10,1/10,D), D =:= 44)).
t(87, acd, (acd(geom,9/10,1/100,D), D =:= 66)).
t(88, acd, (acd(geom,9/10,1/1000,D), D =:= 88)).
t(89, acd, (acd(geom,9/10,1/1000000,D), D =:= 153)).
t(90, acd, (acd(geom,9/10,1/1000000000,D), D =:= 219)).
t(91, sound, (acd_model(exp,2,1/100,D,Cs), D =:= 10, eval_lifted(Cs,2,Y), abs(exp(2) - Y) =< 1/100)).
t(92, sound, (acd_model(exp,2,1/100,D,Cs), D =:= 10, eval_lifted(Cs,(-2/3),Y), abs(exp((-2/3)) - Y) =< 1/100)).
t(93, sound, (acd_model(sin,3,1/1000000,D,Cs), D =:= 17, eval_lifted(Cs,3,Y), abs(sin(3) - Y) =< 1/1000000)).
t(94, sound, (acd_model(sin,3,1/1000000,D,Cs), D =:= 17, eval_lifted(Cs,(-1),Y), abs(sin((-1)) - Y) =< 1/1000000)).
t(95, sound, (acd_model(sin,1/2,1/100,D,Cs), D =:= 4, eval_lifted(Cs,1/2,Y), abs(sin(1/2) - Y) =< 1/100)).
t(96, sound, (acd_model(sin,1/2,1/100,D,Cs), D =:= 4, eval_lifted(Cs,(-1/6),Y), abs(sin((-1/6)) - Y) =< 1/100)).
t(97, sound, (acd_model(exp,2,1/1000000,D,Cs), D =:= 15, eval_lifted(Cs,2,Y), abs(exp(2) - Y) =< 1/1000000)).
t(98, sound, (acd_model(exp,2,1/1000000,D,Cs), D =:= 15, eval_lifted(Cs,(-2/3),Y), abs(exp((-2/3)) - Y) =< 1/1000000)).
t(99, sound, (acd_model(geom,9/10,1/100,D,Cs), D =:= 66, eval_lifted(Cs,9/10,Y), abs(1/(1-9/10) - Y) =< 1/100)).
t(100, sound, (acd_model(geom,9/10,1/100,D,Cs), D =:= 66, eval_lifted(Cs,(-3/10),Y), abs(1/(1-(-3/10)) - Y) =< 1/100)).
t(101, sound, (acd_model(geom,1/2,1/100,D,Cs), D =:= 8, eval_lifted(Cs,1/2,Y), abs(1/(1-1/2) - Y) =< 1/100)).
t(102, sound, (acd_model(geom,1/2,1/100,D,Cs), D =:= 8, eval_lifted(Cs,(-1/6),Y), abs(1/(1-(-1/6)) - Y) =< 1/100)).
t(103, sound, (acd_model(exp,1,1/100,D,Cs), D =:= 6, eval_lifted(Cs,1,Y), abs(exp(1) - Y) =< 1/100)).
t(104, sound, (acd_model(exp,1,1/100,D,Cs), D =:= 6, eval_lifted(Cs,(-1/3),Y), abs(exp((-1/3)) - Y) =< 1/100)).
t(105, sound, (acd_model(sin,1,1/100,D,Cs), D =:= 5, eval_lifted(Cs,1,Y), abs(sin(1) - Y) =< 1/100)).
t(106, sound, (acd_model(sin,1,1/100,D,Cs), D =:= 5, eval_lifted(Cs,(-1/3),Y), abs(sin((-1/3)) - Y) =< 1/100)).
t(107, sound, (acd_model(exp,1/2,1/1000000,D,Cs), D =:= 8, eval_lifted(Cs,1/2,Y), abs(exp(1/2) - Y) =< 1/1000000)).
t(108, sound, (acd_model(exp,1/2,1/1000000,D,Cs), D =:= 8, eval_lifted(Cs,(-1/6),Y), abs(exp((-1/6)) - Y) =< 1/1000000)).
t(109, sound, (acd_model(exp,1/2,1/100,D,Cs), D =:= 4, eval_lifted(Cs,1/2,Y), abs(exp(1/2) - Y) =< 1/100)).
t(110, sound, (acd_model(exp,1/2,1/100,D,Cs), D =:= 4, eval_lifted(Cs,(-1/6),Y), abs(exp((-1/6)) - Y) =< 1/100)).
t(111, sound, (acd_model(geom,1/10,1/1000000,D,Cs), D =:= 7, eval_lifted(Cs,1/10,Y), abs(1/(1-1/10) - Y) =< 1/1000000)).
t(112, sound, (acd_model(geom,1/10,1/1000000,D,Cs), D =:= 7, eval_lifted(Cs,(-1/30),Y), abs(1/(1-(-1/30)) - Y) =< 1/1000000)).
t(113, sound, (acd_model(geom,1/10,1/100,D,Cs), D =:= 3, eval_lifted(Cs,1/10,Y), abs(1/(1-1/10) - Y) =< 1/100)).
t(114, sound, (acd_model(geom,1/10,1/100,D,Cs), D =:= 3, eval_lifted(Cs,(-1/30),Y), abs(1/(1-(-1/30)) - Y) =< 1/100)).
t(115, sound, (acd_model(sin,1,1/1000000,D,Cs), D =:= 10, eval_lifted(Cs,1,Y), abs(sin(1) - Y) =< 1/1000000)).
t(116, sound, (acd_model(sin,1,1/1000000,D,Cs), D =:= 10, eval_lifted(Cs,(-1/3),Y), abs(sin((-1/3)) - Y) =< 1/1000000)).
t(117, sound, (acd_model(cos,1,1/100,D,Cs), D =:= 5, eval_lifted(Cs,1,Y), abs(cos(1) - Y) =< 1/100)).
t(118, sound, (acd_model(cos,1,1/100,D,Cs), D =:= 5, eval_lifted(Cs,(-1/3),Y), abs(cos((-1/3)) - Y) =< 1/100)).
t(119, sound, (acd_model(cos,1/4,1/100,D,Cs), D =:= 3, eval_lifted(Cs,1/4,Y), abs(cos(1/4) - Y) =< 1/100)).
t(120, sound, (acd_model(cos,1/4,1/100,D,Cs), D =:= 3, eval_lifted(Cs,(-1/12),Y), abs(cos((-1/12)) - Y) =< 1/100)).
t(121, sound, (acd_model(cos,1,1/1000000,D,Cs), D =:= 10, eval_lifted(Cs,1,Y), abs(cos(1) - Y) =< 1/1000000)).
t(122, sound, (acd_model(cos,1,1/1000000,D,Cs), D =:= 10, eval_lifted(Cs,(-1/3),Y), abs(cos((-1/3)) - Y) =< 1/1000000)).
t(123, sound, (acd_model(cos,1/4,1/1000000,D,Cs), D =:= 6, eval_lifted(Cs,1/4,Y), abs(cos(1/4) - Y) =< 1/1000000)).
t(124, sound, (acd_model(cos,1/4,1/1000000,D,Cs), D =:= 6, eval_lifted(Cs,(-1/12),Y), abs(cos((-1/12)) - Y) =< 1/1000000)).
t(125, sound, (acd_model(cos,2,1/1000000,D,Cs), D =:= 14, eval_lifted(Cs,2,Y), abs(cos(2) - Y) =< 1/1000000)).
t(126, sound, (acd_model(cos,2,1/1000000,D,Cs), D =:= 14, eval_lifted(Cs,(-2/3),Y), abs(cos((-2/3)) - Y) =< 1/1000000)).
t(127, sound, (acd_model(sin,1/2,1/1000000,D,Cs), D =:= 8, eval_lifted(Cs,1/2,Y), abs(sin(1/2) - Y) =< 1/1000000)).
t(128, sound, (acd_model(sin,1/2,1/1000000,D,Cs), D =:= 8, eval_lifted(Cs,(-1/6),Y), abs(sin((-1/6)) - Y) =< 1/1000000)).
t(129, sound, (acd_model(geom,9/10,1/1000000,D,Cs), D =:= 153, eval_lifted(Cs,9/10,Y), abs(1/(1-9/10) - Y) =< 1/1000000)).
t(130, sound, (acd_model(geom,9/10,1/1000000,D,Cs), D =:= 153, eval_lifted(Cs,(-3/10),Y), abs(1/(1-(-3/10)) - Y) =< 1/1000000)).
t(131, dyn, (acd_dyn([3],0,D), D =:= 2, acd_dyn_closed([3],0,D2), D2 =:= 2)).
t(132, dyn, (acd_dyn([3],1,D), D =:= 1, acd_dyn_closed([3],1,D2), D2 =:= 1)).
t(133, dyn, (acd_dyn([3],2,D), D =:= 1, acd_dyn_closed([3],2,D2), D2 =:= 1)).
t(134, dyn, (acd_dyn([3],3,D), D =:= 1, acd_dyn_closed([3],3,D2), D2 =:= 1)).
t(135, dyn, (acd_dyn([0],0,D), D =:= 2, acd_dyn_closed([0],0,D2), D2 =:= 2)).
t(136, dyn, (acd_dyn([0],1,D), D =:= 0, acd_dyn_closed([0],1,D2), D2 =:= 0)).
t(137, dyn, (acd_dyn([0],2,D), D =:= 0, acd_dyn_closed([0],2,D2), D2 =:= 0)).
t(138, dyn, (acd_dyn([0],3,D), D =:= 0, acd_dyn_closed([0],3,D2), D2 =:= 0)).
t(139, dyn, (acd_dyn([1,2],0,D), D =:= 2, acd_dyn_closed([1,2],0,D2), D2 =:= 2)).
t(140, dyn, (acd_dyn([1,2],1,D), D =:= 2, acd_dyn_closed([1,2],1,D2), D2 =:= 2)).
t(141, dyn, (acd_dyn([1,2],2,D), D =:= 2, acd_dyn_closed([1,2],2,D2), D2 =:= 2)).
t(142, dyn, (acd_dyn([1,2],3,D), D =:= 2, acd_dyn_closed([1,2],3,D2), D2 =:= 2)).
t(143, dyn, (acd_dyn([0,(-1/2)],0,D), D =:= 2, acd_dyn_closed([0,(-1/2)],0,D2), D2 =:= 2)).
t(144, dyn, (acd_dyn([0,(-1/2)],1,D), D =:= 2, acd_dyn_closed([0,(-1/2)],1,D2), D2 =:= 2)).
t(145, dyn, (acd_dyn([0,(-1/2)],2,D), D =:= 2, acd_dyn_closed([0,(-1/2)],2,D2), D2 =:= 2)).
t(146, dyn, (acd_dyn([0,(-1/2)],3,D), D =:= 2, acd_dyn_closed([0,(-1/2)],3,D2), D2 =:= 2)).
t(147, dyn, (acd_dyn([0,0,1],0,D), D =:= 2, acd_dyn_closed([0,0,1],0,D2), D2 =:= 2)).
t(148, dyn, (acd_dyn([0,0,1],1,D), D =:= 3, acd_dyn_closed([0,0,1],1,D2), D2 =:= 3)).
t(149, dyn, (acd_dyn([0,0,1],2,D), D =:= 5, acd_dyn_closed([0,0,1],2,D2), D2 =:= 5)).
t(150, dyn, (acd_dyn([0,0,1],3,D), D =:= 9, acd_dyn_closed([0,0,1],3,D2), D2 =:= 9)).
t(151, dyn, (acd_dyn([1,0,(-1)],0,D), D =:= 2, acd_dyn_closed([1,0,(-1)],0,D2), D2 =:= 2)).
t(152, dyn, (acd_dyn([1,0,(-1)],1,D), D =:= 3, acd_dyn_closed([1,0,(-1)],1,D2), D2 =:= 3)).
t(153, dyn, (acd_dyn([1,0,(-1)],2,D), D =:= 5, acd_dyn_closed([1,0,(-1)],2,D2), D2 =:= 5)).
t(154, dyn, (acd_dyn([1,0,(-1)],3,D), D =:= 9, acd_dyn_closed([1,0,(-1)],3,D2), D2 =:= 9)).
t(155, dyn, (acd_dyn([1/2,1,1/3],0,D), D =:= 2, acd_dyn_closed([1/2,1,1/3],0,D2), D2 =:= 2)).
t(156, dyn, (acd_dyn([1/2,1,1/3],1,D), D =:= 3, acd_dyn_closed([1/2,1,1/3],1,D2), D2 =:= 3)).
t(157, dyn, (acd_dyn([1/2,1,1/3],2,D), D =:= 5, acd_dyn_closed([1/2,1,1/3],2,D2), D2 =:= 5)).
t(158, dyn, (acd_dyn([1/2,1,1/3],3,D), D =:= 9, acd_dyn_closed([1/2,1,1/3],3,D2), D2 =:= 9)).
t(159, dyn, (acd_dyn([0,0,0,1],0,D), D =:= 2, acd_dyn_closed([0,0,0,1],0,D2), D2 =:= 2)).
t(160, dyn, (acd_dyn([0,0,0,1],1,D), D =:= 4, acd_dyn_closed([0,0,0,1],1,D2), D2 =:= 4)).
t(161, dyn, (acd_dyn([0,0,0,1],2,D), D =:= 10, acd_dyn_closed([0,0,0,1],2,D2), D2 =:= 10)).
t(162, dyn, (acd_dyn([0,0,0,1],3,D), D =:= 28, acd_dyn_closed([0,0,0,1],3,D2), D2 =:= 28)).
t(163, dyn, (acd_dyn([0,(-3),0,4],0,D), D =:= 2, acd_dyn_closed([0,(-3),0,4],0,D2), D2 =:= 2)).
t(164, dyn, (acd_dyn([0,(-3),0,4],1,D), D =:= 4, acd_dyn_closed([0,(-3),0,4],1,D2), D2 =:= 4)).
t(165, dyn, (acd_dyn([0,(-3),0,4],2,D), D =:= 10, acd_dyn_closed([0,(-3),0,4],2,D2), D2 =:= 10)).
t(166, dyn, (acd_dyn([0,(-3),0,4],3,D), D =:= 28, acd_dyn_closed([0,(-3),0,4],3,D2), D2 =:= 28)).
t(167, dyn, (acd_dyn([2,0,0,0],0,D), D =:= 2, acd_dyn_closed([2,0,0,0],0,D2), D2 =:= 2)).
t(168, dyn, (acd_dyn([2,0,0,0],1,D), D =:= 1, acd_dyn_closed([2,0,0,0],1,D2), D2 =:= 1)).
t(169, dyn, (acd_dyn([2,0,0,0],2,D), D =:= 1, acd_dyn_closed([2,0,0,0],2,D2), D2 =:= 1)).
t(170, dyn, (acd_dyn([2,0,0,0],3,D), D =:= 1, acd_dyn_closed([2,0,0,0],3,D2), D2 =:= 1)).
t(171, sim, (simulate_lifted([0,0,1],3,1/2,Y), Y =:= 1/256, simulate_direct([0,0,1],3,1/2,Y2), Y2 =:= 1/256)).
t(172, sim, (simulate_lifted([0,0,1],3,(-1/3),Y), Y =:= 1/6561, simulate_direct([0,0,1],3,(-1/3),Y2), Y2 =:= 1/6561)).
t(173, sim, (simulate_lifted([0,0,1],3,2/5,Y), Y =:= 256/390625, simulate_direct([0,0,1],3,2/5,Y2), Y2 =:= 256/390625)).
t(174, sim, (simulate_lifted([0,0,1],3,1,Y), Y =:= 1, simulate_direct([0,0,1],3,1,Y2), Y2 =:= 1)).
t(175, sim, (simulate_lifted([0,0,1],3,3/4,Y), Y =:= 6561/65536, simulate_direct([0,0,1],3,3/4,Y2), Y2 =:= 6561/65536)).
t(176, sim, (simulate_lifted([1,0,(-1)],3,1/2,Y), Y =:= 207/256, simulate_direct([1,0,(-1)],3,1/2,Y2), Y2 =:= 207/256)).
t(177, sim, (simulate_lifted([1,0,(-1)],3,(-1/3),Y), Y =:= 6272/6561, simulate_direct([1,0,(-1)],3,(-1/3),Y2), Y2 =:= 6272/6561)).
t(178, sim, (simulate_lifted([1,0,(-1)],3,2/5,Y), Y =:= 356769/390625, simulate_direct([1,0,(-1)],3,2/5,Y2), Y2 =:= 356769/390625)).
t(179, sim, (simulate_lifted([1,0,(-1)],3,1,Y), Y =:= 0, simulate_direct([1,0,(-1)],3,1,Y2), Y2 =:= 0)).
t(180, sim, (simulate_lifted([1,0,(-1)],3,3/4,Y), Y =:= 22687/65536, simulate_direct([1,0,(-1)],3,3/4,Y2), Y2 =:= 22687/65536)).
t(181, sim, (simulate_lifted([0,7/2,(-7/2)],3,1/2,Y), Y =:= 27097/32768, simulate_direct([0,7/2,(-7/2)],3,1/2,Y2), Y2 =:= 27097/32768)).
t(182, sim, (simulate_lifted([0,7/2,(-7/2)],3,(-1/3),Y), Y =:= (-4764956/6561), simulate_direct([0,7/2,(-7/2)],3,(-1/3),Y2), Y2 =:= (-4764956/6561))).
t(183, sim, (simulate_lifted([0,7/2,(-7/2)],3,2/5,Y), Y =:= 340599/390625, simulate_direct([0,7/2,(-7/2)],3,2/5,Y2), Y2 =:= 340599/390625)).
t(184, sim, (simulate_lifted([0,7/2,(-7/2)],3,1,Y), Y =:= 0, simulate_direct([0,7/2,(-7/2)],3,1,Y2), Y2 =:= 0)).
t(185, sim, (simulate_lifted([0,7/2,(-7/2)],3,3/4,Y), Y =:= 4878489/8388608, simulate_direct([0,7/2,(-7/2)],3,3/4,Y2), Y2 =:= 4878489/8388608)).
t(186, sim, (simulate_lifted([1/2,1,1/3],3,1/2,Y), Y =:= 2113033/559872, simulate_direct([1/2,1,1/3],3,1/2,Y2), Y2 =:= 2113033/559872)).
t(187, sim, (simulate_lifted([1/2,1,1/3],3,(-1/3),Y), Y =:= 318925573/229582512, simulate_direct([1/2,1,1/3],3,(-1/3),Y2), Y2 =:= 318925573/229582512)).
t(188, sim, (simulate_lifted([1/2,1,1/3],3,2/5,Y), Y =:= 44894412901/13668750000, simulate_direct([1/2,1,1/3],3,2/5,Y2), Y2 =:= 44894412901/13668750000)).
t(189, sim, (simulate_lifted([1/2,1,1/3],3,1,Y), Y =:= 277477/34992, simulate_direct([1/2,1,1/3],3,1,Y2), Y2 =:= 277477/34992)).
t(190, sim, (simulate_lifted([1/2,1,1/3],3,3/4,Y), Y =:= 9600193/1769472, simulate_direct([1/2,1,1/3],3,3/4,Y2), Y2 =:= 9600193/1769472)).
t(191, sim, (simulate_lifted([1,2],3,1/2,Y), Y =:= 11, simulate_direct([1,2],3,1/2,Y2), Y2 =:= 11)).
t(192, sim, (simulate_lifted([1,2],3,(-1/3),Y), Y =:= 13/3, simulate_direct([1,2],3,(-1/3),Y2), Y2 =:= 13/3)).
t(193, sim, (simulate_lifted([1,2],3,2/5,Y), Y =:= 51/5, simulate_direct([1,2],3,2/5,Y2), Y2 =:= 51/5)).
t(194, sim, (simulate_lifted([1,2],3,1,Y), Y =:= 15, simulate_direct([1,2],3,1,Y2), Y2 =:= 15)).
t(195, sim, (simulate_lifted([1,2],3,3/4,Y), Y =:= 13, simulate_direct([1,2],3,3/4,Y2), Y2 =:= 13)).
t(196, sim, (simulate_lifted([0,(-3),0,4],2,1/2,Y), Y =:= (-1), simulate_direct([0,(-3),0,4],2,1/2,Y2), Y2 =:= (-1))).
t(197, sim, (simulate_lifted([0,(-3),0,4],2,(-1/3),Y), Y =:= (-1633/19683), simulate_direct([0,(-3),0,4],2,(-1/3),Y2), Y2 =:= (-1633/19683))).
t(198, sim, (simulate_lifted([0,(-3),0,4],2,2/5,Y), Y =:= (-1040878/1953125), simulate_direct([0,(-3),0,4],2,2/5,Y2), Y2 =:= (-1040878/1953125))).
t(199, sim, (simulate_lifted([0,(-3),0,4],2,1,Y), Y =:= 1, simulate_direct([0,(-3),0,4],2,1,Y2), Y2 =:= 1)).
t(200, sim, (simulate_lifted([0,(-3),0,4],2,3/4,Y), Y =:= 999/1024, simulate_direct([0,(-3),0,4],2,3/4,Y2), Y2 =:= 999/1024)).
