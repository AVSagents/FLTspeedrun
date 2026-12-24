/-! Part 2 of the text that `OAI.Calc` reads. -/

namespace ShortFLT.Calc

def part2 : String := "\
brx30$5$0$7$4$6(4/cWYeezyWfalXZdgddeYbgh~WXrZWejwakqkXZrnafzwz10$5$0$7$4$6(4/dWYqsmwZeqk_Xckqc_WW\
aq_mwnfhumwdmqkzYcgt70$5$0$7$4$6(4/bWYW~WXvhmW_ZXnleiXqZmcWYrZp_Xaagt72$j1/$i8#0(1/$u6$J#1$e3#1$p\
7#1#0(2(2(2$tb1#1#0(2(2/ZWYYtmXufeWkXXeZWjYXv30$5$0$7$4$6(4/cWchemvYagejwZchWjyYchmuXrfpuiXqbisWn\
bgxsnvYeZlWWqbismXpbeqnwslisWwy10$5$0$7$4$6(4/bWchmuWrfhuiXqXisWnZgxsmvYeZlnXuZWmnwqXmejwYchmuXrf\
xuiXqbisWnbgxcnvYep70$5$0$7$4$6(4/aWYacknWgluiXYZqcjYpbm_mvYagejxachWjU0$5$0$7$4$6(4/YWYqcWmrnZei\
mXaqkF0$5$0$7$4$6(4/YWYqcWmrndiWXrpdaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$5$0$7$4$6(4/ZWYWejXrpZeWXZg\
dezU0$5$0$7$4$6(4/YWXeluWrbalWWqXkeF0$5$0$7$4$6(4/eWYqcWXZgtkmwuhuezWYgZdXafgtsWYrhq_mwubaWjWnf~W\
owboefzwy10$5$0$7$4$6(4/aWYqkeyWcqcnwndmezXXaqkjYrv30$5$0$7$4$6(4/aWYW~WYuZmejWYgdcjXbglWnwy12$j1\
/$i8#0(1/$u6#1#0(2/ZWYqsmwWaqkmwy12$j1/$i8#0(1/$u6#1#0(2/aWYeejyWeqcnWrdeejYrv30$5$0$7$4$6(4/iWYW\
~WYbgZ~Xarpq_XbrpqckYbm~Wowfuq_owurifjcrzyXqvYgtspwv~WgqvYgt_pwmmxeXwaYp_WwYedWjWqlagF0$5$0$7$4$6\
(4/aWYWdmXrfq_mWrfq_WXrfqcF0$5$0$7$4$6(4/cWYW~WYujmunwubyezWegpejwWeqczZZgxWowagp70$5$0$7$4$6(4/b\
WYeuiXrpZaXzWba~XZvdeezWWgpcYYrlqmnvYgtkF0$5$0$7$4$6(4/ZWXedeXwdmezmubaejWZgpezuqXsuWYpbqkjV0$5$0\
$7$4$6(4/ZWYqkeyWaq_mwXgZumwqbiemvYgtsmwZu32$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$\
sC(2(3#0$vI$1$1$e8(3(4(2/YWYYdWXrbWqzWrbm74$q4/$gM#0(1/$jl1#1(1/$il1#2$sP#2$ix1#2#1(2(2$jN#2$mf1#\
2$tg1#2$om1#2#0(2(2(2(2(3/$hr5#3#2#1#0(4/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/ZWYqsmwWmZeyWXaq_mwz14$j1/\
$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$u6$sl4#3#2#1#0#3$tI\
#3$gI#3#2(2(2$q~1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3(7$ul4#3#2#1#0#3$~F#3#2(2$q~1#\
3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3$ay4#3$tI#3$gI#3#2(2(2#1#0(4(8(2/ZWYusmWsbWmzuqv\
30$5$0$7$4$6(4/ZWYcejXrpZemXYgt70$5$0$7$4$6(4/YYXqkmWrjhamwWjZdWnXghmmwsbcejU0$5$0$7$4$6(4/ZWYeez\
yYcqkezXWmcumYix70$5$0$7$4$6(4/hWYeejyaYW~WYrbwezZrfqckndgZfowrb_ejbhgpfzwvbYfzbigtfzwYnq_owkgZtu\
arrq_nwYpqsowhgdlXYqdmsWwXeZWzaYrqkpwmgt70$5$0$7$4$6(4/cWXetmXrfqejZrphiWWrhhqmwZeqkjnYgtmnwdgtkF\
0$5$0$7$4$6(4/ZWYqkeyZYeduXwbaWmwqXciXYrjx70$5$0$7$4$6(4/aYXqkWXrdqkjnWgdmmwZgtcF0$5$0$7$4$6(4/ZY\
XqkmwYghamwXghejU0$5$0$7$4$6(4/ZWYusmyXYYlWWnfdyWxaw30$5$0$7$4$6(4/YWXedeXvbcWmwrXgqmwZgt70$5$0$7\
$4$6(4/cWYeWzwZeqWzwsXaezXagxcWXrdqejxqv30$5$0$7$4$6(4/cWYeWzwZeqWzwqXaezXagpcWXrdqejwqv30$g2$3$q\
3$p3(3/bYXqkWXqnhanwYgmc_XcelWXwuZgyjXrZdquxXgpkentXqcjZZu30$5$0$7$4$6(4/aWWYdeXZgpezyXWmsmXagtez\
U0$5$0$7$4$6(4/ZWWYdWXrdqkimYcqkmwz10$5$0$7$4$6(4/aWYeezyYcqcnyXWmsmYz10$5$0$7$4$6(4/ZWYa~mmuZWmm\
wqfeezXz10$5$0$7$4$6(4/ZWYYleXZghlWWqbiWnw_10$5$0$7$4$6(4/eWYW~WYrdqejZrnZvWygoW~YZdgdizyacmsmuqZ\
acjWqhymowfgt70$X3$l~3$3$o7(2$w~3$3$qi2(2(2/YWYuceyWYeWF0$g2$3$q3$p3(3/ZWYW~WXXiZlmuWepWeU0$g2$3$\
q3$p3(3/fWYW~WYubuWXxufWfowupefzbighfjyacmsmuqZmcWwfmmfpwhgpcF0$g2$3$q3$p3(3/cWYW~WYbgZ~WYubWfzWe\
gpcWarflWowckqcowy10$g2$3$q3$p3(3/eWYeumwagpc_XaiqkzXYYtckabiymzwrfqmnZshtckbagdiXxagZ~WXqZacjWnf\
puoYrryWoashtcjU0$5$0$7$4$6(4/dWYeejyaguejyeaqWzyagq_Xarftm_XYedWjWqrumF0$5$0$7$4$6(4/dWYeduXwhuW\
_ZbmdnYyhY_mjybeq_WZrfhmnwqZyejwWkqczbdgdnnwqlu70$5$0$7$4$6(4/XWYgdWmXZukF0$5$0$7$4$6(4/ZWWqkWXrj\
ZWmwXYqkixuXaemwYcqszWXghmmwqv30$5$0$7$4$6(4/bWYeezXagpckXZgpenwqbmezuYeqcjyXWmsWmy10$5$0$7$4$6(4\
/YWchemvYeZaWWrZaejwz10$5$0$7$4$6(4/eWYW~WYbgZ~XXaedtnZrpaijyfsWdnXqbmkWwWYpcZZhet70$5$0$7$4$6(4/\
ZWYeejyYcqkuXrndWWwYem70$U/bWYaajXrnpeXXXftckZZYokzXXfpejyYYdWjWqjiWF0$U/ZWYWdWWZgpkmXXft_mmqbqcF\
3$q4/$gM#0(1/$_i1#1$sP#1$ix1#1#0(2(2(2/$jG$t_7#2$_i1#2$v_1#2$yc2#2#1(2(2(2$t~7#2$yc2#2#1(2(2#0(4$\
h~7#2#1#0(3(2/YWWYtmWuZWWzXWv30$U/ZWYeejyYYssmXrpdeiWqZo_WXz12$j1/$i8#0(1/$u6#1#0(2/aWYmsWyacWlmu\
WetmmXqv30$U/ZWYWtWmXfp_WyXWmsmmqfm70$U/aWYalmXudqWkXXYpcWwXftmnU2$kG/$yH#0(1/$eI#1#0(2/cWYWtmmnd\
ZumwagdiyvXgqsnwqndWWwYeqejZdgxcF2$kG/$yH#0(1/$eI#1#0(2/bWYeejyYcqcnXrnxmWyYYmcWwdiqejU0$5$0$7$4$\
6(4/aWYWlmXagdlmuWelWnYrx30$5$0$7$4$6(4/aWYeezyZeWlWWZgpsmXbgt72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#\
0(2(2(2$yG#1#0(2(3/aWYW~WYuhiWkXXYpcmuqdqWF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/a\
WYW~mWuhiWkXXeZeiwbim70$U/cWYeejyXeW~WZuhWX_XnbmkmarZpcmYrZpcoarlm74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#\
2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYaqjXrnpeexZgdakmcoZiXzXnyeex\
rftekYndeezuqZWejwfgq74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2\
(2(2(3/$aB#3#2#1#0(4/XXXedWnqZckmU0$U/YWYadmmqZcejXz10$U/eWYW~WYujiWkackmc_agmpfnZqntWXwZYpsmuqZm\
cWwjum70$U/ZWYqsmWrrZeewYYqsmXrz30$U/XWaoceyXXhWqltXqkeuYWzxzWrfdaiXe~ycjmWz30$U/YWaocuWrnZeWnqXo\
70$U/aWYqsWnqnpmWyXWeejwYgqcXnqv30$U/YWWqkmyWYokmvYaq70$5$0$7$4$6(4/caXqkWXshlejnZeqkjyYfqezwcodW\
Wwabq_WYshtezZz10$5$0$7$4$6(4/ZWYqsmyYXqsuWYgtsuXrx30$5$0$7$4$6(4/cWYqsWyagWdnYvniW_XYedWjWbgpkoY\
rnq70$5$0$7$4$6(4/bWYemjnZgtckXZihanwrhalWWqbueF0$5$0$7$4$6(4/aWYemzyYealWWqbqWXxz10$5$0$7$4$6(4/\
cWYW~WYsbmknydeatmWqXmcYZsdm_nU0$5$0$7$4$6(4/YWXelWXvZeamwqbeymwz10$5$0$7$4$6(4/YWXedWnYghqmwXet7\
0$5$0$7$4$6(4/cWYeejyaaatnYvnme_YYhtmnwvfa_WwYedWjWqraXzYz10$5$0$7$4$6(4/YWXelumqbalWWrbeijXZgt70\
$5$0$7$4$6(4/eWYammwZgxc_YYaiejZrjZdoXZeqkowsnpWnYrnqsjYagqsowsfpWXYbgxejxqnleiXqZmcWweqmkXYqv30$\
5$0$7$4$6(4/bWYeWjyWeqknwaeqejXrjpWnYrdqsjwaemenwXgxcjU0$5$0$7$4$6(4/ZWYa~mmgldlguXezkmwXb_cmWrhp\
keYsb_smwXfusuxZgt72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYYtmmuZWmmwqbiezmy10$5$0$7$4$6(4/cWYqsm\
XrrlenwcYeejwvZWWjYcgukzZz10$5$0$7$4$6(4/bWYac_XaYmckZamheWwWe~mXYsv31$YP/$X3$i4#0(1$c3$i4#0(1$tH\
#0(1(2(2/cWYW~WYujyWkZdmdfXyaYlWjXqZmcWwdgm71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYeejyYcqsWYrnd\
WWwYcqejU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYWlmXuZqezuWgqczYZgtWnwy10$5$0$7$4$6(4/ZWWYtmXufW\
akXnZmcWwacq70$5$0$7$4$6(4/WXXcqjmz10$5$0$7$4$6(4/bWYeWjyacWtnXbeZtmuXeZWzZZu30$5$0$7$4$6(4/bWYis\
mwYodWnvYmxenXrnheWYrfqkiwWkqcjWagxejwdchenU0$5$0$7$4$6(4/YWcheuyWbalWWrdeuiXrdq70$5$0$7$4$6(4/XW\
YcduWvZaWmwqbismmz10$5$0$7$4$6(4/XXXidWWXfZiWV0$5$0$7$4$6(4/YWYqkeyXZidWmZqheWWrfpeuU1$_9/$X3$bd2\
$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#\
0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#\
0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#\
0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1\
(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1\
^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(\
1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(\
1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#\
0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/YWYqcmmrnZeWXrZm71$_9/$g2$h2$B$1$1$C#0(1^#0\
(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a\
2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^\
#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/aWYeejy\
aaiejyXYZWzYYu31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$\
C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^\
#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$\
1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1\
$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$\
B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5\
(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/ZWYWdmXrZiezXYgp70$5$0$7$4$6(4/aWYW~WYuZWWjYYeleXwy10$5$0$7$4$6\
(4/ZWYasmwrXaezuYgp70$5$0$7$4$6(4/cWYqsWyacWtnZunuW_XnbmkWwWeZXnYrv30$5$0$7$4$6(4/bWYe~WYvXgmkmbo\
ZfnyacqsmXrfdWmwqpyejZegt70$5$0$7$4$6(4/ZWXatmWqdalWWqdmeF0$5$0$7$4$6(4/bWYusmyYeuknyXWmsmYsfuWzU\
0$5$0$7$4$6(4/aWYeduXvZWejYbcukjYbaukzU0$5$0$7$4$6(4/ZWYqsmwWbqckWXaq_mwWv30$5$0$7$4$6(4/ZWWYdWXr\
dqkWXrdqcuXrv30$5$0$7$4$6(4/bWYWtmXaeddnYqbwezyYYmcWwZa_ezU0$5$0$7$4$6(4/bWYamjyZYoWzyXhucnydgaqX\
wsnlmeXrfdWjWqnmWjndgt70$5$0$7$4$6(4/bWYamzuudaaXwvZsmjYvlqeeZqjZ~WnYgpkWwWeZXXwYlqkF0$5$0$7$4$6(\
4/bWYamjyXducnycgaaXwsZZtmWqXm_nXqbsezU0$5$0$7$4$6(4/bWYamzuuZkmjYvjqeeYqjdckXXeZWzZZehinwz10$5$0\
$7$4$6(4/ZWXediXzYWiWxrbaaiXaZaejxsflWwWrjhmjwWnpWgXrjlmkuYwbmmwXYpcWwXXhWvWZgxcnU0$5$0$7$4$6(4/d\
WYgzyatpdqmyacatnZvpWX_bdiZf_bejqskqcgtWjYqdmsmuqZmcWwmhydvwykWkXWbhpxnxqxeaowz10$5$0$7$4$6(4/XWX\
edgWrXYjmw_10$5$0$7$4$6(4/XWXedyWrWqceuXgbejV0$5$0$7$4$6(4/YWacezyWYWrmwalt70$5$0$7$4$6(4/dWmYkmg\
XgtsmwvrkccXpbqcnyXdismydmWlomutafXwvnYkmgdgtcowmjWWoqidkwnvYgZtnYqfm_WwYedWjWqXxv~xscrtedpzyjeup\
cWviXrftnoU0$5$0$7$4$6(4/bWqkkoWrndumwXgdW_magtezmagtkeYrnZjuYrh~ejqXhqkzweZsezwulaqiYrnZkmgaiqkj\
uXgXkXWbhpxnxaoqkzuqXdebubWWbhpxlpenwrfZkmgmhWevwyky_marhdcjuYmgmWZrpqcowrZpcyWrm_kWZrnqcowrfZkmg\
mhWevwykycnarlqcowrfZkmgmhWWgsct~cnZrhqknwrZpcyWrWtWWqijk~zXbgtcjuXgXmnwdgZfzwqXdebWcg~ezYrhpcyWr\
WtWmorvzujWfg~ezYrhdcjqmZqonwrpqciZWmabxnpiismwy10$5$0$7$4$6(4/YWYeyjzYXqkmWqbq70$5$0$7$4$6(4/ZWW\
mkmyZYaWzyXWmcnXz10$5$0$7$4$6(4/ZWXatmXvZWWzXYepmeXrft70$5$0$7$4$6(4/aWYusmyYealWWqbqmjYz10$5$0$7\
$4$6(4/ZWYadmWZelWjXYdqczU0$5$0$7$4$6(4/YWqkstygdxpmyXWmsmXz10$5$0$7$4$6(4/ZWYetwvucadidWWWWmmszi\
sptXXlwmWrXaejwYeq_WYrz30$5$0$7$4$6(4/ZWYac_XXodWWwZeakF0$5$0$7$4$6(4/aWYqkeyWcqcnwndmezWZgpmmwrv\
30$5$0$7$4$6(4/ZWcpemyZYqsuWpdqkmwvbcejWqfeejnZgt70$5$0$7$4$6(4/YWXetWnXclezyXWq_WXrbguyXrbqkF0$5\
$0$7$4$6(4/XYXadmmqZcmF0$5$0$7$4$6(4/WdXdW~xXd_kumglxsuxz10$5$0$7$4$6(4/XWYgzzyXb_cmwXZgzjxYldiWx\
Ylt70$5$0$7$4$6(4/XXd_cmyWYkyjwWZu70$5$0$7$4$6(4/XWXelentXqkentfZiuWqb_sF0$5$0$7$4$6(4/XWYgzzyXb_\
cmwXZmsuxXZgzjwYlt70$5$0$7$4$6(4/WdXdW~xXZgzjwYldyuxYhx70$5$0$7$4$6(4/ZWYkyjnrrdyuxYhhumwvZWWjXZe\
qsF0$5$0$7$4$6(4/YXd_cmyWZetuXvbgezWWgpkuntbs_WYrx30$5$0$7$4$6(4/aWYqsmXrZqskWXaqsmXrfqsF0$5$0$7$\
4$6(4/dWYqcWXrdqc_WZgpezWZgtejZrnhWXZrh~ejZegZtmWqXm_WYrlafjU0$5$0$7$4$6(4/cWYqcWXrdqc_YZYqkjZrda\
ejYrndeiWqjmmmwrlqsmXrv30$5$0$7$4$6(4/aWYWlepZgxcnwYodeiWqZwanwshqsmU0$5$0$7$4$6(4/aWYemjyXjoejxY\
ghuWxvZacWwXjsejxZgheF0$5$0$7$4$6(4/ZWYcmzwWgZW_XXbusuxrdq_WyXdusuxagdyWxYltkuXsb_c_mailezmaitkeY\
snleentbqkiwZgqczmYlhenwrZpkentdqezYrjqkjwXb__WZrhdczmYlhenwbgpezwnfdquxYeqkjwYZqejYrfqkjwYZmejYr\
hpkeotXqejZrjqkzuqZoyjWcgxezwnfdiXwYlxezmbepejU0$5$0$7$4$6(4/ZWicejXrpZeepYgx_mwZYukF0$5$0$7$4$6(\
4/ZWYqsmyWYeWexrdq70$5$0$7$4$6(4/bWXelWXXft_WzbiW~XYudeWzXXgp_WWrfpunwcw30$5$0$7$4$6(4/bWYqsmXrpZ\
eWXrdmezYWhpkF0$5$0$7$4$6(4/ZWYmsWyWaaWzXy10$5$0$7$4$6(4/aWYqsmyaYeezyXWmkXYz10$5$0$7$4$6(4/eWXat\
mXrfaluntfq_WYrpZiXzeoWtoYuvqXkdZlqc_ndiqkzndgqkjwacqcjYYgpkmbrZpcmbrZpsYcrtufzU0$5$0$7$4$6(4/YWX\
eluntbalWWrZkyjXrdeezU0$5$0$7$4$6(4/YWXWdWXrXcmmwz10$5$0$7$4$6(4/aWXadeXZgdlWWqheuWYrfxknU0$U/bWY\
W~WYudqW_ZZmleiXqZacjWnfxWYU0$U/YWacejyXb_cmwnZgyzWrfdajXXw35$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#\
0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$bq1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2(2/YW\
WYtmWuZWWzXWv35$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$b\
q1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2(2/ZWYeezwWWsckWXaiezwWv35$~2/$~3#0(1/$bB#1#0(2/$1/\
$vn1#3#2#1#0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$bq1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0\
(5(4(2(2/ZWWYdWXrdqsmXXgtsWmrv30$U/bWYmsmXqnpmuYrnhuWwcims_mmbWzpxYgdkeuYm_vzWrZpkeuYm_vjWrfdaiXe\
~yknwqZYsWqlkpcem_10$5$0$7$4$6(4/bWYusmXrnlWnwZgqk_WWehuWxaiqkF0$5$0$7$4$6(4/bWYaijyZeWlXXulqe_XY\
edWjWqnqeF0$5$0$7$4$6(4/YWXaezyWYeezuWx30$5$0$7$4$6(4/XWWmcWyWYWaF0$5$0$7$4$6(4/aWYeWjyWeqcnWrfee\
jYZgpcF0$U/YWXqkWwXu30$5$0$7$4$6(4/aWYcmjXrZiejwvZgmzXrZgmjmrndWWwYcqezU0$5$0$7$4$6(4/cWYeWzyZeqe\
jybkWtmWqXyejwZeWvnwqx30$5$0$7$4$6(4/dWYqcWXZeqczwvZiejYXgtejwbiyejwvZWWjXZgxuXarft70$5$0$7$4$6(4\
/bWXetmXagqczyXWqsmXrbmeXZrftkF0$5$0$7$4$6(4/cWYqsmXrptemwXndWmZrfhumwcaq_nwqlmenwqx30$5$0$7$4$6(\
4/ZWcheWWYgpkWWYgpcWWrft70$5$0$7$4$6(4/bWXetmXvhumzXvbaejXWgp_WZdit_mYrx30$5$0$7$4$6(4/YWXetmWvZW\
ezXYghmmwz10$5$0$7$4$6(4/aWYemzwZcqkkWXaqkmXrfmejwz10$5$0$7$4$6(4/ZWYismwWaismwsZemjWXgZmmwqhp70$\
5$0$7$4$6(4/bWYeejyYcqcnYbetk_WWeheXZcetkF0$5$0$7$4$6(4/dWYaduXvhuezZvXom_Zggdf_ZeoqcobrfZlXYrdee\
jwXaqcjXWgpsXarlivYwrx30$5$0$7$4$6(4/eWYWtmvYcisWnagxknvYeZlnZegZdYbrZY~mbrfqsmbrfhimbrhdczXhgtej\
wYXefzwnflXnvYglXovYghqowsjlnnvYgp70$5$0$7$4$6(4/YWXedWXpbqcuWYchezU0$5$0$7$4$6(4/aWXetmvYcismyba\
atmWrXmuiXrfxWnvYglenvYgt70$5$0$7$4$6(4/YWYaduWvbcWmwrdemzvYehuiXZcheF0$5$0$7$4$6(4/aWYaduXvZWejX\
bepezXbepezU0$5$0$7$4$6(4/YWYadmWWfheF0$5$0$7$4$6(4/XWXeleotXqcuWYlhyjV0$5$0$7$4$6(4/YWa_suxXgZmu\
xYldejWYldejwqXaezU0$U/YXdYezmqdcezmqfdazmqZo_eWXetkfwz10$U/ZWYeajyZYWlWWqfimewy10$U/bWYeejyaaiez\
yYiatmuXeZWzmqjyeF0$U/ZWacejymbWzZWrXhmgmYgpciXmXgumwrfZsWqlWiezwqZosfXrXhWwdZYokzWrfleewmdWWmWYg\
tkF0$U/bWYW~WYuheWkYdolmWwXeZWzmqjWfF0$U/bWYWtmXvfqmnwvbaWjWqZo_WZdgt70$5$0$7$4$6(4/dWYeejmsbkejx\
ufqumwujyW_aemtmYnrnpmuXrZpseXdgtkiwYZyezwqXyejwbWs70$5$0$7$4$6(4/dWYeejmsbkejxnnpenXrnxuXyfmWlXb\
YhZdXnZgpseXdgtcjnXkqkzuqXyezuqhWiF0$U/cWYeejyXeatnXunyunwujqenwufa_WwYqqcjXdgpkWZrfZeownfheowcgp\
kewfqqcoU0$U/YYXqkewXYaWjwZZqseWrft70$U/fWYW~WYujquWwunqWkbampnobqnxfZycgmcnuqdmsWwXeZWzdhu30$U/e\
WYosuWrpleewYfqkkZZgmckaXnhfYZqnpvoYqntWXwYdqkiwYedWjWqZokpmqbgfzU0$U/WYdoiF0$l1/aWYYtWmufqWkZZeu\
c_XYYpkWwWexeeU0$l1/ZWWclWXudmWkXXYpcmuqZokXmz10$l1/ZWYW~WmudmWkXXeZWzmqdWiF0$5$h1$c5$q5$r5(4/aWY\
W~WYudmWkZWnlmWwXeZWjYWv30$U/XZXqcWWrfpajWXfZmewpbq70$U/dWYW~WYujiWXwujWXkagmpumuqbaczWnfZWzYgelX\
F0$U/aWYW~WmuhiWkXXeZeiwZgmsXU0$U/aWYW~WmuhiWkXXeZeiwbcmsXU0$U/ZWWYtWmufWakXXeZeiwacmkXU0$5$0$7$4\
$6(4/fWYa~WYuhuunwufqekbhoqc_bjohvowjsqkkZbepWzXqbaczWqXm_ndz10$5$0$7$4$6(4/aWXatmXvhmWkXXgZumwnf\
pumwccqkF0$5$0$7$4$6(4/ZWXedenYglezyXWqcenZgpejXrx30$5$0$7$4$6(4/aYXqkmwYcqskWWdmejnXghejx_10$U/f\
WYW~WYuhuWkafmlXZyhiWtYZu~mX_ZcetWjYnfleiwYYpkWwWYpsody10$5$0$7$4$6(4/cWYeejyaYoknwaYo_mwuleWkYbg\
xeewbgZ~WXnfdWjWqpyeewegp70$5$0$7$4$6(4/eWYqcWXZaocnwqhdlmXaaoknwqhdmnwdeZfzyXWmsmXrbyejaqpqkF0$5\
$0$7$4$6(4/dWXaejnYglejxwdqejZXaqsuXrfqszwwfqezXqnqcnYrdm_nmqbqkjyYYmcmuqhyuWnqnaajZrhpkzYcgpWzar\
x30$5$0$7$4$6(4/eWYeWjyaYqejyaYYtWarpq_nwYqq_nwqZWfzarfdmowqXWfzarlqcjWgg~ejweoqsYwcgZfowgepeewdg\
tcF0$5$0$7$4$6(4/bWYW~mWaiZdXZubakmuqXmcXZslm70$5$0$7$4$6(4/ZWYeezyWYeumwsXs70$5$0$7$4$6(4/bWYa~W\
YbgZ~mYcghtmWnfZWzXby30$5$0$7$4$6(4/dWYW~WYbgZtmYdgZtnZeitkoyZamkmuqXmsnYget70$5$0$7$4$6(4/bWYqsm\
yYeqmjyXWeezuqbqmXxrfq70$5$0$7$4$6(4/YWYidWWWbamjV0$5$0$7$4$6(4/WYZYleuYm_vjWrZYsWqlkpcem_12$1/$t\
J$C#0(1(1/$g2$z2#1#0(2$_2#1#0(2$f~3#1#0(2(3/ZWYukWXsfZmWxy10$5$h1$c5$q5$r5(4/aWYeWzyYcmcXntfeyjww\
ZWWjXby32$j1/$i8#0(1/$u6#1#0(2/bWYW~WXuheW_ZcmlmmuqZmcWweim72$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(\
2$tb1#1#0(2(2/aWYemzwXnZemuaaukzWacukjwXv32$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/\
XWWYdmWWv30$l1/cWYeezwZaqcnwbYqcnwqfZeWXrhlWXXrhtWnWrhpcjU0$5$h1$c5$q5$r5(4/YWXedeXwZWejmZaqsF0$5\
$0$7$4$6(4/ZWYeyzuudemuxuZWWjYYYp70$5$0$7$4$6(4/XWYckkWXZakF0$5$0$7$4$6(4/ZWYeyjyZaeyzuuZWWjYYYp7\
0$5$0$7$4$6(4/YWYeyzyWaeyzuXYt70$5$0$7$4$6(4/YWa_kyWvXeeyWYlt70$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y\
6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1\
$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/eWYeejyaaqejyd\
cWfjygcuWjybqqkXZeetckYndacjXqZacjWqrmXF0$g2$3$q3$p3(3/bWacuiXrZwc_XamtmWydaouiXrZwc_XYedWjWnfxWY\
U0$5$0$7$4$6(4/XWYdakWnZaiiU0$5$0$7$4$6(4/bWYeejyacqejyXiqcmXrZpsWZrdqejU0$5$0$7$4$6(4/ZWYqcuyZYe\
ezuuZWeiwWfq70$5$0$7$4$6(4/aWYemjyYcucyWnXdWrxaiZlWWqbWkmumZmwzYsv30$5$h1$c5$q5$r5(4/hWYeWjyaguWj\
yZmaXjyfiiXjyewuXjylYgyjyeYwyjykYsyjymYoyjykYkyjypYYtoaqnm_XwcetWjYqdmsWwXeZWzbmZacyWqkp70$5$h1$c\
5$q5$r5(4/XWYYdWmXedaF0$5$0$7$4$6(4/XWiYdmWXf~aF0$5$0$7$4$6(4/YWWdeiuXezkWxubWkmumZmwzmYlxs_WnXmk\
entbu70$5$0$7$4$6(4/mWYWkmumZmwzmYlx_yWYgpckXaWdeiuXezkentjlcmYrfZ~XamZacyWqkdquxsdteowqnlXZuXYZk\
WgtZgyjxpdqfjwurmXyWnXdWrxXb_szva_qcjykgWkmumZmwzmYlx_iXngpc_fhWdeiuXezkentjlsXgrfZdbhvlkXyWnXdWr\
xXb_szvWuqcjuXYZkWgtZgyjxpZefjwmZacyWqkdquxsdhWrwqXdeiuXezkentjl_WfrfZkmumZmwzmYlx_iYpgpcyWnXdWrx\
Xb_szvb_qcjuXYZkWgtZgyjxpjugjwwna_nuqjaczYnfpeiwZYpsmuqZmcWwdnv70$5$0$7$4$6(4/WmZyayWqkZayWnXdWrx\
Xb_szU0$5$0$7$4$6(4/WdX_qF0$5$0$7$4$6(4/XWa_suyYXqkWoz10$5$0$7$4$6(4/YWYackmXqdWWwZWw70$5$0$7$4$6\
(4/YWYdmkWYYdmF0$5$0$7$4$6(4/bWWYtmmufeWkZdguckabmpeyXqbaczWqXmcomy10$5$h1$c5$q5$r5(4/XWYgckWWZmk\
eU0$5$0$7$4$6(4/eWYemjyagumjyeaWtYZuXsWYxcousjzaYlWjXnfdWjWqvinF0$5$0$7$4$6(4/eWYackXZeuckXcYws_Z\
XjZfiygsaXjyaYlWjXqZmcWwWvinjadixsF0$5$0$7$4$6(4/ZWWYlWXZeZduXvhaa_mmbWzpxZgdaiXe~ysmwnfdaiXe~ykm\
wqZYsWqlkZezuqZYsWqlkpcem_10$5$0$7$4$6(4/cWYW~WXaeZlnmulaakmco~mowXnhvYZrnZaoyXXhWwdtlqkeuYm_vjZr\
ZpkeuYm_vzYrZpkeuYm_vjYZgtkiwXXhWwdtleezwnfdaiXe~ykmXrhpkeuYm_vjXWgtczmmbWzpxqXYqF0$5$0$7$4$6(4/X\
WWaajxXZp70$5$0$7$4$6(4/YWYokmwXnZeWXrZwsmuy10$5$0$7$4$6(4/YWYYtmWnndWmuqZc_WU0$l1/aYXqkmwYglejnW\
ghemXrhtcF0$l1/cYXqcmwXehqmwWghymwZgps_YXnpuiXZhismwqlWdYnYhismwcdismwqjkezYrjtcknbgZXzauZYsWwdkp\
ezmmbWzpxZgpkeuYykvjXrfdaiXuz_kmwqZYsWqlkZezuqZYsWqlkpcem_10$l1/cYXqkmwYbqsmwqbcezWrdmk_YXnhuiXZf\
ismwqlWdYnYdismwcfismwqjoezXrjtckndgZXzauZYsWwdkpezmmbWzpxZgdczmmbuzoxYgdczmmbWtxxXgdczmmbWzpxWgp\
keuYm_vjwWXw70$U/XWYglmmuZYsWqlkdejuYk_XiXe~ycmwqZYsWqlkpsWmz10$U/XXXelmmuZYsWqlkdejuYo_XiXe~ycmw\
qZYsWqlkpsWmz12$j1/$i8#0(1/$u6#1#0(2/ZWWskWyZWYlmuWYp_WYy12$j1/$i8#0(1/$u6#1#0(2/YWWYtWmqZWlWWqdW\
aF2$j1/$i8#0(1/$u6#1#0(2/bWYW~WmuhuW_Xcgmc_XYYpkmuqXacjaWftWF2$j1/$i8#0(1/$u6#1#0(2/aWYW~WYXeZlnX\
qXYtmWqXmkXmy12$j1/$i8#0(1/$u6#1#0(2/aWYqsWyXaqcXwWndeiWqfqWjmy10$l1/YWYedeXwZWWjnqbimzX_10$l1/gW\
YdmmXrftsmXrXmumwqhpsWYrhuezZrhpcmubiqcowrbiezYfgtcjXagluiXZftcjyWiyeowXglWnwggx_mYrlqcowqhhemwZd\
qknwqv30$l1/fWYeumwqhZWnYrhZ~mZXeqczwZgWfzarhZlmuWexmmZrpefjYrjtsmXrnmejxy10$l1/gZXqkWXZgpenwWgxk\
zwZXqsWZrlWejxrnZfyZpbiimvYgpkzZekq_uXrZqczwqnasmwdaqmnwdgleowagx_mWrhqsowqhtcjyXWm_mardWnnZrnqcX\
brhqsjYYgxezbrft_eXrfqejZdghejxrjtcF0$l1/gWYeeznZgZejwrXmeXZrbq_mZrnqszXWgtezarftkjyaYluiXZZismwq\
hlWnXrbaejxrfpeyYrdqWnarjyezWrjtkjwuZWWjZbgxWnYgg~WowYgxkjXdmqcnwboqsowsheezZrtqczwqhp70$l1/gWYee\
zXrfqejZrjpunwXgZfjwrpiejwZfq_nwqXammwZgpenwcgxcnZrZqcowqht_eWaiqkWXrlqszwacqczadgxkjWaiqkWXrlqsz\
wrfZeWXrdqcnYrjqsjYdgdejarftkoXrflanwdgpkoXrdoezZrft_eWaiqkWXrlqszwacqczadgxkjYZgdvnwshpc_WgchuuY\
pbqczwXYeezwutismncchejwbchuuapbqczwhchueZpbqcjXrnheWwWelumwagqsnwdmqkowslefjYrtqczvYc_eowagqsows\
dhejwrdiejYrv32$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/aWYeejyacqkeyXgqcmXrftmmwZu30$U/XWaoceWXft70$U/YWYo\
kewXYokkWYfdmmU0$U/YWYaajzYYidmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$U/YWYatmWwZYsWqlkdezmmbWzpxWgpk\
euYm_vjwWXw70$U/YWWYdWWYgdczWXaqcF0$U/ZWWYteXrdidWnZghWjYXfZleuYWzxjXrZYsWe~kdejwXXhWqltXqkiwXXhW\
wdtfZaeV0$U/ZWYYteXrdidWnZghWjYXfZleuYm_vjXrZYsWqlkdejwXXhWwdtXqkiwXXhWwdtfZaeV0$U/WXZoseU0$U/WYZ\
o_eU0$U/WXbo_eU0$U/aWYetmXvfqWkXXeZWzmqdumF0$U/aWYe~mWvfqWzXuZYsWqlkhezmmbWzpxXgpkeuYm_vjWrZpciXd\
~WsWqlkxejwXXhWwdtfZqXV0$U/bWYokWyYcmcXyceaajXqrheWwWedazZcy30$U/bWYokWyZeaazWqrxumYqppWeydYosnya\
cmkentfeezwqZgyzWYgtczmYlZmmwrfdquxZaqkjwXf~eYV0$U/bWWYtmmqdadnXXfhWjzckmWzymbazZuYm_vzXrZYsWqlkh\
ejwmbazZuYm_vzWrfZXzXWgpsWWrfdWmwqZYsWqlkpsnZ_10$U/bWYe~WYXfd~WYcedtmWqXmkewZkaajZqz30$U/YWYmkmzW\
YYsWqlkZezmmbWzpxXgpkeuYm_vjwWXw70$5$0$7$4$6(4/XWYgzzyXj_cmwmZidyWylpkWptZs70$5$0$7$4$6(4/ZWYuyzy\
XchumvYmhuiXYohemuqXmknvYeuyzU0$5$0$7$4$6(4/YWYuyzyWZa~WptZctmWrXaejwZchumU0$5$0$7$4$6(4/ZWcheWpt\
pZqWzaclWnvaoluiXpbiuiXvjismvYYouiXqdhW_nagdquxZgpsWwXeZWzZpdaqXw_10$U/WYdgquwz10$5$0$7$4$6(4/YWc\
heWptphmvxXpdmmvYgZmmvYgpsmvYchmmvYw30$5$0$7$4$6(4/YWcheuWpbmckWWYqkmwqXeejXrfduiXpbaqmvYelsWU0$5\
$0$7$4$6(4/YWXedWXXjdejXXgt70$5$0$7$4$6(4/eWXetmXsfqejZrb_eexXgtczyYZqcWwZguezarfhaYXrhxcnYcg~ejw\
biqkowqx30$5$0$7$4$6(4/eWYwkmwWYqk_XagtezWXjhejxckuk_WWeZXnYrjqcjYbgdfjwdeqezarfhumwqx30$5$0$7$4$\
6(4/aYXqkmwYbq_mwsbcejnZgxsjnWgdejnXgxsuXrbgezXrjpcF0$5$0$7$4$6(4/dWYeuWxagtmnwqhZdmuZeusmwbghmnw\
dgpkWU0$U/XYXaleuYm_vjWrXlul_XWlWm_XkdemwXgtczmmbWq~xWWqkjwXXlWm_XkZemvYgtczmmbWzpxqXcuyX_10$U/YW\
acuyXrZoskWXfdmeXpdqkF0$U/XWXi_WzXXhWwdtXqciXl_XsWqlkdemwXgtczmmbWzpxqXgimvZgx70$U/eWacuyXrbqkkYb\
m~muXpdqcowubouyXrhqseYpdqkowvtWnkbiodnXyXXhWwdtjqkeuYm_vzYrZpkeuYm_vjYrZpkeuYm_vzXrfdaiXe~ysmwqZ\
YsWqlkdejwXXhWwdtXqczmmbWzpxqXYqF0$U/XYXismwWnhimyXXlWm_XkdezmmbWzpxWgpkeuYWw~jWWgtczmmbWzpxqXYqF\
0$U/XWaYuiXrhhamvZgp70$5$0$7$4$6(4/fWYeejxXaqkjWWhZdnWYgqsjXbgtsuxcchWjyeaiWnwsdmezwYldviXqnlWnZr\
jpunwrXkejyfchWpvYmdquxagd_WwYYpkentZqcjWqvisWwesukpvYw30$5$0$7$4$6(4/ZWWYdWXrdqcmXrdqkmwnfhumWrj\
lemwrbWijU0$5$0$7$4$6(4/aWYeejxWWammwsjtsuxZchWjWXaqszWYgtsuxZchWjU0$5$0$7$4$6(4/ZWYeejxWWuckWYgl\
ezWYcqsjXZgtcuWrv30$5$0$7$4$6(4/aWYeejxWWuckWnfammXrjxcXU0$5$0$7$4$6(4/kWYW~mWaeZtnZsnqkovYmqk_bi\
a_kjbpbafjwhwufjntrismdrftc_YdepfZnthZfYxggpckfdotWXwZehWzWqXm_admYrsuxjchmqwqht70$5$0$7$4$6(4/cW\
chemwWchmmwZgZdmXbiqsuxrZisWXrfleXZrb_kmvYeqczwy10$5$0$7$4$6(4/eWYemuxrnpenwcmlWXnthtmnwqdmmuxrna\
njZrfZtmWnfZWzXeepeXnthdnYxdgpcF0$5$0$7$4$6(4/dWYemjyaYWlWZrXuejwdmeyzwbiqczZea_kzXaixejwy10$5$0$\
7$4$6(4/jWYeyjxYbqczXYlpeXxcgpkkXeghyzYci~ejwYmqsuxfqu_owqnleowYltnZxegp_marb_sobsvqcjyYYmcmuqdmm\
uxsbsejwca_spdspqczU0$5$0$7$4$6(4/aWYqsmwWYq_mmqhZdmuXYeezXrjdeWXrfqkWXrfxcF3$~2/$~3#0(1/$bB#1#0(\
2/$g2#2#1$nD#2#1#0(3(3/ZWYisWyZcheWyXWmcnvYcisWU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWYYt\
mWnndWmuqZc_WU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWchemvYmZeiXpbauiXy13$~2/$~3#0(1/$bB#1\
#0(2/$g2#2#1$nD#2#1#0(3(3/aWchemvYYZ~mvYeeezvYmtuiXZchezmndismwubakWwWetuiXZchWF3$~2/$~3#0(1/$bB#\
1#0(2/$g2#2#1$nD#2#1#0(3(3/YWcpemvamZemvYchmmvYchWF0$5$0$7$4$6(4/cXXqkuWrZgejwqZcezmZgpczmYhdanwX\
ZqczwXhqcjxXbskeYrhdinwqZYezmYgpkuXrfxcjmy10$5$0$7$4$6(4/YZZckjWXidqjmWjxczoWipkmmsfZaF0$5$0$7$4$\
6(4/YWYWdmuXfhemmqx30$5$0$7$4$6(4/bWYeejyagiejyZeqsXYrZokkXXYpcWwZiaazU0$5$0$7$4$6(4/bWYwkmwXnZqW\
zaYosmycgyWjyZaaejwWgqczZbgZfnwXft70$U/eWYW~WYujyW_aZgmc_YhmlfYybYpeiwZeheiwXYpcWwjom_YU0$5$0$7$4\
$6(4/gWYWtmXagZtnZegZtoXdeZdpbvzqf_YaelWjXqZmcWwlmafzbigpkF0$5$0$7$4$6(4/ZWYeejyWbiezyXYZWjmYw30$\
5$0$7$4$6(4/XXXadWmXYwkF0$5$0$7$4$6(4/dWYW~WYubmmXwuXYfowaid~WXnfdeiwWeZfYbrlukF0$5$0$7$4$6(4/bWX\
alWXZgpmjyZiWtmWqXqejwWlqejZsx30$5$0$7$4$6(4/hWYeejyXeqmnwqptmnZrfleeaspqcYbrftsnbrvqczyYYdWjWqfq\
ejYXpusowfsqczwduqkpwqx30$5$0$7$4$6(4/kWYqsWyaYqejyXbu_nwemhfuXstqc_cgimckdWndqXxhymkzmciZgqwrp~W\
obqh~eqfrhdlrdheddoudexeiwbepWzXnfhWzWqXmsrfXpucrwfgrczwz10$5$0$7$4$6(4/bWYmsmXrpZinyXWqsXXZetsXY\
bgtkF0$5$0$7$4$6(4/XWYskewWYocF0$5$0$7$4$6(4/aWYeejyaYW~WYrZoejyYYmcWwcgm70$5$0$7$4$6(4/aWYWtmXuf\
aakXcgdmnwqXuejwZiqkeZrv30$5$0$7$4$6(4/fWYeejyagW~XafgZ~YZurifzYcgdlYbuhacXwZehWzWqXmsZZz17$~2/$~\
3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$Yq1$B$1$1$C#0(1^$~4#6#5#4#3(4\
(3$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4\
#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#\
0(3(6(3$wf1$B$1$1$C#0(1^$~4#6#5#4#3(4(3$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$y\
R#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4\
#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(3(2/YWYaijyWYeWF0$5$0$7$4$6(4/XeZZejrWgZkWfnXqcjxWv30$\
5$0$7$4$6(4/amly~dnhuuepmnhZmwviYismwsZpcyZWWqubiiqbiWxrfheexqXemzXsflmwvhYismwsfZ_XWWbkXZZjWciWx\
XZukjxrfZaF0$5$0$7$4$6(4/YWXucvWrZYejxqbgamwXXqsuWrfxkjwWv30$g2$3$q3$p3(3/YXZZmzmXgZmzmXgxkexy10$\
5$0$7$4$6(4/XgZckjrWgZqjwgZYmzwqXo70$5$0$7$4$6(4/YXf_cmyXagezyXaYejwXf_cjXadqkF0$5$0$7$4$6(4/YWYa\
kkmYqdWWwYWs70$5$0$7$4$6(4/WfXcrF0$5$0$7$4$6(4/XWXeluqtXqcuWflx70$5$0$7$4$6(4/YWXadeXwZeamwqXgmuX\
rfx70$5$0$7$4$6(4/XfXazzwWu30$5$0$7$4$6(4/ZfXqkWyWcmimwqfcejwZYacjXqv30$5$0$7$4$6(4/bWYeejyagWtuW\
cgtseWYgtcjZYbqezwqjumuXrfqkjwy10$5$0$7$4$6(4/gWYeezwWYimeYrhqczwrp~mnweoqkkXZgeqnwdgpkzwYtqcjXZg\
tejadgpckXXeZWzXagqkjnigp_WYrjqsobrft70$5$0$7$4$6(4/aWYeezwZoZmmXrZqcnU0$5$0$7$4$6(4/eWYemuXrfqcz\
wrbsemwcyocvZrftcnwrfZemwYgZemwYdqkjnbYqsXtqf_ejwrhpcnwqv30$5$0$7$4$6(4/XaXqcvxWu30$5$0$7$4$6(4/a\
YXaejXZgpkjWYeduWwrjZmWxXcukjU0$5$0$7$4$6(4/iWYusmXagtmXxrflWnwXgxszZXdmejxegp_WYrpqcjXWipkuXagxs\
oWqhp_WYrrumzYqhpcjbhilvXwXdmejxegp_WYrpqcjwsXo70$5$0$7$4$6(4/bWYWduXvheueZrfdtmWrZWejwcgqcnndgpk\
nwz10$5$0$7$4$6(4/bWacmWntflmuxsfmkzyXb_cmwXa_smXYlpcXntjtWzU0$5$0$7$4$6(4/ZWYaejyXdmsmvYodeiWqZo\
WjXz10$5$0$7$4$6(4/dWYYtmXuheuWwulqW_admhvoybYpeiwZYpsWwXYpcWwXrmcpU0$5$0$7$4$6(4/aWYYtmWZeZlnXub\
aWjWqjaiXwy10$5$0$7$4$6(4/ZWYYtmWZeZlWWqdaaXwy10$5$0$7$4$6(4/YWchWmWqdhekWXZisWwXZeWzvYet70$5$0$7\
$4$6(4/YWXadeXvbisWnXWqkjwZchuWXqdheF0$5$0$7$4$6(4/bWYeezwZgpWkWXaiWnwrhtWF0$5$0$7$4$6(4/aWYeejya\
cqsmXrndeiWqhmejXy10$5$0$7$4$6(4/cWYisWXpbq_mwrfqejyWYeumwpbmezwbiqcF0$5$0$7$4$6(4/dWYeqmwrdqkjYY\
gZtWZpbWdovYaoejyYYiezarpqsnwnfZumwcgpejwZmismapbqsnwrlqejU0$5$0$7$4$6(4/dWYeyjXZehyjxaetkWnagdqj\
wYiZtXXYl~muxsnZXnYqnhemXrfdquxWcqkzuqdWvXwrfeynwXjpkXxy10$5$0$7$4$6(4/bWaYtmmuZgyzWrZdquxWaqkzuq\
ZgyzWagtczmYldenwrZpkWZrfhWXnthiWjntjxWzwaawezmsftmjU0$5$0$7$4$6(4/eWYeezXrboezwbgtsWYrn~WYYrndvW\
YrnhmuWZg~ejarhpseWZg~ejarjqkjwZoeynwrnqkzYdgp70$5$0$7$4$6(4/dWacejyZeqkeyYiqkeyYiqknweg~ezarZdWo\
wdgdfzXrfZWowfgpsnYeg~ejnfgtcnwrnafjU0$5$0$7$4$6(4/eWYW~WYbiq_nwrntmnZrnqkjnfgxunwegtckYbmlmWwXeZ\
WjYYtqcoarrqkjU0$U/dWYW~WYujquWwunquWwuraXkYZeheiwXeZWzbfu30$5$0$7$4$6(4/aYXamzwYZqkumrZgezwXZsku\
XrhpsjwYWuczXWipceU0$5$0$7$4$6(4/bWYe~mWvhumjYvbaWjWqjyWXwz10$U/ZWacejyWcqkinZghezXXgp70$5$0$7$4$\
6(4/ZWYqsWyXaqsuyXYZWjYYx30$U/cWYeejyaYW~WYrjaazZXftckXXeZWzmqjyeeweYokzU0$U/bWYaejyZemejybgq_mXr\
p~enyZYhWzWqXmkeweeq70$l1/ZWYclWXufiWkXXYpcWwXfteuU0$U/aWecejXqnpeWyXWmkXoZgpWjU0$U/caXqkWwabq_Ww\
uheW_Zbm~WYyXf__mwXf_smwqZoyzWrZpkeotXqkiwaim70$U/ZYXqkmyYcedXXxZaaiXm_zsmwXXhWwdtZqczmmbWzpxWgpk\
euYWzxjYrfdaiXe~ycjmWz30$U/bWYemWXqbokjwXfdazwZYemWXqbokjwXfdazwudiuWwYftcXXZciWjnqhpkewXftczmqhe\
lWWqbocXYaehazwYcmWXYqbokjwXfdazwqZosnU0$5$0$7$4$6(4/cWYqsmXrfpWnwbgqczwaYqknXrfZWnwYgqczwbYqkiYZ\
gpcmYrZhWnwqhpcF0$5$0$7$4$6(4/bWYW~WYYgZtnmbilejyYYdWjWqhyWzXy10$5$0$7$4$6(4/aWYeejyacWlWWZgdcjXb\
cqcF0$5$0$7$4$6(4/bWYW~mWufqmXwvbakmuqXmcXZdet70$5$0$7$4$6(4/ZWchemvYoleuyXWqkeYsbismwXfu_mvYgt70\
$U/bWYeejyaYWdXZubaWjWagpsnZagp70$5$0$7$4$6(4/dWYeejyaYWtnZrjmejyagq_nYrnhvXyacmsmuqZmcWwhoefjU0$\
g2$3$q3$p3(3/ZWYWluuZgdsmunndeiWqZccnwnbm70$g2$3$q3$p3(3/XXZZejWnv30$g2$3$q3$p3(3/cWacejXrnpeWyck\
W~XZsXY~WXqZacjWqpeinwcgp70$5$0$7$4$6(4/YWWcezyWYWiF0$5$0$7$4$6(4/aWXetmXXiZlnXubaWjWqjqeF0$5$0$7\
$4$6(4/bWYW~WYbiZtmYciZtmuXYpcWwagm70$5$0$7$4$6(4/bWYqsWyXaqcnYrpdeiWqfqmnwz12$ZC/$mK#0(1/$xF#1#0\
(2/YWYu_iXWchmeWrZqszWpbmcF0$U/dWYW~WYufeW_ZemhXYygmWlXYnflWjXqZmcWwikm70$5$0$7$4$6(4/ZWYaejXYgpc\
kWnbisWwZchemU0$g2$3$q3$p3(3/cWYWlmXagtmnwsndeiWqdmenwckqsjU0$g2$3$q3$p3(3/fWYW~WYbgZ~XaurivnwunW\
fzmnnpuowZuqcjXbgpkWarpqcjWjgZfjwggqcpZrflnnwjmqsjU0$g2$3$q3$p3(3/aWYW~WYuZgyzWrZgyjWrfhWXwYltuWw\
Ylp70$g2$3$q3$p3(3/ZWYWlentXq_mWqb__WXqb_cF0$5$0$7$4$6(4/fWYeezXagpckZXmtmnwbmafzwufqejYhqqkywude\
WzWqXmkoZgglfzYiglfjxy10$g2$3$q3$p3(3/bWYYtmXagZ~WXuhyezmudeeiwXeZeiwckqsXarv30$g2$3$q3$p3(3/bWYe\
ejwZmtumwYcqc_WWehmXYrftWF0$g2$3$q3$p3(3/ZWYYtmXrZcijyXWacjXZeqcF0$g2$3$q3$p3(3/YWYYtmmuZWmmwqbie\
zmXhp70$g2$3$q3$p3(3/YWWYdWWYgdczWXaqcF0$g2$3$q3$p3(3/YWWYdWWYgdczWYYqcF0$g2$3$q3$p3(3/aWYW~WYuZm\
ezuWcqkiwbcqcXXrv30$5$0$7$4$6(4/ZWXatmWvXke_YaoteiZvfiezXYgpkWWrf~uiXbcheF0$g2$3$q3$p3(3/YWYWlent\
XqkiXXihyjmy10$5$0$7$4$6(4/YWWgtWmwZWejmZaqsF0$5$0$7$4$6(4/YWWgdeXwZWezXYgZqF2$j1/$i8#0(1/$u6#1#0\
(2/aWWYtmXuheuWwubaWjWqjqWF2$q4/$gM#0(1/$jG#1#0(2/aWWYlWXZgZdnYubaeiwWeqkiwaiqceU0$5$0$7$4$6(4/aY\
XqkmwWZqckmZaismwaedlmuWeZanXZgtseXrdqczYqx30$5$0$7$4$6(4/dWXammwrZeezwYdqkWXrhpcXwvbwejXrboejXZg\
tckaZcqkjXZeqkzXagtckXXYpcmuqXcXXYrhhaowagp_Xwz10$5$0$7$4$6(4/aWchemwXaqc_WagdaknXgqkjnWaq_mwrZps\
eXrdqseYrdqezwy10$5$0$7$4$6(4/ZWYisWyWcqkiXpbiezXXgp70$5$0$7$4$6(4/dWYW~WYujyezmufaviXrlismwfchmn\
wudefjbrbefjbrpqkownfdmowggdfjarhqkiwWoqkowqZefjbrhqkiwaqefzwcqafzwgoqkjU0$5$0$7$4$6(4/aWYisWXrnZ\
Wnwagd_WYpbqsmvYgpuiXXgp70$5$0$7$4$6(4/dWWclWnYglsWoZgpejxufuWkZemhfXyXf_cnwXf__mwnfhWowqZafjwWiq\
cjZhgdnowz10$l1/ZWYmsWwWamkWwy10$l1/ZWYqsWyWYleWXrv30$l1/YWYqcuWrrZeewXaqceV0$U/aWYYtmXufqeewubak\
WwWepmnXqv30$U/aWWYtmXufqWkXnZmcWwaiiWjU0$l1/XWYZqjWnv30$l1/ZWYaczWYedeiwvXaazWYYp_mU2$j1/$i8#0(1\
/$u6#1#0(2/ZXXakmwqbqkexWnZeuWnbqczXrZo72$j1/$i8#0(1/$u6#1#0(2/ZXXaezuqbqkexWnZeuWnbqczXrZwceU2$j\
1/$i8#0(1/$u6#1#0(2/aXXaezuqbqkexXXaejxZgdqzmWYqkiwZaukjxy12$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/eWYWtm\
XagZtWZdgZlnarlefzarnZvYbrhZfowufiWjXnfdWjWqlifzZegp72$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/aWYqsWyWeqcn\
WYgtcnXrv30$5$0$7$4$6(4/YWYac_WWndWmuqdWaF0$U/cWYW~WnYgZlXXulimXwupWXknagleiwYedWjWqryWF2$tm1/$zt\
1#0(1/$_a2#1#0(2/eWYWtmXuhuezZrhyejyfqWtXbuvWfowggZlXYqdmsWwXeZWjZfsqcF2$tm1/$zt1#0(1/$_a2#1#0(2/\
ZWYYdWXrdqsmWrdqsmXrv32$tm1/$zt1#0(1/$_a2#1#0(2/aWYWdmXrfq_mWrfq_WXrfqcF2$tm1/$zt1#0(1/$_a2#1#0(2\
/ZWWYdWXrdqsmWrdqceU2$kG/$yH#0(1/$eI#1#0(2/aWYeejyYcqcXyXWmsmYy12$kG/$yH#0(1/$eI#1#0(2/dWYW~WYbgZ\
~WYunafjZdgZ~WXqZmcmuqfanowy10$5$0$7$4$6(4/ZWYeejyYcqsmmrndWWwYcm70$5$0$7$4$6(4/ZWYmsWyWaieWxy10$\
U/YWWYtWmuZWWzXYeZaF0$U/ZWWYtWWZgpkewXcqsmU0$U/YWWYdWXqbokWXXft70$U/ZWYqsmWrpZeewYYqsmXrx30$5$0$7\
$4$6(4/aWYeejXqppmmmqndWWYrZpsmYagt70$U/YWYokmWrZaejWqx30$U/YWYaazWXftskWXfdmWXrbmsWwz10$U/bWYW~W\
YudmeewujyW_XYedWjWqfWfewy10$U/ZWWYtmWZeZlmuWYpcnXy10$U/ZWYokmmqbaazwuXasmXrdmsWwXu30$U/YWYidWWXf\
deewYYosF0$U/YWWYlWXXfZlWWnfleewWv30$U/aWYW~WXubqWkXnZmcWwbim70$5$0$7$4$6(4/cWYeumwqntmXxYcmejwvZ\
acWwckusmU0$5$0$7$4$6(4/aWYokmwXndeewZeukzWXfpmWwaitc_WWeheewagukzmy10$5$0$7$4$6(4/dWYW~WYXeZtXYu\
fWX_XYedWjWqbefjwXqqcjWggp_WbrfhfewekukjbXf~eYwditcF0$5$0$7$4$6(4/bWYusmyXfqkuYrpdWWwYgm_WxaYwejw\
z10$5$0$7$4$6(4/aWYmsmwXnZaXzWfe~WYqZosnwXnlmmwnZeejwXWqczmdgdqnwz10$5$0$7$4$6(4/YWYaazyWYeeewz10\
$5$0$7$4$6(4/eWYammwZgxc_YYaiejZrjZdoXZeqkowsnpWXwagqsXbqhxcXYbgZfjxudeeiwXeZWjYgeZXF0$5$0$7$4$6(\
4/cWYmsmXqnpenwXndunwcgdcmZrZp_nZqluejXZetszZdiqcnwsv30$5$0$7$4$6(4/bWYeWjyYeWdXZubaWjWqduuXwy10$\
5$0$7$4$6(4/aWWYtWmufqejmbgZtmuXeZWjYZguejxy10$5$0$7$4$6(4/dWYeuWxrntmmXaimszwunyezXdgZtmuXeZWzZZ\
oWfjxy10$5$0$7$4$6(4/kWYeejyaguejyeoemjyhuumjykqWdqcuhacnuqdmsWwXeZWzbeehwawrXbYjwharkZwecr_Zwqbz\
mjartioYxrfpcF0$5$0$7$4$6(4/aYXqkWXZexkjnWgduWXqjtcF0$5$0$7$4$6(4/bWYeWzyWYmenwsbmenwsdmkF0$5$0$7\
$4$6(4/dWYW~WYbgZ~XXbiqsjyfeqmjyZYheiwXYpcWwgom70$5$0$7$4$6(4/bWYW~WYYiZtXYubaWjWqluuWxy10$5$0$7$\
4$6(4/dWYa~WYnnpmXyamaXjygmWdnXqbaczWqXmkXaqrq70$5$0$7$4$6(4/ZYXscWwXaqsjWXaqsjU0$5$0$7$4$6(4/cWY\
W~WYudqW_ZemdnXyaYlWjXnfdWjWqpqWF0$5$0$7$4$6(4/ZWYW~WmudWakXXYpcWwZgq70$5$0$7$4$6(4/YWXelentXqsWX\
Xa_cjV0$5$0$7$4$6(4/cWYeyjXsdamuxqfpenwqpZemXqfqmnwqbmkF0$5$0$7$4$6(4/gWYeqmwZgpWjnbgxejwrbsezZrj\
paowsnhmuXrfqkXwYjq_nwqhhqnwegxcvarjhf_WWehuoU0$5$0$7$4$6(4/gYXqkmwYghyiXXllejxaiZmeXbitkmwcihynw\
egxkjnfgZfjwvXameXrjq_XwYpqcowqhhiowggxcfYrjteF0$5$0$7$4$6(4/lWYatmXYfqmzwcg~mjnegdfjxrbgfzarfZdp\
cudqvZxu~aonwfg~ezepbayjfrjZtanuhmWzXnfheiwXYpcWartqkownfZWrwpgpseWqgtcjneglfzarbksmmtfrsjfsneiYb\
shlfjcsbsfjdrjtsudrzqczU0$5$0$7$4$6(4/cWYqsmyXeemzwXguezwvZWWjXbgpmzZYiqkzU0$5$0$7$4$6(4/bWYqsWya\
gWtWZnnheWYrZpcWYrZpsnuagtWF0$5$0$7$4$6(4/ZWYicWXrrZemX_10$5$0$7$4$6(4/aWacmmwrbcumwrjtcWnXaimzwr\
hp70$5$0$7$4$6(4/cWYqsmXrpdenwXiqckXdghumwvbaWjWqdyezYcgt70$5$0$7$4$6(4/dWYqsmXrpZimyccedoXuraXkY\
ZaqczWfgpcmarfdvowdmqkF0$5$0$7$4$6(4/aWYqcWmrnZyWYrpdWWwYcqcnYrx30$5$0$7$4$6(4/YWXetmmvZWezXYgheF\
0$5$0$7$4$6(4/aWXetmXvbqekmbqlmmwXWqczYagxunwz13$~2/$~3#0(1/$1/$X3$mz3#2#1#0(3$qZ2#2#1#0(3(2/ZWYq\
cuWrnleWXrndWWwaWo73$~2/$~3#0(1/$1/$X3$mz3#2#1#0(3$qZ2#2#1#0(3(2/YWWYdWXrZeejmYgp70$5$0$7$4$6(4/b\
WWYtmXvhmuWxuluW_XYedeiwWYpcXaz10$5$0$7$4$6(4/dWYemjyaguWzyZeumjxeoheWwWexWYxfcukF0$5$0$7$4$6(4/a\
WYeWjxZoZeWXsdmWzU0$5$0$7$4$6(4/aWYqcWXrpZWnWYgpkmXrjpeF0$5$0$7$4$6(4/aWWYdeXvfqekXXeZWzXaixeXxz1\
0$5$0$7$4$6(4/ZWXadWXZihumWsjt73$j1/$X9#0(1/$1/$u6$Wf5#2#1#0(3$ng5#2#1#0(3(2/ZWYeejyYcqcuXrndWWwY\
Wo73$j1/$X9#0(1/$1/$u6$Wf5#2#1#0(3$ng5#2#1#0(3(2/YWWYdWXrZeejmYgp73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$\
nD#2#1#0(3(3/aWYqkumrnlWnwWXsc_WWYpsmXrfqejxXv30$5$0$7$4$6(4/cYXqkmwYghamwZgZtuWrbq_mwXaqsuYrjqkj\
yXYZWjnYgtejncghumwrlqcF0$5$0$7$4$6(4/dWYeezwWgZWkYYgpejYudqezXrdWlnZrZYlXZrfqkXZrhtmnwubomowhg~e\
zwYdefzbrlqkowrZpseXgglfzYrhq_nwdgtcjnXqq_owegtkiwYdefzbrhq_nwdgxezarhpseWgglfjarhqkzuqbYmowhgZfj\
arpqkzuqbcmowhgZfzYrlqsnwrfhqowhgZfjbhghinwdgtcF0$5$0$7$4$6(4/YWXadeXvZWWzmqXcqWwZet70$5$0$7$4$6(\
4/YWYwkWyWbelmuWedqWV0$5$0$7$4$6(4/ZWYcejyZaalmuWepmmU0$5$0$7$4$6(4/YXXatwvuYismwYoZieXsZgmzwvXtW\
WqijktmwXeZkXWevwykWrfZsZWucbhvwkcxvxmmdjumvYgpswvfcqcnU0$5$0$7$4$6(4/YWYcWzyYYgzyatpdWWwmhy~fsct\
ZkXWevwy_xqbeiF0$5$0$7$4$6(4/bWYqkeyZqkkZYpbqkkZXjlWkmaqhziidchejYvZY_XWWzsZokXkpezXYgdczXXgpkeud\
WWqxkewbujXWgtkiwXX~WWmkxXftWtXaezwqZY_XWWzsZokXkhenwrfZ_n~~ysZokXW~WWmkxXftWtfdfexdgdiF0$5$0$7$4\
$6(4/bWYqkeyXZatwvhaismwaoZaXzdYYfjyfqkkYvcgZdiXaZqezumbmiWYbgtkiwXXtWWqijk~zXYgtczWegdcjWegdcjuY\
ecmnwfmqkF0$5$0$7$4$6(4/YXXatwvhYismwYoZieXsZgmzwvZYsWwdkhezWqZYsWqlkZejwmny~~n_WnvhhmbWzpxZchejw\
XXhWwdtfZaXV0$5$0$7$4$6(4/cWYeejyYcq_euXenezYrhd~euXerejZrhZkW_dgxezyYYmcWwZWdWlarlqkF0$5$0$7$4$6\
(4/bWWdWrWrbqkkYZpZqmydia~uXrbaejwWYqcjaaglayWqgqsnwrx30$5$0$7$4$6(4/bWYWlmvYcWlnXpbWdyWybyejYrhZ\
kW_XkqkzuqXdWlWdgtkiwmZmtmZrdqkjwZXdWrYrlqkjuXuxezZrx30$5$0$7$4$6(4/aWYeejyYeqkmyXWm_mYrdmezU0$5$\
0$7$4$6(4/bWYeejyaYWlXZvbakmuqXmcnYrlq70$5$0$7$4$6(4/aWYeejyYcq_myagatmWqXm_WZz10$5$0$7$4$6(4/aWX\
atmmvfqWkZamlmmwXeqcjWagpsXYrfq70$5$0$7$4$6(4/ZWagkmwudeezmuboekmaqleeotbqczmaldWmwrflavxqfaiF0$5\
$0$7$4$6(4/eWecejXrppemYqpxmeuXu~ezwegddfYrhqseuXuZfzwfgpsoyZamkWwWe~uoU0$5$0$7$4$6(4/XWXedyWyXqc\
euXudezU0$5$0$7$4$6(4/gWYeejyaguejybmalYbvvifzcvhmfkuYudepwkwqkkuYmdmnwnfsezuqfoejwadqcjXqXhW_WXg\
pcWwatqcpwYXdWlarhdfjwmw30$5$0$7$4$6(4/XgXqcyWoYZejweZZezU0$5$0$7$4$6(4/XXXadmmqnckmwdZdezU0$5$0$\
7$4$6(4/YWkccmwqZakWpWgxczU0$5$0$7$4$6(4/XXXadmmqbcejrXgx_vuXgt70$5$0$7$4$6(4/YWXetwvuaadiday~~lm\
szisptXXlwmWrXaejwmbmlWXrdeezU0$5$0$7$4$6(4/cWYW~WYuhuWzZunmW_XYYpkmuqXacjYcmmcF0$5$0$7$4$6(4/ZWY\
eezwXZeezwuXammXrhhumwy10$5$0$7$4$6(4/ZWYYdWXrdqkWXZgtkeXZgtcF2$~2/$qT#0(1/$X3#1#0(2/ZWYeejyYcqku\
XrndWWwYem70$5$0$7$4$6(4/YWYacjmwXamWV8$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$d4#5#\
4#3#2#1#0(6/$s3$n2#6#5#4#3#2#1(6(1/$X3$bP#7#6#5#4#3#2$lB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1\
#0(4(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#\
6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1$lB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1#0(4(3(7$a9$d4#7#6#5\
#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1$lB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1#0(4(3(6(2/aWYW~WYuZmez\
uWcqkiwbcqcXXrv30$5$0$7$4$6(4/aWYeWjyWeqcXXnhpumurfpemurv30$5$0$7$4$6(4/aWYqkeyWcqcnwXcqcXXrhlWnw\
y10$5$0$7$4$6(4/aWYqsmwZYqkWwYgZdmWYglejYYglejXZgpcF0$5$0$7$4$6(4/cWYeWjyaYWdnmubyejarZyejarfZunw\
egpsnZrnqcnZrlmcowy10$5$0$7$4$6(4/aWYWtmmuZmezYrXmezYrfhWnwbgpenwy10$5$0$7$4$6(4/aWXedeXuZWWnwqXq\
ezuqXkWnwZgqsWxsx30$5$0$7$4$6(4/aWYqsWxWcqkkWWZmezWYglmjxz10$5$0$7$4$6(4/bWYeejxZotemwZgdW_WWexmm\
wZipezYz10$5$0$7$4$6(4/aWYeezXrhdmWWZgtkjU0$5$0$7$4$6(4/bWYemzXagpkkXZmdWWwYguezU0$5$0$7$4$6(4/cW\
YeWjyaguWjyXYZWzYYixuWxdeucjU0$5$0$7$4$6(4/ZWYYtmWufaakXXeZeiwagm70$U/XYXaleuYWzxjWrXhuplmbWwtxXg\
pkeuYm_vjwWZokmU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dWYW~WYbgZ~WYujyejafgZ~WXqZmcWwaoefjU3$~2/$~2/$~3#0\
(1/$X3#2#2|$tV#2#2#2^#2$c3#2#1(2^(3(2/aWYW~WYufeWkXXYpcWwcem72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYeej\
yYcqcnwYcqkuwujiWnwbgZtmWnfZeiwZkm72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtmmuZmezYrXmezYrfpenwYgpenwX\
hp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYqsmwWYqcuwuXammwZgZaF0$l1/ZWYW~WXuZacWwaYgejU0$5$0$7$4$6(4/dW\
YeejyaguejybaalYaudeeiwXeZWowqnefzYcgt70$5$0$7$4$6(4/eWYeezyagiejydmafjydgqcnYrnhvowaYsckYZYpsWwX\
YpcWwgmq70$5$0$7$4$6(4/cWYeejyaguejyYgatmuXeZWjYbg~Wowz10$5$0$7$4$6(4/eWYqsmmqppeXXrn~Woarn~WnwZe\
qckbhgxeewXhZdnXqbaczWqXacjagw30$5$0$7$4$6(4/bWYYtmXXeZlnXulaa_XYedWjWdgp_Xarjaazmrv30$5$0$7$4$6(\
4/cWYqsmXrptWnwXiqcnwvfqejZXftejyYYmcWwZeq_WarjqsjZz10$5$0$7$4$6(4/bWYqsmXrplenwYgdeewYgdlWWqfuez\
XrfqejxZw30$5$0$7$4$6(4/YWXmkmwWYqcF2$q4/$gM#0(1/$jG#1#0(2/dWWYtmXuhuuWwuliWkZfmlnYybem_WwYedWjWn\
fdXZU0$l1/aWYW~mWudqWkXXeZWzYcu30$U/ZWYWdmXrZhumwZYqcF0$U/cWYW~WYujqWzXunyeXwudeeiwXYpcmuqfaXF0$l\
1/bWYeejwZotumWqntWeyagqkuYrnlmWwXeZeiwXfZXuU0$l1/cWYW~WYuduW_ZcmxeYyacacjXqZmcWwbqm70$U/dWYW~WYu\
duekaidqckbcmZnoyihqcXwidqcjXqZmcWwXfpXhbrx30$l1/YWYaijyWYeWF0$U/bWYaajyZYW~mmqhaazwcqheWwWehmnwq\
ZuejwYftmnmqh~eF0$U/bWYWtmXaelsWyagm_iXcqheWwWehazXdw30$l1/ZWYYtmXudeekXXYpcWwXfteuU0$5$0$7$4$6(4\
/cWYW~WYuduW_ZemlmnwYoqczWcgpcWZrfxWnwdoqcF0$U/aWYW~WYudqekXXYpcWwXflenU0$l1/XWXidWWXfZiWV0$U/eWY\
eejyXeatnZdgZdnafgZlYbuvyW_Ynfm_mcrfhepwnfdepwhgpkmcrvqcjWdgpkewgwqkoU0$U/YYXqkewXYmcWwZXqsuWrft7\
0$U/YWccejwXfZuuWrbYejwz10$U/ZWYWtmmuboejnXhZtmWqXhewdmbWwtxWgdcjuYk_XiXe~yknwqZYsWqlkp_mmqbsezU0\
$U/dWYeumwqntemXcgpc_XagqcjYdgp_WYegpckXXeZWzZagafjwy10$U/aWYeejwXcqcjWXceWzwqv30$U/YWaskWzXb_cmw\
Xb_smwqZgyjwXau70$U/aWYe~WXubqWkXXYpcmuqZosnY_10$U/bWacezwWWqk_WXglumwwhuWkZbgqc_XYedWjWnfdajYYht\
eja_10$U/bWYalmXuhue_ZbmlmmuqZmcWwXf~enmqz30$U/bWYqsmyaaWtXXubaumwqXuejwXf~mnwbw30$l1/XWWcdmmqXce\
yU0$5$0$7$4$6(4/YWYisWxWrZeWXpbu70$5$0$7$4$6(4/YWYisWzWYeuiXsXw70$5$0$7$4$6(4/YYXqsuWpbqs_mYlZezW\
YchmF0$5$0$7$4$6(4/YWYisWzYXqsuWrbguiXrz30$5$0$7$4$6(4/YWchemvYoZemvYaisWwYbismwz10$5$0$7$4$6(4/a\
WYqsmwWmpeWXrdqc_WWetmWU0$5$0$7$4$6(4/dWYukWXZgxcnwZgeWnurjtcjZrnZeWXZeqszZrhqcnZrjienurjtcjXqv30\
$5$0$7$4$6(4/dWYusmvYgdumwagqcjyWYemzXpbqsmZbgxcnwbiyWnurjtcjU0$5$0$7$4$6(4/dWYeeywsdmezYXiakjxrn\
ZeWXZYtsjYbgxmmZnhxkjU0$5$0$7$4$6(4/dWYeezXrnhumwagtmnurjhumwagyeywshZlWWqbuunurjlWnwbiWfywshp70$\
5$0$7$4$6(4/cWYeezXrnZenwYcqsnwbYakjxYcqsnYaYtszwy10$5$0$7$4$6(4/aWYeezXrnhumwagZa_WWehWeU0$5$0$7\
$4$6(4/ZWWYdWXrdqsmXrZqceU0$U/XYXqsewWbYeewrz30$U/XYXaajWqbYeewrx30$5$h1$c5$q5$r5(4/ZWYe~mWuZWWjY\
Zy32$1/$tJ$C#0(1(1/$g2$z2#1#0(2$_2#1#0(2$f~3#1#0(2(3/YWYuceyWYeWF2$WF/$fr1#0(1/$ak1$oj5#1$tk1#1$~\
w6#1#0(2(2(2$_j5#1#0(2(2/eWYeejyaguejyZeqcYYrnhnXyeoqsYZrnpumuqbmkmuqXaczYiu32$ZC/$mK#0(1/$xF$iR#\
1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/YWYuceyWYeWF2$ZC/$mK#0(1/$xF#1#0(2/ZWYW~mWYiZlWWqfWaF0$U/ZWWYtm\
mubiWXwubakWwWeZiuYqv31$YA/$aS#0#1$0||$eu9#0#0#1$0|^#0$du9#1#1$0^#1$~6^(3^(3(2/XWWm72$j1/$xG#0(1/\
$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYmseXrndquxWgd_mWYehyjU0$l1/aWYqsmXrfZemwYcqcjU0$5$h1$c\
5$q5$r5(4/bWYeejyageejyXiqcWYrZpsXXrhmejU0$5$0$7$4$6(4/YWYYtmWnndeiWqdaiiU0$X3$~V$h1$c5$q5$r5$h1$\
a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3\
$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/eW\
YeejyagiejydmmejygcuWjygiqkXaqjqckYndacjXqZacjWqrmXF0$5$0$7$4$6(4/ZWacuiXrZwc_XXmluiXbp__iXvbaWjn\
WgpcyW~WheqWtftWeV0$5$0$7$4$6(4/WYbcijU0$5$0$7$4$6(4/XWgczzyWZelvqtZqkWWrfhuiXbp__iXz10$5$0$7$4$6\
(4/ZWYqsWXrjZemwWjZdmuXaqkWXrdiejxy10$5$0$7$4$6(4/XWWYdmuXZdejmy10$5$0$7$4$6(4/YWXalmmqbalWWqZkeF\
3$j1/$i8#0(1/$XK#1$e3#1$p7#1#0(2(2(2/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2#2#1(2(2#0(4$_X2#2#1#0\
(3(2/YWYWlWmuZacWwZWo73$j1/$i8#0(1/$XK#1$e3#1$p7#1#0(2(2(2/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2\
#2#1(2(2#0(4$_X2#2#1#0(3(2/cWYeejyagWtXXunuW_YcgZqnwufiWjXqZmcWwgWo70$5$0$7$4$6(4/aWWYtmXrXkejyba\
WtmuXeZeiwagqsnU0$5$0$7$4$6(4/aWYeezyYeWlWWagpsmYagt70$l1/amZipeWrZWmzWWetkzwZbq_yXmZewmwqfZkmjYc\
lejuXajejuXajamwXchWmvYitkjwqjZaF0$g2$3$q3$p3(3/bWYemzwXdukWXshZdmuYeqmWxrflmzWYcukjYbcukjwy10$5$\
0$7$4$6(4/eWYeejyaguejyegeWzydmqcnYrfhX_XYedWjWqrifF0$5$0$7$4$6(4/eWYqsmXrfpWkZZmZnWygiW~WXhgpkmY\
rfZmnwqrqezahgpcYU0$5$0$7$4$6(4/ZXXukmwXXusmwvXaiWxYgdumwqdq70$5$0$7$4$6(4/ZWYctmXwZWezmYilezmYip\
ezU0$5$0$7$4$6(4/ZXXukmwXXusmwwXaiWxYgdumwqdu70$5$0$7$4$6(4/ZWYgtmXwZWezmYilezmYipejV0$5$0$7$4$6(\
4/aWXetmXvheWkXXgZWnwqjmezXbgt70$g2$3$q3$p3(3/ZWYeWWxrfZWewuXammXXitczWy10$U/hWYmsWzagW~Xaupaa_bp\
bmviXqxisWyfYYdfZrpmspvYmpaowiexviXufgfjfqZjsWyXXhWzZtnqkeuYWzxzZrfdaiXm_zsnwqZYsWe~ktejwXXhWqltf\
qkiwmbawduYWzxzXrfdaiXm_zsmwnfdaiXm_zkmwnfdaiXm_zcmwqZYsWe~klgjwXXhWwdtftXuU0$U/iWYeWzyagW~Xaupaa\
_bpbmviXqxisWylWXtomubXakoeghYzepbWdfbrvmkqvYmpapwledwiXuZYsWwdkhfzmmbWwtxfgdczmmbWwtxegdczmmbWwt\
xdgdczmmbWwtxcgpkeuYWzxzYrfZsmd~WhWqltfqczmmbWwtxZgpkeuYWzxjXrZpkeuYWzxzWrfdaiXm_zcmwqZYsWqlkp_Zm\
z10$U/iWYmsWzagW~Xaupaa_bpbmviXqxisWylWXtomubbakoeglXjepbWdfbrzmcqvYmpapwqelwiXuZYsWthkhfzmmbWtxx\
fgpkeuYmxzjarfdaiXuz__nwqZYsWyklxezuqZYsWykltezuqXhektmbWtxxagpkeuYmxzzXrZpkeuYmxzjXrZpkeuYmxzzWr\
ZpkeuYmxzjWrfdaiXe~yczdWx30$U/iWYeWzyagW~Xaupaa_bpbmviXqxisWylWXtomubbakoeghYzepbWdfbrvmkqvYmpapw\
ledwiXuZYsWzZkhfzmmbWzpxfgdczmmbWzpxegdczmmbWzpxdgdczmmbWzpxcgpkeuYm_vzYrfZsmplWhWwdtfqczmmbWzpxZ\
gpkeuYm_vjXrZpkeuYm_vzWrfdaiXe~ycmwqZYsWqlkp_Zmz10$5$0$7$4$6(4/YWWYdmWYehWF0$5$0$7$4$6(4/cWYemzXr\
nteWyckatmuXYpcWwagusnwew30$5$0$7$4$6(4/aWYe~WYwZWezYaihezYailezU0$5$0$7$4$6(4/cWYusmwWYu_mwvhuWk\
ZYcucnwubaeiwWeZvWYsjqkF0$5$0$7$4$6(4/fWYusmwZotmXxdoZfXwfmlvXxZeuknwvdeWzWqXmcpastq70$5$0$7$4$6(\
4/eWYW~WXufqW_Zeile_ZgsmkkYZYpsWwXeZWzagilXZwz10$5$0$7$4$6(4/YWXedeXvZWWjmZamkF0$l1/aWchuewXaqczW\
YaYezXrjdumvYgxkjWXcqczvYcocjxWv30$l1/gWYeezXrfqejZrjpunwXgZfjwrdacmWrbqkjYbgZmnwrfpunwbchuewrfpk\
oXrdoezZrfleyaagqczwagq_mZbgpkjwakqcmWrnqkjwqjZaF2$j1/$i8#0(1/$u6#1#0(2/ZWYeWjyWYeuWwy10$U/YWYokm\
mqrhemzXYYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/WXXYyV0$U/YWYWteWrXaejwWaqczWXfdeewrbaajXXftcF0$U/Z\
WYaazWXfts_XXfleewrbaajXXftc_WWYpkewYeaajYXftsF0$U/aWWqkWwWagezwwfamkYbYockXXYqcjnWcqkjwXfpmnmqja\
azw_10$U/aWYeeewrrhmmXqZokjXYfqkzyXWmkewZcqsWwZasezw_10$l1/YWYuceyYYeleuYm_vzWrZYsWqlkZejwXXhWwdt\
fZaeV0$l1/aWYaajzYcmcXybYosWYqpdaiXe~ysmwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$l1/aWYokWzYcmcnmqntm\
WYqpdaiXe~ysmwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$U/ZWWYteXrZm_WyXWacjYZcmcF2$j1/$i8#0(1/$u6#1#0(\
2/dWYeumwagpkXYpbqcjyWkq_nWrleuWYrhqcjZbchejwrv30$5$0$7$4$6(4/bWYu_iXYYu_iXufqmzvYWksWyXWmsmXsdhe\
XZsdhWjYZilsWU0$5$0$7$4$6(4/YWYukmWsnZemwWaqkiwXau_iXWdhWF0$U/ZWYmkewYoZmWwXfduWV0$U/ZWYeWzyWYokm\
mqbaazXqx30$U/ZWYmsWyWYleewXYosWwy10$U/ZWWYtmXXfhlWWqZosmmqdmcnmqx30$5$0$7$4$6(4/aWYukWXsflmWxWcu\
cjxWx30$5$0$7$4$6(4/XXXisWwpbaamvYWisWwWchuiXqfp70$5$0$7$4$6(4/aWYgtmWZgZlnmudqezXvdeWzWnfZWzYdy3\
0$5$0$7$4$6(4/ZWYcduWvdai_YamlmmWrfZWnwqjmezmz10$5$0$7$4$6(4/ZWYW~mmufeWkXnZmcmuqfaaF3$~2/$~3#0(1\
/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/eWYW~WYbgZ~XXaeZdnaulWfjmegZdZbuhmWzXqbmkWwWet\
XZU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWYemjyYeWdnYubyezWdgpcmZrZp_mZ\
rX_ejU2$~2/$~3#0(1/$X3$l~3#1$_1#1$v2#1$b2#1#0(2(2(2(2$w~3#1$c3#1#0(2(2(2/bWYqkuWrnZeWXrdmmzYrfhuW\
YshqcjU2$~2/$~3#0(1/$X3$l~3#1$qU#1$a3#1$s2#1#0(2(2(2(2$w~3#1$c3#1#0(2(2(2/ZWYYtWmufeuWxubaeiwWete\
eU0$5$0$7$4$6(4/ZWYYtmXrZW~WYrdatmuXYpcWwXfq76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$\
_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYeejyXeWlmuWelWnwbu30$5$0$7$4$\
6(4/WXZccuU0$5$0$7$4$6(4/XWYgzzyZXq_frtfhyumXitkF0$5$0$7$4$6(4/cWYusmwZghWnwbgpsWWXilejYbgpkjU0$5\
$0$7$4$6(4/ZXXusuxXamkzWYldmWwWghyjwqZemuxXamcuwYlpcjxWx30$5$0$7$4$6(4/eWYusmXagtkjWXihmeYrhtckWc\
kqsmXrbsezweipkWXsdmenwrhpsnZrZeizXrhqcYxqv30$5$0$7$4$6(4/bWaYdWXrdqcnwWgq_mwagdcjXbileWYrhtsmYsd\
eanwrhp70$5$0$7$4$6(4/gYXamzwYcmcWYbexWzwqfhuWwaWqsjWdgxkXasfasjWrXmkYxcmucnusXqcWwYZqkYxsfZmearl\
mkjwqjZiF2$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWWaejwWW\
mkuWsXqsjU6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4\
#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYW~WYufeWkXXYpcWwcem73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2\
(2(2(2/$g2#2#1#0(3/gWYW~WYujyW_agmpXYyksW~YauzyW_ZnjmkXwaYp_WwYYpkWwWYpcqestanjU2$~2/$~3#0(1/$X3#\
1$c3#1#0(2(2/YWcZemwXu32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYamzwYgZaF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cW\
YeejyagusmwXndunwbgdunwcgdcjWdgpejwdgumzwYg~Wnwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYW~WYuduWkZdmlei\
XqZacjWqjmWF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dWYW~WYshqsXyeaimjyeoW~WXqZmcWwckucowWv32$~2/$~3#0(1/$X\
3#1$c3#1#0(2(2/aWYusmvWcqkjXpXeeWxrdqsmvWaWmzwZgxcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cWYWtmXuhmW_ZeWs\
szXudeWzWnfZWjadu32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYWtWmuZacmuqXgWF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/c\
WYqsWyagimjybkWtmuXYpcWwdcmejxeu32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYeejyWeqkWYrheWnwrjhumYshpejU0$5\
$0$7$4$6(4/dWYqsmwZeqkzYvZyezYrZeezXrfqknwuZWWjXegxezZz10$5$0$7$4$6(4/eWYeejyagWtnZYgZtmarrqcowXo\
qsowqXafjbrfdnnwggdXowagtejbrv30$5$0$7$4$6(4/dWYW~WYbgZ~XXeeZdoYvdasWwXYpcWwbqm_Xarx32$~2/$~3#0(1\
/$X3#1$c3#1#0(2(2/aWYqsmwZaqckWYYiezwacqcF0$5$0$7$4$6(4/ZWYW~mWuZWWjYZw30$5$0$7$4$6(4/bWYqsmwWmpe\
nWYglejwvZWWzYcamkF0$5$0$7$4$6(4/bWYcWzwYcqkjWZgpejyWYaqWwrdmezwXeqknwy10$5$0$7$4$6(4/bWYcWjXrnZW\
nwbgdcnmYet_mYrhpenwXgp70$5$0$7$4$6(4/XXZdaWxqlccmwYXqsgWrjxcjmy10$5$0$7$4$6(4/amny~lippttWXXZtcW\
rpvauiXrjpciaWWesvvxhmeuWshpsmmsflWWXqjpswvjYismwZipciaWWaxyyzbeWumXidiWxrjtcjmy10$5$0$7$4$6(4/YW\
XaejzWYasmwWx30$g2$3$q3$p3(3/ZWYwkmwXnZemXrZgejxXjdummYgxkjU0$5$0$7$4$6(4/YXXmkmyWZelWWqZkmF0$5$0\
$7$4$6(4/XXXadyWrWqcyWreZayWrYqsF0$5$0$7$4$6(4/aWYatmXagZdnmubaWjWcgp_mmcgt70$5$0$7$4$6(4/cmZWayW\
rWqkzWrXdWeuXgXezwYhdyjyZYoezycWdWeuXgfezwZgx_nyYYmcWwbmusXuYWqwmwqlukF0$5$0$7$4$6(4/YXb_cmwXnZsW\
WrWeezwmZWayWraqkzWrXdWeuXgfezwYhdyjU0$5$0$7$4$6(4/YWacezyYXqsuWrfgezU0$5$0$7$4$6(4/aWYqcWXrdqckW\
Xaq_mWagtcF0$l1/YWYetmmsZidmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$5$0$7$4$6(4/YWXedWXWhdmF0$5$0$7$4$\
6(4/ZmZWYmwXaus_mYlZezXYlpimwqbeyjoXgxsF2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/ZWYW~WXuZWeiwYem72$~\
2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWWYtWmuZacWwZam72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/ZWYW~WXuZ\
acWwaam70$5$0$7$4$6(4/aWXatmWqdmezyXWm_WYbgt70$5$0$7$4$6(4/bWYmsmyaYadXYcgdtmWqXmsXYqhyezU0$5$0$7\
$4$6(4/dWYmsmXXetk_XaamkzXbiqkzyaiyezwcmqckXXeZWzXae~eowz10$5$0$7$4$6(4/bWYW~WYXgZlWZrhqkiWcgdczX\
cgqkjZagp70$5$0$7$4$6(4/ZYXeyzWXfhyjxYetcWnYgdqjwXip70$5$0$7$4$6(4/aWYqseXrdqkjnYgdWmwZgtcF0$5$0$\
7$4$6(4/aWYW~WYubmekXnZmcWwaiq70$5$0$7$4$6(4/bWYeejyaaqejyYgatmuXeZWjYbgpunwz10$5$0$7$4$6(4/ZWYYt\
mXvbiekXnZmcWwXhq70$5$0$7$4$6(4/ZWXaWzvYgZWWWXeZmzvYYisWwrXaWjWsbssmwnftkkWYZqsmwZghimwYgdmmwrx30\
$5$0$7$4$6(4/ZWXWiWXqdhezwy10$5$0$7$4$6(4/YXXaejxpbWuiXrZYemwsdhWmvYgp70$5$0$7$4$6(4/ZWYq_iXYchej\
WXglsWXpbqcF0$5$0$7$4$6(4/ZYZYemwshZemwrbakjnXXaejxrXaezwYgdcF0$5$0$7$4$6(4/bWYisWnYcqkjxachWzwWe\
ismwYdqsjxYZlezmrfZemvYghiyXrbWezwqjZaF0$5$0$7$4$6(4/YYXqkmWqhpimwWgp70$5$0$7$4$6(4/ZWYqsmyWYgezW\
rdq70$U/aWYeezyXaiejwamdWmuqZokXnZeqkzU0$5$0$7$4$6(4/ZWacmmwrpZeWXYdqkzU0$5$0$7$4$6(4/aWYeumwrphm\
eyXWqejYrfhmuYagtkF0$U/cWYatmXwhWa_YZimkkacsZunZqraXzymbazZuYm_vzYrZYsWqlkpejwmbazZuYm_vzXrfZsmql\
WhWwdtbqczWbgpkWYrfdumwqZeejwbWqcjYWgp_WWrfZmmwqZYsWqlkp_oZz10$U/bWYidmXaoxumyaemknXqplmWwXeZWjnq\
nyeF2$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/aWYWlmXudqWkXXYpcWwbim70$U/aWYW~WXwheWkXnZ\
mcmuqZokXZ_10$5$0$7$4$6(4/YWWaWzwWWamzwqXisWWpbmcF0$5$0$7$4$6(4/gYXaejXZgpkjYpbuseWbghmnwqh~uiXsf\
hamvYaisWwrplWnwZoiWzwubiejXYsmkjyZmq_mXiitckZggxWpucYxkjyaakezuqbgezuqbcezuqbYezuqbsuiXdchWzwfch\
WpvYet70$5$0$7$4$6(4/aWYW~mWaeZlmXrXiejwZeq_mXbetcF0$5$0$7$4$6(4/aWYW~mWaiZlmXrXiejwZeq_mXbitcF0$\
5$0$7$4$6(4/cWYW~WYnnxWnZsnZvmuudqejXbgpkmYrfZenwnftWowbkaknushp72$j1/$i8#0(1/$u6#1#0(2/aWYqcWXrn\
lWnwZYakjyXWmcnYrbiejwWv30$U/YWYedWnqZeuV2$j1/$i8#0(1/$u6#1#0(2/aWYWtmXnndenwWgqczYYgtWnurv32$j1/\
$i8#0(1/$u6#1#0(2/aWYqcWXrnlWnwZYakjyXWmsmXrfqejwWv30$5$h1$c5$q5$r5(4/cWWYtWmufqmWwceZdoYunqWkYZe\
hWzWqXmsYay10$U/aWYa~mWuhmmkXXeZWznagpkewceoejV0$l1/cWYeejyaguejybaWtmWnfZWzZegpenwy10$U/ZWYqcWXr\
pZeewXaq_mWrx30$U/aWWYtmXmZWYnwqppmWuXWrejwvbaWjWqZocXuXWwezU0$5$0$7$4$6(4/kWYqsWyagumjyeoWdouhmt\
npwbgpenwuvWYkbemloYyryWlagupacYwdYpsXwbYpcnuqdmsWwXYpcWwscngzbrlncF0$5$0$7$4$6(4/ZWYdWkXZmdWWwYY\
pWF0$5$0$7$4$6(4/cWYW~WYrhW~mYubqejarZWfjwWgqcowqhiejarlWfjU0$5$0$7$4$6(4/aWYeezwZgdWWXrhlejU0$5$\
0$7$4$6(4/cWYqsWyWYdWnYrjqsWxrZmenwrjq_Wxy10$5$0$7$4$6(4/bWYqsWyXeaknwrZeejyXWmsmYnjqkjYy10$5$0$7\
$4$6(4/eWYW~WYuja_XyeoqkXybmWdXcrtqkyXigpsWcrtqczWigpcWcrtqkiwiga_owrvWfjU0$5$0$7$4$6(4/aWYeezXrh\
dkWWZghezwnv30$5$0$7$4$6(4/aWYWtmXuheWkmboleiXnfdeiwWeZynU0$g2$3$q3$p3(3/ZWYWdmXrZlmmwZYqcF0$g2$3\
$q3$p3(3/ZWYqkeXrnZeWXrdm70$g2$3$q3$p3(3/ZWacejXrhZquWrbqkjyWYeqmwZgtceU0$5$0$7$4$6(4/aWYWtWmuZme\
zYrXmezYrfpmmwbgZinwy10$g2$3$q3$p3(3/bWYaijyZeWlXXulqW_XYedWjWqnqWF0$5$0$7$4$6(4/YWYdejmXgZdmWnbq\
ceU0$5$0$7$4$6(4/ZWYWtWmuZmezuWeqkiwYYpejmagp70$5$0$7$4$6(4/aWYW~mWufqmkXnZacjWqfumF0$5$0$7$4$6(4\
/aWYeejyacq_myZeqkXYrnheWwWelenU0$5$0$7$4$6(4/ZWYctmXvfa_myXb_smWrhdquxYWqkjwZgqknU0$5$0$7$4$6(4/\
bWYeejyYcqcnYrpdWWwYiqezU0$5$0$7$4$6(4/bWYaduXvXgekZboZvXyacqsmWrfZenwqpqezZcgt70$5$0$7$4$6(4/aWY\
aWzyXbadnmYldtnXbed~WnYgpkWwWelquxqlminwz10$5$0$7$4$6(4/aWYaduXwheekXXgZemwqhuezYagt70$5$0$7$4$6(\
4/ZWYeejyYcq_myXWmsWYz10$5$0$7$4$6(4/bWYqsWxZgle_YXaq_WxuZWenwqjqezYz10$5$0$7$4$6(4/XXXa~eWrbokuW\
qfcezU0$5$0$7$4$6(4/cWYaleXqfgezyagqcXZrptunwXndnnZrfmkkYZehWzWqXmsYocgt70$5$0$7$4$6(4/cWYeejyaYq\
WzydgWtmWqXmcYYbg~WzU0$5$0$7$4$6(4/hWYqsWxZeqsjWXgtmjZdgxc_ZfgukjbqZeezZhgx_Xarj~uowcipc_WWYpsmXr\
fukXZrjZnYZshlXjU0$5$0$7$4$6(4/cWYeezXrhdmmwuXammXrfqkXxcitsmXrZqejxXiqsjU0$5$0$7$4$6(4/cWYeejyaY\
qmjydgWtmWqXmcYYbg~mjU0$5$0$7$4$6(4/eWYqsWxZgpeXZrh~mzXrnZeWXrducnwbiyejYrhZXnwsv30$U/dWYW~WYXeZ~\
WZdgZloYudeWzWqXmsoZeoqcjU0$U/cWYqsWyZeWtnXrleWzXrnheWwWe~WnweeqsXwy10$U/aWaskWzZaYlXXubaumwqXqej\
wYfxenwaw30$U/bWYeWjyZea~WZvbaWjWqZo_mZcet70$5$0$7$4$6(4/cWYeezXrntumwXntmnZrnheWYrnqcjWagtejwZeW\
fjU0$5$0$7$4$6(4/fWYcmmwsdqc_YYcqcnwuleWYwvjevowurayYxigZlYZjgZlXYqdmsWwXeZeiwhY_mjdrx30$5$0$7$4$\
6(4/aWYeWzyYeaejyXWmkuYsbqcnU0$5$0$7$4$6(4/cWYcmmwsdqckYbiqckZagdakXXeZWnwegdczWagtezuqdyWXxegp70\
$5$0$7$4$6(4/cWYemzXrntmXydcmmjyYYuezuqXuezuqdymnwy10$5$0$7$4$6(4/ZWWYtmXrXkejyXWacjXZeqcF0$5$0$7\
$4$6(4/cWYemzXrnteWydcmmjyYYmcWZrZp_Xacgp70$5$0$7$4$6(4/bWYqsmXrfpWewvXammwZeqczYz10$5$0$7$4$6(4/\
dWYeezwZeeezwqheejZYgpkkWXaqcnYrflejZdelezU0$5$0$7$4$6(4/gWYqsWyagqsnZrflWYXrfdtXbZgZlYcagZ~muYed\
unwnfZeownf~WpYrhdfpYrhpcnYrtqejwz10$5$0$7$4$6(4/eWYqsmwWmpenwckqczXrniezWqpdeiWqhuezZegpcnwfaiej\
wagt70$5$0$7$4$6(4/fWYeWzwZeqWzwqjyejwegZWowXamkzXegpeXwrfxWowdgpcF0$5$0$7$4$6(4/dWYeezwZeeezwqhu\
WzyWaaezYagp_mwckmkF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2\
(2(3/$aB#3#2#1#0(4/YWWksWoWhdejxuXaWuU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2\
$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWXYWmwrZWejwYedtmWrdakexuZWWjmXZt74$j1/$X9#0(1/$XA#1(1/$yA#\
2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/WXZccuV4$j1/$X9#0(1/$XA#1(\
1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYemzXrnpmevbgZ~XZr\
ZYteXegtsuWegpezwqbcWowbgtkiwWeqcjWbgdcjneglejYbip74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(\
2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYisWoYglejxubkezYrbmsXwYdqknwrbkezYrbmsXwcauk\
jyXWmcfYrfumnwrduejwbet_nZrbucF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X\
5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/baXqcmWXgtsmWrflWzwXfmkeYqhpmjyaZqkWXYgt_WXrfpWzwWpdeiWqjisWwXfxWuU\
4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/a\
WWgduWYaqkzXYgpcXwvfcWmwrfgejXZcqkjYZgpkXwrXs74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d\
5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWXeteWrXgimw_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$\
h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWXeduWYaqkzXYgpcXwvfcWmwrXoqmwYciezwa\
cqczYqht74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#\
2#1#0(4/bWfYejWXYqkjXXgp_WwrppimwXaeezwZaqcjYqhZauwbiZlWWqjWiF4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2\
$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/YWYedWmYYusF4$WF/$vg1#0(1\
/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/YWY\
eduWwZWWjmZy34$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(\
2(2(2(3/$uq1#3#2#1#0(4/cWYYtmXXeZdnYcgdleaci~ejzZamkWwWeteYarz34$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#\
2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/aWYusmwXnheWzagetmuXWqcz\
mZeusnw_10$5$0$7$4$6(4/aWYeejyaYW~WYrfWtmWqXmsnYy10$5$0$7$4$6(4/ZWYqkuWrnlmmwXaqc_WWepumwZu30$5$0\
$7$4$6(4/ZWYqsmWrnlmmwXbqc_WWehumwZu30$U/aWYW~WYXeZlXmubaWjWqhmWF0$U/ZWYokWzWYosmXrZaajwYcaazw_10\
$5$0$7$4$6(4/YWYWizyWYWiF2$oi6/$of7#0(1/$knA#1$sf7#1#0(2(2/YWYWdWXrbaejXpbm72$ZC/$mK#0(1/$xF#1#0(\
2/cWYW~WYujyWkZdmdfXyaYlWjXqZmcWwdgm72$ZC/$mK#0(1/$xF#1#0(2/bWYqsWyacWtXXubakWwWeqkiwckmejU2$kG/$\
yH#0(1/$eI#1#0(2/ZWYeejyWYhumwXu32$ZC/$mK#0(1/$xF#1#0(2/bWYeezwWYiezwuZqezWYeqkjyXYZWjXcghWnwZgp7\
0$5$0$7$4$6(4/fWYW~mWuhuW_Zeoqc_agglXpwujWX_YaelWjXqZmcWwewufjU0$5$0$7$4$6(4/aWYqkeyYchuWyXYZenwb\
gdcjWYghejwXcqsmwnfdinXrdhmjXpbquiXsfqcF0$5$0$7$4$6(4/gWYW~mWnntWXydmafjyfqq_ouigZtpaulyXkZnhmcXw\
ZYpsmuqZacjWnfhnpdrv30$g2$3$q3$p3(3/ZWYaejXYgpckWXaismXpbmcF0$g2$3$q3$p3(3/fWYW~WYrhmejydmWtYauvi\
XkZfmqczbuhmWzXnfheiwXYpcWwcmafjwku30$g2$3$q3$p3(3/dWYqsmuXgZ~WYrdeeywujiejXZgZdoabiqcjyZaaczWqXa\
cjbegqczay10$5$0$7$4$6(4/eWWqkWyZcqcXyccqWjndgpc_afg~W_baiqckZeehqowqjWXjnigpk_YnfaczXqbmsuWrfZWj\
cigxWYwcmmkzU0$5$0$7$4$6(4/aWYateWrdmWjnXgp_WYqbgejwz10$5$0$7$4$6(4/gWYeezXagpckYbgxWuwunaXkbZmtm\
nwiwqkymnhZdnXqbmkWwWelfZdrv30$5$0$7$4$6(4/gWYeezXagpckZdmtmnwfWsc_aZmtmnwiwqkymnhZdnXqbmkWwWehfZ\
drv30$5$0$7$4$6(4/ZWchemvYihuiXuXauiXZchmjXpbm70$5$0$7$4$6(4/ZWYamzwYaukF2$YA/$ig3#0(1/$zh3#1$pF#\
1$iX3#1$lg3#1#0(2(2(2$jg3#1#0(2(3/bWYWtmXagZtXXubaWjWqluenwy12$YA/$ig3#0(1/$zh3#1$pF#1$iX3#1$lg3#\
1#0(2(2(2$jg3#1#0(2(3/XWWsceU0$U/XWXWdmuYfdeuU0$U/XXXWdmuXfdeuU0$U/YWYctWnqZWleuYm_vzWrZYsWqlkZej\
wXXhWwdtdqczmmbWzpxqXYqF0$5$0$7$4$6(4/ZWYWlmXZgZlmuWelWXYrv30$l1/aWYqsmXsnpmWzXYZWzmqfimjXZgx70$l\
1/XWYZikWXfZimU2$j1/$i8#0(1/$u6$J#1$A#1$W2#1#0(2(2(2$tb1#1#0(2(2/YWWYdmuYYusWU2$j1/$i8#0(1/$u6$J#\
1$A#1$W2#1#0(2(2(2$tb1#1#0(2(2/aWYeejyYcqcnXrndWWwYeqejU2$YA/$xX1#0(1/$aS#1#0(2/cWYW~WYujieXwunie\
XwudasmuqZmcmuqnaXF0$g2$3$q3$p3(3/bWYWtmXagZtnmuhuezmXlZ~WXqZacjWqfWXF0$g2$3$q3$p3(3/aWWYtmXagZdn\
YrXsejyYYdWjWqfiWF2$kG/$yH#0(1/$eI#1#0(2/fWYW~WYrhWtnZupefzYcgZdpYurqX_YaYp_muqbaczWnfZeiwcuqfjU2\
$kG/$yH#0(1/$eI#1#0(2/YWWYdWXrbaejmy12$kG/$yH#0(1/$eI#1#0(2/YWWYtmWuZWWzXWv32$kG/$yH#0(1/$eI#1#0(\
2/iWYeezwWceezwuhuunwupefjXujmX_abm~uZynmWlZfulasXarZpknerbrcjYogZfzuqdWfjdrZpsWartqkiwXmqkownfZW\
owfgdczdngZoqwrnmfjU2$kG/$yH#0(1/$eI#1#0(2/aWYWdmXrfq_mWagt_WXagtcF2$kG/$yH#0(1/$eI#1#0(2/aWYWlmX\
udqWkXXYpcWwbim70$5$0$7$4$6(4/ZWYmsWxWnZeyXXamcF0$5$0$7$4$6(4/aWXetmXaedlWWrdeejYbehezU0$5$0$7$4$\
6(4/YWWYdmuYYusWU2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/dWYWtmXuhuW_YemZnYygmWlXYqdmsWwXeZWjZiu30$\
5$0$7$4$6(4/cWXaezyZeammwrnxWXyeka~WXqZmcWwfkaajYrhqkF0$5$0$7$4$6(4/dWXatmXrfqezydaadeYbgdtoYcgZd\
nXrbaejwWqqczbggtWoarht70$U/aWYokmwXam_mmqhZdmWXfhezXaYokjXaYokjwy10$U/bWYeejzaaqejwXmdWWwbedazXc\
glWnw_10$U/YWYaWjyWYeqmwy10$U/YXXaeewpXqcmU0$U/cWYeWzmqdqc_YcgpmmXqZokzyXYZWzmqjyejXz10$U/cWYqsmm\
qhlmWYqZokzycaieewrndWWXrfdajXdgtWXZqZokzU0$U/eWYW~WYujieXwunaX_baimc_bfmteiYnflWjXqZacjWqtqXF0$U\
/WYbkcWn~30$U/WXbkkWn~30$U/YWYYtmWuZYsWqlkdezuXXhWwdtXqkiwmbyyZuYm_vzXrfdaiXe~ycjmZy30$U/YWYWdmWW\
bmcF0$U/ZWYaajXqnZeWXXflWjU0$U/cWYeWjyZeWtnZujyeewudeWzWqXmcnYXfdXjU0$U/ZWWYtWWZgpkewZYqsmU0$U/ZW\
YWdmXXZqczXYep70$U/YWYaezWqZmkkWXfdmWXrbeWjwz10$U/bWWqkWwYmdWXwYmxmWXrbmkXwubaWjWqlqWF0$U/YWWaejy\
WaqkyWYghezWYgdijU0$5$0$7$4$6(4/fWYW~WYbiqkjyZeWlYbvtme_chotWXwZehWzWqXmspagglfzU0$5$0$7$4$6(4/XW\
YgzzyXb_cmwfXdWrxqXciWxYlx70$5$0$7$4$6(4/cWYW~WYrhWtnZufWX_XYYpkmuqXmcXZdgp70$5$0$7$4$6(4/ZWYqsmw\
XWeezwy10$5$0$7$4$6(4/cWYeumwrntmXydaWtmWqXm_XYbiqkjU0$U/aWYWtmXufqekXXeZWzmqdueF0$5$0$7$4$6(4/ZW\
YeduXwZWWjXaileF0$5$0$7$4$6(4/YWYYtmWvZWWzXXx30$l1/Wmbq_XuYe~eimz10$5$0$7$4$6(4/XWXeluptXqcuWdlx7\
0$l1/WmbmxbuYuzgymnx30$U/XXXeleuYm_vjWrXhud~mbWq~xXYqkjwXXhWe~tXWezwqZYsWqlkpcuWpbu70$l1/WmdWykXX\
XlWuzYw30$5$0$7$4$6(4/bWYeWzyXeW~WZubaeiwWexunYqx31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/ZWYW~WXuZW\
eiwYem70$5$0$7$4$6(4/eWYeumwsntuWZrnZvWygoqWowsntWYxbiyejxufa_WwYedWjWqvqWF0$5$0$7$4$6(4/bWYeejya\
YWlmuWYpsnYsjiWnwsv30$5$0$7$4$6(4/aWYetmXuheWkXXeZWjZbw30$5$0$7$4$6(4/XWb_cexWiZeiU0$5$0$7$4$6(4/\
cWYac_XamtuWydcWlYaceZdnXqbmkWwWehXeU0$5$0$7$4$6(4/eWYW~WYbgqkjybiuezwYlqsXZrhZloXuhuWkcpbWyiXuhm\
WzXqbmkWwWetviXiehyowgqqkjU0$5$0$7$4$6(4/cWYWlentXiejYrhqkzuZa_seZrbqcnYrZqszwYjqcnYrjhyzXYgtcF0$\
5$0$7$4$6(4/bWYeejyaaqejyXWacjXbilWXZsht70$5$0$7$4$6(4/aWYa~WYvfasmyYYmcWwcYpeF0$5$0$7$4$6(4/ZWYc\
quxsZqkentbqczyXWYtuWrbYezuqfa_mU0$5$0$7$4$6(4/cWYqcWXrdmejwvZiejYbgpkmXrfaeXZrhtczyXWmsmXrbmeXZd\
gtczwz10$5$0$7$4$6(4/bWYqkeyWcqcnwnZqezXagpkmYrdaWXXrhtczU2$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(\
2$_2#1#0(2(2$pX1#1#0(2(3/ZWYYtmXXeZlmuWYp_muXZpeiwy10$5$0$7$4$6(4/aWYeWjyYcmsWYqpdWWwYcqWzU1$_9/$\
g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_\
2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$\
f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#\
0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#\
0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0\
(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(\
3$a2#0(1(2(3/YWYamjyWYWaF0$5$0$7$4$6(4/ZWYWtmXpZelWWqbmmF0$5$0$7$4$6(4/ZWYaWjyZYWlWWqfeymwy10$5$0\
$7$4$6(4/bWYqsmyaYqejyYcqsWZrnheWwWYpsnYz10$5$0$7$4$6(4/XWWcdmWW~70$5$0$7$4$6(4/XWXateWrbokmmqZde\
ew_10$5$0$7$4$6(4/YWYadWXXfdkmmqZt70$5$0$7$4$6(4/YWYadmWXfheewz10$5$0$7$4$6(4/ZWYelmuZodWWwXfleew\
nfu70$5$0$7$4$6(4/ZWYe~mWvZWWzmqfieew_10$5$0$7$4$6(4/ZWYadmWZehuWwz10$5$0$7$4$6(4/ZWYe~mWxZaWWwac\
u70$5$0$7$4$6(4/ZWYemzyWYiWjXz10$5$0$7$4$6(4/ZWYa~mWvZWWjmZeukF0$5$0$7$4$6(4/ZWYW~WXuZWeiwYeuceU0\
$5$0$7$4$6(4/bWYeWzyaYemjybiWtmWqXaczZbw30$5$0$7$4$6(4/YWYWduWuZWWjmZu36$~2/$~3#0(1/$uD#1$lA#1$u9\
#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/dWYeej\
yagW~nYeiZdoXudeeiwXYpcWwequkXZrv36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#\
1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/YWYikWyWYheWxWv36$~2/$~3#0(1/$uD#1$lA#1$u9#\
1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/cWYW~WY\
ujyWkacemc_XnbaczWqXmcYZaep70$5$0$7$4$6(4/dWYqcuyWdelXZvhWfkbempuWXrfhemwqXefzuqnefzYcgp_Ybrx30$5\
$0$7$4$6(4/YWYqcuWrnZeWXrXs70$5$0$7$4$6(4/bWcctmWZeqczyagqsnvYodquxYgdquxXgpkentXqcjYYllynvYehyzU\
0$5$0$7$4$6(4/XWYYdWnqZiiF0$5$0$7$4$6(4/XWcYdmWZx30$5$0$7$4$6(4/XWcYdmuZfZimU0$5$0$7$4$6(4/aWYqsW\
yZeismyXWmsmXrhismU0$5$0$7$4$6(4/ZWYq_iXYchekWXYqsmvYgluiXz10$5$0$7$4$6(4/cWYqcWXrppenyYcq_Xydma~\
WXqZacjWqlmmnwz13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYeezXagxkjWuXemXYrZiejwrfummwXgqczw\
sZm72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYqsmXrhZmmwXcqkjU0$5$0$7$4$6(4/aWYe~mWagZtmYrbatmWqXmk\
XY_10$g2$3$q3$p3(3/bWYaimmsbqczwufeenwudaymmsfqczwZYw_WZrhZtmWqXmkWYrZp_WYXjxejU0$g2$3$q3$p3(3/aW\
YYeexXYgejxrftcmmsXaezwufeeuXrjZlWWYghejwWaqkiwYYgeexbgpkjXXjhumwrv30$5$0$7$4$6(4/aWYatmXvfaazYvb\
aWjWqZo_WZz10$5$0$7$4$6(4/ZaXaWzwYoZWvWYetkuXrx30$U/cWYmseXrnlWXybiW~XaudeqmwqbcejwYXqcjYbehiowy1\
0$5$0$7$4$6(4/cWacejXrnpmeXrhqcknZgpmXwrb_ejyYYmcWwZimsearv30$5$0$7$4$6(4/bYXqkmwYbqckXagmc_WYXee\
zwnfhqmwbimkjnagp70$5$0$7$4$6(4/bWYeejyaasezXrnlmeyYbyezwXeqkiwWiqcjndglejncgp70$5$0$7$4$6(4/aWYe\
ezuufiezmuZqejWZgdczXbaakjU0$5$0$7$4$6(4/bWYmsmwWcmejwYgZdmWYelezWZgpenXrhpcF0$5$0$7$4$6(4/cWYeej\
yaYWlWZrXuejwdgmsnwdcmejwcgp70$5$0$7$4$6(4/XWXWijwWv30$5$0$7$4$6(4/bWYcmjXrnpenWqpdWWwbiayWxagpkF\
0$5$0$7$4$6(4/dWYeezyagukmydmukXZsnheWwWeZfYxagqkF0$5$0$7$4$6(4/eWYusmXrptmXxdeqkkXfmpuXyZamkmuqX\
m_oacqm_nwqx30$5$0$7$4$6(4/YWYgtmmuZWmmwqbiezm_10$5$0$7$4$6(4/XXXilWWXZq70$5$0$7$4$6(4/iWcheWXrpp\
WvYrp~WovYmhXnbqnpuiXjchWkZdgxeuwuxmXawpbawiXqphfydYvqszydimsuYrZpcnuqdacjXqZmcWwnchmZfqdhuqvYehq\
pvYgxcfcrft70$U/YWYmcemqnZeWXqXo70$5$0$7$4$6(4/cWYeejyagqsmXrp~eXZrnheyWqXmcoXz13$~2/$~3#0(1/$bB#\
1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYeejyYcqcXyXWmsmYy10$5$0$7$4$6(4/aWYeWjyWeqkWYrbmezXagpcF0$5$0$7$4$6\
(4/cWYeejyaguejyZeqsnZrphemuqXm_WZz10$5$0$7$4$6(4/aWXatmXvbqekmaolmmwYYqczWWgpkXYrjyezU2$~2/$~3#0\
(1/$X3#1$c3#1#0(2(2/aWYW~WXubqWkZWnleiXqZmcWwcWo72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWWYtmXudeWkXXYpcW\
wbWo70$5$0$7$4$6(4/bWXatmXagZdnYrfuezyYYmcWwagyezXqx30$5$0$7$4$6(4/aWYaduXvdqekXXgZemwqhiezYcgt70\
$5$0$7$4$6(4/fWYa~WYujyWkabotWYyesmfpwrntWXwZehWzWqXmsXcjyqkzU0$5$0$7$4$6(4/aWYeejyWeqkWYrdeWnwrv\
30$U/YWYokWmrZocmmqx30$U/XmbyyZWrXhWwdqXaajuYm_Xmmqht70$U/bWYW~mWuhmWkYYlqkewudeWzWqXm_XnegdajU0$\
U/ZWYaWzmqnleWyXWmcXnZgdajU0$l1/XWWmkewWWmkewy10$U/dWYW~WnaYoknwrn~mmmqndXYyYdyejarhhyWarhpsWbrfh\
imZrnqkjwYZWfzwqbYunwegtcjnWmqkjwgiqknmqb_eewegtkjU0$U/YWYadmmqbaWjnqbeWjnqx30$U/aWYatmXZes_iYrnp\
WXordpezYbes_iYrpheWwWedazXYfxmXordpejnqx30$U/YWYadfWrZokWorbmizU0$U/ZWccuumrZoczwbfd~eXZZskewqht\
azXwZWWjnqbmeF0$l1/cWYeWjyYcmcnYqnhuXyYYmcmuqnuuXwy10$5$h1$c5$q5$r5(4/aWYW~WYuZWWjYYetuWwy10$5$h1\
$c5$q5$r5(4/ZWWYtmWnndeiWqfiWjYy10$l1/dWYW~WYvduunwujiekafghfkYZehWzWqXmkewdsq70$l1/ZWYa~WXuXgekX\
YghemwnfhWmwqZqezuqZo_mYrhqezU0$U/aWYatmXvfqWkXXeZWzmqdueF0$U/bWYeejyYcqsWYagqkzwuZWWjXXflenYcgtk\
zmqv30$U/cWYW~mWagZlXXcgZtWarfq_nwXmqcjXegxejwWmqcnwqnqejaaeyezwrv30$U/bWYeWjyagiWjyZiWtmWnfZWzXc\
u30$U/cWYW~WYujyWkYbkmc_XYedWjWqfyeYwy10$U/ZWWhWWeXgtsmyWYociXWWbejXrdq70$5$h1$c5$q5$r5(4/YWXeleX\
XgdlWWqZkeewYgt70$5$h1$c5$q5$r5(4/aWYqkeyXbq_WzWbelXZvdasmWrfdWmwqZ_Wnwz10$5$0$7$4$6(4/ZWYWlmXuda\
akXnZmcmuqZseF0$5$0$7$4$6(4/bWYW~mWagZtmYrbaizydgWlnmwfiWjXqZmcWwfYw70$U/bWYeWjyacWtnXbeZtmuXeZWz\
ZZu32$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/aWYeejyXYYdnYubakWwWeqkiwaiqkeU2$j1/$xG#0(1/$YF#1$tC#\
1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/fWYeejyagWtnZYeZdYYbgpkYbhgxc_XYedWjWqlevYcrjp72$j1/$xG#0(1/$YF#1$\
tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYW~WYnnxuXyYYWfjwWgqczXdgqcjYeiqsjU0$5$0$7$4$6(4/YWWqcemrnhmm\
wWXsc_WWelumwYaqcjmy10$l1/aWYW~WYuhiekXnZmcWwXftumU0$l1/bWYqsmXrplWnwbYosmwaghlWWqZosmXrjqezYqdqs\
F0$l1/ZWYusmWrrZeewXcaajXrz30$5$0$7$4$6(4/XWWYdmWWZp70$5$0$7$4$6(4/ZWYgyjyYcW~WXubaeiwWeteentv30$\
5$0$7$4$6(4/XWa_cWptjZuuxy10$5$0$7$4$6(4/ZWYackWXcasjXZidcF0$5$0$7$4$6(4/ZWYemjyWbimjzXYZWjmYy30$\
5$0$7$4$6(4/cWYemjyagumjyWjimzZaixskXXYpcWwZiu70$5$0$7$4$6(4/cWYemjyWfamjzckqWjyYYdWjWnfZyXasfqmj\
x_10$5$0$7$4$6(4/ZWYW~WXwZacWwaau70$5$0$7$4$6(4/YWYcWzmsrZeWX_10$5$0$7$4$6(4/YXXmkeyYYokmwXndaiXe\
~ykmwXXhWwdtXqkiwXXhWwdtZiezwqZYsWqlkpcem_10$5$0$7$4$6(4/XWXeyjzYXqkWntZdmux_10$l1/aWXaejXZgps_WY\
bqkzXYfqkjwXndaiXqlykmwXXhWwdtXqczmmbWzpxqXYqF0$l1/aWYqsmXrfZi_WYbqkzXYfqkjwXndaiXqlykmwXXhWwdtXq\
kiwXXhWwdtfZaeV0$l1/ZYXqcmvYccuiXrftsmvZehuyXWYm_yXWYu_yXqfxceU0$l1/bWccejXrjhezWZclejwXZmuiXZbis\
mwqhpczmWaqkWYpbqczWZclejwqjZaF0$l1/WXZdiiwYZp70$g2$3$q3$p3(3/bWYeezXrfdWmurfdiWxWgdmmXaitkjwXame\
zwqjZaF0$l1/gWYqkmuWghWmWZgpenwcgxkzwqjWWnYrbqkmZrdqszWcgpejarftkjwqXeemXrfqejZrjtsXYbghezWdglejx\
XiqcnwegpkjwrZasmvYcwuiXrftsmWYgdnnwshpsnaYglimwcgpkjwqjZaF0$5$0$7$4$6(4/ZWWqkmWrbeejwuXauiXYaq_m\
Xrfp72$ZC/$mK#0(1/$xF#1#0(2/bWWYlWXudmeXZrfZtnZrZ_ejyZaaczWnfZeiwcmacF2$ZC/$mK#0(1/$xF#1#0(2/aWYW\
~WXuheWXxubaeiwWexWeU2$q4/$gM#0(1/$jG#1#0(2/ZWWYtWmufeWkXXYpcWwbem70$U/XWYoceWXfZajV0$X3$XM$v7$v6\
$m1$1%0$q8%0(1(3(1$1(2$h1$qE(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1$\
1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/YWYWejxWnZeeXsZqceU0$X3$XM$v7$v6$m1$1%0$q8%0(1(3(1$1(2$h1$c8$h1$sN(\
2(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$e8(3(4\
(2/YWWYdWXrbaejmy10$X3$XM$v7$v6$m1$1%0$q8%0(1(3(1$1(2$h1$qE(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(\
2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/ZWYWejxWnZemXpXeezWrjZaF0$X3$XM$v7$v\
6$m1$1%0$q8%0(1(3(1$1(2$h1$c8$h1$sN(2(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$\
v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/YWYqkuWrnZeiXXaqsjmy10$5$0$7$4$6(4/aWYatmXaYtckYenheWwWiqk\
iwZmweywsXs70$U/YWYatmmqZilmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$U/aWWYtmmqZo_mzXeqWzXXfdajyYjq_Wwa\
YokewXfZleuYmxzzXrZYsWktkhejwXXhWthtZqczmmbWtxxWgdczmmbWtxxbgpkeuYm_vjwWXw70$U/aWYYtmmqZo_mzXeqWz\
XXfdajyYjq_WwaYokewXfZleuYWzxzXrZYsWqlkhejwXXhWwdtZqczmmbWwtxWgdczmmbWwtxbgpkeuYm_vjwWXw70$U/YWWY\
tmmqZokmzXYYsWe~kdezmmbWwtxWgpkeuYWzxzXrfdaiXe~ycjmWz30$5$0$7$4$6(4/ZWWYlWmWdlmvxsjhumXpduyjxsrde\
iWqfmuyXclx_WV0$5$0$7$4$6(4/ZWWYtmXubiWXwvbakmuqXmcenagt70$5$0$7$4$6(4/XWbYezyXb_cmwWZq70$5$0$7$4\
$6(4/XWYocmmqdhWmvYitseWpbq_eWrfdajU0$5$0$7$4$6(4/XWu_cWqtXWkWitjp76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a\
3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYeejyaai\
ejyXYZWzYYu36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5\
#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYeejyYeWlWWagpsmYagp76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2\
(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYW~mWuhaakXXeZWnwnft\
mXYrv36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2\
#1#0(6$mH#5#4#3#2#1#0(6(2/ZWYeezwWmZeWXrdqkWU6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$\
_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYqcWyYcmejyXWeezuqbmenwrbm76$~\
2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH\
#5#4#3#2#1#0(6(2/YWYYdWXrbaejXy10$5$0$7$4$6(4/ZWcdemwYgZuiWXgpcWXrZqkuWrfp70$5$0$7$4$6(4/XWXqcewW\
v35$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$tB#4#4$t5#5$_A#5$y7#5$\
x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2\
#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2/aWYmsWWrZq_mwqXaWjxYWaezXrhp70$5$0$7$4$6(4/fWYeqmwZ\
eeyzYqjmczwrf~WjoXgZfzXaa_kXwcepkzZqXameXYnqszwZeeyzYqjmczwrfpsjmz10$5$0$7$4$6(4/cWYqcWXZYtkjYqfZ\
mmwYhq_WxrfmcmWYasezwshpsjmz10$5$0$7$4$6(4/ZWYisWWrbqcjWXZisWXrftcF0$5$0$7$4$6(4/bWYqsmwXmpeWXrfl\
ezYZgdlmuWetWnwZexWnwz10$5$0$7$4$6(4/bWYeejwZoZiXzXWqsmXagpsnwbiqkF0$5$0$7$4$6(4/nWYeumwYfqczwZeu\
knwcgp_XwqbYfzagepcmWYcqseYrfdkzbqXocjcqflWXxbghipwcitspptfp_ZwazyyzwqvmczdbzyyzwqbYWZxrbYfzXaihi\
zYrxqcjwgelXzadeZojwavqcjeqfxcuU0$5$0$7$4$6(4/ZXXmkmwXnlmmwXaqk_WWeleexaYlezU0$5$0$7$4$6(4/ZWYqke\
wnbqkewXZZemwnfhezmqv30$5$0$7$4$6(4/aWYqsmwZYqkiwWaq_WxXgp70$5$0$7$4$6(4/aWYwkmuWgddmXXgpezWXjp_m\
WrfqsmWrZpkF0$5$0$7$4$6(4/ZWYqsmwnZcmjwXZZmmwnfdezmqv30$5$0$7$4$6(4/aWYwkmuWgddmXXgpezuYYqczXXgpe\
zuXZuczU0$5$0$7$4$6(4/YWYcckXXYZlmuWeleeU0$5$0$7$4$6(4/YWacqzwXidWWxqXo70$5$0$7$4$6(4/YWYacjmsXYm\
jwXWwcjmy10$5$0$7$4$6(4/ZXXqkuWrpdqmwZodWWwYeq70$5$0$7$4$6(4/ZWYWlmXvZacWwXdqcnU0$5$0$7$4$6(4/dYX\
aezwYaksmXrbYWnYqhtczwsbgejnZgtcjWYZqseYbetsmwshhqnwYgpseXrjakjwsXs71$_9/$g2$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/bWYW~mWuhiW_Zcguc_XnbaczWqXmcYmy10\
$5$0$7$4$6(4/aWYa~WYubmWkXXYpcmuqjmeF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$\
zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(\
6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWWYtmXuZWeiwYcucnuy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1\
^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1\
^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYqceXWhxckWXaqceU1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$\
w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/dWWYtmXagZtXXZiZdoarlW~WXnfdWjWqpef\
jmckqsjU1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(\
2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0\
(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2\
(3/bWYWlmXagZdXZubaeiwWiqkiwdiqcXU0$5$0$7$4$6(4/aWcZemwYcqkkWYcmezU0$5$0$7$4$6(4/bWYeezwWcmezwvXa\
umwYgdWnYrht70$5$0$7$4$6(4/bWYqsmXZgtk_Yaeqc_WWeqkiwYcqcXZrx30$5$0$7$4$6(4/bWYeezyWfelXZvX_enwwhu\
ejacgddnXrbaejwWcqczYegdvnwfgt70$5$0$7$4$6(4/YWYqcmwXWWezwy14$~2/$~3#0(1/$~2/$qT#0(1/$X3$lu5$2$lH\
#1$c2#3#2(2$jJ#1$qU#1$nJ#1#0(2(2(2$jJ$c2#3#2(2$_1$c2#3#2(2$c8$c2#3#2(2$_7#3#2(2(2(2(2$vQ$2#1$lH$q\
U#1$nJ#1#0(2(2$XV#1$nJ#1#0(2(2(5$vQ$2$c2#3#2(2$lH$_1$c2#3#2(2$c8$c2#3#2(2$_7#3#2(2(2(2$XV$c2#3#2(\
2$nJ$c2#3#2(2$_7#3#2(2(2(2(5(8$zq2$2#1$c2#3#2(2$lH#0$XV#1$nJ#1#0(2(2$c8$c2#3#2(2$_7#3#2(2(2$XV$c2\
#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(8(2/XWWsceU0$5$0$7$4$6(4/eWYdejXZgpcWYrhismwYldmeWrhhyjwqXmejnthi\
smwYieymwqlukewrb_smZcidqzwYlpcjxWx30$5$0$7$4$6(4/XgdZZmyWWxXWWWWaqjdpzyjeupcmcuW_10$5$0$7$4$6(4/\
ZWYcWzyYYgzyatpdanyYacejwWeZkn~pijkdubWmorvzkp_mmaixknU0$5$0$7$4$6(4/ZWYgzyatphumyXbu_myYYmcWwmhy\
~ahpxXkXWevwy_xqZgyzYz10$5$0$7$4$6(4/aWYqsmwZoZeWXZgtcnU0$5$0$7$4$6(4/cWYeejyYeqsmXrphmnZpbqkkXnZ\
mcWwaiq_XapbqkF0$5$0$7$4$6(4/ZWYWtWrpnfkkrpnfcnvYoheWwWelenvYw30$5$0$7$4$6(4/YWYqkeygdZhmyWdeleuk\
WWWWWXjxvidlZY_qXtbqkeukWWWWWXjxvidlZY_qXtZWezwqfeziiox30$5$0$7$4$6(4/XXb_cmyXXtXWWWWXjxvidlZY_ql\
Zejuj_~~~dexkcxvxmmdjujWWWWeexkcxvxmmdzxXchejwXXtXWWWWXjxvidlZY_qlZWmwrfhziioZismU0$5$0$7$4$6(4/b\
WYeejyYcqsWYpbqkkZYoheWwWe~WXZpbqkF0$5$0$7$4$6(4/ZWYismyWdelWWrfeejYZchezU0$5$0$7$4$6(4/aXXadiXaZ\
aejXZgdlnmZiZdiXmYeezWqXqejwmbWgWwcYwknwZeZkWfndq_muqx30$5$0$7$4$6(4/ZWYaduWvbmWknYYqkjWbgdcjWZgd\
czXailsWwbchWnvYw30$5$0$7$4$6(4/cWYeejyaYatnZuhWXowudeWzWbgZfzuqZqezarZpcmYrf~eXapbqkF0$5$0$7$4$6\
(4/aWYwkmwXpdymybcqsmXrpheWwWexeexagtWjuXabknwghqswYrfpkF0$5$0$7$4$6(4/ZWchemvYoZyWzXWqcXXpbqcnXp\
bqkF0$5$0$7$4$6(4/Xmzmm~~~Xwspvk_cayfZYckjWmbmlWxqrkccWsfZaF0$5$0$7$4$6(4/YZXqseWrZmszWWipceU0$g2\
$3$q3$p3(3/ZWcheuuuXeejXrdisWXpbm_muYYqczXnbakmwqhp70$g2$3$q3$p3(3/aWYeumwrdukzWnXiejXnhtcmXrjp70\
$g2$3$q3$p3(3/ZWYwkmwXnZemwnZaimmsdaqmwshpkzWXjdumwrv30$5$0$7$4$6(4/YXXelmmYlxsWzXWmkentfZyWV0$5$\
0$7$4$6(4/XXZdquwaXqkzmXhxcjnXZscfWrjtcjmy10$5$0$7$4$6(4/YmtfWWWWaiZutqlg_mlaZuglhvXvXbeZpotomnhZ\
sZXWWWmmszisptXXlwmwvuWukjwYZezilshpsumrbYejwXZYezvYgpsuWrjpcerpnXmjrpnXmzwsfZaF2$~2/$qT#0(1/$X3#\
1#0(2/ZWYW~mWuZacmuqdmWF0$5$0$7$4$6(4/bWYusmwZgpemwYglezyWYiejYrbiejYrjtmmwZgpezU0$5$0$7$4$6(4/aW\
XatmmZepezyXWq_mYsbqcnYrbqkF0$U/aWYe~WXwbkezYXfdtmWqXmsewZgmsnU0$U/cWacejwYmpmuYrflW_ZZimcjYubaWj\
nWgdczXcehanZqhpsearbouXwrfp70$5$0$7$4$6(4/dWYeuWYrhtskZYmZfXZrnhemYrpqkiwWgqcnwnflWoYfgtsF0$5$0$\
7$4$6(4/fWWYtWmvfeWkZbmZvXygsqcpwWpxnYycYtWjYnfleiwYYpkWwWYpcYcjgxfjwlw30$5$0$7$4$6(4/eWYeezXqntm\
nZrnqcjXZgpWzyXYZWjZdmqkowqbq70$5$0$7$4$6(4/iWYeejyaYW~WZrdyWYwrnhvYybiqkXarntXYylkWgzerfdyXxlg~u\
YcqhpkkZnhacjYnfleiwYYpkmuqXmcaanghgjwXnucqwket70$5$0$7$4$6(4/dWXetmWZgpejwbo~WnwemZfeyXfu_nwXnpu\
mwaaqczWbg~ezuqXqezZrfxenZrnqczmbixezYhomkjwz10$5$0$7$4$6(4/cWYeezXqnhumwaetmnwvZWWjXckqkF0$5$0$7\
$4$6(4/cWYWtmXagismwrp~mmyYYmcWweguunvYgtkF0$5$0$7$4$6(4/bWYeumvYgtckXZeismwrhiWnvYgtk_WWehmXYbch\
ezwz10$5$0$7$4$6(4/aWYaduXachezyXWqsWYbchezwZequiXrht70$5$0$7$4$6(4/aWYqsmXpbqckWXaq_WYpbqkF0$5$0\
$7$4$6(4/YWWYdWXXehWF0$5$0$7$4$6(4/aWYW~mmudqWnwubiezWZgxejwXiqsnwqXiejwWiqcjXcgp_mvYiisWU0$5$0$7\
$4$6(4/fWYismwYcqc_YXiqckafkefjwbgZtWbrZmejYrtqcjWbgdcjXhgZfjwdeismbrhhvWYpbqkjwboqcF0$5$0$7$4$6(\
4/bWYYtmXuhuW_YZmZfXyacmsWwXeZWjaXx30$5$0$7$4$6(4/YWXaezyWYoyjwWZoyzWYgpkF0$5$0$7$4$6(4/cWYqkeotp\
lmmwamxeeotntWnwZeqk_aekmckYZYpsWwXeZWjbXb_kF0$5$0$7$4$6(4/aWXatmmZiZizXagpk_WWghumwYeqezwz10$5$0\
$7$4$6(4/dWYqsmXqptmnwXmZvWyYYafjwWcqczZeoqkzYcet70$5$0$7$4$6(4/aWYqsmWrnlmmwaaqk_WWehumwbcqkF0$5\
$0$7$4$6(4/dWYqsmWrppeXZYgpkkaXn_szYvnmezXagZ~WXqZmcWwgYYzjxeiqejwz10$5$0$7$4$6(4/aWYYzjxXaiejwvX\
aawxqZeeeotdmejwqx30$5$0$7$4$6(4/aWYisWXrphuiXZgpumwvZWWjXbeqkF0$5$0$7$4$6(4/aWYeezyWfalWWqZoyjwY\
gaavxZeqcjwz10$5$0$7$4$6(4/dWYqsmWrppeXZqp~eeotpdnnXagpk_XYedWjWqrWfeotjqejwqx30$5$0$7$4$6(4/gWYe\
WzmshlWXwvjyWowulqmXwudavowfuqszwZeqWzmshd~WXqZacjWqrmWpcshtsobrx30$5$0$7$4$6(4/cWYqcWXrdmWzmsfdd\
eZvZWezZYcqsWYrjt_nYcedqzwz10$l1/ZYXakexXihWzwYXemzwqbcejnqfZaF0$5$0$7$4$6(4/ZWYcmjWrZeejwsZWmWxr\
v30$U/ZWYWdiXe~WumwrXhWwdXYokzXrXhWwdYYokzXrv30$U/YWWYdiXe~WmmwrXhWwdXYokjXrXhWwdWZokjXrv30$U/hWW\
amWwrppanwbiqkjoagpznwcgtkkobgpjjarlqsmyYYmcWwajafjbrhp_YwiwqczmqfwezZegt_YocgdfjbrfpfpwqdmeXwrft\
70$U/iaXqkmwaXq_eXrhddvnrZq_mwaecezYrjqczZZgpcoagetczyabq_WcrhpqmwZwicmwrnheWwWedajoZgpepwrjmymwd\
gZfjwfgqcjbhumkjwz10$5$h1$c5$q5$r5(4/fWYeWjyagaWjZqnZfYydeqWjweehXzbudeWzWqXm_Xbqvm70$5$h1$c5$q5$\
r5(4/fWYeWzXqntmnWqlmc_Zaomcjbqdm_nXaetWjweeZtmuXYpcWwegeXjwhepWzZy10$5$h1$c5$q5$r5(4/bWYeWjwZepW\
jWaYmsWwqdmcF0$U/aWYW~mWufqekXnZacjWqZocXZz10$U/ZWYWleXXfdajwXflm_WWehazmYYokewqZocnU0$U/ZWYedWnq\
dWizWqbq70$U/XZXq_ewWeosewWaocvwz10$5$0$7$4$6(4/aWYYmzwXchejWXXukjXZelsmwXXusmwWcqszvYepkeWsbismw\
WcismwqXaaWxrZismwWfpsjmz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0\
(2(2(2(2(3/$aB#3#2#1#0(4/ZWYe~mWvbacnyYYgyzWrfdquxWgpceY_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5\
#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeejyWbedeYwbakWWrfZyWV4$j1/$X9#0(1/$X\
A#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWYeduWvfcejoWgp\
ceoZgx74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#\
1#0(4/WabgijU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$a\
B#3#2#1#0(4/XWWYdfWrfcejmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#\
0(2(2(2(2(3/$aB#3#2#1#0(4/WYXYleuYWzxjWrZYsWqlkpcem_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYqsWntnlmuxaasezwqdWlWWqbiezYYjqkjwau34$j1/\
$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWacez\
wYa_ckWZa_kWnYgtczXy10$U/YYXaazwXoZsmqlWhWqltXqkeuYm_vzWrfZsmplWhWqltbqczmmbWzpxqZaajX_10$U/ZWYok\
WzZYalWWqbocnX_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3\
/$aB#3#2#1#0(4/ZWXatmXwZWejXZghWnwz10$U/bYXaazwXolemmqrleXYqp~umyZamkWwWelajadw34$j1/$X9#0(1/$XA#\
1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/lWYqsWnZgtcjYujye_\
agopneZrhtX_daghX_egihYkgjm~vayecrcoarrhoecrhlnecrhh~bgvraXjaqlacjZnftWjYqdmsWwXeZWzily34$j1/$X9#\
0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeduXwZW\
ejYYgpumw_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#\
3#2#1#0(4/dWYe~WYwjymjYvXkekafihXknacqkjnaaqkjwYZiezwqbcmmwrfhaWZrhdczbYjqkjaYjqkjV0$U/ZWYokWzZYa\
lWWqdocnXz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#\
3#2#1#0(4/ZWXatWnZgdlWWrbiejXYfqkzU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3\
#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYe~WXwhmmXwvliW_XYedWjWqleinwz10$5$0$7$4$6(4/aWYW~WYXeZdeYvba\
WjWqjacnU0$5$0$7$4$6(4/aWYatmXnnhenuubaWjWnftmnU0$5$0$7$4$6(4/ZWYatWmubmeiyYYmcmuqXseF0$5$0$7$4$6\
(4/aWWYtWmuZmezuWgqczXbgpmmwz12$j1/#0/$5#1$0^#0(1$7$4$6(4/aWYqsWyacalmuWetmmXrx32$j1/#0/$5#1$0^#0\
(1$7$4$6(4/ZWYeezyWYimmwz10$U/ZWYa~mWXfhlWWqZocnXXfx73$ZC/$tm1/$mK#1(1/$hnA#1#3|$fu9#1#1#3^#1#1^(\
3(2/YWYWdmuYYm70$l1/YWcheeyWaqkiXXchmmwy12$ZC/$Xl1#0(1/$xF$ii2#1#0(2$df1$ii2#1#0(2$wp3#1#0(2(2(2/\
ZWYWtmXufWakXXeZWzXWv32$ZC/$Xl1#0(1/$xF$ii2#1#0(2$df1$ii2#1#0(2$wp3#1#0(2(2(2/ZWYW~mWudWakXXeZWzY\
Wv32$ZC/$Xl1#0(1/$xF$ii2#1#0(2$df1$ii2#1#0(2$wp3#1#0(2(2(2/ZWYusWXsnZeWXsXo70$l1/ZWYeejyYcq_muuZW\
WjXaYp70$l1/YWYcckWYgdmmwYYp70$5$0$7$4$6(4/eWYeezyYcqcnYrjyezwvhyezarhuezZegtckXXeZeiwZiWfjbrx30$\
5$0$7$4$6(4/cWYeezyaguezyWhaduXvdeezXXgpsWWrf~WnweoqkXZrht70$5$0$7$4$6(4/bWYeejyWeqknwagqkmwaaqkn\
Xrhp70$U/ZWYokWwYmZeyXYYaajwy10$5$0$7$4$6(4/lWYW~WYbgZ~XacgZtobbed~Xarleyjyhoq_Yntn~nXynwWdqcudfy\
jcYlpcrvagvgzwYl~wiYrirkjntfdlqburaXjaqlmsXwbepWzmYllezuqbmkWwWYpcbhpfyYswrb_ksvakXhzwYlpkF0$5$0$\
7$4$6(4/cWYicXXZgtk_YccpuWYrhdlentZqkentXqcjZYlhmuxqlicXYbgtsuxZcpWnYrhhyjwz10$5$0$7$4$6(4/ZWYctm\
WZgZtWYrbaijyYYmcWwaYs70$5$0$7$4$6(4/bWYctmWZgZtWYrbaijyceWdoZufiWjXqZmcWwfYs70$g2$3$q3$p3(3/nWYW\
~WYbiq_yXdgpc_agiyezvXsqcjycqyWowpbqfjwu~WYoarZlkmcrfZtaefqqkyvY_qcjyqcfvowndlWpwqnlXpwpbagzbigls\
WnohZ~bhuZrnpwpZegjwXxufjwujvvpwndduqwqZwvpwnfZlentrqkentpqkiwXb_cownfdquxdgdczmYlxezuqZgyzYrZpke\
ntfqkiwZYpkentbqkiwXb_kmwnfdquxWgdczbwihyzjjihyjwiY_Xqwnf~Xqwpbeqywq~WgzupduqywqjhyzjX~WgjwlWr_iX\
Ybtczdmgl_Wpohpsjntfp70$g2$3$q3$p3(3/aWYeezvWcqckXZglcWYrZcyjyXWmsmmy10$g2$3$q3$p3(3/aWYeezupXiej\
yYcqkyvWeqkumtndWWwYYo70$5$0$7$4$6(4/XWcpefuYWcuzwYlZuiYbXhWuWthhyjwWcpefuYWcuzwy10$5$0$7$4$6(4/X\
WcpefuYWcuzwWcpefuYWcuzwy10$g2$3$q3$p3(3/YWYYtmWuZaquxWgpsmXqb_keU0$g2$3$q3$p3(3/dWYeejyaaqkeyXiq\
_nwbgZfjWcg~ejarfqcjZdgtejXegtsXYrlWfzwy10$5$0$7$4$6(4/eWYW~WYbed~XXujyWzaYlhnuxqpxeXyacmsWwXeZei\
wgseyjcYlpkF0$5$0$7$4$6(4/fWYeejyagiejyZeq_XntndnYyeiq_YntntXYybem_WwXb_smwnfdWjWqzuWjcYllnuxqx30\
$5$0$7$4$6(4/cWYikXXZgtk_YcctuWYrhdlentZqkentXqcjZYlhmuxqlikXYbgtsuxZctWnYrhhyjwz10$U/WbXsqF0$5$0\
$7$4$6(4/bWYeejyYcqsmmrntmWydiW~WXqZmcWwegm70$5$0$7$4$6(4/XWctWiXaZysuxWctWiXaZysuxqXikXuYecujU0$\
5$0$7$4$6(4/aWYaejXYgpckYpbaW_WWetuiXZchmjYpbm70$5$0$7$4$6(4/cWYeejyaYatnZunqW_XYedenwnfZenwnf~eX\
arx30$5$0$7$4$6(4/ZWYqcWmrnlWeyXYZWjYYcqkF0$U/aWWYtmXXeZdnYubakmuqXacjZau32$j1/$X9#0(1/$u6#1$~F#1\
#0(2(2/aWYqsWyacWlmuWetmmXrv32$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YWYcejyWYheWU2$j1/$xG#0(1/$YF#1$tC#1$t\
G#1$zG#1#0(2(2(2$yG#1#0(2(3/eWYW~WYXiZ~WZunqWkagsqckahuqsjmuhacXwZYpsWwXYpcWwhWo72$j1/$xG#0(1/$YF\
#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWWYtmWufqejmWhZtmWqXacjYbiqsjmy12$j1/$xG#0(1/$YF#1$tC#1$tG#\
1$zG#1#0(2(2(2$yG#1#0(2(3/bWYeejyYeWlXmubyezWdgtejwWkqknwqdyejmWhp72$j1/$xG#0(1/$YF#1$tC#1$tG#1$z\
G#1#0(2(2(2$yG#1#0(2(3/ZWYqsWyWYleWXrjZaF0$l1/bWYdejWnbqckYXYlejycaa_mwubaeiwWe~mXU0$l1/cWWYtWmuf\
WakZZmZfXygkWlnuaYp_WwYYpkmuqXm_oagep70$l1/aWWYtmWZeZlmuWYpkXYqhiWjU0$l1/YWYaWjyWYeqmwy10$5$0$7$4\
$6(4/YWYdWzWWip70$l1/cWYeezWZgpejxubiejXagtejxYiqc_WWehumZrv30$l1/cWYeumwsntWXyXkqkiWdgpezuqliezZ\
agxejxdaqcF0$l1/ZWYac_XXYZlmuWepuWU0$l1/XWcZWeyXXhWwdtXqkeuYm_vjwWXw70$l1/ZWYusmwWaqkWXrZpcF0$l1/\
YWWcejyWYWaF2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/bWYW~WYbgZlXZrbWtmWqXmkXYy12$q4/$oW1#0(1/$jG#1$wg1#1#\
0(2(2/aWYqsWyXeqkeyXgqkiWZgpkXYrdm72$YA/$xX1#0(1/$aS#1#0(2/ZWYW~mWuZWWjYZu32$ZC/$cd5#0(1/$xF#1$df\
1#1$kd5#1$dd5#1#0(2(2(2(2/fWYqkeyZeqkeycgmejyeeiejygmWdZbuzqXZxujqeiwaYp_WwYYpkWwWe~XeU0$5$0$7$4$\
6(4/aWYelmXrZalXXagZtmWqXmsXY_10$U/ZWYmsWzWamsewXcq70$U/aWYWtmXvZWWzYqZosWYbet72$WF/$fr1#0(1/$ak1\
#1#0(2/eWYqsmXrhZemwrbiejybiyejyeeqejygcmejyfeqejyacmfjwYuqsowqZyejarrqcjWdgZfjZrhqczaig~Wowy12$W\
F/$fr1#0(1/$ak1#1#0(2/aWYYtmmuZiezXrbqcnwbgdumwZgpezYrfZumwagtejwWeqknwqdeejYbgt_WXrhpenwy12$kG/$\
yH#0(1/$eI#1#0(2/bWYW~WYubuW_ZcmleiXnfdWjWqhuWF0$5$0$7$4$6(4/ZWXaWjXspZumWYet70$5$0$7$4$6(4/YWWYt\
WmuZacmuqba_WU0$5$0$7$4$6(4/eWYeejyagiejydmWtYZurqWYxcgZdnuZehWzWqXmsoYiip70$5$0$7$4$6(4/bWYeejya\
gu_WyXWiezuqbqmXxZgp70$5$0$7$4$6(4/gWYemjyagumjyecuWjygcuWjyiiaXjykwWlXYqdacjXqZmcWwjuynjU0$U/cWY\
W~WYujyWkaZgmc_XYedWjWqnquXwy10$U/bWYW~WnYgpWjycgWteXrZacjWqleymwqhm70$U/XYZscmwYbsckuYoxbiXWz~cm\
wnXhuvdmbWwtxXgpkeuYm_vjwaddmumrZqkF0$U/XaXqcfprnZ_migdW_WWthycmwnXlufcYWlWykXkdejwXXhWwdtfZkWeYb\
skmwz10$U/YWYmkemqnZeWXqZo70$U/XcXqsfuXerckuZoXxZuZWigtxWgdcyXdrtXyXWnpuzWrfdaiXe~ycjuYWamunrZqkF\
0$U/ZWYmajXrrZmmXrfpymwqbokWnYeokzXrx30$U/ZWWYdWXqXiejwXfdummqhheF0$U/aWYeejyYeaazwYcqk_WnXmkewZg\
aazwYw30$U/ZWYqsmwWaqkmwy10$U/aWYWlmXagZlWWnfpenwZu30$U/ZWYeejyYYelWWqZokuXrfiejV0$U/aWYmsWyZeeWj\
zXWmkewYgu70$5$0$7$4$6(4/bWYqcWXrndumwXeqezwvbqmnwrjWtmWqXm_WYrlq70$5$0$7$4$6(4/aWYW~WXrZYlWYrhqc\
mYrfpmmYrhtWF0$g2$3$q3$p3(3/aWYWlmXufqWkXnZmcWwaim70$5$0$7$4$6(4/ZWYeduXwXgm_mYlhezWWgpkentZeezwq\
ZsmjntdqkuYqb_cnw_10$5$0$7$4$6(4/bWYammwZgxckXZgtejXudmezYrdmejZrpheyWqXmcuXz10$5$0$7$4$6(4/YWYWd\
mWWfhWF0$5$0$7$4$6(4/cWYqsmXrfqejwXgZdmWYglWXXrhtmXXrhpcF0$5$0$7$4$6(4/eWYeejyaguejyeaqWjyYqqkWbr\
fZmowqpefjYbg~WowqrqcF0$5$0$7$4$6(4/XWYcdWmXjdeyU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYqsmwZaqc\
kWXaiezwacqcF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYeejyacqkeyXgqsnwWiq_mwqbqejZrduejU0$5$0$7$4$\
6(4/ZWYeWjyXWYlmuWelWnuy10$5$0$7$4$6(4/YWYucmyWYWazWYet70$5$0$7$4$6(4/YWWocmWqpZWeXz10$5$0$7$4$6(\
4/ZWYqcuWrnZeWXrducuXsv30$5$0$7$4$6(4/aWYqsmmqZqckWXaqcXxZaqsWwaip70$5$0$7$4$6(4/eWYqsmwZgZemwagZ\
tnYdgZlYXagZloXudeenwnfdenwdgpcmYrnqkiwhgq_nwboqcF0$5$0$7$4$6(4/YaXqkmyWZalWoWgpcuXz10$5$0$7$4$6(\
4/aaXqkmyZaWduXvZoyzmcihyzyXf__mwXb_smwnfdWmwqZgyjXdgtcjYXlusuxcgt70$5$0$7$4$6(4/ZWZYmjntZqs_mXih\
yjXrdalWWqXomF0$5$0$7$4$6(4/cWYcmjntbqc_mYihyzXrZgmjntfqezwvhayWxYlxezwbkqkkXXeZWzXcmqkF0$5$0$7$4\
$6(4/aWZYmjntrhuWYrpdWmwXbusuxZgdqWxYlpenwrx30$5$0$7$4$6(4/aWXeleXsb__mwaodWmwYYkmjntfqkjXbgt70$5\
$0$7$4$6(4/cWYcWjntbqckYbgpeeXqb_snwrpdyWwYltunwrZkWjntfqskXnZmcWwckq_WV0$5$0$7$4$6(4/aWXetmmZehy\
jYrpdWmwYcqsmmaehyzYrht70$5$0$7$4$6(4/aWYqsWzWfelentZqkentXaezwqZsWjntbiezwXhmsuxagx70$5$0$7$4$6(\
4/aWYeezyWbelXYubaWmwnflWXZrx30$5$0$7$4$6(4/YWXaluWrbalWWqXkeF0$5$0$7$4$6(4/ZWYadmXXelmWwz10$5$0$\
7$4$6(4/bWYusmXqbmWjxvXqmWxaYukF0$5$0$7$4$6(4/YWXatmmvZWejmXdusmwz10$5$0$7$4$6(4/aWYusmXspZWXXsda\
mzU0$5$0$7$4$6(4/eWYalmXaiZ~WZdiZloYsrymzyZaaczWqXmkoZstenzU0$5$0$7$4$6(4/YWXedeXvZWWjmYcmkF0$5$0\
$7$4$6(4/aWYeWzXrjZemXrjhumwsv30$5$0$7$4$6(4/cWYa~WYrdqezyZeuejwagqszZvbaWjWqdWfF0$5$0$7$4$6(4/ZW\
XatmXvZWejYnbq_muYgt73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/lWYeumwrZmenwrfZ~XarpW~YcdgZtpdc\
gZdqZrhuezZrn~nowcoqsowudbwZwuhnYkeemZfyZnfxWzYqfm_WwYedWjWnf~Yqdrv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2\
/fWYYtmXagZtnZegZtoXuvqWYxuvqX_YaYp_WwYedeiwWYpcoartmfjxXv30$5$0$7$4$6(4/cWacejyZagejybiu_nwbiucu\
wubakWwWetmnZsnqczXz10$5$0$7$4$6(4/cWYemzXYltc_YWnlWXxdglWXxba_kjyYYdWjWqlmeXxegp_mU0$5$0$7$4$6(4\
/bWWYtWmufqmjZrfqmjmrnheyWqXmcnYci~ejwZw30$5$0$7$4$6(4/ZWXamjXrfZaewuXWiWXsdqcjmy10$5$0$7$4$6(4/Z\
WYwkmwXnZimmsrpmumrdqkknYgdWmwqhieexrbs70$g2$3$q3$p3(3/aWYqkeyZeaqzWrndeiWZgpkmYrfpumwbYwcF0$5$0$\
7$4$6(4/aWYaqzwYghqmwvbaqjXXjtcXXXjtk_YZYwkjXZYwkjYrnheWwWepeexpbeinwz10$5$0$7$4$6(4/ZWYaqzwYpZym\
yXWqsmXXjtcnwYfqkF0$5$0$7$4$6(4/YWXaqjzXaaazyXWqsmmsbaqzwZaaqzwz10$5$0$7$4$6(4/aWYeejyWYZWnwqZmee\
xrdmeexrbqcF0$5$0$7$4$6(4/bWYeejyYcqsmmagqczwuZWWjXZYsmnwqhp70$5$0$7$4$6(4/cWYeeuXagpkzwubieeYbgp\
kzwZYoenwqhd~XXvbaWjWqnqeeZdgpkzU0$5$0$7$4$6(4/bWYqcWXrppeXXXgpk_WWetmXXagpkF0$5$0$7$4$6(4/ZWXade\
XZghlmWWgpceXXdmejwrx30$5$0$7$4$6(4/ZWZYemwqrdumwXndWmuqbmeywYcqsF0$5$0$7$4$6(4/ZWXatmXrXclWWrbay\
WYrftsmU0$5$0$7$4$6(4/ZWXeleXvbmekXXgZemwqhmenwz10$l1/XWXidWWYfZimU0$5$0$7$4$6(4/bWYa~WYrhmezycgq\
smyYYmcWwbiqcnU0$5$0$7$4$6(4/YWYakkWYYakF0$5$0$7$4$6(4/bWYqsmyWfelWWrheumwcitkXYcitkF0$U/YWXelWnY\
gZleuYm_vzWrZYsWqlkZejwmbi_XuYe~uzXrfdaiXe~ycjmZy30$5$0$7$4$6(4/cWYeejyaaqknwYcqc_ZbcqckXnZmcmZrf\
ZvnwZu30$5$0$7$4$6(4/cWYeejyaag_mwubwezXrZYtmZrnqkWarZpkentXWfzYrhp_XardqcYZrv30$5$0$7$4$6(4/XYXs\
cmwWv30$5$0$7$4$6(4/bWYusmXagtk_XagqkzXWhZlWWqbieF0$5$0$7$4$6(4/ZWWYdWXrdqsmWZgtsWmrv30$5$0$7$4$6\
(4/aWYW~WYrbWdnYrXYtmWnfZWzXWv30$5$0$7$4$6(4/aWYWlmXufWakXcgdkWZrfZmnwqfuejmy10$5$0$7$4$6(4/aWXet\
mXrfWlWWqdmezYYex70$5$0$7$4$6(4/WXn_cumelx70$5$0$7$4$6(4/ZWYqkeyXZaduXwhai_XYYqcjWXgpsnYrZs70$5$0\
$7$4$6(4/ZWXaejzWcammwZet70$5$0$7$4$6(4/bWYqsmwZaqckWXaiezwYgqkmwqfiejXbgdejwy10$5$0$7$4$6(4/aWYe\
ejyWeqkiXZgpezWagp70$5$0$7$4$6(4/aWYeejyWeqkyXaghezWagZazU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYeezwYm\
ZeyXXaiezwy10$5$0$7$4$6(4/fWYeejyagW~XXupefnwuhuezbcgdlZavrifkZbepWzXnfhWzWqXm_pcz10$5$0$7$4$6(4/\
bWYa~WYXgZlXXrZgejydgW~WXqZmcWwegq70$5$0$7$4$6(4/cWYa~WYvjeWXwunye_XYedWjWqpquXwz10$5$0$7$4$6(4/b\
WYqcWXZetk_WbgdmmwuZWWjXcghWnwYgqczU0$5$0$7$4$6(4/aWWYtWmufeWkZamlmmuqZmcmuqjyeF0$5$0$7$4$6(4/eWX\
etmWufqW_ZemhnnYqnhvYyjqWtnYnfpeiwZYpsmuqZacjWnfhnpU0$U/aYXqsewXamcknagZajXZeZlentZqkymYlZejwbYgW\
jU0$l1/hWYeejyaaqejyZeq_mZrnpunwaoqc_YfqukzYXhZdpcrjaijyliWlabulueiwbepeiwZeheiwXeZeiwnav_Zerv30$\
X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYWtmXufaakXcg~ezWcg~ejwWiq_nwqjyumwrjyejU0$l1/cWYqsWmrnpeXydiWtmu\
XeZeiwcmu_WYrv30$l1/ZWWYdWXrbaezXWhp70$U/bWYeWjyZeWlWWqbwezmqbmseZrZo_mYqfp70$U/bWXeteXrZm_WYqnhq\
nwYfpeXwuZYsWqlkhezmYldejwXb_cmwnfZsmvdWhWwdtdqczmmbWzpxqfyeF0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/cWYW\
tmXagZlWZrlqcWZrlqcjXckqkjYbgxunwrv30$U/ZWYeWjyWYimWwy10$l1/cWYeejyaaqejyZeq_mZrnpunwamqc_Xnbmkmu\
qXm_XYsXo70$l1/aWYW~mWuZqejWbgpkXYrhiejU0$l1/ZWYemjyXWYlmuWelWXxWv30$U/aWYa~mWuhmekXXeZWzmqjmeF0$\
U/YWYeajyWigejwmZmazWdbqcyWbft70$U/YWYeyiXrndavxWgd_eotZqczmqbaeF0$U/aWYa~WYuheekXXeZWzmqhmeF0$5$\
0$7$4$6(4/ZYddWmwXmduWyXaYezuqfmWzXz10$5$0$7$4$6(4/dWYW~WYrhW~XZuhafzYcgZlnaufieiwYedeiwWetunbrv3\
0$U/aWYW~WYubqWkXXeZeiwbem70$U/ZWYokWyXcWlWWnfpeewZu30$U/ZmbWWaWrZqciXWWXejmrnZuWwXfZsWWmYqsmwZw3\
0$U/cWYW~WYufuWkadm~eXyacacjXqZacjWnftmYU0$U/dWWhWoXXamkzyagWlnZulaX_aampumuqbmkmuqXmkewhWhWoXckm\
kzU0$U/dWYW~WYujyW_aaimc_agopeyXnfhWzWqXmkewfgyWzU0$U/ZWYWdmXqZokmXYet70$U/ZWYYtmmZedleuYm_vzWrZZ\
WjuYk_XiXe~ysmwqZYsWqlkp_WXaet70$U/YWWYdWXqbokmmYet70$U/YWYYdWXqZokmmYet70$U/gWYWlmXuhuW_Yeasckaf\
mlXZykuadqdu~afkanlmseZrZpkXwYfqkiwZehWzWqXmkewoueizU0$5$0$7$4$6(4/YWYaWjyXaWlmuWelWeU0$5$0$7$4$6\
(4/aWYqsmWrjleuWrhddmWYgpuWwYgt70$5$0$7$4$6(4/eWYusmXrpheXZrnhWoZrnhfeydsafjyacmsmuqZefzZrfZunwqt\
efzaggx_nmggtkF0$5$0$7$4$6(4/bWYqkeXsdaezwYeaezwqpZeWXrZkmjYrdqejwYgt70$5$0$7$4$6(4/eWYeejyagiejy\
YY_mzYrlWfjwvpefnwudasWwXeZeowqbafzuqhuezmfiZnnwrpinnwrft70$5$h1$c5$q5$r5(4/XWXeluntXqcuWZlx70$5$\
h1$c5$q5$r5(4/eWYiyjzZeaWzyckWXzycqW~oYZlh~YZZlhdobujqWjYqdmsWwXeZeiwhmu70$5$h1$c5$q5$r5(4/bWYe~W\
YujmW_XdmlmmuqZacjWnf~eXV0$5$h1$c5$q5$r5(4/ZWYW~WXuZWeiwYeq72$j1/$i8#0(1/$u6$J#1$A#1$W2#1#0(2(2(2\
$tb1#1#0(2(2/ZWYackXZYZlWWnfhWXU5$j1/$i8#0(1/$1/$tJ$C#0(1(1/$tJ$R$vE#3$qB#3$e3#3$p7#3#2(2(2(2$rW1\
#3$nR#3$vo1#3$wK#3$W2#3#2(2(2(2(2#1(3(3(1(1/$u6$Zz9#4#3#2(3$az9#4#3#2#1#0(5(2/YWYWdmWYu32$j1/$xG#\
0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYac_WZeqmzwYldc_WWYp_WYbiukjntv32$j1/$xG#0(1/$YF#1$\
tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYeezXqb_ckYbiqc_Xagxunwqb__mZaitsuxnnheentZqcjWqdmWoYshhyzuy1\
2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYac_mYlZumwrbmezWZgpsuxYcmmzwYldcF0$5$0$7$\
4$6(4/YWWqkumrnhmmwWXsc_WWehmmwZcqczmy10$5$0$7$4$6(4/XWYYdWWXgpkmWrZcijU0$5$0$7$4$6(4/YWYmkevuXam\
WwXv30$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5\
$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1\
$a3$h1$fG(2$q5$r5(4(8(2(2/ZWWYtmWZeZlWWqdmWF0$5$0$7$4$6(4/YWYamuxqrZmWntZheWx_10$5$0$7$4$6(4/YWa_\
kWzWYemzWYlx70$5$0$7$4$6(4/cWYW~WYujyWkYYhxWYwudaquxYgdczmYldezuqZgyjWrfpmXaqb_cF0$5$0$7$4$6(4/aW\
YaWjyXcmWjyXYZWzXYhpeXwy10$g2$3$q3$p3(3/YWYmsuxYhZeWwy10$5$0$7$4$6(4/aWWYtmWufqejmbgZtmWqXacjYbiq\
cF0$5$0$7$4$6(4/aWWYtmWrdaajmrntmWyYYacjWqjmumwy10$5$0$7$4$6(4/ZWWYdWXrbaezXXfZijU0$5$0$7$4$6(4/Y\
WYWijyWYWaF0$5$0$7$4$6(4/bWYeejyaYiWjyZeqcXwceqckXXeZWjZdgqcF0$5$0$7$4$6(4/aWYeWjyZYYlmYrZZenwnfl\
enwbehenwy10$5$0$7$4$6(4/YWYWdeXwZacWwWbq70$5$0$7$4$6(4/YWchWuvYmZmmvYYisWwYaqcF0$5$0$7$4$6(4/WXZ\
ccu~10$5$0$7$4$6(4/XWYcckmXqdWWwWZcsF0$5$0$7$4$6(4/YWWYdeXwZWWjXZ_30$5$0$7$4$6(4/YWXetWmvZWWzXY_3\
0$5$0$7$4$6(4/aWYqsmXrrZmmWrfiejV0$l1/bWYemzwZeukzmWYeWzwsdmWzwqbYezmqbYezWaghumwqhpczmacmseWrZsc\
jwsXo70$l1/aYXq_uWrXu_uWrXmkzwYbqseWWchewWpbqszwrfp_mupdiuyXYbqcjwsXo70$l1/bWYdezvYcokmvYai_mwZZk\
emwqhdumwaai_mwqhpcjXYaqkzWpbianwXdaejwrftkmvYWismnZchejwrdcymWrftkuwqfxceU0$5$0$7$4$6(4/YWYYdmWY\
cZeF0$5$0$7$4$6(4/dWYeezyaYW~WYrjyezyfmyejyZamkWwWYp_Xbz10$U/YWXmkmmqnZeiXXfdWF0$U/ZWYocewXYoc_XY\
mdeiWqZocXXXfx70$5$0$7$4$6(4/ZWWYtmWuZWWzmqdmuiWz10$l1/XWYYdmuXdhuempbqczWy10$l1/XXXYejwXv30$l1/a\
WYeejwZmZeiYXausmXXftcjU0$l1/YWXatmuXauskuYk_XiXe~ykmwXXhWwdtXqczmmbWzpxqdasmXsz30$l1/aWYeejwpbia\
zWZgZdmWpbiajXaacezXrjhumvYgxkjU0$l1/ZWchuewXaqckWXchWznqXgumw_10$l1/YWYdmkXXqdWmwXfZqmmsdusmmsdm\
kzU0$l1/ZYXq_iXZfdmeXrhZdWnYZismwrdoseXZgtcF0$l1/ZWchuewXaqckWXYlsmnqdeejU0$l1/bWYeeywqdmejyWYmen\
wYcqcjU0$l1/bWYeezXagp_iXZdismwqhdmmvYgluiXWgxcnvYcokjwWYqkWXpbq_mvYWqsjWXgtcjyWaqumwaYqczvYckeyv\
YgpkjXXgp70$5$0$7$4$6(4/bWYeejyagqkmyZeqcnyYYmcWwckqknU0$5$0$7$4$6(4/cWYWtmXuhuWXwunue_XnbaczWqXm\
kYaaet70$5$0$7$4$6(4/cWYeejyagumzwXolWnwaoheWwWexunwcmqkXwz10$l1/eWWqkmvYcguiXrftcmWrdmejwZhqsnwq\
dmeznbgxejwrdYmmwbeqczXcgxkzYaglmnwshp_mvYcsuiXrfZejwWWyezwqfZWmwdgZemwZeqcznbgxejwWYqkznWaqkXYrf\
lmnwshZmmwrfluiXZhismwqfismncchejwrfZumvYcsuiXrftcjwsXo70$5$0$7$4$6(4/XWWY~eotXqkmWalxceU0$5$0$7$\
4$6(4/YWYalWouZoyzWrZoyjWrZp_mXalx_mmsx30$U/YWYelmmqbaajyXXhWwdtZqkeuYm_vjWrZpkeuYm_vjwWXw70$U/YW\
YetmmqZaajyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/YWYetWmxZaaiXe~ykmwXXhWwdtXqczmmbWzpxYgpkeuYm_vjw\
WXw70$U/WYXYleuYWzxjWrZYsWqlkpcem_10$U/YWXelWXvdWa_mmbWzpxYgdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$5\
$0$7$4$6(4/YWYaazwXWeijwrXaezWXfhammshpkjxYXYemwshpsemWXuceWshxkjwWv30$5$0$7$4$6(4/ZWYW~WXuZgyzWr\
ZgyjWrZpsWYsb_ceU0$5$0$7$4$6(4/YWXeteWrbamjXXex70$5$0$7$4$6(4/cWYWtmXaitejydchWiXaZycnYsjqskXnZac\
jWqnisWuYecuzX_10$5$0$7$4$6(4/ZWYWkWitplmWqtZmk_WWepuWptx30$5$0$7$4$6(4/ZWm_kyWsbadmWelhWzuZw30$5\
$0$7$4$6(4/aWYcWzWpbWsWoXktckXpbWsWoXkluyXrbisWuYecuzmYetsknXgdseWrfluiXmbmimxYfi_mwrheWzYYixsF0$\
5$0$7$4$6(4/YWXaWzvYoZeewWZcmWwpbmsF0$5$0$7$4$6(4/YWYm_iXWZWWzvYw30$5$0$7$4$6(4/YWXamzvYoZeewWZcm\
WxpbmsF0$5$0$7$4$6(4/fXXukmwWaqczXsZYmjYrXqejwciddoaqZcmzYrZcmjXrjdmnwXcqsjwuZWeiwegukYbqx30$U/bW\
YW~WXagZ~mYrdaijydgW~muYedWjWqnmWF0$U/ZXXetmmufeumwudmezXXhZdiXf~WsWe~klejXqXhewdmbWwtxXgdcjuYo_X\
iXm_zcmwnfZsmplWhWqltjqczmmbWzpxqhumF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0\
(3/cWYW~WXuhuWkacguckaampumuqbmkWwWehXeU0$5$0$7$4$6(4/bWYgtmXufaakZZkqckYegpekYZYpsmuqZmcWweiu70$\
5$0$7$4$6(4/WYbgkzmy10$5$0$7$4$6(4/ZWYcuiXYgpckWXYguiXZgpcF0$g2$3$q3$p3(3/bWYeWjyaYYtmYuhyWkaWnpe\
yXqbmkmuqXacjZXv30$U/XYdhWmvYoZsmqlWhWe~tXqciXtzYsWm_ldemwrfdaiXe~yczWpbeajnXchezU0$5$0$7$4$6(4/b\
WYqsmwXmpumwbYeejwZgdlWWqhmezXsjmezU0$5$0$7$4$6(4/bWacezwYopeWnYgtszYvZWWzYaixeF0$5$0$7$4$6(4/cWY\
eWzXagpkkYbgxe_WWehuWYqlmkF0$5$0$7$4$6(4/fWYeWzyagumzwdaukkafqmkkXXeZWjZdmukjbZituYwqx30$5$0$7$4$\
6(4/XXZYuiXqXisWxy10$5$0$7$4$6(4/ZXXmkmwXjheyWrZaqjxqbaejWXgxcjmy13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$\
nD#2#1#0(3(3/bWYeezXagpckYbgZinwuZWWjXZeqcF2$~2/$~3#0(1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$v6$m1$1%2$\
q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(3(1$c3#2#1(2^(3(2/YWYWtWmuZWWjXWv32$~2/$~3#0(\
1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$v6$m1$1%2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(3(\
1$c3#2#1(2^(3(2/XWWYdmWWv33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/dWYeezXagxckXZgpenwsjyejyXW\
msmZegp73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/eWYeezXagxckZdeqc_aecqckXfgdkmZrZpcmYrfhfnwek\
qszaZgp70$5$0$7$4$6(4/ZWYaduXvdaikXXgdWmwqdqezYz10$5$0$7$4$6(4/dWYa~WYnnxmmudiZdoanntmXbqnpuWwYYp\
kWwWeZfoU0$5$0$7$4$6(4/XfZckzmaXqcjmsfpqeWshpceU0$5$0$7$4$6(4/bWYemjyaYWlWZrXuejwcgqsnXaitcF0$5$0\
$7$4$6(4/XWYZWenWgxczU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYqkumrnlWnwXZsc_WnXmcnYrbiejU2$~2/$~3#0(1/$\
X3#1$c3#1#0(2(2/aWYYtmWufqWkZXnlmWwXgqcjWbgpkXZrZcijU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cWYqsmXagtckZY\
mdWWXrfhunwaguezwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dWYeezwZeqezwuleumwuZWmmwqbWfzYckqkjU0$U/cWYaajy\
ZeWlnmulWfXwufWXkYZYpsmuqZacjWnfhnXU0$U/ZWYqkuWrnlmWyXYZWjYYcqcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWY\
qsmWrnpeXyccmejyYYdWjWqjiWnwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYqkuWrnlmWyXYZWjYYcqcF2$~2/$~3#0(1/\
$X3#1$c3#1#0(2(2/gWYW~WYujyWkZdoqc_aampfZyb_qcpwkgpupwjgp_mdrvqspwqbyfjdrfdupwigxfjwW_qkowqnyfpwr\
lmfzdkgtcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/fWYW~WYujyWkaZm~WYbrnpWpwjglfzXigtfjwYuqkpwhgpkWcrxq_owqX\
mfzcrfpfpZrhpfZZhgtkjU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cWYqsmXrhZemwagqkjyWYiejXagtkmYYiqkzwy12$~2/$\
~3#0(1/$X3#1$c3#1#0(2(2/bWXammwrnZWnYWhtkWXZgtcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWWYdWXrdqkimXaiezw\
y12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/fWYeezwZmtmnwdmZfXyZeqezwggqckcfmpeyXqbmkWwWoqczajgpvnwy12$~2/$~3\
#0(1/$X3#1$c3#1#0(2(2/bWYeezwZaqc_WbmdWmXrfqkiwccmezwbeqcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeejyWe\
qkiXZeqkzWagp70$5$0$7$4$6(4/YWXatmWqXclWWqdWiF0$5$0$7$4$6(4/YWXalWXqXclWWqdWiF0$5$0$7$4$6(4/aWYqs\
mXrpZeWXrdmezU0$5$0$7$4$6(4/bWYeejyWYpenwXipenwYcqsjU0$5$0$7$4$6(4/aWYYtmXuhiW_YZmlmWwXeZWzZXv30$\
g2$3$q3$p3(3/XWWmseWrv30$5$0$7$4$6(4/aWYYtWnufimmwubuejYrZgyzWbgxezwnfdquxWiqcnwrfdquxXiq_mwagtcz\
WcgpkXZrbwejU0$5$0$7$4$6(4/ZWacezwYbqk_mYlZezWYgleF0$5$0$7$4$6(4/bWYqseXrphanwbmxuWyYYiejwWcqczXY\
jqkjnbgt70$5$0$7$4$6(4/aWYeejyYcqkeYrndWWwYgm70$5$0$7$4$6(4/bWYa~WXvheWXwulue_XYedWjWqneinwz10$g2\
$3$q3$p3(3/dWYeumwsnhuWYrjtmnwdeZlWWqbuunweep70$g2$3$q3$p3(3/eWYqsWyacqWjydgWlYmudasWwXeZuownfdvY\
brjpenweep70$g2$3$q3$p3(3/bWYeejyWeqkyXbamcnwrhiWnwrZmejwy10$g2$3$q3$p3(3/ZWYmsmwWbqckWXam_mwWv30\
$g2$3$q3$p3(3/ZWYackWZgheWwZgZymwy10$5$0$7$4$6(4/cWYeejyaYqWzydgWdnYrlmknZqnlmWwXeZWzacmmkF0$5$0$\
7$4$6(4/ZWYYdWXrZeezXqbiWjU0$5$0$7$4$6(4/bWYa~WYrhWtWZubaWjWnftmnwaw30$5$0$7$4$6(4/gWacejXrdmseYr\
hqczwYfqsnwsf_ejxWaYnWxrZq_WxYhqcnwshhqnwagpczaYXqkmweghyiXXl~ejxfipsjmz10$5$0$7$4$6(4/ZWXWdmuWaq\
kiwWcqczWYcukewrXgeewrv30$5$0$7$4$6(4/cWXetmXrZYduXwjyWYxulmmnwXjddnXrbaezuqbWejwcoenzmqhteF0$5$0\
$7$4$6(4/YWYZmvWrjpkmpnZqcjxWv30$g2$3$q3$p3(3/bWYWlmXudqWkZdmlmmuqZmcWwcmm70$g2$3$q3$p3(3/YWYWdmm\
XghWF0$g2$3$q3$p3(3/YWYYdmuXbisWwXaisWwy10$g2$3$q3$p3(3/aWcheWyZamcXyXWmcXXpbmkXU0$g2$3$q3$p3(3/b\
WYemuWrdqkzwubimeXrfqkzwZgqc_WWehWXZrv30$g2$3$q3$p3(3/cWYqcWnYgtckYXaoezYrhtcnWYfqsnwrhZlXXYhq_nw\
rhhmeYrhZtmuXeZWjZZawezZrht_WYrv30$g2$3$q3$p3(3/ZWchemWWaqcjxpbmcmvYYguiXqhp70$g2$3$q3$p3(3/ZWYea\
mwYgtkjWXaYejXrhtcF0$g2$3$q3$p3(3/XWchWmvYu30$g2$3$q3$p3(3/YWacezwWacezwy10$g2$3$q3$p3(3/ZXXqkWXr\
fdeiXrXukiU0$5$0$7$4$6(4/bWYeejyXeadXZubakWwWeqkiwakqsnU0$5$0$7$4$6(4/cWYeezyaaqmnwrnleeYrhlmnZrh\
dtmWnfZWzXcw30$5$0$7$4$6(4/WaXYleuYWw~jWrZYsWqlkpcem_10$5$0$7$4$6(4/ZaXqkWXrpZWvWrbiezU0$5$0$7$4$\
6(4/XaXqcfWrv30$5$0$7$4$6(4/bWYatmXagqkjyaguezwaa_kkXXeZWzXba_kF0$5$0$7$4$6(4/aWYqkeyWdelXoodqc_Y\
ZoZiXzXf_cnwZaqczmaldWmwrfdavxqlWfzmYlt70$5$0$7$4$6(4/ZWYqsmmshdmmmshZejU0$5$0$7$4$6(4/YXZhieWshp\
suWWjtcjnWgdiuwsbcejxqXo70$5$0$7$4$6(4/emfmrzdYYckjmZXqcvWrfhWjxqdcamwXdqkeuYWqgzmagtcjxrfpiuWrZs\
ezmmbWerwXfqkjwXZwezwsjtczmYgdynwXXhWmgrZoezwqjp_umZgdaiYWom_mwXfqkjxrfpieuaWwzsXrZoezwXZwezwshpc\
iYWk~nmmaitcjoXhqkeorjtczmdgdavwsfZaF0$5$0$7$4$6(4/bWYeejyYcqsWYbYpkjyXWmsmXbiukjU0$5$0$7$4$6(4/Z\
WYaduXvZWejmacemzwz10$5$0$7$4$6(4/bWXamWxrpZWnYXaimzwqjpeXxz10$5$0$7$4$6(4/bWYusmXaitkkWXaiWnYshp\
sjmz10$5$0$7$4$6(4/YWXedWmYgdmF0$5$0$7$4$6(4/aWYeuWxrnhuWYshZi_WWehWuU0$5$0$7$4$6(4/aWXatmXvfqWkX\
XgZumwqdmmXxrXs75$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB\
#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(\
2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$\
c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#\
0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5\
$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$\
y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#\
4#3#2#1(5#0(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$\
ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4\
#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(\
2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5\
#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7\
#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1\
(5#0(5^(2(1$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$\
y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$\
_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t\
5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(\
2(3$lE#5#4#3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2\
(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5\
#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^\
(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/bWYqkeyZYeejybYY~nYciZ~WXqZ\
acjWqnWaF0$5$0$7$4$6(4/ZWYe~WXuZWeiwYeq70$5$0$7$4$6(4/ZWYqcWnrbqckWnbcezXrZeejU0$5$0$7$4$6(4/bWYe\
ezXrfdWnwXaqcjwXZucmwXYgejYqhpkWWXaq_mwqhdiWxXaq_mwrfpsjmz10$5$0$7$4$6(4/bWYqsmvYcqkjYWaismwrfZmm\
vYgpemXrftcF0$5$0$7$4$6(4/bWYW~WYXeZtnYZedtmuXYpcWwdgq70$5$0$7$4$6(4/bWYqsmwWcqc_YXaqc_WWeqcjZagh\
enwy10$5$0$7$4$6(4/eWYW~WYbedWzybim_WwdmaXzwvbaWjWqhWfYbqht70$5$0$7$4$6(4/ZWXaezyWfkezyXYWejwWbie\
zmafqczwz10$5$0$7$4$6(4/XWXadfWrXoimwz10$5$0$7$4$6(4/eWXaezmabqczwvfaeXXrhd~XXccqkzyaeismwacqkkba\
sqknvZeddnXqbmkWwWehvYweetWZZYpqsewalqczwqht70$5$0$7$4$6(4/YWXelmvYaalWWrbeuiXrbiezU0$5$0$7$4$6(4\
/cWYqcWXZemkzwvZiejYbetsXYbetc_WWehumwdguWzwz10$5$0$7$4$6(4/bWYqkeyWcqcnwWcqknwqZimmwrfqWzwZeqWzw\
y10$5$0$7$4$6(4/ZWchWmyWbadXXpbWtmWrXmejwbeq_WYrx30$5$0$7$4$6(4/kWclWmyYYiezybiyejYrpdvXarriezwvv\
mmnwvzyXkenii_WwvdrXawvXrYkggumsbwvZffjdlgtkabrZsk_clWrkzchgd~YbqpmcYwdexWzYqfm_muqbmkWwWeZZpfXfl\
qpwqht70$5$0$7$4$6(4/gWYeeewZdqczwvhae_Zeomk_bdmmk_YcYo_uZrftknvZgyejwqxa~Ycqji_WZegpk_YaelWjXqZm\
cWwk_q70$5$0$7$4$6(4/ZWclWWmrfZWmWrfddmWYYo_uXrftkmvZYiejwqZeqmwYfpymwqht70$5$0$7$4$6(4/YWclWmyXW\
skWXrpdWWwYclmWmrfhmmXrft70$5$0$7$4$6(4/cWYqcWXWclWzwvfaezYrZauyXrftmXwvbmmmvZetsmYcghuyXqhZtmWqX\
m_WYrlWXzU0$5$0$7$4$6(4/aWYaduWwbai_XpdiekZagdakYZaqczXXgpcWarf~enwegtenvZgpcYZqx30$l1/aWYeejyaai\
ejyXYZWzYYu30$l1/bWacejwYehymwqfmcWxYdqcXwYZqsWwqv30$5$0$7$4$6(4/ZXXukmwWaqcjXsZYmzWYitcF2$j1/$i8\
#0(1/$u6#1#0(2/aWYeeywrdq_WWrZeeywrv30$5$h1$c5$q5$r5(4/bWYW~WYnnlmXYqnheWwWeluXZnfp70$5$h1$c5$q5$\
r5(4/fWWYtmXXeZlXZdeZlYZaiZlYZuviXkbeeZnjdujaknuqfm_WwYedWjWqzyXF0$U/aWYqcyWsbqcWwvZWkmjagdlWnWgp\
kewYcaazmqhZkWxagmkjXqx30$U/ZWecezyZccezyZZqcWwXfpWxXrx30$U/cWaYtmXXeZlnXZeZlXnqheajwdqZfoyYfqsuX\
rfhWzWqXmseweqq70$U/bbXaWzmqhZkWiqXaWzmqfdajXwXeazoXamkewrXdWcwaWskWwbWssWwqZoczmqdq70$U/bWYW~WYu\
dmekZdolmWwXeZWzmqfWfF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWYWlmXuhmWk\
YdmleiXqZacjWnfZvXU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cWYeejyYeqejyXk\
qcmZrfqczZYg~eXZagtkjU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYqsmwZgZeW\
XZgtkjU0$U/XZfYezwaXq_kWXXhWwdtXqkeuYwduzWrfdaiXe~ycjmWz30$5$0$7$4$6(4/cWYYmzWpbqkzmYidaWxYcq_iXr\
XmuiXrfZeeWshduiXrjtsmmWidqWxZglsmwWgismwqXaaWxrZismwshpcjWXbucnvYghenvYgpsmmYit_mvYgxkjXXbukzXpb\
qcjxWx30$5$0$7$4$6(4/aWYW~mWufqWkXnZacjWqfuWF0$5$0$7$4$6(4/bWYWlmXagdtXYubakWwWiqkiwakuezU2$q4/$l\
l2#0(1/$jG#1$wg1#1$es1#1$iv1#1#0(2(2(2(2/XWWm72$q4/$ll2#0(1/$jG#1$wg1#1$es1#1$iv1#1#0(2(2(2(2/YWY\
qcmWrv32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYisWyZYWlnmufismmpbW~WXqZacjWqjyWF0\
$5$0$7$4$6(4/YWYYtmWuZWWzXXdhWF0$5$0$7$4$6(4/bWYeyjzZeqWzycaatnXvbkejXqZmcWwcgu74$j1/$X9#0(1/$XA#\
1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYqsmXrrlWnwbm~mm\
XrnheWwWeZvXV4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$a\
B#3#2#1#0(4/YWXamzyWaamjmz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#\
0(2(2(2(2(3/$aB#3#2#1#0(4/YWXetWmuZWWzXYy30$5$0$7$4$6(4/eWYeejyaaqejZrlyejZrfZ~WZrpq_WYrjmezwufye\
jarfyejbrnhnowfgZyowujyezadgtsnZrZsc_YaYp_muqbaczWnfZeiwcom70$5$0$7$4$6(4/cWYeezXrfaezXrjZtmXrfqc\
eZrnxumwbgZynwubakmuqXmcuXy10$g2$3$q3$p3(3/YWchemwWchemwy10$5$0$7$4$6(4/aWchemvYeda_XZgdemwuhqezX\
ZgZtmWqXmsXZrhqejwXv30$g2$3$q3$p3(3/aWYeejyXeiejyXYZWzXagtWnwy10$g2$3$q3$p3(3/bWYW~WYbgZ~WYubaWjW\
qduunwy12$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/XWWm72$j1/$af7#0(1/$u6#1$bf7#1#0(2(2/aWYqsWwZmZuWYXaqsjU0\
$U/ZWYmsWyWYdazXXamkF0$U/aWYeWjyXeWlmuWelWXwbu32$q4/$gM#0(1/$jG#1#0(2/cWYqsWyagq_WybkWtmuXeZunwnf\
ZvnwZeqcF2$q4/$gM#0(1/$jG#1#0(2/ZWYqcWXrfZeWXqhp70$l1/YWYedmmqXceiXqz30$l1/YWXaczWnXmcmuqrZeewXYh\
eiV0$l1/XYXYuiWz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(\
3/$aB#3#2#1#0(4/YWYadmmqZeeew_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X\
5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYgtmXvhimWwvjyW_XYedWjWnfZnnmqz30$5$0$7$4$6(4/YWYisWyYYWlmuWYp_mv\
Ycm70$U/ZWYmsWyXWYlWWnflWXU0$5$0$7$4$6(4/bWYW~WYvfiW_ZcmlmWwXYpcmuqfWfF0$U/cWYW~mWaeZtnZqfednZvde\
WzWqXmkewfku72$j1/$i8#0(1/$u6#1#0(2/ZWYeejyXYYlmuWepumwXv32$WF/$fr1#0(1/$ak1#1#0(2/aWYeejyaYWlWWq\
hiWnwy10$U/XaXqcfuYiaejymdaWe~mfWubYXkZezumdytzYmdWknetZqczmmbWzpxqfkcXoXgx70$U/bWYokmwYbYezmqhhe\
jyaesejycamejzYYdWjoWgpsuYrfpajZZYocnw_10$U/ZWYatmWwXoeewwZYsWqlkhezmmbWzpxXgpsWWrfZemwqZYsWqlkpk\
nmqXs70$U/YWYikWzWYokWX_10$U/ZWYaajXrrZeewXaiezXqz30$U/ZWYeejwWWockWXaiejwXu30$U/WXbYyiXrZosuvWw3\
0$U/ZWbYuiXrrhumvYmhqmwpbmuiXvZYsWqlkhejuYo_XiXm_zkmwnfZsmqlWhWqltXqcjuYk_XiXm_zcnwqZYsWqlkpsuXpb\
qcXV2$j1/$i8#0(1/$u6#1#0(2/aWYW~WYuZmezuWcqkiwbcqcXXrv32$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/dWWYt\
mXuhuuXwuhaXkaamhnXybem_WwYedWjWqpmXF0$U/ZWYilmXXqdWWwYfpumU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/\
bWYW~WYuheW_ZbmleiXnfdeiwWYpkXay10$5$0$7$4$6(4/ZWYatmXwZWWjXaw30$5$0$7$4$6(4/YWXetmWah_kjyah_kmwW\
YpcuX_10$5$0$7$4$6(4/YWYmivxrnZeinYgdmjXch_kjU0$5$0$7$4$6(4/YWXetuWrbukWpbltckpbldejWnfZqeXrdusF0\
$5$0$7$4$6(4/WmbqbfuZWnpmxmdimjXmdWYdXtlsyzU0$5$0$7$4$6(4/WfXheyatXhmucmbakoxdh_kF0$5$0$7$4$6(4/f\
YXqkWwYcmcXwvjauXwupWfXwutavXwudeqmwqZacjWnfhiowbexuYwiet70$5$0$7$4$6(4/Wah_ceyXXhWectXqkeuYm_vjw\
WXw70$5$0$7$4$6(4/Wch_ceyXXhWiftXqkeuYm_vjwWXw70$5$0$7$4$6(4/hWYeWzXagxckZdipeixbgtWjasbatYashasj\
ZrjmsubrpusjYvleiowjet_XZeelXzwvdasWwXeZWjnewukjYeyqszU0$5$0$7$4$6(4/XWacqzyXb_cmwXa_sevz12$q4/$o\
W1#0(1/$jG#1$wg1#1#0(2(2/aWYisWyZeackXamxeeyZYhWzWqXaczYpbaiiU0$5$0$7$4$6(4/aWYuseXZetkkWXauseYrj\
hymwz10$5$0$7$4$6(4/cWYW~mWqfqWjyaau_XyYbqkmuqXmsnZqnuseYrv30$5$0$7$4$6(4/cWYmsWxYdqc_YXamc_Zamhe\
WwWYp_XasbwezU0$5$0$7$4$6(4/dWYac_XamtmXyecWtoaceZdnXqbmkWwWelnnufep70$5$0$7$4$6(4/cWYatmXaeZtWZu\
lWXknZghqmwqbcezuqbYezuqbcfjnckmkzU0$5$0$7$4$6(4/aWYemjyaYWlWWqfqWzXy10$5$0$7$4$6(4/bWYeWjyacW~mY\
qduWjyYYacjWqdmuXwy15$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4\
#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(\
6(3(2/fWYeejyaguejyegeWjygoW~WXqZmcWwiuinjafgtmnwqfp75$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2\
#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#\
4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/cWYqsmXrfqejwXgZdmWYglWXXrhtmXXrhpcF1$_9/$g2$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYeejyYcqcuXrndWWwYWo70$5$\
0$7$4$6(4/ZWYatmmvfeWkXXeZWzYXx30$5$0$7$4$6(4/dWYqsmXrpZiXzWdedoZrZYloYrfqezyhmafjybeq_WXrZpkWYrf\
ZWownf~WYcrx35$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/ZWYW~\
mWuZWWjYZu35$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/ZWYemjy\
WYieiXqv30$5$0$7$4$6(4/bWYikmwYglejWagddmWYcmezwrZqezU0$5$0$7$4$6(4/YWYqkuWrfZemwXep70$5$0$7$4$6(\
4/aWYqcWXZgtkkWXaqkWYrdqkF0$5$0$7$4$6(4/eWYasmwYdqcjYqpheyXrboejwbexmuZrhxWowqpdWWwYkeaowfetkF0$5\
$0$7$4$6(4/fWYeezyYeqkXydiaduavXkn_cemhinwaYp_WwYYqcjWdgdczcnvqseZrflXzZYnqkzZkgpkF0$5$0$7$4$6(4/\
bWYeejyWfetXXvfuezmuXwmkYZglmmwqZWejwfmqkuZrx30$5$0$7$4$6(4/aWYemjyWeqkiXaglWnwsZmejU0$g2$3$q3$p3\
(3/bWYeejyXeWtnXubakWwWgqczZbgxWF0$g2$3$q3$p3(3/ZWYWlmXuZWeiwacm70$5$0$7$4$6(4/bWYeejyYcqcyWqeqkn\
wvZWWjXmZmgnwcgt70$5$0$7$4$6(4/YWcheWymZmYmwmZmgmvYgpceuXefezU0$5$0$7$4$6(4/YXXedumXidiWxrrhimwWe\
dymvYehuiXZchWzU0$5$0$7$4$6(4/XXXedWWrXciWxXZukjV2$~2/$qT#0(1/$X3#1#0(2/ZWYeejyXcW~WYrXoejyYYacjW\
qhWaF8$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$d4#5#4#3#2#1#0(6/$s3$n2#6#5#4#3#2#1(6(\
1/$X3$kM$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2#1(7#0(6$m\
H$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2#1(7#0(6(2/aWYeej\
yaYWlWWqhiWnwy10$5$0$7$4$6(4/dWYusmXrhpmmXrhtWjZrfZWXZrZucjXZgtkXZrfp70$5$0$7$4$6(4/WXb_sevXz30$5\
$0$7$4$6(4/ZWYmsmWqnZemXy10$5$0$7$4$6(4/aWYeejwXceWzwuXamWYrv30$5$0$7$4$6(4/ZWYmsmWqpZemXz10$5$0$\
7$4$6(4/dWYWlmXaetWXwsjyejwvZacWwZeumzZegpkF7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/\
$~H#5#4#3#2#1#0(6/$X3$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4\
#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$\
n2#6#5#4#3#2#1(6(1#0(3(6(2/cWYeWjyaguWjyccWdoYudasWwXeZWzZau33$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#\
2#1#0(3(3/ZWYqcWmrnlWeyXYZWjYYcqcF0$5$0$7$4$6(4/XXXadmmXYskF3$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#2\
#1#0(3(3/aWYW~WYXiZlWWnftuWxau30$5$0$7$4$6(4/aWYqkuWrnlWnwXaqk_WWepenwZw30$5$0$7$4$6(4/aWYmsWwYdq\
cjmwXaWXwYcmcXwqXw73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYW~WYuheWkYWnlmWwXeZWjZWv33$~2/$\
~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYeejyaYW~WYrXYtmWqXmsXmy13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$n\
D#2#1#0(3(3/YWWYdWXrbaejmy10$5$0$7$4$6(4/eWYqcWXZgpezwujyejZecqknwrnhenwagxezZfgpejZrphemuqXm_WYr\
nafzU0$5$0$7$4$6(4/cWYeejyYeqejyXkqcmZrfqczZYg~eXZrfqkjU0$5$0$7$4$6(4/bWYqsmXrpZinyXWqsmXrjqcnYrj\
qkF0$5$0$7$4$6(4/eWYW~WYvjyWowurafjafgd~XYvjmvowuhmWzXnfhWzWqXmcYbz10$5$0$7$4$6(4/aWXetmXrfqsmyXW\
q_mYrbqcnwZaqkF0$5$0$7$4$6(4/ZWXetmmqdqkeyWfetmWrbWejwZeqknwZw30$X3$XW4$2(1$_w3$s7$2$xD(3(2/ZWYcm\
zvXgda_WZmdWmuqXiejwaYkmzwXv30$X3$XW4$2(1$_w3$s7$2$xD(3(2/ZXXu_yWXgdakXZmdWmuqXeejwXbucnwXv30$l1/\
XWYdqjmwXaajmX_70$l1/XWXilWWXfdeymsXw70$l1/YWWYtmmuZWWzXXZlkWXrjdaF0$l1/YWYYtWmuZWWzXXZlkWXrjdaF0\
$5$0$7$4$6(4/eWchemvYihuiXZchmjwYfismYpbukjydchWovYihinvYiisWxrndavxXgdkeotXqcjapbaviXsf_smvYcisW\
xalpuiXbchmjotfp70$5$0$7$4$6(4/bWchemvYihuiXYchmjwYdisWYpbukjyWYisWXpbuseYpbquiXshp70$U/bWYeezXrf\
qckXZgpezYrfaijyXYZeiwbam70$U/XXXqkumrnZeuWrZo70$U/bWYa~WYvjeWXwubaWjWqZo_XYcet70$U/aWYaajyZYW~mm\
qbYqfwrhtmksYgpjmwqXmsewbaYqfwrhxeF0$5$h1$c5$q5$r5(4/ZWYemjyYcuceyXWmsWmy10$5$h1$c5$q5$r5(4/ZWYdm\
WxnnZemuZaucF0$U/aWWYtWmufqWkXnZmcWwagm_WZqv30$U/cWYW~WYujiWkacmleiXqZmcmuqjWXjYfep70$U/cWYWtmXae\
ZdnmuluWkYfmmckYZehWzWnfZeiwgYo70$5$h1$c5$q5$r5(4/bWYW~mWaeZ~mYqjWtmWqXmknZy10$5$h1$c5$q5$r5(4/aW\
WYtmWufqWkXXeZeiwcemkXU0$U/eWYW~WYbgZ~nXujyezaggZlYbhgZdnXnfheiwXYpcWwbkm70$U/ZWYa~mWuZWWzmqfaazX\
Xft70$U/fWYW~WYbgZtnZupma_baqqckajYockobyq_owrfsuowrfpepwqdqfzarfhmpwhgxejwYsqsnwqZufzbrfduowqXqf\
zbrftXowdesspmqtqkjU0$U/aWc~WmvgohWvwZYocnwrZauiXrZismWpbqkzyXWmkewZescnmqhqkjXprq70$U/WalgjF0$U/\
aWYetWuYWWwmwagZlWWqZosWuYWWYnwbgx70$U/bWYediXWWjejYrha~WuYWWYnwbgZtmWqXmkewZku70$U/bWYetWuYWWwmw\
agZlXZubaWjuYWWYmYrhpkewZWhWWebg~ejV0$U/jWYeejyagW~XaujevowieZtZafeZ~oYuZXsWaZWrc_fooZsWaZkqciXec\
uezuqXhWoXbgpciXecmejwmbWvmXrfZsWaZaqczWqXmkewqWhWoXlWrkawfqqczwz10$U/ZYXatmXvbieewvZYsWqlkhezmmb\
WzpxXgpkeuYm_vjWrfZsmplWhWwdthqczmmbWzpxqXsmF0$U/ZWYYtWmufeW_mmbWzpxYgdkWwXXhWwdtXqkiwmbyyZuYm_vz\
YrfdaiXe~ycjYby30$l1/cWYqsmwZgpenwYglejwWaaumwrhpmmYZgtkjwy10$l1/ZWYqsmwYgZeWXYgtkjU0$l1/cWYqsmXr\
hpemwbcqkjwWYeumwrhpemYZgtkjwy10$l1/ZWYqsmWrhZmmWXgtkjU0$U/aWYW~WYuhiWkXXYpcmuqdqWF0$U/aWYWtmXuhm\
WkXXeZeiwZim70$5$0$7$4$6(4/YWYwkmwWmZeWXrZeWjU0$5$0$7$4$6(4/YWYeyzyWYemuxqbq70$5$0$7$4$6(4/YWa_ky\
WvXWqmWYlpkF0$5$0$7$4$6(4/cWYeezXagxckYbgZauwuleWkXXYpcWweeqejU0$5$0$7$4$6(4/YWWYdWXrbaejmWhp70$5\
$0$7$4$6(4/aWYaejyZcqkWyZcqknYrflumwWfZtmWqXaczYpbmWnwciqcjU0$5$0$7$4$6(4/XWXeyjzWYeyzuWz30$5$0$7\
$4$6(4/XWXelentXqkWntZq70$5$0$7$4$6(4/YWYcezmsndqWzXYZWjmYy30$5$0$7$4$6(4/ZWcheezYchuWyYcqkeyYYms\
eWrZpcnXsdhWzmby30$5$0$7$4$6(4/ZWWYlWmsbimjzXYZWjYZy30$5$0$7$4$6(4/XWYcckmXqdaiXe~ykmwXXhWwdtXqcz\
mmbWzpxqXYqF0$5$0$7$4$6(4/dWYeezXagpckXZgdqnwuhuejmeYtckXXeZWzXeu30$5$0$7$4$6(4/ZWWYdWXrZeejmZYtc\
F0$5$0$7$4$6(4/cWYasmwZYpkjWrXWlXXZgpWzwbgtW_XagtWjZrdmezYqhlWnwbeZdnubgxeiwZgpeyYrjaczwaYtejZnfZ\
~marZheownfdeowagpejwWoqcowegpkmarnqcnwnfZeowegpezuqpWfzaagdcF0$5$0$7$4$6(4/XXXeyzyYXqsuWz10$l1/c\
WWYtWmuboezXqhuWjyYnq_Wwckuc_mYllezmYlhejwXb_kmwnfdquxWgdczZcomcF0$l1/cWWYtmmuboejXqhuWjyYnqcXwck\
uc_mYllezmYlhejwXb_kmwnfdquxWgdczmYlp_XZfet70$l1/cWWYtmmuboejXqhuWjyYnqcXwckuc_mYllezuXb_smwnfdqu\
xXgpkentXqcznYlpsnaqlq70$l1/ZWchuuWpbqcjXuXiqmvYgpkewXchumU0$l1/aWYdezvYcosWXYgt_mwqbemmwZgtcmuXg\
lsmnqfxceU0$U/ZWYaajXqphummqfdukWXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/ZWYokWwYYockWXam_WU0$5$0$7$\
4$6(4/YWXalentXqsWXXa_czU0$5$0$7$4$6(4/YWXalentXqsmWYlpsmWqx30$5$0$7$4$6(4/YWWclentXqsmWqbamuxqx3\
0$5$0$7$4$6(4/YWWclentXqsmWYlpsmU0$l1/YWXadeXwZWWzmqdasWV0$5$0$7$4$6(4/YWYidWmXodWWwWdu70$5$0$7$4\
$6(4/ZWcZeWXpXqkkWXfZqWV0$5$0$7$4$6(4/ZWYqkeyZYidWmZqheWWrftWnwXz30$5$0$7$4$6(4/ZWYqcWXrrZeuWsdqk\
WXrflmF0$l1/ZWWskWyZWYlmuWYp_WYy10$l1/YWWYtWmqZWlWWqdWaF0$U/bWYqsWyXaqcnYrndeiWqfqmnwy10$U/cWYqcW\
XrnpmWyYiyejyeYY~WXagpkmZrZpcmZrnqkiwdmqcXZrv30$gnA$2$xD$WB$he2(4/YWWskmwWv32$ZC/$mK#0(1/$xF#1#0(\
2/aWYeejyaYY~WYrZYtmWnfZWzXcu32$ZC/$mK#0(1/$xF#1#0(2/aWYqkeyZYWlnXubamnwqXiejwbiqkeU2$ZC/$mK#0(1/\
$xF#1#0(2/aWYqkeyZaWlXXubamnwqXmejwcgqkeU2$j1/$i8#0(1/$u6#1#0(2/ZWYW~WmuZWeiwYeiWjU0$5$0$7$4$6(4/\
XaXucfWrfcijxaXqkeWrjxcjmy10$l1/YWYaazuvXcekmZodaiXe~ysmwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$l1/X\
XZZeiwWYdqjzXXhWwdtXqkeuYm_vjwWXw70$l1/XWYdqzmnXacjzXXhWwdtXqkeuYm_vjwWXw70$U/YWYidWXXsZeeuYWzxzW\
rZYsWe~kZejwXXhWwdtfZaeV0$5$0$7$4$6(4/YWYZzzWsXWzzWsfdeWwnv30$5$0$7$4$6(4/bWYac_XaYZlnuZYdtmuXeZW\
zZbe~uWwz10$5$0$7$4$6(4/bWYW~WYbeZdnXubaWjWnflmnZqv30$U/YWaokmymbazZuYWzxjWrXhuvdmbWwtxYgpciXf~Ws\
We~kdejwXXhWwdtfhqmU0$U/cWYqsmyaYWtnXulWX_XYmqczWagpcmZrZpkewdoqsnU0$5$0$7$4$6(4/dWYW~WYbgZ~Xarda\
tnZrnafzyZYhWzWqXmsXYz10$5$0$7$4$6(4/lWYyyzyWZednYckWfjnfgpkjafihfzbrfhqowigtnZxfitcjwqhuuXarbcvZ\
xrftcoalixsowhgpsebrvqkZdspynjxrfpsWwmgkuvxrfpkknYgdWjWqhaYandglXZnjgpkjxrjpWzU0$5$0$7$4$6(4/fWYe\
mzwZeucnYqfxuXwqfxWYxbkmcjWXaukjaqdmcjxWx30$5$0$7$4$6(4/aWYwkmuWgxsWWrdqkWWrZpsWWrdqcmmsfxcjmy10$\
5$0$7$4$6(4/ZWYqkeyZcpeWyXWiejwacpumwXv30$5$0$7$4$6(4/aWYqsWyZYYlXXubaWjWagpsXYrZo70$5$0$7$4$6(4/\
cWYWtmXaiZteZrleyjxYfqmzwubgezuYZqkiwWehynwea_sjnZgp70$5$0$7$4$6(4/ZaXqkWwWndquxWgdsuXnhhmuxsbcuW\
xrv30$5$0$7$4$6(4/cWYWtWmufqmnwudqWYwudeWzWnfZeiwdmqkYwWv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYZeyWrf\
ZeiWXgdcjU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYdeWXrfdckWXYheiXZgdcjU0$g2$3$q3$p3(3/YWYisWyYXqsuWrbis\
WXpbmcF0$g2$3$q3$p3(3/aWYqcWXnhZdmWYgpumwqZiezuacqcjU0$g2$3$q3$p3(3/aWYqsmvYmpmmwXaqcknXgZWzYZghu\
mwqfisWYpbmcF0$g2$3$q3$p3(3/ZWYqsmWrnZeyWYgd_WXrfZaF0$g2$3$q3$p3(3/ZWYqsmuXgZdmWYglmmwqXo70$g2$3$\
q3$p3(3/aWYWtmXnndenwWgqcjXbgpeyYrv30$g2$3$q3$p3(3/aWYqsmvYmpmmwXYhejyYZqcmuqhiezuYcqcjYpbmuiXqv3\
0$5$0$7$4$6(4/aWchemvYgdimvYgZ~mvYaisWybchmmXrdhWkXXYpcWwcchenvYu30$g2$3$q3$p3(3/fWYeWjyaguWjyeoW\
tYZZeZdoaqhuWjwimpuWwYedWjWqtqXF0$g2$3$q3$p3(3/dWYmsWyagmsXydemcYyYYmcWwckm_WYqfdXF0$g2$3$q3$p3(3\
/ZWWYtWmufWakXnZmcWwbem_WU0$g2$3$q3$p3(3/dWacejyZeqWjydawejyfawejyYjqsuYrnpeinZgdcjXqZmcWwhqmkXU0\
$g2$3$q3$p3(3/XYXqseWrv30$5$0$7$4$6(4/bWacimvYetc_XpbmuiXrZouiXrnluiXagq_iXuliW_XYbqcjnXgpcWweacy\
nvYetcF0$g2$3$q3$p3(3/bWYWlmXufminwcgZtmuXeZWjYajq_nwy10$g2$3$q3$p3(3/ZWWYdfXrdqcfXrXscknXgZeiwYa\
mcvXrfqcF0$g2$3$q3$p3(3/ZWacejyabq_mwabqkuwubcejWnfhmWwadqcnwy10$5$0$7$4$6(4/cWYW~WYujeunwuhWfzmu\
deWownfdmnwqXmejwdmqkXU0$5$0$7$4$6(4/fWYa~WYbixejyYeWlYbqfW~YcXhdnzyacacjXnfdeiwWeZfYxgghXzcstq70\
$5$0$7$4$6(4/aWYeezXspleeyXWiejwYcaizYsx30$5$0$7$4$6(4/cWYa~WYrhW~WYdgukjyYYacjWqdqWowdit70$5$0$7\
$4$6(4/YWYdeiwXYxcWmsfZaF2$j1/$i8#0(1/$u6$J$J#1$e3#1$p7#1#0(2(2(2$A$J#1$e3#1$p7#1#0(2(2(2$hk5#1$W\
2#1#0(2(2(2(2$tb1$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2(2/bWYW~WYujeWXxubaeiwWe~WXZsv32$YA/$xX1#0(1/$\
aS#1#0(2/ZWYW~WXuZWeiwYem72$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/YWYWtWmuZWWjXWv3\
2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/aWYemjyYcucXYsndWWwYWo72$YA/$xX1#0(1/$aS$z\
v1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/ZWWYtmWudmWkXXeZeiwbWo72$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2\
(2(2$_v1#1#0(2(2/eWYemjyagumjyeaW~XasfqmjyhkWdnuZeheiwXeZWjchu32$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1\
#0(2(2(2$_v1#1#0(2(2/bWYqsmXsfqckWXaq_mYrfqejxy12$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#\
0(2(2/cWYW~WYujeuXxubuezWdgpcWZrf~enwamusnwy12$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2\
(2/cWYW~WYuduW_ZemlmnwYoqczWcgpcWZrfxWnwdoqcF2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2\
(2/aWYWtmXuheWkXXeZWjZbu32$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/YWWYlWXuZWeiwZWo7\
2$YA/$xX1#0(1/$aS#1#0(2/YWYuceyWYheWU2$YA/$xX1#0(1/$aS#1#0(2/dWYWlmXufqWkZdmukowudeeiwXYpcmuqnanj\
brhm72$YA/$xX1#0(1/$aS#1#0(2/ZWWYdWXrXiezuqbimzWrXo70$5$0$7$4$6(4/YWYqcWmrnZeWXrXwceU0$5$0$7$4$6(\
4/aWYadmXaghmzXagdmzU0$5$0$7$4$6(4/eWYeWjyaYWtnZrjWfYwrnheyWnfZWzZegxmzZfg~mowqfqWjxy10$5$0$7$4$6\
(4/bWYeWjyaYWlWZrXuejwcgqsnXaetcF0$5$0$7$4$6(4/cWYW~WYbgZdeYYiddYYudasWwXeZWzadmqkF3$~2/$~2/$~3#1\
(1/$X3$XM#1#2$v2#2$b2#2#0(2(2(3$XE#2$~I#1$1$u2$1$sC(2(3$c3#2#0(2$vI#1$1$e8(3(4(2/XWWm70$5$0$7$4$6\
(4/deXaejXXgp_WwaitcgYrZsezmcgtcfZrjxkeXrncezwsZwejxqZsezmcgtcwXrZYejqXgtcjxXjqsjwYXwmzwqXo70$5$0\
$7$4$6(4/Xmxy~~~lmszisptXXlwXZtcidWWWWeexkcxvxmmdjmmXhhamwshpcidWWWWmmszisptXXlwmmWglsmwXZssjwmxW\
WWWmmszisptXXlwWZcijnWgxkumrbYejxrjtcjmy10$5$0$7$4$6(4/Ymhy~fsctdiywmhWWgsctdaWwXZmszwqXtWWqijktu\
mWexkjwmhWWgsctdezmXhxcjmy10$5$0$7$4$6(4/YWqkcpWpbqckWnX~WWWnoowedYchejwWZq70$5$0$7$4$6(4/cWYeejy\
aakezYrphqnwaglWnwvdWf_XnbmkWwWe~eoU0$5$0$7$4$6(4/bWacejXrphWXyaiWtWnXgqkjwYXuezwqdeqnwdgt70$5$0$\
7$4$6(4/agdZZmvYgdekmZqtmwviaismwubaejnWgqkjwmzWWWljl~jivk_cayfZYiuiXrhpseZrhqcnYrx30$5$0$7$4$6(4\
/YXXatWrpvauiXrnZieXsZgmzwvdgezmYldezuqdYejwmlq~dqqqcwnXpbqczXaa_cjYYdqszU0$5$0$7$4$6(4/bWYeejyXe\
WtXYZfqczyahqcnYrpleiXqZmcWwekq70$5$0$7$4$6(4/aWYa~mnYgdlXXubaWjWqjqWjYZfqczU0$5$0$7$4$6(4/YWXetw\
vuaadidy~~~lmszisptXXlwmWrXaejwabq_WXrx30$5$0$7$4$6(4/ZWa_kyWrXeyzWrjhWjXWYqsjU0$5$0$7$4$6(4/YWYu\
kuusZWeewsfZaF0$5$0$7$4$6(4/dWYalmXaiZtnXulWX_agqpumuqbaczWqXm_nbsnu70$5$0$7$4$6(4/XWYwceWXjxcjmy\
10$5$0$7$4$6(4/YWYakkmYqdWWwWbasF0$5$0$7$4$6(4/aWXedeXvbeyjYZhqszyXb_smWrhdWmwqXoenncgxkzU2$j1/$i\
8#0(1/$u6#1#0(2/cWWakuwqXaejXZgxcnwaaqkXWrjlejwWYpemwbcqszwqjZaF0$5$0$7$4$6(4/ZWXetmWqdalWWqdmeF0\
$5$0$7$4$6(4/cWYeuWYrjtkzWWcqcnwYhqszwqZWmmwYhqszwy10$5$0$7$4$6(4/bYXqkmwYglekWbaskmwYgpmjnXghezY\
ZitkF0$5$0$7$4$6(4/ZWYqsmyWZeejzXWmceY_10$5$0$7$4$6(4/YWXeteXwbcejWXgpcuXYgx74$~2/$~3#0(1/$bB#1#0\
(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/ZWYW~mWYiZlWWqfWaF0$5$0$7$4$6(4/aWY\
eezyYcqkeYrpdWWwYgq70$5$0$7$4$6(4/ZWYqsmyWaaezmZgt70$5$0$7$4$6(4/XXXqkentrZemmYlx70$5$0$7$4$6(4/Y\
WYqkeyYZeduXwZgyjXrZgyzWWgtczmagdqux_15$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$1/$X3$v6#0(1$uZ1#5#4#2(3|\
$tV$v6#0(1$v6#0(1$uZ1#5#4#2(3^$v6#0(1$c3$uZ1#5#4#2(3$he1#5#4#3#2(4(2^(3(2/aWYusWyacWlmuWetmmXsv30\
$5$0$7$4$6(4/aWYismyZaismybagWXwrphqmwYZqcjWqjayumrfpuiXrx30$5$0$7$4$6(4/YWXatmWvZWWzXYbqkF0$5$0$\
7$4$6(4/YWYismyWYayemrfhuiXrx30$5$0$7$4$6(4/bWYismwYmpumyYcismwXdwejwZchezyYYdWjWqjayuZrfpuiXrx30\
$5$0$7$4$6(4/cWYY~eXrdWlXXaeZdnZvdafzarbafzarZpkmarpqcznWoismwrf~eovYgdyearfdviXrx30$5$0$7$4$6(4/\
dWYW~WYuhuW_ZZmteYyhkalXYqdmsWwXeZWjchw30$5$0$7$4$6(4/XWcheuupbWdmuXZismU0$5$0$7$4$6(4/YWYcckXXmd\
eiWnfZumwqZiejwZcheuupbm70$5$0$7$4$6(4/YWWYdWXpbmkWXpbq70$U/YWYYtWmuZWWzXYedaF0$U/YWYYdmWYedqWwy1\
0$5$0$7$4$6(4/ZWXatmXsZYzzydn_kmwXWqcjXZghWnmqht70$5$0$7$4$6(4/ZWYqsWyXaqkmyXYZWjYYw30$5$0$7$4$6(\
4/YWXatmmYldlentZqcmWrfhumwYw30$5$0$7$4$6(4/fWYmsWwZeqkXZrhlWnwdgxuyXqflWnwbiqkjwccmezwqdmejZrZoa\
owqhpczXag~mXnbghajoegpkjwrXaWjXqjuuiXrfZajwsXs70$5$0$7$4$6(4/hWYeezXagtWyWqitkjnZeqkWXrhtczwYgWk\
WfshZduWwhuejarpWtebrtWlZddmqkYuXevkzwutuunwvXgn_eeoqckahgdakaYluezwnf~enwnf~Wnwqbkmmwrfdeowkgpfz\
crfZkWfXoqcpwjgtkiwYXyfzcrhpseWjglgzwnfhimcrhdczaoYnkzbkWdmaxrx30$5$0$7$4$6(4/eWYeejyagWtnZvpue_a\
hiqckcdgxunwvhacXwZehWzWqXmcZZz10$U/cWYqsWwZmdmmwZetmmwceZlmuWetmnXrlmcF0$l1/eWYusWxYZc_Wxaits_WY\
ixuXxqXYtuYrbocnaqnZfYxgihynwuZYsWqlklezmmbWzpxYgdczmmbWzpxXgdczmmbWzpxWgpkeuYm_vjwWXw70$l1/eYZcc\
WxXitsmXsfus_XaixuXxqXYteXrbosnaqnZfYxgihanwuZYsWqlklezmmbWzpxYgpkeuYm_vzWrfdaiXe~ycmwnfdaiXe~ycj\
mWz32$j1/$i8#0(1/$u6#1#0(2/ZWYqsmwYYqcmwy10$U/cWYW~WXaeZtnZYeZdYZudeeiwXeZWjacu30$5$0$7$4$6(4/hWY\
eezXagxckZdmlWnwbiqszXagZqjygmWtYcuxqW_dmchW_epbaX_ZnjaczYnfpeiwZYpsmuqZafjwWoqczefg~XF0$g2$3$q3$\
p3(3/bWYeejyYcqsWYbgtc_WWehumYcgtcF0$g2$3$q3$p3(3/dWYeejyagW~mZuhuW_XgghmowfgpkWbrjqcjWggdfjwgeqs\
oaegtcF0$g2$3$q3$p3(3/bWYeejyYcqsWYrnxmWyYYmcWwdeuejU0$g2$3$q3$p3(3/bWYqsWyaYeejyXiqcWZrfxenwceqc\
F0$g2$3$q3$p3(3/bWYeejyZeWlWZrXuezXrfxmmwccqezwy10$5$0$7$4$6(4/aWYW~mWuhiWkXnZacjWqjqWF0$5$0$7$4$\
6(4/eWYqsWyZeWtnYunavmwurifzYufiWjXnfdWpwqXqejwguqkYU0$5$0$7$4$6(4/fWYW~WYbixejyeoeWjyagWdZbufiWj\
XqZmcWwjuWfYxggpcF0$5$0$7$4$6(4/cWYqsWyZeWtnXrleWzXrnheWwWe~WnweeqsXwy10$5$0$7$4$6(4/cWYeWjyagWdn\
YubWfzWegpcWarflWowakmcowy10$5$0$7$4$6(4/bWYW~WYbgZdnXvbakmuqXmsnZrdq70$l1/bWWYtmXaiZtnXubaWjWqdy\
WzYcip70$l1/ZWXatmXwZWWjnqdemjYz10$l1/ZWYusmyWYo_muYYukF0$l1/ZWYusmyWYokWXsdq70$l1/YWWYtWmuZWWjXZ\
eZaF0$l1/ZWWYtmWuZWWjYZepWF0$5$0$7$4$6(4/ZWYqsmyWZeezyXWmceYz10$5$0$7$4$6(4/cWYqsmyZeWlXZudmezXeg\
Z~WXqZmcmuqfafjaz10$g2$3$q3$p3(3/aWYWtWmubcWnwbgtseWagtezwqbeanwbgtcenagtezwy10$5$0$7$4$6(4/ZaXqk\
mvYghmkmXodWfWZchezwqXomF0$5$0$7$4$6(4/YWYeduWwbcWmwrdemzvYehuiXZcheF0$5$0$7$4$6(4/ZWYismwaphuiXZ\
mdWWXrZpsWYrfs70$5$0$7$4$6(4/bWYqsWyXaqcfYpbqsmwvfsuiXrdqcvYpbqsnwvbakWwWetWfZpbq_nwz10$5$0$7$4$6\
(4/ZWYadfWZchezwadismwXgpymvYghezU0$5$0$7$4$6(4/fWYqcWXrppeXyYiq_XyfqmejyavismwdgxWkbhotWfYcgxfjd\
rhpcvXkgxfzwqfgmpwkgtczWcgdcjoWyismwrfxunwaxqspvYg~ezU0$U/aWYYtmXXeZdnmqhetmWqXmsewaiq70$U/cWYW~W\
YbYokjwXfhuuXrZokewrfdajZwbcejWqdcWnwrfhajYbiaazwqZosmnagdazmqhpkewdw30$U/aWYe~eXrdmWzWqtdWnXwjmm\
_mmbWtxxZgdaiXuz_smwqZYsWykldejwXXhWkttXqczmmbWzpxqXYqF0$U/YZXauiXrZokjWXchezmqtZeeuYmxzjWrZYsWkt\
kdmmwYgtczmmbWzpxqXYqF0$5$0$7$4$6(4/bWcheuWsbismwXcismwqZaiWxrfismwsjdiWxYchezmXidWnwpbWuiXqhxczW\
ZchezWXZucnwpbWuiXqhxcjmy10$U/YWYedmmqZaazmYex72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2\
(3/bWYac_XaYmckZamheWwWe~mXYsv30$5$0$7$4$6(4/ZWWYtWmuZacWYrflWnwYu30$5$0$7$4$6(4/ZWYeejyXbiejzXYZ\
WzmYy30$5$0$7$4$6(4/cWYeejyaguejyckqcnXrrheyWqXmsnX_10$5$0$7$4$6(4/XWYklWWXYs70$5$0$7$4$6(4/cWYWt\
mXagddXZrfyejybiqkXarnlmWwXYpcWwaiWfzU3$q4/$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3#2#1#0(3$pp3#\
2#1#0(3(2/dWYW~WYujyWkacemckbcemckYZeheiwXYpcWwhom73$q4/$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3\
#2#1#0(3$pp3#2#1#0(3(2/eWYWtmXagZtnZegdfjybiqcoarrqc_XYedeiwWepWYU2$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#\
0(2(2(2$tb1#1#0(2(2/aWYeejyWeqcnWrfeumwrv33$q4/$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3#2#1#0(3$\
pp3#2#1#0(3(2/cWYW~WYbgZ~XYubWfzWagpcWYrfZvmwckqcnwy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeyjzZaeyjzbeeWzyYYmcWwceeyjYYlpsF4$j1/$X9#\
0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWYeyzWYlp\
skWXau74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#\
1#0(4/cWYqsmXrrpumwbm~mmXrnheWwWeZvXV0$U/ZWYaWzyYcWlWnWgpkewYaoezU0$5$0$7$4$6(4/ZWYa~WnXgdtuWrXmc\
XnZgt70$5$0$7$4$6(4/dWYWlmXufqmnwujyejneg~ezyggadnuZehWzWqXm_YnggdfzU0$5$0$7$4$6(4/aWacezyWdalXXv\
baezWWgpsnYrboezYrx30$U/ZWYo_iXXchWkXpbiW_WWeheewpbmWF0$U/bWYo_iXXghuiXZgZ~mvYeqkXyXWmsmmqdhumwcu\
30$U/aWchemwYmpmWyXWeejXrfhuiXbgpWF0$5$0$7$4$6(4/dWYeezXZgxc_YckqcXYrjZ~XarhqejxdmqcexubaWjnWgp_n\
XqnafjYbgpcF0$5$0$7$4$6(4/dWYeezXZgxc_YYiqcnZrjZ~WYrhqejxZeqcexufWfjZfgxcemsnlmWwXeZWjYeetmnwy10$\
5$0$7$4$6(4/ZWYmceXqnZeWXqdm70$5$0$7$4$6(4/dWYeejXZgpc_Yccq_mZrfZ~XYrfWfjwWXockYbgtmnwqXYajyZamkW\
wWeZXXwWv30$5$0$7$4$6(4/bWYeezXagpckXZgpenwqbWajyXWmsmXy10$5$0$7$4$6(4/bWYmsmwXbqckYbedumwYcqcjyX\
WmkXZqfm70$5$0$7$4$6(4/eWYeejXZgpc_YYiq_mZrfZ~WYrfqejwWXockYegteowqfefjmqnlmWwXeZWjYeetuowy10$5$0\
$7$4$6(4/dWYeezXagpckZYgqcnXrjZ~WYrhuejwZWockYdgxenwsXYqjyZqqsmZrfdmowqXyejwgeq_narfhfnwWfp70$g2$\
3$q3$p3(3/aWYeumwqhZeuurnZeWXZeqczwXYp70$g2$3$q3$p3(3/aWYcckXWndWnwWeqknwqfeumYrftcnmnhp70$5$0$7$\
4$6(4/aWYW~mWufqWkXXeZeiwcem70$g2$3$q3$p3(3/YWYackWnZaiywYu30$g2$3$q3$p3(3/bWYqkuuudammwuhuW_Ydml\
mWwXeZeiwdYccF0$g2$3$q3$p3(3/bWYcckXZeqckXcmpuXyZaaczWnfZWjZdgdiiU0$g2$3$q3$p3(3/YYXqkmwWYqsuwy10\
$g2$3$q3$p3(3/YWYqcmuXgxcmWrbscF0$g2$3$q3$p3(3/aYXqkmwYWq_WnYgZezwqnZmuWrbqsuWrboezmqdqsuxrv30$g2\
$3$q3$p3(3/aYXqkmwYXqseXrZo_mwYltckWYZqsmwaYq_Wnagdezwqv30$g2$3$q3$p3(3/ZWYeejyYcqsmmnhZlWWqbieiU\
0$g2$3$q3$p3(3/bWYeumwqnlWeyZYcckXdgdunwcgpcmZrf~umwdYckjU0$g2$3$q3$p3(3/aWWYtWmufeWkZamlmmuqZmcm\
uqjyWF0$g2$3$q3$p3(3/YWYWtWmuZacmuqbaceU0$g2$3$q3$p3(3/YWWYtmWuZacmuqdaceU0$g2$3$q3$p3(3/aWYeWjyY\
cmcXyXWmsmYy10$g2$3$q3$p3(3/bWYW~WYnnleXxcmheWwWetuWwdu30$g2$3$q3$p3(3/nWYeejyaYWtnYunaX_bimtnZym\
sWtadufrY_hqmdZbynkXdtjujvvpwsrXlpuiYp_ouqraczaqnm_nuqjmknuqfm_muqbaczWnfZWjkoixZF0$g2$3$q3$p3(3/\
bWYusmwZeacjXrndquxWgdmWxZghyjYZgtumwnfhyjU0$g2$3$q3$p3(3/cWYW~mWuhuWkXegdkWarZpcWarfxeXxeg~Wnuqn\
qcF0$g2$3$q3$p3(3/YWYdkmwWYqcF0$g2$3$q3$p3(3/aWYdmmwZaqkiwYldckWXYpumwYcqkiwYlp70$g2$3$q3$p3(3/aW\
YusmwZYacjXrndquxWgdmWxZghyjYZghumwnfhyjU0$g2$3$q3$p3(3/bWYW~mWuZqejWbgpcXZshq_WZnftejU2$ZC/$ju1#\
0(1/$xF#1$ku1#1#0(2(2/aWYqsWwWcqc_WagdmmwWfZlWWqfWaF2$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/aWYqcuWrndumw\
Wfqc_WWYpsmXrbmejU2$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/ZWWYdWXrZeejmZgp72$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(\
2/ZWYWdmXrZlmmwZYqcF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2\
(2(3/$aB#3#2#1#0(4/XWWgdWmXYx74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5\
#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWYakzuWYqcF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWY\
eWjyWYeuWwy10$l1/aWYeejyaaWlWWagdcjXbeqcF0$l1/aWYqcWXrdqckWXaqkmXagtcF0$l1/YWYakkWXfhemuz10$5$0$7\
$4$6(4/aWYeejyaYWlWWqhiWnwz10$l1/YWXqkWWrpZeewWbaezU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2\
(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWYokmyWYokWX_12$j1/$i8#0(1/$u6#1#0(2/aWYukuwW\
YusmXqhZdmWaaamzwqbu_mWYitcF0$5$0$7$4$6(4/fWYqsWyZeWduXwlWfkbhuqckbbmhXZye_qkeyW~adoZqjqejwceqkiw\
ccqcjZYgdczWWgdcjeiw32$pT/$pW3#0(1/$_s1#1#0(2/aWYeejyYcqsmmrntmWyYYmcWwcem70$5$0$7$4$6(4/bWYqsWya\
cWtnYvbakWwWe~uWYrx30$U/ZWYWtmXXfdlWWqZosWYXft70$U/ZWYa~mWuZWWjnqfieewz10$U/bWYqsmwZmdenwYgdmmwZg\
ZlWWqbuezXrhm70$U/YWYokWmrXq70$U/XWYYdmmqZeqF0$U/aWYatmXubqeewubaWjWnfdajZXfteF0$U/bWYaajyZYYlXZa\
eZ~WZudeeiwXYpcmuqnqWF0$5$0$7$4$6(4/ZWYeyjxYYeyjwvXauWXqx30$5$0$7$4$6(4/cWYcezmYgxckYYmxWXyeiymjy\
ZYhWzWnfZWzaau30$5$0$7$4$6(4/jWYqsmwZodenwZgxmuZrnanuxgelXjwrhdlnZYneipwshdnYnttmcZwqhtcjdvbaWjWq\
dmuXwrhqcfarzqsobYlpXzcqft_Zwz10$5$0$7$4$6(4/aWYe~mWudqWkXXeZWzYcw30$5$0$7$4$6(4/aWYW~WXvhmekXnZm\
cWwccq70$U/cWYeWzXqpZeewXguWjwbamsnXqfpWzU0$U/dWYeWzXqnpeXZqpZnmyYYmcWwXfdXnYqlmcYwz10$U/ZWYokWXq\
XeWzWqx30$U/ZWYokWXqbWWzWqx30$5$0$7$4$6(4/bWYeejyYcqcnXrnxeXydcW~muYYpkWwWYp_XZrlm74$_9/$~2/$~3#0\
(1/$We3#2(1/$X3$hz3#3#2#1#0(4$zq2$2$ov1#3#0(2$c2#2#1(2$lH$mf2#3#0(2$XV$ov1#3#0(2$nJ$ov1#3#0(2$mf2\
#3#0(2(2(2$c8$c2#2#1(2$_7#2#1(2(2$XV$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(8(2/cWYeejyaguezwaYsc_Xagt\
mnwdgZtmuXYpcmuqjiWF0$5$0$7$4$6(4/XWcheeyWYismmpbm71$_9/$X3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2\
$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd\
1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1\
(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$c\
I#0(1(3(3$c3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1\
(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1\
(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$ry4$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2\
$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd\
1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1\
(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$c\
I#0(1(3(3(2(2/YWYWtWmuZWWjXWv31$_9/$X3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3\
$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$c3$la3$tB$h\
2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L\
#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$\
1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA\
$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$ry4$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3\
$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3(2(2/ZWYemjy\
XWYlmuWelWXU0$5$0$7$4$6(4/cWYeWjyaguWjyXWmsmYqduWjYdepcF0$5$0$7$4$6(4/aWYetmXufqekXXeZWzXcy30$5$0\
$7$4$6(4/fWYa~WnagxknydmafjbrfpmWwvbaWjWqnanowhgp_XncgpcXwz10$5$0$7$4$6(4/bWYadmWZeqknwqbiWnwbgpk\
F0$5$0$7$4$6(4/YWWcWuwqjZWF0$5$0$7$4$6(4/ZWYelmuZodWWwZYpmF0$5$0$7$4$6(4/bWYelmXuhue_ZbolmmuqZmcW\
wdgq76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#\
1#0(6$mH#5#4#3#2#1#0(6(2/dWYemjyagW~nYeiZ~nasfqmjyZYhWzWqXmkYYy10$5$0$7$4$6(4/aWYYtmXuheWkYcmlmmu\
qZmcWwcYo70$5$0$7$4$6(4/dWYeejyaceejyckqknwXnhWowdgdfzWeg~ezarZpcmarfZvnardqkzay10$5$0$7$4$6(4/aW\
YqsWyXaqcnyXYZWjYbw30$5$0$7$4$6(4/YWYqkewWnZiWXrpdaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$5$0$7$4$6(4/i\
WXeteXrdqkeybiyejaXfdnzwvXknkZYbpfjyk_WYjyXb_kXYrhdquxZaqkjwXoqczWgglfzdrZpkWbrtqkiwXb_cWbrtqspwr\
ZpkYbhg~fewrj~mnwqnqsobrzqsuxiWvkaxjitsXntft70$g2$3$q3$p3(3/bWYqsmwWmpeWXrndmnwnXuejYrZpsWZrfuenu\
rhpceU0$5$0$7$4$6(4/cWYeezyagW~nXcgZlnXcgZ~WXagtejwXeqkiwWgqcjYaoqkF0$g2$3$q3$p3(3/ZWYqsmmrnZeyXX\
aqcF0$g2$3$q3$p3(3/aWYqsmXrjZakWXaq_WYrv30$5$0$7$4$6(4/YWYmyzyWbelmmYlZejwZe_sWwZy30$5$0$7$4$6(4/\
XWXeleotXqcuWalt70$5$0$7$4$6(4/aeXqkmwYXqsmwufeimwZgdlmuWetWgXrdqkF0$5$0$7$4$6(4/bWYmyzyZeaWzyaiW\
tXYalZ~WXqZacjWqnqmuxz10$5$0$7$4$6(4/YWXetmWYldlentZqcWwWbimjV0$5$0$7$4$6(4/aWacejXrdqkknYglejYrb\
gezyXWmsWnZgt70$5$0$7$4$6(4/aWXetmXsfqkeyWhetuXrhqsuXrfqmzwvbkmmwrZWejwYfqsnwdghanwz10$5$0$7$4$6(\
4/ZWXetmXYlddvWWgtseXrdqseXrfimzwz10$5$0$7$4$6(4/fWYqsmXrfqejwvZyezXegteowqpdWWwYmiWzwaoqWzwcqyWz\
wqx30$5$0$7$4$6(4/bWYusmmZitcnwuXaimwXbqszXXfukzYrv30$5$0$7$4$6(4/cWYeejyagiejyZeqsXYrjleuZshpejy\
YYacjWqdumjYXnukzYrv30$5$0$7$4$6(4/aWYeejyWeqkiXagdWnwsbayWxrfqcF0$5$0$7$4$6(4/ZWYeejyWYeeuwZgp70\
$5$0$7$4$6(4/YYXadeXwZWejnZghumwz10$5$0$7$4$6(4/cWYmsmXqfqmjwvXamWwbixWzXaet70$5$0$7$4$6(4/dWYmsm\
wZemsmwbiuczyWYiejXZgpcnXrhiejwckuczU0$5$0$7$4$6(4/eWYeWzXrhdmWwuhuWjXZeduXashpk_WnXmsnZqbiWXwbgZ\
fYxqht70$5$0$7$4$6(4/YWXadeXwbcWmwrbaquXrfhezU0$U/dWYWlmXaeZtXYdeZtnaXfZlYbufieiwYedeiwWedazacy30\
$5$0$7$4$6(4/jWYqsmwZmtmXybkWtmWnfZWzXfgpmowrfifjcrdqfjdrhlWnwlgp_XxqdmezagglXpwjyqkzdqhuczwy10$5\
$0$7$4$6(4/YXXmkmwXnZmmWYgpkeU0$5$0$7$4$6(4/dWYemzwWcqkkmXgqk_Zeeuc_aXduknwZeqczyZamkWwWedXnZeetk\
F0$5$0$7$4$6(4/cWYemzuufqmXwrZhuWxvZWWjXbiyWzwz10$5$0$7$4$6(4/ZXXukmwWYeWzwqZeWmwqv30$5$0$7$4$6(4\
/cWYcWzwYYiejwsZiWWxrZmejxqXcenwsfZikWYiqWzwndamzU0$5$0$7$4$6(4/bWZYWjzYcmezWZgtejwvZgWjYrZYtmWrX\
iezZrfZmnwqfayWwrjiunwqx30$5$0$7$4$6(4/aXXmkmwXnZumwYcmemwqhdmmwZeukjwZu30$5$0$7$4$6(4/aWYeuWwrpZ\
eWXacmkzU0$5$0$7$4$6(4/bWYqsWyacWlmuWetmWZrfhuWZqhp70$5$0$7$4$6(4/aWYqcWXXcqkzwuXammwZYememrfpezw\
rv30$5$0$7$4$6(4/aWYqkeyWcqcnwndmezXXeeezwrv30$5$0$7$4$6(4/ZWYWlmmudmWkXnZmcmuqhaaF0$5$0$7$4$6(4/\
bWYqsmyagqkWyXWiejwbiq_mwaw30$5$0$7$4$6(4/fWYqsmwpbiuiXvXgemYrdhezyYiq_iXdmm_iXvdisWbpbq_mvYYomzZ\
pbqcnbpbqczmaipezYpbqszwvdeWzWqXmcnbrdhWXYbgxuiXrfqejcpbqszwqpeXzvYkisWwz10$5$0$7$4$6(4/cWcheuWsb\
ismwXcismwqZcmzWrfismwspZmnvYgxuiXXchejZpbaqWxZchejXachejwXbusmwbchejxrx30$U/aWYqsWwZmZmmWrdmcXU0\
$5$0$7$4$6(4/ZWYcejXrpZeWXZgt70$5$0$7$4$6(4/cWYeezXrphumwYgqsnwuduezmubamnwqXWfjZrfleearjqkF0$5$0\
$7$4$6(4/YWXWdWXrZdmmwWx30$5$0$7$4$6(4/eWYW~WYwjqmWwunqWXwurWXXwuvenXwubsezuaeleiwYedeiwWetXZV0$5\
$0$7$4$6(4/fWYeeexqrpenydcqWjyfcuWjyhoWXjyjsWXjybem_muqbmkmuqXmkedrZsfjaXjpkF0$5$0$7$4$6(4/fWYerj\
wYqpenydeuWjyfcuWjyhoWXjyjsaXjybem_muqbmkmuqXmkedrlerjwXxqkF0$5$0$7$4$6(4/aWYeWjyaYiWjyXWmknXaepW\
jU0$5$0$7$4$6(4/bWYeWjyaYqWjyXWmknXaexWjU0$5$0$7$4$6(4/dWYeWjyaYqWjyXWmknZegp_WYqjm_Xarfp70$5$0$7\
$4$6(4/aWYusmXspZeWYqfmsWYqdmkF0$5$0$7$4$6(4/cWYeejwZipeXxvXamXwbehumwqfqWzYqx32$~2/$~3#0(1/$X3#1\
$c3#1#0(2(2/ZWYWtmXufWakXXeZWzXWv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYeezwWaaezwy10$5$0$7$4$6(4/aWYW\
~WYvheWkXXeZWzYaw32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cWYW~WYujqWkYemxWXyaYlWjXnfdeiwWYpsoay12$j1/$i8#0\
(1/$u6#1#0(2/YWWYtmWubcejnWgp_mXqXo72$j1/$i8#0(1/$u6#1#0(2/aWYW~WYuhiWjmubaWjWqhiWjmy12$j1/$i8#0(\
1/$u6#1#0(2/iWYqsWyagqsXydmWlXbuvmepwu~WXqwujyfjZdgZtYfrrifjyk_mceyekmsXwbepWzXqbmkWwWelgawWv32$j\
1/$i8#0(1/$u6#1#0(2/aWYeejyaWY~WYrdWijyYYmcWwccmceU2$j1/$i8#0(1/$u6#1#0(2/YWWYtWmuZWWjXZeZaF0$l1/\
aWYWtmXuheWkXXeZWzmndZmnwbu30$U/cWYeezXrfqckXZgpezYrZwejyXYZeiwdam70$l1/dWYW~WYudqmXwunqeYwuleXzZ\
eeZdnuZeheiwXeZWjbbu30$l1/aWYW~WYqdeWjyXYZWjYbepmWwy10$U/cWYa~mWuhuunwvfue_XYedWjWqZosXafgt70$U/b\
WYa~WXvheWXwvlmmuwudeWzWqXaczmqlWfF0$U/ZWYqsmwXfZemwYghamwXghezU0$U/YWXedeXwZYsWqlkdezmmbWzpxWgpc\
iXl_XsWqlklmmwrfdaiXe~ykWWrhpkeuYm_vjwWdeqmwrz30$l1/YWYWtmmuZWWzmqbaiF0$l1/bWYqsmwZoteWXrdqc_WWed\
ajZbw30$U/aWYaajyZeaajybYo_mmqnheyWqXmknXy10$5$h1$c5$q5$r5(4/cWYW~WYnnxWnuunyW_XYYpkWwWepeYwbkmcF\
0$U/ZWYeejXqrlmmXrpdWWwYfhmeYrdqkF0$U/WmdqrcXmbmiWuZWnpmU0$U/bWacejnqpleeybiW~WZbeZ~mmmbWzpxYgdcz\
WnfZeiwmbyyZuYm_vjZrfdaiXe~ycjaYhqkewz10$U/fWYW~WYujyWjauriX_ZhmtfYyikatnubepWzXqbmkWwWedazaie~eF\
0$U/bWYWtmXuheWjZvbakmuqXmkewcgm_nU0$U/ZWYW~WmuZWWzmqfeWzXz10$U/ZWWYtmXvZWWzmqdeWjYz10$U/bWYW~WYu\
fkejZujyekoZgdsWwXYpcWwXfxWfYrx30$U/bWYYtmXuhmW_ZaptWYymbathuYm_vjYrZleiwYedWjWqXhuvdmbWzpxbgpkeu\
Ym_vjweesezU0$U/cWYW~WYujyWkabm~eXyaYlWjXqZmcWwfgm70$5$0$7$4$6(4/XWWWajU0$5$0$7$4$6(4/cWYqcWXZgtc\
_YcgdumwagZlmuWexunwYcqcF0$5$0$7$4$6(4/bWYW~mWagZlWZrhqcWZrfxWnwccqezwy10$l1/aWYaduXagdtuWrZWejwX\
fhWnYrZokewrdmenwXfdazwz10$l1/bWYeezmqZokzXXaqkewXftkkYYcqkewXftsmXrfqczYvZWWzmqbiWnwXfdazwZeqknw\
qjq70$l1/ZWYqkewXfZemwqbqcWnqZqcWnqZqcjXrpZeewZYeezmqZokzWYglejwYZeazwYglezU0$l1/ZWXadeXwbcejoXWq\
kjwXfpumwXfdajYZgpsmwaao_mwaao_mwqbqkF0$l1/ZWYeejzWaokWXZgt70$l1/bWYeezyWbomewrhqs_WXWqczmqbsmewr\
jqsmwYheazwcglWnwrx30$l1/YWXedeXvfcejnWgpsuWWgtcjoqXgyWnqhhejV0$l1/cWWcteXYft_mwaghqWnqhlezYcgtk_\
WWedajnZaokjYrhq_XncglmewrfqkjXsx30$U/XWXediXf~WsWqlkZejuZkrjWuYm_vzWrfdaiXe~ycjneZqkF0$l1/aYXeaz\
wXghezXXghezyWYosuWYftsmwZgpmmwZgt70$l1/aWXadenYglmewrfqs_WWYqczmqXgmuXrfeazwbgtkF0$l1/ZWXedenYgl\
mewrrdWWwXWqczmqXgymwaaokjXrz30$l1/aWYasmwZgldWWYfhumwagdkyWnx30$l1/eWYeezXrpZiXncg~mewrdqkzyZeqk\
nwnZdfyyYYmcWwXfluXnegdnewrhqkjbsx30$l1/eWYeezmqZokzWYglejwaotmXndghmewrdqkjaspdWWwXfhuWYrZokewrl\
eaowZaokjYrhx_WYrhqkyasx30$5$h1$c5$q5$r5(4/aWXetmXuhiW_YWnlmWwXeZWzZay30$U/ZWYelWXZeZlWWnfdazXael\
mF2$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/ZWWYtmXrXcijyXWacjXZeqcF2$j1/$i8#0(1/$u6$J#1\
$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/ZWYWtWmuZmejWagpsWYrXcijU2$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb\
1#1#0(2(2/bWYusmwZWamjYrhZdmWYilezWYipenwrv30$5$0$7$4$6(4/aWWqkmWrnlumwaYpeywuZWWjXYgpWnwqdiezYbg\
pcF0$5$0$7$4$6(4/YWYackWXgZmmwnfdemwYYheywy10$l1/ZWYqsmwXWeezwy10$5$0$7$4$6(4/YWYaqzwXmZmmmsZqsWU\
0$5$0$7$4$6(4/dWYismyZeW~mvYiisWycmWdXbutyW_YaYp_WwYYpkmuqXaczbgcheF0$g2$3$q3$p3(3/ZWYYdWXXjlmjXX\
ilmjU0$g2$3$q3$p3(3/cWYWtmXsfWlXZslWtmWqXm_mYslucYU0$5$0$7$4$6(4/ZWacezmqbqsuxuZkmuxrbgezmqdeyzwv\
ZacWwaa_smU0$5$0$7$4$6(4/YWXelenYgdazyXb_kWWrhdqWnthhymwXfhmuxrx30$5$0$7$4$6(4/ZWacezmqbqsuxubgez\
mqdeyzwXZlmuxrpdWWwYeeyzuz10$l1/XWWgdmmqZaiyU0$5$0$7$4$6(4/XWYckknWghimwXfdiyU0$5$0$7$4$6(4/XWYYd\
mmnZacF0$l1/YWYckkmXfdsWyXWmkewYcq70$5$0$7$4$6(4/YWYcyiXYlxszWpfqaiXWZykzyYcpefuYWcuzwXZksWntjpkv\
qtpdWWwYgczzU0$5$0$7$4$6(4/XWYYlfuYWcujWrhYsWmXkZemwXgdezwqhYsWmXkZemwXgtczombWimxWYqkjwXXhWeYtfd\
uiYbXhWuWthdiuvYa_sjwbp_kF0$5$0$7$4$6(4/XWYcc_ombWimxWgdkfuYWcujWXgdezWrhpkfuYWcujWXgdezwnftaiXWZ\
ycmWrhpkeuYWoujwXcpefuYWcuzwXZksWntjpkvqtx30$5$0$7$4$6(4/dWYeumwrptmXyYiWloYcgtcnYcgtc_XYYpkmuqXa\
czagiyezwz10$5$0$7$4$6(4/YWYaqzyWYokWXz10$5$0$7$4$6(4/ZWYac_XnZalWWqdmeF0$5$0$7$4$6(4/ZWYa~mWnndW\
muqdacnU0$l1/cWWYtWmuboezXqhuWjyYnq_Wwckuc_mYllezuXb_smwqZgyzWrZpkentXqcjacoucF0$l1/cWYYtWmuboezX\
qhuWjyYnq_Wwckuc_mYllezuXb_smwqZgyzWrZpkentXqcznYlpcYZfit70$l1/cWYYtWmuboezXqhuWjyYnq_Wwckuc_mYll\
ezmYlhezuqZgyzWrfdquxWgdczmYlpsnasnq70$l1/cWWYtmmuboezXqhuWjyYnq_Wwckuc_mYllezuXb_smwqZgyzWrZpken\
tXqczmYlpcYZfit70$l1/cWWYtmmuboezXqhuWjyYnq_Wwckuc_mYllezmYlhezuqZgyzWrfdquxWgdcznYlpsnasnq70$l1/\
cWYYtmmuboezXqhuWjyYnq_Wwckuc_mYllezuXb_smwqZgyzWrZpkentXqcjacoucF0$l1/aWYismqYchejxrZq_uXrZisWXp\
bukjXrfdazmWYauiXfbismwsht_mnYgduiXYchmzwrfpsjmy10$l1/ZWchuuWpbqcjXpdmsWXYgtcmvYccuiXrfpsjmy10$U/\
YWYocewXYockWnZosmWXfx72$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/ZWYeejxYYqcjWy12$j1/$XZ2#0(1\
/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/aWYqkeyWcqsmuacaejxrdmmmwsv30$l1/YWYedmmqXgeexXit70$5$0$7$4$6(4/\
YWXedWXYidmF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/eWYeejyaguejyegemjyagqcYbpbqckaf\
glviXfgZdnuZehWzWnfZWzbWv32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYW~mWpbWlmYrdqcm\
YrfdenwYgpcnYrdismYrv30$l1/XWXeduWntdeeuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$U/WYZklmmmbWzpxWgdaiXe~yc\
jmWz30$U/aWYeWzzWammkYbqxmXwZYok_mmbWwtxZgdaiXm_zsmwqZYsWe~kdejwXXhWqltXqczmmbWzpxqXYqF0$l1/XWWkd\
WmXodaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$l1/YWYdeixWYukiU0$U/YWYaWzyWYosWXrZmsmmqbaazw_10$5$0$7$4$6\
(4/XWYocmmqXukjWXfp70$5$0$7$4$6(4/YWYWkWitpZmWqtZmsWptx30$5$0$7$4$6(4/bWYqsmXrfpejWXeqkjXZeqkjwy1\
0$5$0$7$4$6(4/bWYWtmXagZdXZrZYtmZrZdunwnfZmnwnfxumZrv30$5$0$7$4$6(4/ZWYqsmwWmZeWXXht_mwXu30$5$0$7\
$4$6(4/ZWYaejyXcWlmuWeluiXau30$5$0$7$4$6(4/aWYqseXrhZemwZYukzyXamejXYgxkzWXbisWxrnlmmXrboezwubaWj\
WqfieeYpbukzU0$5$0$7$4$6(4/bWYaduXagh~WZbihyjyYbaezwYXqejZrhpkXZrbkezwbiq_XZsht70$5$0$7$4$6(4/ZWY\
YdWXrbaumXrjtsmmZchmzwy10$5$0$7$4$6(4/ZWYqkeyWcqkyXXcqseXYltkjU0$5$0$7$4$6(4/ZWcheWyXchummYit_iXv\
ZacWwZeismmZilsmwz10$5$0$7$4$6(4/cWYeWjyaYeyjyckqmjyXb_smwnZacjWqlWXnYqb_sjU0$5$0$7$4$6(4/jWWYtmX\
aeZtnXdeZdoXujyWjmYriXZxjyqkzwrfZlentfqkymYllezuqZgyjXrZpkentZqkiwXb_cmwnfZgqaqb_sjensmfZxYhxfzdr\
hpsuxsv30$5$0$7$4$6(4/WYbcceV0$5$0$7$4$6(4/YWYWdmmXdhemwqZgWjU0$5$0$7$4$6(4/XYbccmwrbgamwrZp70$U/\
YWaokmyWcokWXz10$5$0$7$4$6(4/lWYeuWYrbsmXxrftcnYcix_nwegpsuZrpqsobshumjxrfpcZwjgwvvxrfpseddltcjcq\
ftnXnYg~WYnfgpkjxrjxXjWXaiWnwYhqczwagu_nwegpsuZrpqsobshukjwqfhapwqXocjxWx30$5$0$7$4$6(4/hWYeWzyYe\
qejydmWtYZhgZ~XcrlqfjylsmnjyeWXtnYqfaczXnfheiwXeZWjbmsukjcdit70$5$0$7$4$6(4/dWYemjyYeWtnZeitkXYsn\
heyWnfZWzZeoukzXy10$5$0$7$4$6(4/ZYXqkexXaukjnWYemzwrZemjxy10$5$0$7$4$6(4/fWYemzwZmtmXyeoW~oaceZdZ\
avfiWjXnfdeiwWepfXZditcjbz10$5$0$7$4$6(4/cWYusmyaaceXxrn~mnXsnheWwWeZnnXdixczYz10$5$0$7$4$6(4/cWY\
ukiXvfWakZdcukiyYYmcWwdiiWYxsfteF0$5$0$7$4$6(4/bWYeuWxrfpekWXamejxbaiejxz10$5$0$7$4$6(4/aWYqsmmrj\
ZakYXdmsuxuZgyzWrZZWzYXbiejwYlp70$5$0$7$4$6(4/XWYgamwXjpsuxy10$5$0$7$4$6(4/aWYwkmuWgxsWWrdqkymWip\
sWWrdqkyWWgpsjwWv30$5$0$7$4$6(4/XWXateWrbgiuWqht70$5$0$7$4$6(4/ZXXalmvYaisWyXbismyWhadvXrbgejwYdi\
ezwqbcWmwrfhqWZrhpsumcetknvYacqXwrht70$5$0$7$4$6(4/ZWYisWyXcWlmuWeluiXau30$5$0$7$4$6(4/XWchuiXWcp\
WF0$5$0$7$4$6(4/aWYisWXrnhuiXZgpW_WWeheXU0$5$0$7$4$6(4/aWchemwYchmumZetkjyWYisWXrdisWnXfmkzwy10$5\
$0$7$4$6(4/eWcheWyZeWlXZulisWapbWtYnXfisWwrnpvYyYhifzbrhpWowjgp_WarxqczXjghfjwYwqczWhglfjwawqsowq\
XifzbrfZviXjglviXYZ_Wzwrv33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWYicXyXcicXyXYZWzXpfmuiYy1\
3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYeejyagWdXZufWX_XnbafjwXoqkiwWiqkiwfkqcXU0$g2$3$q3$\
p3(3/bWYeezXrnhumwbchW_WWgqcjXcchenwy10$g2$3$q3$p3(3/eWYWtmXaeZtnZYeZdoYcepcoaqndnYwhmpuWwYedWjWq\
pmXF0$g2$3$q3$p3(3/ZWWYtmWuZWWjYZepWF0$g2$3$q3$p3(3/YWYqcemrnZeWXrXo70$g2$3$q3$p3(3/cWYisWXrnpeWy\
ZchWnwZchWfZrlqkjyYYmcWweimcYYpbmynwegtcjU0$g2$3$q3$p3(3/aWYqkeoYchumwrfdejyWYhumvYeoejXrhpkWXrv3\
0$5$0$7$4$6(4/ZWYatmXYidlWWqdmmWxz10$5$0$7$4$6(4/aWYW~WXuhiWkXnZacjWqjieXwaip70$5$0$7$4$6(4/cWYeW\
jyaYqmjydgWtmWqXmcYYbe~mjU0$5$0$7$4$6(4/bWcskmwYaq_mwYeqkWwrjlimwWghuiXZgpmmwXetsjU0$5$0$7$4$6(4/\
bWYW~WYujeW_ZcoleiXnfdeiwWetmnU0$5$0$7$4$6(4/ZWYqcWyYcWlWWYgdcjXaghWF0$5$0$7$4$6(4/ZWWukWWWitcjXr\
Xo70$5$0$7$4$6(4/bWYeuWwrfqkkWXaiWXwbgtkF0$5$0$7$4$6(4/cWYeWzwZeucjWXamkjmqnZWWZrfdmmXqhpeXxqjmeX\
xrfdmmXqhZajU0$5$0$7$4$6(4/cWYeWjyaguWjyXWacjXbilmXxakucjU0$5$0$7$4$6(4/XWYgzzyXb_cmwXh_czmaldiWx\
Ylt70$5$0$7$4$6(4/kWacejnYcmkjYrjtsuYrfqcjWckmkjxWmanzwqXeqobshpfjnYgpejwjitcjWYrinzwigtnjnZgpejx\
rbsejYrfZmuWrjyWjxeouczwqjZaF0$5$0$7$4$6(4/gWYqsWwZeqWjncgxkjxXkaknwYnqczXnpqcmWrbmcjwsfZiWxqbYvW\
ZrjtczXagleowsflenwdgqsjwWv30$5$0$7$4$6(4/deXaWjXZgpumwqhmszwXXqkiqXgdqnwXXqkjoWgxszmagZzmwrjxczm\
WgdkeZrZYezwehqkeXrnkezwqjxcjnWXukjwWv30$5$0$7$4$6(4/ZXZskeWrfdimwrZgezwXZqkumrZYejxXbqkzwsbYaWXr\
ZqszwqXo70$5$0$7$4$6(4/aWYeuWwrfZmzWYcmkjU0$5$0$7$4$6(4/ZmbmiWWrZeezyXZalWuYWbWmwqXhWqWqZkmzmsfqs\
WwmZegiXrbaczU0$5$0$7$4$6(4/ZmzWWWhZbrgluk_cayfZWYuiXshdmwvjWismwsfheuwXipswvuWismwYipceU0$5$0$7$\
4$6(4/XWcYejwaXqcF0$5$0$7$4$6(4/dWYeejyZeadeZwnaa_YgmlfYybeiejwYiqczWegpcWarfxuowfqqkF0$g2$3$q3$p\
3(3/aWYeezwZgZemwZghejU0$5$0$7$4$6(4/ZWXetmXvfa_myXb_smWrhdquxYWqkjwWdqezU0$g2$3$q3$p3(3/bWYqsmXr\
hZemwagZdmWYglejYrZeezYrv30$g2$3$q3$p3(3/cWYeejyXeWlWZrlqkiWcg~ejwckq_WYrhxunwbgp70$g2$3$q3$p3(3/\
bWYqsmwZeukmwYgZdmuaaq_mwbaq_mwnfdmmwZgp70$g2$3$q3$p3(3/bWYemjyWeqknwXeqknwYcucnwbgp70$g2$3$q3$p3\
(3/ZXXqkWWYYdizwrfdsmWWgtcWxy10$5$0$7$4$6(4/ZaXqkWntbqszWYlhejoWgxcjmy10$5$0$7$4$6(4/YXZdamWsjpcm\
WsfZaF0$5$0$7$4$6(4/aWYusWxXWimjxqbimjwWv30$5$0$7$4$6(4/YXXhWvWWgxkmyXYgzyatpdWiXaZWejwmfydhYpWpW\
Wjfi_czmYlleF0$5$0$7$4$6(4/XWe_cWotfZWvxqXmyjwWu32$j1/$i8#0(1/$u6#1#0(2/bWYeejyaYW~WYrduejyYYmcWw\
ceyejU0$5$0$7$4$6(4/ZWXetmvYcismyXWqsmXpbqsWYpbqkF0$5$0$7$4$6(4/ZWYeyjzWZe~WntfateXXgtsuWWgtczYZi\
lsWwZchenvYw32$YP/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/aWYW~mWudqWkXXeZWzYc\
u30$5$0$7$4$6(4/dWYemzXagtckZZipenwrlmsmXsfqezwWfZlWWnfhuXYshuezweep72$j1/$i8#0(1/$u6#1#0(2/cWWak\
uwqZeejWZgxcnwbWqcnWrjhejwWYtmmwacqszwqjZaF0$5$0$7$4$6(4/bWYa~muYotuWwZexekXXeZWjZbilWzZz10$5$0$7\
$4$6(4/gWecejXrdqc_Ycg~W_agmuckoagtejZrvu_oZegxk_XYYpkmuqXmcncstq70$5$0$7$4$6(4/eaXqkWXshlejYvfce\
zXrfqsnZrfZf_WWepqmwZgtezasjyWowsx30$5$0$7$4$6(4/XaXqsenWgtcF0$5$0$7$4$6(4/bYZgamwqZeqeXrhdezwXaq\
czwZgpezwYZqsmwaZqkewrZgamwqhlejYrv30$5$0$7$4$6(4/ZYXqkmwYbqkmwvXaiWXqdhWzWpbaqmvYehymwYgpczU0$5$\
0$7$4$6(4/ZWXatmXvbcWmwrbkejXrboejXrx30$5$0$7$4$6(4/gWYYtmXpbWlXXZeZ~XnegtejygkWXjyiwiXjylwWtnYqf\
m_WwYedWjWqXzfuapbmsecrpqcjwy10$5$0$7$4$6(4/fWYYtmXpbWlXXZeZ~XnegtejygkWXjyiwiXjybem_WwYedWjWqxuf\
eapbmsubrnqcjwy10$5$0$7$4$6(4/ZWYeWjyYcmsWmqndWWwYcm70$5$0$7$4$6(4/ZWYWdmWZWscjXy10$5$0$7$4$6(4/Z\
WWokWwYWscjWXep70$5$0$7$4$6(4/eWYeWzXqptmnXrnZfYZsnleYyZamkmuqXaczbbim_XwfiqczU0$5$0$7$4$6(4/gWYe\
ejyagiejydmmejygeqejxhkqejxioqejxqpleiXqZmcWwheucpZsxanjwz10$5$0$7$4$6(4/dWYeWzyaguWjyXWWfzuqbqWo\
wsduWowsfyWowsft70$5$0$7$4$6(4/ZWYYzzyXYhuWxvZWWjYXn_szXz10$5$0$7$4$6(4/ZWYYzjxXoZemmelx_mnalxcjX\
Zcoyjxqx30$5$0$7$4$6(4/ZWYYzjxXcoyjxqbaueotjpkkWXn_czWYedqzXYcoyjxqx30$5$0$7$4$6(4/cWYqsmyXeiavxs\
htekXdgmkexrbiennalxczwvbaWjWqdWnXwXjtknZqx30$5$0$7$4$6(4/aWYmkexYYiavxsfddeYvZWezYYcmkexrhmumnal\
xczwz10$5$0$7$4$6(4/aWXatmXqZwcnXZf_sjwvdoyzWrXaejwYcmWzmshheXYqht70$5$0$7$4$6(4/hWYmsmXrfqezwagq\
kuwqjquyXqftWzZeedXjwbqqczYggpsmXrrqcjbbgpczYaYo_ebrftcWYbghumwrfdWzYpdmsXwdedXjaqreumwrfpsjmz10$\
5$0$7$4$6(4/cWYqkeyZeqkeymZegWYrjqknwrZdWnwcgtezZrfZkWfWiqkzuqXuezZrfhWXZrdqezZmZmozwrbkenwaiqkzw\
qhxuXuXavkjU0$5$0$7$4$6(4/bWXadWXZgpeXwqbiejYbYmcjwz10$5$0$7$4$6(4/YWagkmwuXgm_WnZgyjWrfZieXrz30$\
5$0$7$4$6(4/ZWXatmXXgZlWWqdmeewYgt73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3\
/aWWYtmXudeW_YcmlmmuqZmcmuqlWaF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWW\
YtWmufqWkZdmZXXyacacjXqZmcWwdim70$5$0$7$4$6(4/aWYcejmqhZejWudeezXrdWluXrXosmwXdqcewrZkejmqnpenwag\
pW_XdgdsmZrfdunwcgxejwWkqcnwagdczXdgxezYrfhunwagtezuqlikWYrluejU0$5$0$7$4$6(4/dZXammwsdqseXZgtczw\
acqckZXkuckaZeqckXZZuezwqdYmnwrZp_eacghiXZrhpkzZcgp70$5$0$7$4$6(4/dWYW~Wnudqmnwujia_Xfgd_eXggdfzw\
nfdeownfZWowfgdczneiefjxfghqoarhpkjYfgp70$5$0$7$4$6(4/ZWYeWjyZYYlWWqZeejXrfhimXrhpkmXrdqczWYgpkWX\
rdqcjWYghejwWcq_mwqbYumwrfZmmwZgpcWXrfhuyXZYo_yXy10$5$0$7$4$6(4/WZXgauwqhZaF0$l1/XWWscemrv30$U/XX\
XeaznqXYaznqhdajWYflazmWflazwqZo_fWrXdefwz10$U/bWYWtWmZYoczwaqdWWwXeqcjnqbuWuwaYoczwbw33$~2/$~3#0\
(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYW~WYrbaijyXWacjXagqcF3$~2/$~3#0(1/$uD#1$l\
A#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYWtmXuhaakXXeZumwqduezYXhp73$~2/$~3#0(1/$uD#1$lA#1$u\
9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWWYtmXrfWijyXWacjXZeqcF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s\
2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWWYdWXrbaezXWhp73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$\
g2#2#1#0(3/aWYeejyYcqcXyXWmsmYy13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/eW\
YW~WYrhWtnXunaXkbcmpXYybYpWzXqbqfjwXwqcjWegp_ocrjm73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2\
(2(2/$g2#2#1#0(3/dWYeezXrhpenwcgdmmwZgtckWXaiejYrhtmmwccqkzZagtcF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#\
1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/eWYeejyaYqejyXkqcowfgxejWdgZfzarftuXarpqkzXagxezZegdfzwy10$l1/ZWYu\
smuxXWimyZeeleuYWzxjXrZYsWe~kdejwXXhWqltXqczmmbWzpxqXYqF0$l1/ZWYemzzWaamkmaodaiXm_zsmwXXhWqltZqcz\
mmbWwtxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/aWYWtmXrfqsWyXWacjXZeqknwy10$5$0$7$4$6(4/bWYWtmXufqejZrfWtmW\
qXaczXbiq_nwy10$5$0$7$4$6(4/bWYW~WYrhq_WyZeWtmWnfZWzXbiq_nwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/kWYW~W\
YujyW_aZm~uYygwWdpduZXX_epmtobwmYnc_giymckbnpmcYwdYpsXwbepWzXqbmkmuqXmkrhuep72$~2/$~3#0(1/$X3#1$c\
3#1#0(2(2/dWYW~WYujeWXwufWX_ZgmpuWwYedWjWqpevYwy12$ZC/$cd5#0(1/$xF#1$df1#1$kd5#1$dd5#1#0(2(2(2(2/\
cWYusmXsfqckWnfimjZbitkWXsfimjZnhxcF0$5$0$7$4$6(4/dWYac_XZgpWnwYhqsjZcgpckaegtenwYjqczZdgpc_ZZmle\
eotbqkiwXf_kmwqXmkXZcghnowsf_cF2$j1/$X9#0(1/$u6$J#1$e3#1$n6#1$h5#1#0(2(2(2(2$tb1#1$~F#1#0(2(2(2/Y\
WYuceyWYheWU2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YWYYtmmuZacWwZam72$YA/$xX1#0(1/$aS#1#0(2/YWWYtmWnnhimwn\
Xm_WXy12$YA/$xX1#0(1/$aS#1#0(2/YWYWdmWrXeejwXYqsWXrv30$5$0$7$4$6(4/ZWWscmyYWYlWWYgpejwYcmezwYw30$\
5$0$7$4$6(4/ZWYqkeyWcq_mWYgt_mU0$5$0$7$4$6(4/YWYskmyWYeeF0$5$0$7$4$6(4/aWYeezwZmdmmXrhde_WnXmkXXz\
10$5$0$7$4$6(4/ZWYeezwWWsckWXaiezwWv30$5$0$7$4$6(4/ZWYeezwWYsckWXaiezwXw30$5$0$7$4$6(4/ZWWYtmWufi\
WkXnZacjWnfZinU0$5$0$7$4$6(4/XWXqcemrv34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWXaWjzWWcmWw_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeejyWbadeYwbakWWrfZymU4$j1/$X9#0(1/$XA#1(1\
/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYeejyagiejyccmcnwXn\
heWwWexuWwXv30$5$0$7$4$6(4/ZWYqcWXnhZdmuXaqkyWZgp73$j1/$i8#0(1/$J#1$e3#1$p7#1#0(2(2(2/$u6$fr6#2#1\
#0(3$gr6#2#1#0(3(2/YWWYtmWuZWWzXWv32$ZC/$mK#0(1/$xF#1#0(2/bWYW~mWagZtnYubmezZrZmejwWeq_mwnftWnwac\
hunwy10$5$0$7$4$6(4/aWYeWzyYeelWWqbqWXwz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z\
4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYeejyagqsmXrpdeiWqhuejXz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#\
2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYaduXvhmekmZqlmmwXWqczZagxenw\
z10$g2$3$q3$p3(3/cWYW~WYuZuezZrXuejwceeunwqhxenXdgpkjU0$g2$3$q3$p3(3/bWYW~mWuhuW_mYlhezmYldejwXb_\
cmwqhuWjntlmWjntv30$g2$3$q3$p3(3/aWYW~mWuZgyzWrZgyjWrftWXwYltuWwYlp74$j1/$X9#0(1/$XA#1(1/$yA#2$e3\
#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWXalWXXfZduXvXhuvdmbWzpxYgdai\
Xe~ykmwnfdaiXe~ycmwqZYsWqlkpcuX_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2\
$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWXaejzWYammwsZq70$U/XWYokeyWZeleuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV4\
$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YW\
WYlWXXfZduXvZYsWqlkhezmmbWzpxXgdczmmbWzpxWgpkeuYm_vjwWXw74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#\
2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYYtmXXeZlWWqdaqjYy14$j1/$X9#0(1/$XA#1(1\
/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYqsmXrfqWnwshtcXYbg\
xckWZeqmnYrjtkzWYgtknYcgxcF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#\
0(2(2(2(2(3/$aB#3#2#1#0(4/dWYqsmXacqszwrdiWnwsnlmnZrndWWXrdqknwnfZmmwZgtejZrfhumwdmqkXZbgxkzwbgue\
jxy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0\
(4/bWYqsmwZeiejxrdiWnwsnZeWXrdmeXYrjtkjYagqsjU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d\
5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYqsmwXnZWnwWeqknwnfdmmwZgpeXYrjtcXYbgxcF4$j1/$X9#0\
(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/eWYW~WYbgZl\
nZrhuejyfgWlXbvvqW_YaeleiwYedWjWqxavowz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4\
#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeejyaYWlWWqhmumwy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$\
h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYeejyXeadXZubakWwWeqkiwakqsnU0$U/bWY\
W~WXuhmW_ZcmlmmuqZacjWnfdajYew30$U/cWYW~WXXfZlXXulqW_adYockYZYpsWwXYpcWwgom72$ZC/$mK#0(1/$xF#1#0(\
2/ZWYqsmwWedqjmuXeumwXfdezmy12$ZC/$mK#0(1/$xF#1#0(2/ZWYqkewYgdakWZaqkmwZedqjmy10$5$0$7$4$6(4/aWYq\
smWrnpeWXrndWWwbeiezU2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyWYeumwy10$l1/YWW\
gdeXvZWWznqbieewz10$l1/YWYqcWmrpZeewXaqcuU0$l1/XWYZqkWXfZiWV0$l1/XWXakkWXfdWuU0$l1/YWYokimXYtcjWX\
fdcF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0\
(4/bWYeyjzZaeyjzbauWzydgW~WXqZmcWwdgu72$pT/$od2#0(1/$_s1#1$nu1#1#0(2(2/XWWYdmWWv32$pT/$od2#0(1/$_\
s1#1$nu1#1#0(2(2/aWYeejyYeWlmuWeqkiwagqsWU2$Zx1/$yw6#0(1/$ir5#1#0(2/ZWYWdmXrdaezXYgp70$5$0$7$4$6(\
4/eWYW~WYvjyWkZeoxmYycsWtocvjqWjYnflWjXnfdWjWqlufF0$5$0$7$4$6(4/YWYicWyWYaiF4$j1/$X9#0(1/$XA#1(1/\
$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYeejyaaqejyZiq_WYrrh\
eyWqXmsnX_10$U/aWWYtmWufiWkXXeZWjZqZokXZz12$j1/$i8#0(1/$u6#1#0(2/cWYeejyagW~mYuhWX_XYoqczWfgpcmYr\
fpWoarv30$5$0$7$4$6(4/ZWYW~mWuZacmuqZkejYy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/e\
WYWtmXaeZtnZrjWfYwrnheWwWYp_mZegxknZfgxsnZggxcjU0$U/bWYW~WYuZWWjZYepWzXcetWjU0$U/bWYWtmXaetWjyXWm\
sWYbexWjU0$U/cWYeWjyYcmsWYqnleXwZim_XwubaWjWqdmuXweep70$U/bWYeWjyaam_WwaamkXwuZWWzYYetuWwcep70$U/\
aWYWdmXaedWzXaehWjU0$U/aWYqcuWrnZuWwaedazWYglWXwz10$U/aWYeWzyaYqkuWrndWWwXftmmwZemkF0$U/bWYmsmzWe\
iezXqhaazyXWmcnYrfdajXZexeF0$U/bWYmsmyacWtnYubaeiwWYpkewZem_nU0$U/XXXqcWwWWmcF0$U/YWYqkuWrnZeWXrb\
mkeXrbmcF0$U/ZWYcejwYmdWeyXWaczXau30$U/XWWYdmmXgdauwy10$U/ZWYeezwXWeezwy10$U/YWYWWjzXXhWwdtXqciXd\
~WsWqlkhejwXXhWwdtfZqWV0$U/ZWYeWjzWYokmXYex70$5$0$7$4$6(4/YWYWlWmudaa_mmbWzpxYgdkeuYm_vzWrfdaiXe~\
ycmwnfdaiXe~ycjmWz32$j1/$i8#0(1/$u6#1#0(2/cWYW~WYujyWkacemc_XnbaczWqXmcYZaep70$5$0$7$4$6(4/bWXede\
XZghlnmZihyjYrn~eeYqb__mwudeezWagpcWZrZpcnZrnuezU0$5$0$7$4$6(4/dWYWtmXagqcjydeWnzYcgpckXXeZeiwZou\
cYU0$5$0$7$4$6(4/hWYeuWxrnteWydmWloZgeZlXZdit_YwiiymzwjyqcjyacmsWwXeZWjbjkWnzwk_qcjU0$5$0$7$4$6(4\
/eWYeejyZeWtnZubaWnwqXafjwWqqkiwdoenzwZeZfYbshpmnwqv30$g2$3$q3$p3(3/YWYqkumrnZeWXrZo70$5$0$7$4$6(\
4/hWYeejyaYWtnZrnWtobuxeX_aggxunwvzyX_ekm~eiZnfteiwaelWjXqZmcWwosq70$5$0$7$4$6(4/bWcheWXrdhWkWagt\
ezWpbmenwrbismXpbqcnYrhp70$5$0$7$4$6(4/cWYeejyagW~XXubyezZrZuejarfZunwdgpkWarlqcjZpbWfzZpbmenwrv3\
0$5$0$7$4$6(4/gWYW~WYujyW_agmpnXYqnpnZyfuWdobuluWzYqfm_WwYedWjWqXbgZwy10$5$0$7$4$6(4/eWYW~WYuduWk\
afmlnXYqnZnYybem_WwYedWjWqxmnYwy10$5$0$7$4$6(4/fWYeejyYcqsmmaitejYcgpkywuhWfzYZkakzwuZwmjbrZwmjYd\
YtkjyieWdnXqbaczWnfZWzcXnucpwesqcjU0$5$0$7$4$6(4/YWYqcmWrjhyjmy10$5$0$7$4$6(4/YWXatmWYlZlentZqcWw\
Zaq72$YP/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/bWYWlmXuhuWkYcmlmmuqZmcWwcmm7\
0$5$0$7$4$6(4/fWYemzwZeZWnYqhdlmZrnWlYbujiX_XYedWjWnfpeXZsrmkjYeomkzU0$5$0$7$4$6(4/aWYeezwXmZeyWa\
aiejxrZmejXsv30$5$0$7$4$6(4/hWYeumwrfauiXbgxWzwsnhuWYrhtmmvYiq_XwrjZneYrbcnYwrhqszwYtqknwqpdWWwYo\
einwYriXzwcgxkjnigxejwz10$5$0$7$4$6(4/bYXqkmyZeWtXXnnxuXyZagezuqbcezuqbYezuqhaseZrx30$5$0$7$4$6(4\
/dYXqkmurbYejnYgtkkWYfqezwXaksmXrbomnZqhtczwsfeinwYjyWzwXgxkjnYgdejwz10$5$0$7$4$6(4/ZWXetmuYdqkkn\
XWqkjnYgleywYbqseYrht71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B\
$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1\
$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s\
2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(\
2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#\
0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/bWYWlmXpbWlXZujqW_XYYpkWarZpcWarfdmnwnfZmnwqnismYy11$_9/\
$X3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1\
$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1\
$1$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2\
$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$\
C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$\
C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#\
0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$\
B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$\
1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(\
1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0\
(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/eWYeejyaguejyekqcXygkqcXyZYhuowggpkm\
brnqcjWcgp_YbrlqcXU4$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$g2$h2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1\
#0(4(1(2$~E$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L\
$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2$wA$f1$B$1$1$C#0(1^$~4#3#2#1\
#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^\
$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$\
C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(\
4(1(2(5$hD$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$\
~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(\
4(3$L$~4#3#2#1#0(4(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5$gF$f1$B$1$1$\
C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$iF$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2$zC$f\
1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4\
(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#\
3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#\
2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5(6$uH$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(3/ZWYWtWmubmui\
XubaWjWnftuiXWv30$5$0$7$4$6(4/eWYW~WYbiqkjyeoWdnaulWfowrtadnuZeheiwXYpcWwdgq70$5$0$7$4$6(4/aWYeum\
wrnZeyXYeqkzWz10$5$0$7$4$6(4/aWXetmXvXkekZZqlmmwXWqczZbgpmnwz13$~2/$~3#0(1/$1/$X3$mz3#2#1#0(3$qZ2\
#2#1#0(3(2/ZWYWdmXrZiejXZgp70$5$0$7$4$6(4/cWXatmXvXse_Zecmc_YdmmckYZehWzWnfZeiwgkq70$5$0$7$4$6(4/\
aWXaWjzWdmWjzXWmceYbehuWwqz30$5$0$7$4$6(4/dWYmsmXaitkkWXimsmZqfxuXwsdmeXxrx36$~2/$~3#0(1/$uD#1$lA\
#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/a\
WYWtmXagZlWWqbmenwy16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/\
$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWYeejyacWtnXubaunwnfZenwnfluXZrv30$5$0$7$4$6(4/dWYWtmXag\
qsnwrnZnWyYYmcWwfguunwrnqcF0$5$0$7$4$6(4/bWYWtmXagqkjyXWmsWYbgxejU0$5$0$7$4$6(4/dWYa~WYrhWtnZuhaf\
zYcgZlYYvfiWjXqZmcWwdsqsnU0$5$0$7$4$6(4/ZWXeleXrZkezyXWmkuXrZgejxaw30$5$0$7$4$6(4/fWYeuWwrhpenwvl\
WfmarhlWXwrhdmmXaetkjyXWmcoaYqqkjYbetkzZcgt70$5$0$7$4$6(4/cWYeumwrhpeXwrbWWnYqhtckWYYiWnwrhuWzwrd\
aeXZqhtcF0$5$0$7$4$6(4/cWYqkeyWcqcnwbgZumwagxejwZYmmmwrhtmXwrfieXZqhtcF0$5$0$7$4$6(4/ZWYusWnthZmW\
nthdmWnthdcjU0$5$0$7$4$6(4/bWYeezyWfetXYbgZtmWrXmezuqduejYdgt70$5$0$7$4$6(4/XWXe~eotXqkWotZq70$5$\
0$7$4$6(4/XWakcWzWYaqF0$g2$3$q3$p3(3/YWWYdmuYYusWU0$g2$3$q3$p3(3/aWYusmwZmdmWxZgZa_WnXmkXmy10$5$0\
$7$4$6(4/ZWYetmXYhZlentZqkentXqcjXYlpmF0$5$0$7$4$6(4/YWXelWXvZgyzWrXmsWntdq70$5$0$7$4$6(4/YWXetWm\
uZYkWetZqcWwZamyjotx30$5$0$7$4$6(4/aeXqkmwnbadyWWZqcnweZqsmwuZWeiwmZWqmwbgdcnU0$5$0$7$4$6(4/aWWdW\
uWrbqszXvXce_WWeZkWmZgpezubw30$5$0$7$4$6(4/aWYmsWyWeqkyXagdmWwagt70$5$0$7$4$6(4/ZWXWdWXrZZumwqZee\
zWZgt70$5$0$7$4$6(4/dWYqsWyZeeinwrjeynwrfdlWWqbiezYYjqkzZYnqkjwz10$5$0$7$4$6(4/dWXeimwrbeymwrfddu\
YcgddYmubaWjnWkqkjwdacfjashlmeYrhtmeZrhpkF0$5$0$7$4$6(4/cYXqkWXrpZanyWjadnYrfWfzyZagejwYZqcjWqboe\
jndmmkzYfgpkF0$5$0$7$4$6(4/bWYeWzyWfqezyYZqcWwYbqsuXaetkXZrft70$5$0$7$4$6(4/hWacejXsnpemYrhdWknag\
hyXarpefjwbsq_mXqjxkzYigpkknYgdsuWrZpcWwcaovmZrjtkZxrneiowrreyowrft70$5$0$7$4$6(4/fYXqsuWYglWnwqZ\
qejZsdqejZsfxkzZegpkkXaeZX_WYXyezwnfhqmwYdmezYcgpkoZrnWXjxshdnowqx30$5$0$7$4$6(4/ZWWYtWmufeWkXnbc\
ejwWYpseYrhuceU0$5$0$7$4$6(4/XWWYteWrbcejmy10$5$0$7$4$6(4/YWacezyWWgqmwXit70$5$0$7$4$6(4/XYXqseWr\
bYezwvXeimwYZq_iXz10$5$0$7$4$6(4/XXXateWrbcuiXrfhaWWrhpsuWrbcejnXgtkF0$5$0$7$4$6(4/ZWYeWjyZYYduXv\
bakmuqXmkuXz10$5$0$7$4$6(4/bWWYtmXrXkejyYhqsnwYhqcuwubaeiwWelmeZrlqcjYbgxceU0$5$0$7$4$6(4/aWYqseX\
rXiezurjZemwYbqcmXrhpcF0$5$0$7$4$6(4/aWYqcWmrnhymwaghymwWhZlWWnfhumwYfqknwsXo70$5$0$7$4$6(4/ZWWYt\
mXvbiekXnZmcWwWhq70$5$0$7$4$6(4/eWacejXrnpmeXrhqc_ZYdqcowfeZtenagdfjbqhhanwbkmkjbgepc_XnbacjnXgpc\
WwYpqcnbqliXjwy10$5$0$7$4$6(4/cYbYezWrbmkjnWglejXYepckYbimc_WYXeezwqbgqmwZgpWzwYbqsnZqhpWXwqv30$5\
$0$7$4$6(4/bWYeejyYaYtuWbgtkinWgqcnwrZpsenbgpejZqhhinwYgxmXwqv30$5$0$7$4$6(4/aWYeejwXcqcenthpcmWY\
gpcF0$5$0$7$4$6(4/oWYa~WYbiqczyeoW~YcfeZtpdunyfaxunuXkghuqckarevc_hjmrkpirrfyzwqnlXseqnhfYweYp_nu\
qjmkXwaYp_muqbaczWqXmcbhlqrczdxgppuxrft70$5$0$7$4$6(4/WXZYizmXhpcF0$5$0$7$4$6(4/ZWXatmXrbWijyXWm_\
WYrbq70$5$0$7$4$6(4/aWYusmXrnZqmyXYZWjYbgheF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYqcWmrnZyWYrndWWwYcqc\
nYrv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYqcWmrnZeimXaqcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWWYlWXrZaijyX\
YZeiwWbiejU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYYdWXrbaejXXhp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtmXag\
ZlWWqbaijYbgp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYqcWmrnlWeyXYZWjYYcqcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2\
/ZWYqcmmrnduWyXYZeiwaaiejU0$5$0$7$4$6(4/bWYW~WYrdaijyYiWdnYcgZ~WXqZacjWqnuWF0$5$0$7$4$6(4/dWYqcWX\
rdaqjwvZeezWbiqkjyYeqsWZegtckXXYpcWwZkqcowZkqkowcYwczU0$5$0$7$4$6(4/dWYqsWrsfZumwvZeezWbiqkjyYgqs\
WZegtckXXYpcWwZkqcowbqwczXdgdfzU0$5$0$7$4$6(4/bWYqsWWZgtcjWagddmWYcmejwrZqezU0$5$0$7$4$6(4/bWYeWj\
yaYWlWZrXuejwbiq_WYqjqcF0$5$0$7$4$6(4/aWXatmXuhmWkXXYpcWwceiWzU0$5$0$7$4$6(4/aWXatmXuhmWkXXYpcWwc\
cmWzU0$5$0$7$4$6(4/bWWYtmXrfaajmrnxmWyYYacjWqlmenwy10$5$0$7$4$6(4/aWYWtWmuZmejWagpcXXrhaajmrv30$5\
$0$7$4$6(4/dWYeWjyaguWjydmadeYvnuekYndmsWwXeZWjabsmkF0$U/aWYedmXqbokWXagp_WXaYokjwz10$5$0$7$4$6(4\
/jWYeezyaYWtnXdgZlYbutWX_ccyqckenmloocqnlYaypgblYaqlmsXwbepeiwZYpsWwXYpcWwhcr_YcletkF0$l1/fWYeejy\
aaqejyckWloYrrifjyhoWdnbrZlepwqbqfjZrfdmnwnfZepwcgdcjajgtuowy10$l1/aWWYtWmuZmejWbgdcjYYgtumwy10$U\
/cWYeezXrfqckXZgpezYrjaijyXYZeiwdam70$U/aWYaejyZeeezybcq_mXrpheyWqXmkewbcq70$l1/aWWYtmWufqWkXXeZW\
zYaexWF0$U/ZWYaajyYcWlWWqbmeewy10$5$h1$c5$q5$r5(4/bWYW~WYujieiyckW~WXqZmcWwceacF0$5$h1$c5$q5$r5(4\
/aWYWlWmufiWkZbmleiXqZmcWwdWo70$5$h1$c5$q5$r5(4/aWYW~WYuheWkXXeZWzYau30$l1/eWYqsmXrhpenwckqkjyWYi\
ejXagtkXZrlWfzwy10$l1/eWYqsmXrntmnwdmqc_WegdfjWYglejwckqsmXrhZXnwfgqkjU0$U/YWWcWjyWYeWF0$U/ZWYeWj\
yYWYlWWqbWaXwy12$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/aWYeejyYeqsmXrndWmuqbienwy12$j1\
/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/ZWYackWndamzXYep72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1\
#0(2(2(2$yG#1#0(2(3/ZWYqsmvYmZmmWrdisWU0$l1/dWYeezwWcqc_YccqkzYdgZlWWnfhumwckqsjYrbqejZegxcF0$5$0\
$7$4$6(4/cWYeumwrptmXxXodWWwcku_WYbgtkF0$5$0$7$4$6(4/bWYusmXagtkkWXaiWnYrhpkF0$5$0$7$4$6(4/cWYeuW\
Yrhpk_XagqkzXcYoknwrndWWwYcmunmqhxejwz10$5$0$7$4$6(4/bWYeWjyZYYlmYrjqcmYrjqczYYiqkzYZYosnwrv30$5$\
0$7$4$6(4/ZWYeejyZaiejzXYZWjYYy30$5$0$7$4$6(4/aWYeduXwdemzmqhatmWrZWejwbiqejV0$5$0$7$4$6(4/YWYack\
WYYaiywy10$5$0$7$4$6(4/ZWYokmyYcWlWWqbmeexz10$5$0$7$4$6(4/YYXqkWyXb_cmwXaeyjU0$5$0$7$4$6(4/ZWYeej\
yWZalWWqXkWnwz10$5$0$7$4$6(4/YWYYlWXwZacWwXdu70$g2$3$q3$p3(3/kWYeejyaguezZegpckbhuqckdlmdYXcqndYY\
ylWrcpcrnZfowhuqc_Znjmknuqfm_muqbmkmuqXaczfru30$5$0$7$4$6(4/XWWgdWmXYt70$5$0$7$4$6(4/aWYeezwXmdWn\
XrhpW_WnXmsmuZeqkXYrjtknXsv30$5$0$7$4$6(4/aWYeezwXmdWnXrhpW_WWYpsmXagtWnwshleXxy10$l1/aWYmsmwWYu_\
mwqZokeWYcmkzWYcukjwqjZaF0$l1/bWYWeiXrhpcmuXhp_mXZgtcWYrhZeiXXgpumvZgpkjwsXo70$U/ZWYokmmqfheewuXa\
eewYelWF0$l1/YWYdmkWXfZimmsbmkF0$5$0$7$4$6(4/XWWWWzyWWceF0$5$0$7$4$6(4/ZWXalWXZedlWWqfa_mU0$5$0$7\
$4$6(4/aWYW~muXopenyYYmcWwcYpeF0$5$0$7$4$6(4/bWYeejyXeqWzyXYZWzYnjiWnwsx30$5$0$7$4$6(4/bWYcejyZea\
WzyceaymwspheWwWe~mnU2$j1/#0/$5#1$0^#0(1$7$4$6(4/ZWYaqmwspZeWXZit70$5$0$7$4$6(4/ZWWYlWXZeZlWWnfpu\
muy10$5$0$7$4$6(4/aWYackXZYpejyXWacjXagqcF0$5$0$7$4$6(4/YWWYdmWWbqcF0$g2$3$q3$p3(3/ZWWYtmXXiZlWWn\
fpuWU0$5$0$7$4$6(4/ZWYqsmzWWcekmZqheWWrfZiXV0$5$0$7$4$6(4/aWYqkeyWdaduXwdqejZvdeezuXWqcjZdgqkF0$5\
$0$7$4$6(4/bWYeejyXea~WZubakWwWgqkiwdgqsnU0$5$0$7$4$6(4/bWYeejyZaqcnYrbqk_WWeheXZrdqkF0$X3$XM$1$2\
$lH(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/YWYWdmWYu30$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2\
(3$xD$vI$1$1$e8(3(4(2/XWWm72$j1/$i8#0(1/$u6#1#0(2/bWYeuiWZgpckXZcZWnwqdqejyXWmsWYcgp72$j1/$i8#0(1\
/$u6#1#0(2/bWWYtmXrfWtnYubaeiwWe~WnvWcqcjYbgp72$j1/$i8#0(1/$u6#1#0(2/bWYqsmXrfqckWXaq_WYbgtcF2$j1\
/$i8#0(1/$u6#1#0(2/aWWYtmXagZdnYrXsejyYYacjWnflWXU2$j1/$i8#0(1/$u6#1#0(2/dWYeejyaguejyckq_Warlqck\
YbgpeYarhZ~WXnfdeiwWepuXU0$U/XWYokezXXhWwdtXqkeuYm_vzWrfdaiXe~ycjmWz30$l1/YWYetmWnZldmmmbWwtxXgda\
iXm_zcmwqZYsWqlkpcem_10$U/YWYetmWxXaaiXm_zkmwXXhWqltXqczmmbWzpxqXYqF0$U/aWYmsmzWeamWwxXmenmqpdaiX\
e~ysmwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$U/aWYeumwqnZeWmZgpsWYZgpcF0$g2$3$q3$p3(3/aYXqkWXrhlejnW\
gdmmwrdqcF0$g2$3$q3$p3(3/aWYqsmwWmdmuwYgpezWYglejyXYZeiwYaeizXrhqcF0$g2$3$q3$p3(3/aYXqkWxXehejnWg\
dmzWqhhamwXidWjyXeqkmwXmdquxXcqknwrbYumwagtkiwZassmwaglmmwbgp70$g2$3$q3$p3(3/ZWYmsuxXbisWntjxcmWq\
bgkzmYchmevrjxcF0$g2$3$q3$p3(3/aWYcmmwnfdmmwpbeqywqZeezupduqywqjhyzXXZeejwXaq_iXYbtczWYgl_Wpohpsj\
ntfZeuWYgdczWYglsWnohpkWXrZl_WpohpsjnohleuWYgpkWXrdhmevrfdmmwpduqywqjhqywqv30$g2$3$q3$p3(3/aWcheu\
uuZgyjWYghezwndaqmWrZpsmWrdhmevrfhemwndlmfvrfxsevrfaqmWrfhemwpbeqywqbaezvZigkjwsbgkjwacmsevrZguiX\
Ybtsjxy10$U/eWYW~WYuhuW_ZeemckZgmlXpYqnteiYqdmsWwXYpcmuqxiXF0$5$h1$c5$q5$r5(4/aWYWlmXaihdnXvbakWw\
WeteXZsz30$5$h1$c5$q5$r5(4/bWYemjzZeW~WZubaeiwWeluXZsz30$5$0$7$4$6(4/XWm_cWuXmzcjWclp70$5$0$7$4$6\
(4/bYXamWxZeqkzwrXamWxYhlejYrhp72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYeejyaYW~WYrZcijyYYmcWwcYo\
72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYYtmXufeWkZXnlmWwXeZenwqhyezmXhp70$5$0$7$4$6(4/iWYeezXagp\
ckZdYmckaZeqkXZrfpkYbstqcpcrfZtmWqXmcYbhipfzckgpcF0$5$0$7$4$6(4/eWYusWntjlejWXihmuxsfqc_XaimkzXba\
__XwrnlWXntjtunaqft_WYYlxcuwubaWjWqduejYba_cjarfqmuxsrqcjwZeu_nwboqcjU0$5$0$7$4$6(4/eWYeWjyZeqWjy\
YkWdYmudefzuXb__mbrhpsWbrZpkentbifzwqZefjwXb_kmbrhdcjWggpkentXifzwnfhvYntjtuXaqftsobYlxcuwy10$5$0\
$7$4$6(4/cWYW~WYbgZ~WYunie_XYedWjWqpyWowz10$5$0$7$4$6(4/YWWdWqWpdq_iXrZisnWrfduyZXcxWiXWeWezwqjZi\
F0$5$0$7$4$6(4/bWYeezyWfetnYagZtmWrXmezuqjiejYdgt70$5$0$7$4$6(4/jWYemzXrfq_mYrjqczZdlpkkWfqeejnZg\
pkzWqboezbrvqnjmshpkYbYghymwqhhuWxagtejwYfq_owiwu_WxrfpmubrdqsnZrftcjadlpkF0$5$0$7$4$6(4/eWYeWzXd\
lpk_YYexefYdltczyegyyzygkiWzaqplmWwXeZWzbfim_Xwz10$5$0$7$4$6(4/gWYeWzXdlpk_YYexefYdltczyeeuinpthp\
czavtyuWwiidXzyZamkWwWepfocstmkF0$5$0$7$4$6(4/bWYemzwWaq_WWXgxcjwZeucXwsXs70$5$0$7$4$6(4/eWYeejya\
cpumwacpenwulWXkagmtmnwdcpWowuvqW_YaYp_muqbmkWwWepfovamqcF0$5$0$7$4$6(4/bWYWtmXYlpcnYqpdWWwYeeyjw\
bimkF0$5$0$7$4$6(4/XWWq_iXWXicnU0$5$0$7$4$6(4/aWYeyjwYcmkkWXaeyjwZemkF0$5$0$7$4$6(4/YWchemwXeZuiX\
XfdejU0$5$0$7$4$6(4/dWYeyjyZeaWjyckWXjyeomcXntfZnXYYlpczyZYheiwXeZWjaba_czacet70$5$0$7$4$6(4/XWch\
eewWndaiXe~ycmwXXhWwdtZismwqZYsWqlkpcem_10$5$0$7$4$6(4/ZWYmsWntfZeWXYlpczU0$5$0$7$4$6(4/eWYeWzyag\
eqnwsnZnuxfmluXbqnlmWwXeZeiwdiqWjnfghfintjxkF0$5$0$7$4$6(4/fWYW~WYbeZ~XYeiZtobrpWlnaufiWjXqZmcWwb\
maXjcjgxcF0$5$0$7$4$6(4/XWXasjWy10$5$0$7$4$6(4/ZWYqsmWrphamwXaqsuXrbqkWXrjt71$_9/$X3$tB$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2\
(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^\
#0(3$L#0(1(2(2$cI#0(1(3(2/YWWYdmuWaqczWYgdWF1$_9/$X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1\
(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/XWWYdm\
WWv31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1\
$C#0(1^#0(3$a2#0(1(2(3/ZWWYtmXsZWlWWqdmWF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^\
#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^\
#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C\
#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B\
$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/YWYWlWmuZacWwZWo70$5$0$7$4$6(4/YWYWlm\
mwZacWwZYw70$5$0$7$4$6(4/XdXgauwXZskeWrjxceWshxkzqWZkizmWgtkumrfdiuwXXqszwXZskeWrfxsgWrZcijxrjtcj\
uYqbWumZhdamwrZcijwXZskeWrjtkumrZYejwsXYmzwshpsemgXqkumrjZaWxrjtcjmy10$5$0$7$4$6(4/aWYwkmwXjdqWxq\
XdmquYghrmwgbqcjwZYwkmwYexczXXgZemwsfZaF0$5$0$7$4$6(4/bWYeejyaYa~WYrdeqnwrpheWwWexmeYrlqkF0$5$0$7\
$4$6(4/gWYWduXvhueiyeeeyzZsnhXoZsnlXZyhyatZeqlW~XZrjqejwYjmezwnfxumwnfxmmwqbwemwrfxWmwqragjbYXrkz\
U0$5$0$7$4$6(4/YWYeamwsfdWWxy10$5$0$7$4$6(4/aWYeejyYcqseYrpdWWwYasezU0$5$0$7$4$6(4/aWXetmmvfqWkZY\
dqcknZaqkzWbgpcmYrftmnwYfqkF0$5$0$7$4$6(4/YYXYmuxshpaWntZukjwXZskeorZcezwrbYmuxrjpceU0$5$0$7$4$6(\
4/XXZdaWxqXWqjwWv30$5$0$7$4$6(4/XXf_cmyWYoyjwWZu70$5$0$7$4$6(4/WXf_cumalx70$5$0$7$4$6(4/ZXf_cmwXn\
humwXndavxZoZiXzadqkioYgpcvWWgtcjZaw30$5$0$7$4$6(4/XXf_cmwXnpamwXes70$5$0$7$4$6(4/XWXediXe~WezmXX\
hWwdXgpsF1$1/$X3$cH#0(1$lR#0(1(2/ZWYeejyYcqcuXrndWWwYWo71$1/$X3$cH#0(1$lR#0(1(2/YWWYdWXrZeejmYgp7\
0$5$0$7$4$6(4/baZYWzwXagejwYfp_mwXyocfWrfpezyWeciWwrbeymwqbocjYrbubjoXgpknwz10$5$0$7$4$6(4/baZYWz\
wXagejwYfpkWtqfYejwZeqkzyWeciWwrbeymwqbocjXkfpimwqfqknwz10$5$0$7$4$6(4/XWXaleotXqcuWalt70$5$0$7$4\
$6(4/aWe_kewXolmfwafqczmrduajoagpsmwvncejWqfuajobgpkuwebmyzmqhpcXpqfsejwZgZzmwqx30$5$0$7$4$6(4/ZX\
XadeXvXoekpYgpiWXrhpcWXrftmfwafqczmrhuajoagp_mwz10$5$0$7$4$6(4/aWiocvWrfdijqYe_kewrfZmfwaZqczXrnk\
ejwvXWbjoXbmkzWYdqcjnqfdmhwabqcjYrx30$U/aWYokWyZYokWwaodeiWqfmkewZgq70$U/cWYokWyZamcnybiaajydmiWz\
yZamkWwWedajZfw30$U/ZWYokmyYcaajyXWmkewYeq70$U/ZWYokmWqrhqmwZYok_WWedajXay32$j1/$i8#0(1/$u6#1#0(2\
/gWYqsmXrfqezwrjaWnYrhtckaagqckbakqckcZeqc_XYwqcpwqZqfjarlqcjWegdfjZrlqczcisqkjbbmafzwrv30$U/bWYm\
smyagaajyaiaajyYYacjWqZo_WYqjq70$U/aWYokWwYoheewamdWmuqZosmYqfq72$j1/$i8#0(1/$u6#1#0(2/bWYeezwZYm\
ezwsZWmmwZeqszwy10$5$0$7$4$6(4/fcXqkWXrdmkjYbgpsnwYliamwqhxezWYglWzwcgqcnwcgqcowYlqkzWYglWzwsfZdW\
pXghumwaetkXZrf~ejneccejwrlqsmXrfmkzZcgtmearpqsmXrfmkjxrfp70$5$0$7$4$6(4/fWYqkeyYXiejYrhqsnwrbYun\
wbgxezwqjYfzXag~WzwfaqczYrbwuearftknwZeq_XwrheezarheezWrbwezwZeq_XwrjpcF0$5$0$7$4$6(4/aaXqkWXshle\
jnZYemjnWgtkzwy10$5$0$7$4$6(4/bYXqkWyYcWtuYcetseXrnheWwWehqnZqhtWF0$5$0$7$4$6(4/aWXatmXaedlWWqdeW\
jYYetmWwqx30$5$0$7$4$6(4/aWYmsmWqflsWnWYm_iXYYm_iXqhddXXqdheWXqdeWjwpbalWWqdokuYZelsWwYZguWwpbmke\
YZelsWwqht70$5$0$7$4$6(4/aWXelWXZgZ~WYrZsejyYYmcWwWju70$5$0$7$4$6(4/ZWYeezwWaqkmwy10$5$0$7$4$6(4/\
aWYeWjyYcmcXmqndWWwYgm70$5$0$7$4$6(4/eWYW~WYuduuXarpqkjwbmhemuqXm_mZeoqsowrftWF0$5$0$7$4$6(4/eWYe\
umwagpckZdgZX_abmheyWbg~ejwWgq_nwqfWfnarlqkjwZu30$5$0$7$4$6(4/eWYemzwZepenwqXuuWYbgpszZrhlWnYrfpk\
kWXaimzwXkmeXZrfxcowrx30$5$0$7$4$6(4/aWYqsWwWcqsWwvXammwXeqkF0$5$0$7$4$6(4/cWYqsWwWcqsWwXfucmYrhp\
kkWXaqkWYXhusnwqht70$5$0$7$4$6(4/ZWYaaznYgpkjWpdWmmwqfZWmWrfpcWnXghajoYgpkjWpdWWuwqfxcuU0$5$0$7$4\
$6(4/bWYqcWXZemkzwvXammwXcqcnwXcqknwqx30$5$0$7$4$6(4/fWYeezwYmdWnwbiWkWfshddXZeYokzydoaajamZeojwr\
limobshtk_XYedWjWqfqmnwdetcXahuukzwz10$5$0$7$4$6(4/cWXatmXrfqWjrsfhmnwvlcejWXgpsmYXfxWyWoipkjXZkm\
mzwrx30$5$0$7$4$6(4/YWWYdmWWbqcewz10$5$0$7$4$6(4/eWWYtmWufqmnwdgd~XZegt_nagitk_XYedWjWqjqWjagsukz\
U0$5$0$7$4$6(4/XWXWkWgshhauwqXo70$5$0$7$4$6(4/bWXatmXagpknyXWqsWYbgtsWZZitkF0$U/XWWYdWnqZeyiWz10$\
U/XWYYdmmqZeyiWz10$U/YWWYdWXYdZezWqbm70$U/aWYa~WXvheymwubaWjWnfdazYZexeF0$5$0$7$4$6(4/aWYqsmXqZqc\
kWndeejYYgpkWXrv30$U/aWYa~WXvheWXwxXuWXnrndaiXe~y_mwXXhWwdtbqczmmbWzpxXgpkeuYm_vjWrZpkeuYm_vjwWXw\
70$U/XXXYajmqZocemqXYajmqZocjnWgpcjnWYokzU0$U/XWYokewXfdajowZYsWqlkZezmmbWzpxXgpkeuYm_vjwWXw70$5$\
h1$c5$q5$r5(4/bWYW~WYujeWXxubaeiwWe~WXZsv30$U/cWYW~WYujquWwunquWwudeWzWnfZWzaeu30$5$h1$c5$q5$r5(4\
/ZWYac_Wndac_WWelWnuy10$U/aWYqsWzXeWlWWZgdcjnqhiejYz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cWYqsmwZeqknwr\
XiezWagtsmYrhp70$5$0$7$4$6(4/aXXqkuWrjdqmwqbYijxXcWWjxqbimzuqXo70$5$0$7$4$6(4/bWYeejyYeWlXZrZYtmZ\
rZdenwdgdcjWbgdczYdcqcF2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3\
(4(2/cWWammwrnpeXxcgdmmwZgZlmuWetmXxdghWF2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC\
(2(3#0$vI$1$1$e8(3(4(2/aWWaejyYcmejyXWeejwYamenwrv32$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1\
$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/YWYYdWXrZhmmWrv32$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1\
$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/dWYWtmXagtWjyagqsXwdiZXnwubaWjWqdWnzabgp72$j1/$i8#0(1/$u6$ol1$1#1$\
p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/aWYWdmXacdezWqbucnXrv32$j1/$i8#0(1/$u6$ol1$\
1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/cWYqsmXrntWXydeWtmWegdcjWcgdczXagZvnwy1\
0$5$0$7$4$6(4/aWYW~WYuZqejWYgpsWYrdqezU2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/cWYW~mWsfWtnZujWX_XYedeiwWex\
eXxeu32$j1/$X9#0(1/$u6#1$~F#1#0(2(2/ZWYskWXrjZmmWrjp70$U/ZWYeejyYcqceyXWmsWmy10$U/aWYq_iYYYq_iYqd\
icXyWYpuiYYcpemvacicXwrv30$U/aWYq_iYYYq_iYqZiezvamZmmvaYicnXpfmkjXpfmuiXpbqcF2$j1/$xG#0(1/$YF#1$t\
C#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/dWYemjyagumjyegemjyYYdWjWqpyWXxeitWjU0$U/aWYeWjyaaalXXubakWwWYpk\
ewbWs72$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/XWWaijU0$5$0$7$4$6(4/fWYW~WYujyW_Xdgmk_Y\
gmZXZyhyWtnubepWzXqbaczWqXmkpdket70$l1/fWYemjyacWtnZupeX_bikmckbjimc_YaeleiwYedWjWnfxmYcsv34$j1/$\
i8#0(1/$XK#1$e3#1$p7#1#0(2(2(2/$1/$u6$s9#3$XK#3$e3#3$p7#3#2(2(2(2$Zu3#3#2(2$zZ3$XK#3$e3#3$p7#3#2(\
2(2(2$XK#3$e3#3$p7#3#2(2(2(2$XK#3$e3#3$p7#3#2(2(2(2$cm3$XK#3$e3#3$p7#3#2(2(2(2$XK#3$e3#3$p7#3#2(2\
(2(2$pb6$XK#3$e3#3$p7#3#2(2(2(2$ys5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2$na\
3#3#3$p7#3#2(2$e3#3$p7#3#2(2(2$rW2#3$p7#3#2(2(2(5(6(2(3$r8$XK#3$e3#3$p7#3#2(2(2(2$1$XK#3$e3#3$p7#\
3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2(2(2$1$n4$XK#3$e3#3$p7#3#2(2(2(2$m4$XK#3$e3#3$p7#3#2(2(2(2$qB$XK#3\
$e3#3$p7#3#2(2(2(2$ww4$XK#3$e3#3$p7#3#2(2(2(2$ms5#3$p7#3#2(2#3$e3#3$p7#3#2(2(2$rW2#3$p7#3#2(2(2(5\
(2(2(2(2(3#1#0(6$pI$XK#3$e3#3$p7#3#2(2(2(2$li3#3#3$e3#3$p7#3#2(2(2$u8#3$e3#3$p7#3#2(2(2(2$~7#3$e3\
#3$p7#3#2(2(2(2(5(2(6(4$_X2#3#2$zZ3$XK#3$e3#3$p7#3#2(2(2(2$XK#3$e3#3$p7#3#2(2(2(2$XK#3$e3#3$p7#3#\
2(2(2(2$cm3$XK#3$e3#3$p7#3#2(2(2(2$XK#3$e3#3$p7#3#2(2(2(2$pb6$XK#3$e3#3$p7#3#2(2(2(2$ys5#3$e3#3$p\
7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2$na3#3#3$p7#3#2(2$e3#3$p7#3#2(2(2$rW2#3$p7#3#2(\
2(2(5(6(2(3$r8$XK#3$e3#3$p7#3#2(2(2(2$1$XK#3$e3#3$p7#3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2(2(2$1$n4$XK#\
3$e3#3$p7#3#2(2(2(2$m4$XK#3$e3#3$p7#3#2(2(2(2$qB$XK#3$e3#3$p7#3#2(2(2(2$ww4$XK#3$e3#3$p7#3#2(2(2(\
2$ms5#3$p7#3#2(2#3$e3#3$p7#3#2(2(2$rW2#3$p7#3#2(2(2(5(2(2(2(2(3#1#0(6$pI$XK#3$e3#3$p7#3#2(2(2(2$l\
i3#3#3$e3#3$p7#3#2(2(2$u8#3$e3#3$p7#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(2(6(3(2/XWWm70$X3$1$3|$tV$\
1$1$3^$1$qi2^(3(2/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/gWYeezyaguezyeaqWzyggqsobigtkkahgpfpwhgdtnZrvyezy\
gsqsocrpxvZerh~Xqwkgp_pydimkXwaelWjXqZmcWwkWr70$5$0$7$4$6(4/ZWXeteXrdqkeyXWq_WXagtsWYrdqcjXz14$j1\
/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWXet\
mXvbqekmaqlmmwXWqczWYgpcnYrluezU0$5$0$7$4$6(4/aWYqsmwXmpumwXaqkyXrndeiWqhmezXnv30$5$0$7$4$6(4/YWY\
dmkXXa_kizYZqcWwYa_kyXYex70$5$0$7$4$6(4/YWYeyzuwXamWwYa_sF0$5$0$7$4$6(4/YWYeyzuwbakWzYZqcWwYWw70$\
5$0$7$4$6(4/bWYemjyaYW~WYsjWtmWqXmsnZy10$5$0$7$4$6(4/YWYdmkXXa_kizYZqcWwYa_kyXYet70$5$0$7$4$6(4/Y\
WYeyzuwXamWwYa_kF0$5$0$7$4$6(4/YWYatWntZetuWrXmsmXZa_cjV0$5$0$7$4$6(4/bWYeWjyaYW~WYqjWtmWqXmsnZy1\
0$5$0$7$4$6(4/ZWYemjyWYiWjXy10$5$0$7$4$6(4/YWa_kWzWYeyzuYYukF0$5$0$7$4$6(4/YWYatWntZetuWrXmsmXsde\
yzU0$5$0$7$4$6(4/bWYeejyYcqsWYpbqkkZYmheWwWe~WXZpbqkF0$g2$3$q3$p3(3/aWYeejyWYemjYYgxsmXXjpmzwy10$\
U/WXXcyF0$g2$3$q3$p3(3/ZWWkcmWrnZyiWYgdiuxufeWkXXeZWzYXjZaF0$5$0$7$4$6(4/aWYWlWmufqWkZamleiXqZmcW\
wcWo70$g2$3$q3$p3(3/aWYeejwXWs_mwqZwcmWYgpkexy10$g2$3$q3$p3(3/gWYeWjyagqsnYrnZfYyhoWlZYuvuX_YaelW\
jXqZmcWwkoefjwdminowqfp72$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/ZWXqkWwYmZmmXy10$U/XWYYdmWXfdiewy10$5$0$7\
$4$6(4/cWYeezyagiezydgeWzyYYmcWwekmWzYrx30$l1/ZWYemjyZWYlWWnfhuWU0$l1/aWYeejwZmZemXYgpcXU0$l1/XWX\
admmqXcuV0$l1/ZWYZeWwqXacWXqfhdmmqbimF0$l1/YWWaczWWYpskWXfZqmWnfx72$ZC/$mK#0(1/$xF#1#0(2/aWYqsmXr\
fdakWXYheywZeqczmy10$U/ZWYokmyYcaWzyXXhWwdtZqkeuYm_vjWrfZsmplWhWwdtfqczmmbWzpxqZoeF0$U/bWYe~mWxZq\
WnzXeyWkadmZsmqlWhWwdtfqkeuYm_vzXrfdaiXe~ysmwqXhewdmbWzpxXgpciXf~WsWqlkZejwXXhWwdtfteewey30$U/aWY\
etmXufqWkXXeZWzmqdumF0$U/aWYalmXXfZ~mYXfZtmWnfZWzmqhueF4$q4/$gM#0(1/$jl1#1(1/$il1#2$sP#2$ix1#2#1(\
2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$hr5#3#2#1#0(4/eWYWtmXuheW_ZeohXYyima~ocujqWjYqdmsWwXeZWzc\
fw32$kG/$yH#0(1/$eI#1#0(2/dWYW~WYujyWYwunqWkbampuWwYedWjWqpWnXwy11$q4/$jG#0#1$0||$bu9#0#0#1$0|^#0\
$gj5#1#1$0^#1$~6^(3^(3(2/XWWm70$U/bWYeejyaYiWjycgWtmWqXm_XYXftejU0$U/aWYqsmwZoZeewXceezwaw30$U/aW\
YeezwZoZeewXaq_mwaw30$U/YWXelWmuZYsWqlkdezmmbWzpxWgp_WwXXhWwdtfZyWV0$U/aWacejXrnhWnwYakezwuZWeiwY\
cqejU0$U/eWaskmmqnlWXyckWdoXuriXkahmtnYbqZockZbehanwqbkejwYedWjWqpWfewXfp70$5$0$7$4$6(4/aWYWtmXZf\
qczyXWmsWYZhqczU0$5$0$7$4$6(4/cWYW~mmaehyzYrZwk_Zacmc_mcehyzZrdwezmqpleiXqZmcWwfeiynwqx30$5$0$7$4\
$6(4/YXXusuxXgdakmYqdqWwYllqmwXfdqWxYltkkXXWqcznYcqkjwXdmsuxaglymwXft70$5$0$7$4$6(4/XWXelmmgld~fu\
XezkmwZb_kWWrhpkeXqb__eXrZokeXsb_kzU0$5$0$7$4$6(4/YWYWdmuWZemjU0$5$0$7$4$6(4/ZWXedWXZgZizW_10$5$0\
$7$4$6(4/gWYeuWYshmmjwrhtcmWrbuuXwrhdloXYgpmXwYhqszwutmWoaqhZtmWZgpcmXrfqkiwZsq_WYrvqkF0$5$0$7$4$\
6(4/cWYusmyWfatnXslatmWrZWejwckmmzXaipkjZegmkzU0$5$0$7$4$6(4/eWYeejyaYW~WZrlWdnZrfqezygoWdpbuhacn\
uqdacjXqZmcWwjoq70$5$0$7$4$6(4/YYfYezWqhhafWrhhimwqv30$5$0$7$4$6(4/ZYXqseoXghWzwuXeimwYfgezwYdqcj\
U0$5$0$7$4$6(4/cWYmqmwrnpeXyZeoezwdaosewdaosewqfoezwuliW_XYedWjWqlanewYfdnewYfpcfZrhp70$5$0$7$4$6\
(4/cWYeWjyagqWjyYao_Wnqboc_ZZgmckqZoqkzuabafzwqXdWqWfgtcjqWoqkjwdecfzwbaosewbaosewqfcfzwy10$5$0$7\
$4$6(4/ZWYeWjyZaYlWWqbeazXYfhajU0$U/bWaYtmXXeZlnXYeZ~XZceZdvXrbgejwYZqcjWqnumewYfxmewYfpcF0$5$0$7\
$4$6(4/rWYW~WYbeZ~XafeZ~YcjeZ~ZeneZ~agreZ~bineZtsjleZ~rjjeZlcjheZ~YiuraXjaqlmsXwbepWzXqbmkWwWelvd\
grepkafqftxbiqfxvZwqfp70$5$0$7$4$6(4/cWYeejyagqsXydaatmWqXmsnZrfqezU0$5$0$7$4$6(4/aXXamWxrducmWYi\
t_WxXft70$5$0$7$4$6(4/gWYeejyaguezycmqkYyasqcZybuqkXZrptWoyj_atnubepWzXnfhWzWqXm_ocrtmfzU0$5$0$7$\
4$6(4/fWYeWzyagW~XaurmWkcampvYykqWtnYqfaczXnfhWzWqXacjbiomkF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/\
bWYqsWyaaWtXXubakmZrZpcWYrZpknZcgp70$5$0$7$4$6(4/eWYW~WYujquWxunaXkahmlXZybYpWzXnfheiwXeZeiweiu_Y\
U0$5$0$7$4$6(4/bWYW~WXagqszyXYZWjYYguejxz10$5$0$7$4$6(4/ZWYWqzyWYeWuXrjt70$5$0$7$4$6(4/YWXadeXwbc\
WmwrXgqmwZgt70$5$0$7$4$6(4/cWYeuWxrnteWydcmeXxrpheyWnfZWjadw30$5$0$7$4$6(4/aWYeqWxrppmeyXWiezuqbi\
eXYsht70$5$0$7$4$6(4/ZWYa~mmuZWumwqbimeYsht70$5$0$7$4$6(4/ZWYeWzyWZalmWrbcWmwrfhuiXZem_iXz10$5$0$\
7$4$6(4/eWXaejXZgx_iXvheuiXachWjydaisWYpbmc_aZiqc_bcgqckYZgqknwnflunwdgdcjXfgdczWhgpsuWcg~ezwqZWf\
zYrfhambrhpcWcrfZmnwdgp_Ycqdhmoarx31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYqcWXZgtc_YXcmezwuZacWw\
caiejU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYeejyYcqcnXrnxmWyYYmcWwdiqejU1$YP/$X3$i4#0(1$c3$i4#0\
(1$tH#0(1(2(2/aWYWtmXuZqejWbgpsmYrfqejU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/dWYeejyYcqcnYcgtckaYm\
heWwWednnZegtcF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/eWYW~WYujmWkYemhXobrnpuowZqqcpwqbefjcrfduowqX\
efjwbsqsYaigtcF0$5$0$7$4$6(4/bWYqsWyagWdXZubaeiwWelWnwcu30$5$0$7$4$6(4/cWYasmusnpenwXndenwdgxezuW\
kqsmwqhymnwacukzwdaqcF0$5$0$7$4$6(4/dWYqsWyZeWtWZditkXwYmqkkXXeZWzXdmucXwrdafzU0$5$0$7$4$6(4/iWYe\
ejyagW~XafgZ~nXuvqXkdemlXayn_W~adunyWjZnftWjYqdmsWwXeZWqwqfXgjbhgp70$5$0$7$4$6(4/aWYeyjyZYac_YZem\
cknYgdsuWrfZWzYceZaF0$5$0$7$4$6(4/ZWXaejzWdelWWrXgumwagx70$5$0$7$4$6(4/dWYusmWsppenwXaucXZYltczya\
cukXarhymuxrfdtmWqXmsnZrjaXYwrx30$5$0$7$4$6(4/bWYeezwWcmezwvXammwZgdWnYrht70$5$0$7$4$6(4/bWXetmXr\
fqezyXWqsmXagtsmYcgtkF0$5$0$7$4$6(4/YWYcezyXbqkuyXWmsmmz10$5$0$7$4$6(4/YXXmkmwXnZqWzWbatmWWgpkeYr\
Zs70$5$0$7$4$6(4/YWYdekWWZeWzU0$5$0$7$4$6(4/dWYeejyaYWtnZegZdoarnqezybiqkYZrnpeyXnfhWzWqXaczaew30\
$5$0$7$4$6(4/ZWXetmWZgZtmmaetkuyYYmcWwaYs74$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$g2$h2$B$1$1$C#0(1^$~4\
#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$~E$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$\
C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2$wA$f\
1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4\
(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#\
3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#\
2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5$hD$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C\
#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B\
$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1\
#0(4(1(2(5$gF$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$iF$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$\
~4#3#2#1#0(4(1(2(2$zC$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2\
#1#0(4(3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(\
1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2(2$g3$u\
4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5(6$uH$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1\
#0(4(1(2(3/fWYeejyaguejyeaqWjyagq_XarfhvowudeWzWqXmsobigp74$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$g2$h2\
$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$~E$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(\
1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#\
1#0(4(1(2(2$wA$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(\
3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3\
#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5$hD$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1\
(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#\
2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#\
0(4(3$L$~4#3#2#1#0(4(1(2(5$gF$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$iF$B$1$1$C#0(1^$~\
4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(2$zC$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$a3$f1$B$1\
$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$\
Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(\
4(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$L$~4#3#2#1#0(4(1(2(5(6$uH$B$1$1$C#0(1^$~4#3#2#1#\
0(4(3$L$~4#3#2#1#0(4(1(2(3/cWWYtmXuhuWkXegdunwqXmejwaiq_Warftunwy14$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(\
2/$g2$h2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$~E$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#\
3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(\
3$a2$~4#3#2#1#0(4(1(2(2$wA$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$\
~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$Z3$z2$B$\
1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(5$hD$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(\
3$a2$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4\
#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(5$gF$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0\
(4(1(2$iF$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(2$zC$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$\
~4#3#2#1#0(4(1(2$a3$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$s2$f1$B$1$1$C#0(1^$~4#3#2#\
1#0(4(3$a2$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^\
$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(\
2(5(6$uH$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(3/ZWYW~WXrZgejyXWacjXacqcF0$5$0$7$4$6(4/\
aWYdejXndmkuxuXaeiXrdacXwy10$5$0$7$4$6(4/bWYdW_XaYmckZamhemuqXaczZnjacXwy10$5$0$7$4$6(4/ZWYdejXnZ\
_ckWXYhezXnv35$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$tz1$~4#3#2#1#0(4#3#2#1(4/$X3$~M$~4#4#3#2#1(4#4#3#2\
#0(5$mj1$~4#4#3#2#1(4#4#3#2#0(5(2/ZWchemwYWqsjWWYqsWxrv30$5$0$7$4$6(4/bWYeezyaYiWzyccaajyYYmcmYrZ\
psnZbgt71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2\
#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$\
C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B\
$1$1$C#0(1^#0(3$a2#0(1(2(3/XWWYdmWrZisWmy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#\
0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C\
#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1\
^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$\
C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/YWchWeyXchmWyXWaczXWv31$_9/$X3$bd2$h\
2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(\
1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0\
(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#\
0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(\
3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(\
3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0\
(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(\
2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(\
2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#\
0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#\
0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#\
0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(\
1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/aWYqsWyZamejyXYZeiwZgq_WXrv30$5$0$7$4$6(4/YXX\
ukmwWYqczmWiZWzWrv30$5$0$7$4$6(4/dWYusmXrptmeZXj~ezwsZemzmZgpejxvZWWjZYlaqjarhxcuU0$5$0$7$4$6(4/b\
WYeWjyWeqknwXeqknwYeqknwZeqknwqv30$5$0$7$4$6(4/cWYqsmwZYwcnwshadWYXjtezucYeezXrjt70$5$0$7$4$6(4/d\
WYwkmwnbalmmsbqkiYvjmuXwunanXwudeWzWnfZeiwgaoeexbgtsjaz10$5$0$7$4$6(4/bWYusmXrpZemXbepejxYgmejxz1\
0$5$0$7$4$6(4/bWYeumwsplenwZeqk_WWehWXZrfleF0$5$0$7$4$6(4/aWYYtmXrZoejyXWmsmXagpkuYqv33$~2/$~3#0(\
1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWYayjyWYeWF0$5$0$7$4$6(4/ZWYW~mWuZWWzmaedyWwy10$5$0$7$4$6(4/aWc\
cejoYgp_WwuXce_WWeZyuXrfoejwbet70$5$0$7$4$6(4/dWYW~WYujyWkZfmZyebrfsejwfeddfYrZlymwnfheiwZZqkiwWe\
ZyuZrfsejwfet70$5$0$7$4$6(4/ZWWYtWmufWa_nYgdcvWrZpcmuqXkymwafqczYqx30$5$0$7$4$6(4/dWYeejyaaiezYrn\
~uWYrnqckmZfqezwafqezZrhpcnYrpqczyZdqkioYgdczWnfZWjmZfqcvZrfdXzU0$5$0$7$4$6(4/aWZYWzvYoZqmXrptmeX\
pbqkexubgemwrXmezYrZpcunagqkjoagq_mwrfpenwcgpkF0$5$0$7$4$6(4/ZWYeWjxWpZeWXZet70$5$0$7$4$6(4/aWWmk\
WXqdmkkWYZeWXwshlmWYqjt70$5$0$7$4$6(4/YWXedWXYYmsjmz10$5$0$7$4$6(4/aWYeWzyWYmuWwsbmmzU0$5$0$7$4$6\
(4/dWYqsmwWcqcnwWgqsnwqpZeWXZgtkWYbgxunwqht70$5$0$7$4$6(4/aWYeWzwWcqckWXaqkmXrfdWnwy10$5$0$7$4$6(\
4/dWYeezXagpkjWbiqkjyWYeezXrZmezYrfdmnwdgp70$5$0$7$4$6(4/YWYalentXqkWntbeyzU0$5$0$7$4$6(4/aWYeyjw\
YqpmuxYa_k_WWeheXntfpmF0$5$0$7$4$6(4/fWWYtmXnfqckYckWXjwrfuunYqftckXnZmcWwgsWazXsftuXafepkjwgsquX\
aqhpcXxqv30$5$0$7$4$6(4/eWWYtWmufqmnZqftcnYcWoczwubakWwWednYmqduczYckWXjwrfdnoYckmkjwaipcF0$5$0$7\
$4$6(4/XXZYmzmrXaijwy10$5$0$7$4$6(4/ZWYWduWZidlWWqfieF0$5$0$7$4$6(4/cWYeezyaaiejycgemjyekW~WXnfde\
iwWYpcuaz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWWYdmWYehWF0$5$0$7$4$6(4/ZWYYtmmvbmekXnZmcWwagq70$5$0$7$\
4$6(4/bWYW~WXuhmW_ZZmlmmuqZacjWqnyWF0$5$0$7$4$6(4/aWchemmqdhW_XamtmmvYmheWwWetWnmqdhWF0$5$0$7$4$6\
(4/ZWYeWjyZYYlWWqZeejwXcqcjWYgpcmXrfhuiXZYo_iXy10$U/YWYYtmWXfZlWWqdaiewy13$~2/$~3#0(1/$bB#1#0(2/$\
g2#2#1$nD#2#1#0(3(3/aWYW~WYudqWkXXYpcWwZgm70$5$0$7$4$6(4/eWYW~WYbYwkjydmWloYutaXXwufiWjXqZmcWwima\
fexrjmcF0$5$0$7$4$6(4/aWYadWXZYwkjYqZmsmXrfmkF0$5$0$7$4$6(4/bWYemzwZeqsjWXgZmmwsdmejxy10$5$0$7$4$\
6(4/lWYeejyagW~nXegZtobuxyuYxupqWkdhmdoqfrnlYrwpgrc_hocvc_aee~eiwcYpkXwaeleiwYYpkmuqXmcsbiglXqwsh\
zgjxy10$5$0$7$4$6(4/dWYeuWxrfqejxZiqczyakqcXXrpdWWwYiyejwZeqkF3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2\
#1#0(3(3/eWYW~WYrhWtnZufWXkbcmpXYybYpWzXqbaczWjgpcWarfpfpwcu30$5$0$7$4$6(4/aWYqsWyXeqkeyXgqkiWZgp\
cnYrdm70$5$0$7$4$6(4/aWYe~WXuheekXXYpcWwcgq70$U/dWYeezXrfqckXZgpezYrjiejYrliejYrftejyXWmsmZagtejZ\
rnmezYrjqcjU0$U/cWYqsmwZYqcnWrfhejyWiqkWXrdqsnwaaq_mwbaq_mwqjqcF0$U/aWYeWjyWemsewXeeWzXqZokF0$U/a\
WYclWXufie_YcmlmmuqZmcmuqZo_nmz10$U/aWYa~WnqZa~mYYfdtmWqXmkewbiq70$U/aWYa~WYufeekXXYpcWwXfxWnU0$U\
/aWYa~WYvfiWkXXeZeiwXflmnU0$U/aWYa~WYubmWkXXYpcmuqZosXYz10$U/ZWYeWzwWYaWzwvXaazWYcmkjnXghezU0$U/Y\
WYadmmqbaWjXYet70$l1/bWYW~WXufqWkZdmlmmuqZmcWwamm70$l1/gWYW~WYujyWkZfmlXpcqntvXyisWdqZuluWzYnfpWz\
XqbmkWwWe~Xpaqv30$l1/aWWYtmXuheWkXXeZWjZaetWF0$5$h1$c5$q5$r5(4/bYXqkWwYghamwXeZijyaacejXqdqczYuZa\
cWwbim70$5$h1$c5$q5$r5(4/aWYusWyXeWlWWnftuWxau30$U/aWYWlWuYmiuWYqhdlmuWedazXmbWvWYbetkF0$U/iWYa~W\
YuhuunwunafzXutmXkdgoaXzdqhZdyWsxqkayeabXjymYbdoZqjmkXwmZucnwqXdmzXrfheiwXeZkWxWgpciXxYufpwrfZsWf\
YyigzwqZospdrzWsWaZwiYzwrx30$5$h1$c5$q5$r5(4/dWYac_XWntuWZqnZvmYqpmc_YnXosYwbmmkiyacmsWwXeZWjbeYp\
70$5$h1$c5$q5$r5(4/ZWYackWZYZazWqdeWzuy10$U/hWYeumwqntmnZegpckbYeifjwunifocrfZ~WXqZmcWweguunwcwqs\
YdrrifjwqfpcF0$l1/aWYW~WYudqWkXXYpcWwZgm70$l1/dWYqsWyagW~nYuhyWkbampumuqbaczWqXuejwhiqsYU0$l1/fWY\
qsWyagWdXZunaXkbhgpX_cbmtWnuqdmsmcrlqczWdgpcmZrflfpwdgdXF0$U/YWYYleuYm_vjWrZZsmplWhWwdtZqcjXqZYsW\
qlkpcuWYex70$U/YWWhWWeXghleuYWWwjWrZYsWWmkdejwXXhWWetfZqWV0$U/XWXeleuYm_vjWrXpu~~vdWsWqlkdejwXXhW\
wdtfZaiXWWbejV0$U/aWYaajXrrZsWWmeqkmmqpdWWwXfZsWWmgq_WYrfmcumqfx70$U/aWWhWWeXghdiXWWjmWwrfaezWqpd\
WWwYfZsWWmeqkXXrx30$5$0$7$4$6(4/eWYemzwWcmmzwujqemwqlmemweepk_WnXm_nXYgxcYYYgxkYwz10$5$0$7$4$6(4/\
dWYqsmwZYmezwYgpknWrbqsXXrfddmWagqcjXrdqsXXrlm_mwz10$5$0$7$4$6(4/ZWYWtWmubmWkXXeZeiwbWo70$5$0$7$4\
$6(4/aWWYtWmufiWkZZmleiXqZmcmuqjyeF0$5$0$7$4$6(4/aWYa~WYXhxkWXXhxk_WWepenU0$5$0$7$4$6(4/dWYeejxZe\
eejxvfuWkXemteeyZamkmuqXqejwWmqkiwggaijxfmaijxz10$5$0$7$4$6(4/dWYeWjzagWdXZdeddYYfed~Xbqfalentfqk\
entdqkiwXb_smwqZgyzWrfdquxWgpceZ_10$5$0$7$4$6(4/aWYW~WXaedlentZqkymYlZejwWhmmjXqb_kF0$5$0$7$4$6(4\
/ZWYeWzyXb_cmwXcusWwYlheF0$5$0$7$4$6(4/bWYWtmXagtejyagqsnwamheWwWeleXU0$5$0$7$4$6(4/aWYWtmXrZYlmY\
rfqcmYrftWnwYgtWF0$5$0$7$4$6(4/bWYcmmwsdqc_mYcqsjYrhemjyXWmsWZZip70$5$0$7$4$6(4/aWYWtmXrZYlmWbgpe\
zuqXqezuqZsWnwsbq_mYsv30$5$0$7$4$6(4/ZWYmsmyWaieWxz10$5$0$7$4$6(4/bWYusWwZotmWxaYemjxuZWeiwaiimzU\
0$5$0$7$4$6(4/fWYmsmyageWzybkW~naujiXjcfehdnXqbaczWqXm_XcqxeXjxgsuWjxqhuWzZsfZqF0$5$0$7$4$6(4/bWY\
emzyYcucnYZixc_WWeheXZaixsjmz10$5$0$7$4$6(4/fWYusWwZotmnXqpxWYyeqWdpZqfeXjzacmsmuqZmcWwjmmknbqjlX\
pZqjpkXZslmcYxqXw72$j1/$i8#0(1/$u6#1#0(2/bWYeejyaYW~WYrjWijyYYmcWwcWo72$j1/$i8#0(1/$u6#1#0(2/eWYe\
ejyYeqmjybkW~XaudefjXggxejwXqqsnwqXefjZrZpsYYrtWijU0$5$0$7$4$6(4/YWWYtmWnnhimwnXm_WXy10$5$h1$c5$q\
5$r5(4/cWYW~WYufeWjZulWX_XnbaczWqXm_nYqpm70$5$h1$c5$q5$r5(4/aWYW~WYubqWkXXeZeiwbem70$5$0$7$4$6(4/\
ZWYW~mmvXgekXXWqczXbgpeF0$5$0$7$4$6(4/YWacuiXrZwcknYchezmsZcc_WWeheuuy10$5$0$7$4$6(4/XWWYteWXgtsu\
WpbqkexXZp70$5$0$7$4$6(4/ZWYeWjntnZqWzWfetmuXb_kmwqZgyjWrfZyWV0$5$0$7$4$6(4/YWXi_WzYYcmzwWZicmmtf\
duyWXlpkmvYagkjwXcluumqhxyuwohpkuWshdlfuXazkmwWedquxYchejwYp_sWXrdhejwZYgmzwXz30$5$0$7$4$6(4/YWcZ\
emwWcZeuxuZikWXrZikmmtndWWwWbicmXrfhuyWZgpsmvYagkjwWbicmmtfhuyWXlpsmvYagkjwy10$5$0$7$4$6(4/aWYeWj\
yZeWlWWqbieXwy10$5$0$7$4$6(4/ZWXWuyXclxkmvbWhWvWtjhlmWpduyjxZihuyYmbmimxvZWWjmay30$5$0$7$4$6(4/eW\
YqsmXrfqejwvZeezZegZlWWnfZfowbeq_XZrft70$5$0$7$4$6(4/XWXYezU0$l1/aWYYteXrZm_WYqndWmuqfeymwXftmjU0\
$l1/YYXq_uWrjlsmnXchejwYbYuiXrjYezWrjximvYgpkjU0$l1/dWYq_eXrdqszuaglsmnqhqenwrjqczYbgtmnwrXaeznYg\
lejxnfq_iXZfpsjmy10$5$0$7$4$6(4/YWYidWWXau70$5$0$7$4$6(4/ZWWYtmXuZWeiwYcucnuy10$X3$XM$1$2$lH(3$XE\
$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/aWYemjyZeWlWWnfhumYsv32$j1/$i8#0(1/$u6#1#0(2/YWYikWyWYhe\
WU0$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/gWYmsWyZeWtnZupeXkcemxvYyhiWtZauluW\
zYqfm_WwYedWjWqXbYzby10$X3$XM$1$2$c8$2$xD(2(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/ZWYWtmXu\
ZWWjXau30$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/bWYWtmXqfWlWZrXuejwcamWzwcgqc\
F0$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/ZWYWtmXqbWlWWqbmWzXy10$X3$XM$1$2$lH(\
3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(4(2/YWWYdWXXehWF0$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2(3\
$xD$vI$1$1$e8(3(4(2/ZWWYdeXqdWlWWqbiWjYy10$X3$XM$1$2$lH(3$XE$2$~I$1$1$u2$1$sC(2(3$xD$vI$1$1$e8(3(\
4(2/XWXmcWU2$j1/$i8#0(1/$u6#1#0(2/eWYW~WYuduWkZemhXXZqnlXZybYpeiwZYpsmuqZacjWqriXzcy10$l1/ZWYmsWy\
WZednXuZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$U/ZWYeejyZYWlmuWcqkiwZaqkeXrv30$l1/XWXetuWrZ\
YleuYe~uzWrZYsWqlkZejwXXhWwdtfZaeV0$l1/XWWctuWrZYleuYe~uzWrZYsWqlkZezuqZYsWqlkpcem_10$5$0$7$4$6(4\
/YWXYmzWWitkkoWghmmwYZqsWxYZqsWxrx30$5$0$7$4$6(4/YWYadeXwZWejmWdusmXsht70$5$0$7$4$6(4/bWWqsuWrbus\
uWrbukjyaeqknubYtc_WWehmmwbgqcjnZgpmjnZgpmzwciqcjU0$5$0$7$4$6(4/bWYeejXZgpckXZglWnwqXYajyXWmsWZsj\
acF0$5$h1$c5$q5$r5(4/bWYW~mWuhuWkYdolmWwXYpcWwckq70$5$0$7$4$6(4/YXZZeWwXfZeWwsfZaF0$5$0$7$4$6(4/Z\
WYacwxYeddmWYm__Wxnx30$5$0$7$4$6(4/aWYWkWitphWwxXile_YZm_sWxnphqmwXeZWjYcltmXxz10$5$0$7$4$6(4/ZWi\
_kWXspZiWzXYwyjWrfZyWYsz30$5$0$7$4$6(4/bWYeejyXeqezXrpdeiWqdmezYcgpezU0$5$0$7$4$6(4/ZWYemzwWaaWzw\
YXeezwsv30$5$0$7$4$6(4/cWYmsmXqhhaWXrZiejwrjpmmXqbsejxrnZeWXsfimzwbcmWjncgxkjU0$5$0$7$4$6(4/cWYqs\
mXrfpenwuZiWzYubcezuWcqcjWbgpsWYqdqWzwYbiejYbgpkjxccqWjndgxkjU0$5$0$7$4$6(4/dWYeejyYcqcnYrjymzwvZ\
WWjXbiq_Xasht70$5$0$7$4$6(4/bWYqcWXZeukzwvXammwXcqcnYsht70$5$0$7$4$6(4/ZWXelWptbimzyXWqsWXcltsmXa\
itkF0$5$0$7$4$6(4/aWm_kWxYodeiqtbucnyXWm_mXqZtWXwz10$5$0$7$4$6(4/aWYWzjXqppmmuellWzyXWmkXXqfmWzU0\
$5$0$7$4$6(4/ZWYa~mWXedtuWrXmcnXZet70$5$0$7$4$6(4/dWYaWzyZcuyzwZeqmzwvliuWwvfquiXmZWxzygomWzyacms\
WwaZqcjWqtyWoasht70$5$0$7$4$6(4/ZWYmsWyXb_cmwXcamWxqb_cF0$5$0$7$4$6(4/bWYeezyaameXxqb_ckXnhumzyXb\
_smwXYpkentXqczmbihyjYrjq70$5$0$7$4$6(4/bWYeezyaameXxqb_c_Ycihe_mYlhezWqZgyjWrfxeuYqb_cnwz10$5$0$\
7$4$6(4/bWYW~WYrZYlWZrXuejwcYgejYbgpkjZZYokjU0$5$0$7$4$6(4/YWYqcuWrnZeimXaqcF0$5$0$7$4$6(4/bWYdei\
Xrdqc_YYYlejyXWqezuqbasnYrv30$5$0$7$4$6(4/ZWYqsmwXmZmmuXYhezXrv30$5$0$7$4$6(4/aWYcmjXrZiejwrZcmjW\
YgtkWWZgtcjU0$5$0$7$4$6(4/eWYqsmXYlpcnwYceyjxbgpcjXZa_sjmrXemzXYlxsnwqdumuxdetcjwWausnwZkqcjXZa_s\
zWagmczwWau_WntjdejwZYmWzwqfxceU0$5$0$7$4$6(4/aWYalmXaiZlWWnfpumYqx30$5$0$7$4$6(4/cWYeWzyagusmwYe\
pmXxYgdlWWqhumzXrbmknZsdqcXwz10$5$0$7$4$6(4/jWYeejnZgpkjYqbsejZrlWnjmshpsmXshqkowbqq_owqvyyjwqXam\
mwYdqczwYcuknwfgpsuYrjq_XasdukjwbawezXrrifjwrfpvvxqfmsjmz10$5$0$7$4$6(4/aWYmkeXsdqsWWXetczyWYkmzW\
YetkuXsfqkF0$5$0$7$4$6(4/cWYcmjXrZiejwvZqmXwuhuuXwubaeiwWeqczZeedaXxbgpuXaqhpkF0$5$0$7$4$6(4/YWYa\
ckWnZasWU0$5$0$7$4$6(4/ZWYmsWmqnZeWXqdm70$5$0$7$4$6(4/YWYgyjyXauyzyWdediXeYeezumbWfmWrfZkWiYWqkzu\
qXdWcWXgtcjnZhlsWnaglsmU0$5$0$7$4$6(4/XWXeleptXqcuWclt70$5$0$7$4$6(4/WXbgsjnov30$5$0$7$4$6(4/YWaY\
lentXeezwnbgsmurZqsmuy10$5$0$7$4$6(4/eWYa~WYbgZduYvjia_Yfqqc_Yikmc_bYnxeunthmezwnfdyuxbcqkzuqZkyj\
XagtczmZlhumwrfdyuxXeqkzuqZkyzWZgtkiwZsqkiwWwqcjdZtqcjnjgxcuU0$5$0$7$4$6(4/WYdlWeyXXlWm_XkZezmmbW\
zpxqXYqF0$5$0$7$4$6(4/aWYeyjyYdqsWYqpdeymYlZejwageyjXqx30$5$0$7$4$6(4/cWYalmXagZ~WZdeZlXnudeeiwXe\
ZunwnfhynweomkF0$5$0$7$4$6(4/eWYa~WYYhqsjydmWtXntrWlnbfeZdnmYllezuqbmkmuqXmknunpu_XnttmkF0$5$0$7$\
4$6(4/bYbYezWqhhqmXqfmkzyXb_cmwYZqsWwZemkXwz10$5$0$7$4$6(4/WYbscfU0$5$0$7$4$6(4/aWYisWyZcpWnwYche\
_WnXmcnvagqsmU0$5$0$7$4$6(4/WmdimjXmdWYdXtdpWibnoifqyWcthmWmpWWWem~cvxmZlp70$5$0$7$4$6(4/YWeYtWnu\
XhWmambakoxXgZkWombakoxWcqsmwYgtcjuYmaWiXnpycWXrbqkjwmbWoWuYYdvzWYgtczXYg_kjpblt_iXmbWWfuYYdvjU0$\
5$0$7$4$6(4/XWaYdibnoifqyWcthmWmpWWWem~cvxmZlZejue_wcjdpndfWufWWWYytf_cyetfZsoefsagkWpxbeWufWWWau\
lpyjuntZqciXWeYsmufkt70$5$0$7$4$6(4/WmhW_iuxdW_nW~jotXdYkZ_XemvjzybeW~em~cvxmZXtXhWWombakoxz10$5$\
0$7$4$6(4/WmbeiZuYYdvzvaW~Wauysk_Yamlaulpyjunmxy10$5$0$7$4$6(4/Wch_cepblx70$5$0$7$4$6(4/XWeYluotX\
qkioblpcuWblx70$5$0$7$4$6(4/ZWYa~mmuZWumwnfhuWYrx30$5$0$7$4$6(4/ZWYa~WXrZgejyXWacjXacqkF0$5$0$7$4\
$6(4/cWYqkeyWdaduXwjyenwufuejacgddYbvhmezuZaqkiwZYqczXWgpcobdgt72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWY\
qsmwWaaezwy10$5$0$7$4$6(4/ZWXaejXrrZeewWZcmmwZgpsF0$5$0$7$4$6(4/bXXaejXrflezmuXaejXrXaejXrdqknwnf\
dmmwagdiWXrdqcnwsZeezWYglezYrjtkWXrdqcnwbgpcF0$5$0$7$4$6(4/aWYa~WYrbaijyXWacjXagqkF0$5$0$7$4$6(4/\
jWYW~WYbiqkjntlqc_YckqkjntpqkXZdgtsuxgsqkjyagW~XafgtsuxiwqkzZeoqkjntvufzwunanowrb_kpdrhZfYbrhhyzc\
mgtc_agsqkjntvqkYbhgtsuxjgZtobigtsuxlarkjbha__qwrp~mXwbepWzXqbmkWwWeZvYcYlpgzwz10$5$0$7$4$6(4/dWY\
eezwYllWnwrXamuxagtckmXqlmuxcglmuxdgdloYudeemwqZgyjWagtezZrnqkjwagefzwYl~WowrfqmuxfgtkF0$5$0$7$4$\
6(4/bWYqkeyXb_cmXrfqknwrdmmmwrb_kmYrhlWXnthqkjU0$5$0$7$4$6(4/YWYcWzyXZelWnWgpkuXsbq70$5$0$7$4$6(4\
/XWXeteWrZakmU0$5$0$7$4$6(4/ZmzWWWljl~jivk_cayfZWYuiXshhiWrpvWuiXrjtcjXYZqsjwgdZZmvYghmjwWv30$5$0\
$7$4$6(4/dWYW~WYuheWkYdmafjxudeWzWqXmsXafqqsjU0$5$0$7$4$6(4/dWYqsWyagimjydgWloXudeWzWqXqejwfmefnw\
sv30$5$0$7$4$6(4/bWYWtmXagqsjyXWmsWYbiqsjU0$5$0$7$4$6(4/cWYeejyYcqcnYcgxc_WWeheXZdgxcF0$5$0$7$4$6\
(4/gWYemzwZeeejxujyW_ageuckcfmpfXykuWlXYcgp_WZrfhmnwnfdmnwqXuejwcsqkYbegxcF0$5$0$7$4$6(4/eWYeumws\
ntmXyeaumjyaqaazYcgdqjwaguejxeipc_XnbmkmuqXmknbXfxunwXjpsYwy10$5$0$7$4$6(4/YWYqcewWjZemwWfp70$5$0\
$7$4$6(4/aWYW~muaWwk_WnXmcnubcemjxz10$5$0$7$4$6(4/YWXadeXwZWWzXnbq70$5$0$7$4$6(4/cWYa~WYvbacXZdix\
kkXXeZWjYnjyWYxsx30$5$0$7$4$6(4/cWYa~WYvhuuXxsbatmWqXmknZeixcnU0$g2$3$q3$p3(3/XWYwceyWYaaF0$5$0$7\
$4$6(4/YXXelmmYlxsWzXWmkentdq70$5$0$7$4$6(4/fWactWoZgdleYvjyWXwvpeXkcemlnpcqplvXymYgyjzekm_eZrftW\
jYnflWjXqZmcWwXb_czddtqkF0$5$0$7$4$6(4/YXXmkmyWZelmWrbcWmwrfhuiXZYw_iXz10$5$0$7$4$6(4/ZWchemmsdhe\
kXXjlsWnZgdlentZqkentXqcjXpbeyjYz10$5$0$7$4$6(4/YgddXmwXgdakuaWaXzXWgdciYWfelWWWgtcjuaefm_WqXhWZX\
gdZhmvYgdqmwpbeyzwz10$5$0$7$4$6(4/aWchmuxXoZyWzgdZhnvYgpekXXgdquxWcismwrfhziicchezXpbeyzwbeqkF0$5\
$0$7$4$6(4/cWYaimmqbsczwvdisWuYueezXpbmenwrpleuXXfhijwrloejuXenezwvhisWZdgtcoZrnlmWwXeZWjYfmqkF0$\
5$0$7$4$6(4/ZmbmnWWXgddmXpbq_mvYWhWZXrdismWYgtkF0$5$0$7$4$6(4/YXXadeXvdyqmwvXderXpbq_eXXgtcjuXYzy\
jWWgtcjuX_zyjWXgtcjYXfaajnrft_vXrXdWrXrht70$5$0$7$4$6(4/dWYqsmWrnpeXydiuejyZmafjyZayejbrhqcjXggte\
jarfdmowbgdcjWbgdczZpbefnwrjqejU0$5$0$7$4$6(4/XWXediXd~WezmXedaiXe~aejwz10$5$0$7$4$6(4/bWYisWyZeW\
lXZulie_XYedWjWqjquiXz10$g2$3$q3$p3(3/ZWYqcWXnhZdmWYgdumwnv30$5$0$7$4$6(4/cWYeejyacqkXybeq_WYrpZv\
nyZYheiwXeZWzaaw30$5$0$7$4$6(4/aWYisWXZgtkkWXaismXrfqkF0$5$0$7$4$6(4/bWYisWXrplWnYrndWmXrdqcjXZch\
eXZrht70$5$0$7$4$6(4/YYXqsuWrfhamWqhp70$5$0$7$4$6(4/aWYisWXpbqkkYZcqc_WWcq_mwnfhumvYgqkF0$5$0$7$4\
$6(4/aWYeejyZchWnvYodmmwXcqcnwqXiuiXrfhuiXZchenvYgt70$5$0$7$4$6(4/XWYpyjWYlpcWotv30$U/ZWYa~WXXfZl\
WWnfdajXXfpeF0$5$0$7$4$6(4/ZWWYtmXrXkejyXWacjXZeqsjmy10$5$0$7$4$6(4/aWYemjyYWYdXmujWaexudasmuqZmc\
Wwdem70$5$0$7$4$6(4/gWYW~WYujyW_abcuc_ZbilXpwuzmfpwutyXkZbYpcXwZYpsmuqZmcWwhwm70$5$0$7$4$6(4/ZWYu\
sWwWYemjxy10$5$0$7$4$6(4/ecXqkWXrdmkjYbgpsnwYliamwqhxezWYglWzwcgqcnwca_ezwXaq_WwrjpcF0$5$0$7$4$6(\
4/eWYmsWyYYWlXZYlqkjyfqW~oZuliX_mYltezmYlpezuqZgyzXrfdquxYgpkentZqczmYlZejwcqifjU0$5$0$7$4$6(4/dW\
YeejnZgpejYbgxkjyYcqseYrhqseYrlqszwYcqseYrhqkXZrjtk_WnXm_WYrbsejZeitkjXz10$5$0$7$4$6(4/bWWdmrWrfc\
meXrhtcjnYgtsuXrfZtuXrhqcXyXaYezuqbeanwmZuwmwadeanwrhpseZrftcF0$5$0$7$4$6(4/ZWWqsuWrndumwXndWnwnX\
eejwYdqcnwYu30$5$0$7$4$6(4/dWbYejzYWdmrXrfkmuWrhtcjnagpkzYvleqmwmZuYowaneqmwrhpsuYrftckmaohnXyacq\
smWrfZkWeWiqknwbgtcjuXuYmnwbgtcjZgghinwfgt70$5$0$7$4$6(4/ZWcheWyYakezyXWmsmvYaoezU2$~2/$~3#0(1/$X\
3$c2#1#0(2$_7#1#0(2(2/aWYWlmXudqWkXXYpcWwbim70$5$0$7$4$6(4/cWYqsmWrppenydiWtnYagZ~WXqZacjWnfpenwf\
w30$5$0$7$4$6(4/YWXeleXvZWemwqXkmmwz10$5$0$7$4$6(4/bWYqcWXZgtk_YXcqc_WWgqkiwYcqsnYrx30$5$0$7$4$6(\
4/eWYeuWwagpkkXckWfjwvZWWjXdmafjwagmsnwqx30$5$0$7$4$6(4/bWYeumwXbu_mwqfqczyWYmenwsbq70$5$0$7$4$6(\
4/fWYeumwqfqWjZrfd~WmujanowunaqYxhgZ~WXdgpkWbrfZmowqfquYcrZknjcrfhfjwz10$5$0$7$4$6(4/dXXukWXZitkz\
mWipezyckaiWxYglejwXaqcewagpk_WWe~umYrjZfeXsjqczU0$5$0$7$4$6(4/bWYctmXaitknyXWqkeXsdmeXxrhdqWxcgt\
70$5$0$7$4$6(4/fWYeumwqfqWjZrfdtXmujanowuhaqYxhgZ~WXggpkWbrfZunwqfqeubsvq_nwqtmfjmqrqczU0$5$0$7$4\
$6(4/YWchemwWYWezwy10$5$0$7$4$6(4/XWYoyjyWYdavxqXceF0$5$0$7$4$6(4/YWYWazyWYeeF0$5$0$7$4$6(4/XWWaa\
wxspdaiXzZycmwXXhWwdtfZaeV0$5$0$7$4$6(4/bWYadmXaglenwXep_WYrdqejXqft70$5$0$7$4$6(4/ZWYqcuWrndumwW\
dqc_WWehumwYeqcewqXo70$5$0$7$4$6(4/YWYqcuWrnZeWXrXoceU0$5$0$7$4$6(4/dWYqsmXqZqc_WbglWXwbgZlWWqbie\
jXcg~WYwqfpumwbcqcjYcgtmnwqlWXjwqv30$5$0$7$4$6(4/cWYqsmXqZqckWXaqkXZqflmmwaaqczYcepcF0$l1/bWacezm\
qfhmjnZgdajYqjZmWxaihimXshpcF0$U/XWecdWnqZqiF0$U/YWWYtWmuZWWjXZeZaF0$l1/ZYXqkmwYYqkkWXfhimwYglmmw\
z10$l1/aYXqkmwYYqk_XYgdseYrrdquxXgdquxWgpkentfpeiXqdqkXV0$l1/bWYqseXrdqkmwuheymwaghejzXYZWzmqjeum\
w_10$l1/YYXqkmwYXqkmwy10$U/aWYWtWmXfZiewWfdajwXfdazwZqtimwWehajXbWskewbWskewWfdajwXfdazwaw30$5$h1\
$c5$q5$r5(4/aWWYtmXuhiWkXXeZWjmcelWzYy10$U/bWegizwXolWnYrnxmeyceY~WXagpkWYrlqcjnWeqkjwXfpmnwbw30$\
U/aWYW~mWvdqekXXeZWzmqhueF0$U/bWYatmXuheW_YdolmWwXeZWzmqlWfF0$l1/XWYZW_mYlZezuXWo70$5$0$7$4$6(4/Z\
YXqkuWrZgejxXXqcjxXWeWjxqXo72$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1\
$e8(3(4(2/dWYeezXqntmXydaWdnYrjmkYyZamkWwWeZnYU2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u\
2$1$sC(2(3#0$vI$1$1$e8(3(4(2/aWYqsWwZmZeWXpZq_Wwau32$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1\
$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/eWYqsmXsnpeXydiWdnautmWkYZYpsWwXuqkiwWiqczbighXzZy10$5$0$7$4$6(4\
/aWYatmXvfqmkXXeZWzXcy32$j1/$i8#0(1/$u6#1#0(2/ZWYeejyYcqceyXWmsWmy12$j1/$i8#0(1/$u6#1#0(2/bWYemjy\
YWYdnYujWa_XeghWowqZWfzuqXWfzuqnmejmy12$j1/$i8#0(1/$u6#1#0(2/cWYeejyagqceydaWdnYrjyejyZamkWwWedXe\
U0$5$0$7$4$6(4/cWYusmwZeukuwuZemjZrZYlmZrXmezuqfqmXxdgp70$l1/aWYq_yXWaq_yXqdi_WyWYpuyXXclmmvZci_W\
wrv30$l1/aWYq_yXWaq_yXqXiezvZmZemvZai_mXpdmkzWpdmuyXrv30$l1/bWYi_mwYcqcjWaclejwXXauyXZclWzwqnZemY\
pbqknwZYmuiXrjpejwXv30$l1/ZWclemvZehuyXuXa_mvZaa_yXqZi_WU0$l1/ZWclemvZehuyXuXeuyXXclWzXpdm70$l1/Z\
WclemvZehuyXuXa_mvZYa_yXqbi_WU0$5$0$7$4$6(4/aWYadmWYcmWXxrft70$5$0$7$4$6(4/YWXedWXYYaijw_10$5$0$7\
$4$6(4/aWYWqmXshpkkWXaq72$j1/$X9#0(1/$u6$J#1$e3#1$p7#1$~F#1#0(2(2(2(2$tb1#1$~F#1#0(2(2(2/aWYemjyX\
eW~WYsdWqjyYYacjWqjmWF0$5$0$7$4$6(4/aWYidmWZmpeXyYYacjWnfxWXV0$5$0$7$4$6(4/bWYW~WYujeW_ZbqleiXqZa\
cjWqhymF0$5$0$7$4$6(4/bWYW~WYbgZlXZrdetmuXeZWzYZy30$5$0$7$4$6(4/bWYW~WYrbetnYubakWwWgqczYdglmF0$5\
$0$7$4$6(4/aWYeejyacqsmXrrdeiWqhmejX_10$X3$v6$m1$1%1$q8%1(1(3(1$0|$tV$v6$m1$1%1$q8%1(1(3(1$v6$m1$\
1%1$q8%1(1(3(1$0^$v6$m1$1%1$q8%1(1(3(1$~6^(3(2/YWYWdmWYu32$YA/$xX1#0(1/$aS#1#0(2/YWWYtmWuZWWzXWv3\
0$5$0$7$4$6(4/YWWYdWXrZokWXrZs70$5$0$7$4$6(4/YWYqkeyWYeezmz10$5$0$7$4$6(4/ZWWYtmXrZWlWWqZo_WYrZs7\
0$U/bWYqsWwZmheXyXWeezuqbuejYqhm70$U/cWYeWzwZepWkZYcmc_WWaqcjXdgtWjZy10$l1/eWYqsWwZmtmnwdehW_aamm\
c_ZXflW_XYedWjWbgpcoabet_Ywdu30$l1/eWYqsWwZmtmnwdehW_aammcknZoZinyfgatYmujqWjYqZgyzXYgtczmYldmmwr\
fdquxWmqkjwXflXZaqhxXjbz10$l1/eWYqsWwZmtmnwdehW_aammckmcqZXeyboaazyYjadYbwvWfkanlacjZnfdquxbeqkjw\
bcqczmYlhemwrfdquxXWqkjwXb_cXbrhdczmqvqnZbqhZYzU0$g2$3$q3$p3(3/bWYW~WYujiWkZZmlmWwXYpcWwcmm70$g2$\
3$q3$p3(3/bWYeejyagqsmXrndeiWqhuejXy10$g2$3$q3$p3(3/aWYqcWXrnpeWyXWmezuqbiezYagp70$g2$3$q3$p3(3/Y\
WYWlWmuZacWwZWo70$l1/ZWXaejWYgxkkWXfZiWXZitkF0$l1/ZWXalWXZiZlWWqZocnXz10$l1/ZWYmsmWqrZeewXcu70$l1\
/ZWYqsmwWaqkmwy12$j1/$X9#0(1/$u6#1$~F#1#0(2(2/eWYqsWyaaqejyYkqcYygYY~oaegZdnXhgpsWZrpqkiwXgqsnwqX\
qejZrZp_Yarlm72$WF/$fr1#0(1/$ak1#1#0(2/ZWYqsmwYYqcmwy12$WF/$fr1#0(1/$ak1#1#0(2/YWXqkmwWv32$WF/$fr\
1#0(1/$ak1#1#0(2/YWYqcuWrnZeWXrXo72$kG/$yH#0(1/$eI#1#0(2/iWYW~WXuhuWkafmlXpwjm~fXynqWdqcuriYkckmd\
XouqlacjZqhacjYqdmsmuqZmcWwqYfgjU2$kG/$yH#0(1/$eI#1#0(2/ZWYqsmwWaaezwy12$kG/$yH#0(1/$eI#1#0(2/aWY\
eezwZgZumWYgtkjU2$kG/$yH#0(1/$eI#1#0(2/bWYqsWyagqkWXrndWWwbiqcXU2$kG/$yH#0(1/$eI#1#0(2/aWYqsWyXeq\
kWXrndWWwYgqcXU2$kG/$yH#0(1/$eI#1#0(2/aWYqcWXZgtckWXaq_WYXgtcF2$kG/$yH#0(1/$eI#1#0(2/bWYqsmwZmpeX\
yXWmcXXZgtsXU2$kG/$yH#0(1/$eI#1#0(2/aWYqsmXrhZmmWZgtkjU2$kG/$yH#0(1/$eI#1#0(2/aWYW~WYrZWlWWqhmezX\
y12$kG/$yH#0(1/$eI#1#0(2/cWYqsmwWYq_mwuZqmnwrfqkWXrfqc_WWYpsmXrfqsWZdgtknwy12$kG/$yH#0(1/$eI#1#0(\
2/aWYeejyYcqsWYrndWWwYcqejU0$5$0$7$4$6(4/bWYWtmXuhuW_YdmlmWwXYpcWwakm70$5$0$7$4$6(4/YWYWteWrZaWjX\
Yep72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYeejyagqsWZrhqc_WWYpsWZbgx_WYckqszwy10\
$U/YWWYtmWXfZlWWqdWiewy10$U/ZWYokWwYmZeyXXamkewy10$U/XWXeleuYm_vjWrXhuvdmbWzpxXgpkeuYm_vjwYdZemU0\
$U/ZWWYtmWZeZlWWqdmWF0$U/ZWYokmwWYosmwwZWa_WZaqcjWagpkewZeu70$U/ZWYe~WmuZmWjWXgdczmqfaajXrfaazXrz\
30$U/YWYokewXgZemwXedWjU0$U/YWYokmwWYqkWwy10$U/XWYokeWXfdajV0$5$0$7$4$6(4/YWYaejyXaaijyXYZWzXZgle\
uwy10$5$0$7$4$6(4/dWYW~WYXhZtnZupiuXwupuWkYZehWzWqXm_YZeep70$5$0$7$4$6(4/ZWchemwXZqc_XXchmmwuZWWj\
YZw30$5$0$7$4$6(4/YWchemwWZqckWXchmmwWv30$5$0$7$4$6(4/ZWYWtWmuZeejYrXeejYrfhuiXagZanwy10$5$0$7$4$\
6(4/XWYZeyU0$5$0$7$4$6(4/ZWWYtmXXeZlWWqdmWF0$l1/Wmdai_smdWykXmdWejuz10$5$0$7$4$6(4/eWacejXrnpenWs\
n~eXydoefjyZYhWzWqXmkYbhghinwcgxcF0$5$0$7$4$6(4/bWYeejyagiejyceq_WYrnheyWqXmsnXy10$5$0$7$4$6(4/cW\
YW~WYbgZ~XXufqW_XYedWjWqpyWowy10$5$0$7$4$6(4/gWYW~WoagtknwcmZvnXqnhfYyiwWdnuZYpsWwXeZWjcje~Wfarhd\
fzYqzmcF0$5$0$7$4$6(4/aWYmqmwrdmkzWabqkjWrXiejwy10$l1/WhXkrF0$5$0$7$4$6(4/cWYeWzXagtezwsXcdmWYcmc\
nYrjqkzU0$5$0$7$4$6(4/nWYeezwZWmcnvYgpkXqcg~WYxrhpcnarrq_owigpkpylWrkqWYcqkjYXetuiXrfxWwZrnanzwrf\
tmowhgpfzcrfpk_WWeZgqwo_mkF0$5$0$7$4$6(4/ZWXetmXZZqczyXWm_WYabqczU0$5$0$7$4$6(4/YWXaejzXh_cmwXaqc\
vothdmmwz11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/dWYqsWyagW~nXrbiejyboWdYbufa_WwYYpkmuqXmcYbcgp71$Y\
P/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/ZWYeejyWYimmwy10$5$0$7$4$6(4/bWYeWjyXWYlnXulqW_XnbmkWwWe~WYwWv3\
0$5$0$7$4$6(4/eWYW~WYbgZ~XYufaX_ZYtqkzZegZtoYvhmeiwZYpsWwXeZWzaYxqkjcz10$5$0$7$4$6(4/aWYW~WnXgZtu\
WbgtkiWbgdczYYdqkzYagp70$5$0$7$4$6(4/dWacezwYmpmeXrhdmeXrhZtXnZgtkXnZgtk_YemhfYyacmsWwXeZeiwfawez\
whw30$5$0$7$4$6(4/ZWYaduXwbcWmwrbeanwrdeanwrx30$5$0$7$4$6(4/aWYaezyZeW~mXrZcijyZgW~WXnfdWjWnf~euU\
2$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0\
(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g\
3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2\
(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/ZWYWlmXYgxsWXsndeinWgpsWYZgxcnXrjleiU2$1/$tJ$C#0(1(1/$g2$rx2$f\
1#1#0(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(2$~E$f1#1\
#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$\
w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2\
(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/Y\
WYqkuWrnZeWXrbm72$1/$tJ$C#0(1(1/$X3$h2#1#0(2$rx2$f1#2#1(2$wA$f1#2#1(2$a3$f1#2#1(2$s2$f1#2#1(2$Z3$\
z2#2#1(2$_2#2#1(2(2(2(2$g3$u4$w4#2#1(2(5(2|$tV$h2#1#0(2$h2#1#0(2$rx2$f1#2#1(2$wA$f1#2#1(2$a3$f1#2\
#1(2$s2$f1#2#1(2$Z3$z2#2#1(2$_2#2#1(2(2(2(2$g3$u4$w4#2#1(2(5(2^$h2#1#0(2$zT$f1#2#1(2$cU$z2#2#1(2$\
_2#2#1(2(2$wA$f1#2#1(2$a3$f1#2#1(2$s2$f1#2#1(2$Z3$z2#2#1(2$_2#2#1(2(2(2(2$g3$u4$w4#2#1(2(5$zC$f1#\
2#1(2$a3$f1#2#1(2$s2$f1#2#1(2$Z3$z2#2#1(2$_2#2#1(2(2(2(2$g3$u4$w4#2#1(2(5$hU$f1#2#1(2$s2$f1#2#1(2\
$Z3$z2#2#1(2$_2#2#1(2(2(2$kT$f1#2#1(2$wA$f1#2#1(2$a3$f1#2#1(2$s2$f1#2#1(2$Z3$z2#2#1(2$_2#2#1(2(2(\
2(2$g3$u4$w4#2#1(2(5(2$hD$f1#2#1(2$s2$f1#2#1(2$Z3$z2#2#1(2$_2#2#1(2(2(2$g3$u4$w4#2#1(2(5(4(5^(3(2\
/XWWm73$_9/$~2/$~3#0(1/$X3$Xe3#2#1#0(3$h2$B$1$1$C#0(1^#3(3$a2#3(1(2|$tV$Xe3#2#1#0(3$Xe3#2#1#0(3$h\
2$B$1$1$C#0(1^#3(3$a2#3(1(2^$Xe3#2#1#0(3$zT$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$cU$z2$B$1$1$C#0(1^#3(3$a\
2#3(1(2$_2$B$1$1$C#0(1^#3(3$a2#3(1(2(2$wA$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$a3$f1$B$1$1$C#0(1^#3(3$a2#\
3(1(2$s2$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$Z3$z2$B$1$1$C#0(1^#3(3$a2#3(1(2$_2$B$1$1$C#0(1^#3(3$a2#3(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#3(3$a2#3(1(2(5$zC$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$a3$f1$B$1$1$C#0(1^#3\
(3$a2#3(1(2$s2$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$Z3$z2$B$1$1$C#0(1^#3(3$a2#3(1(2$_2$B$1$1$C#0(1^#3(3$a\
2#3(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#3(3$a2#3(1(2(5$hU$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$s2$f1$B$1$1$C#\
0(1^#3(3$a2#3(1(2$Z3$z2$B$1$1$C#0(1^#3(3$a2#3(1(2$_2$B$1$1$C#0(1^#3(3$a2#3(1(2(2(2$kT$f1$B$1$1$C#\
0(1^#3(3$a2#3(1(2$wA$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$a3$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$s2$f1$B$1$1$C#0\
(1^#3(3$a2#3(1(2$Z3$z2$B$1$1$C#0(1^#3(3$a2#3(1(2$_2$B$1$1$C#0(1^#3(3$a2#3(1(2(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#3(3$a2#3(1(2(5(2$hD$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$s2$f1$B$1$1$C#0(1^#3(3$a2#3(1(2$Z3$z2$B\
$1$1$C#0(1^#3(3$a2#3(1(2$_2$B$1$1$C#0(1^#3(3$a2#3(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#3(3$a2#3(1(2(5(4(\
5^(3(2/ZWYW~WmudWakXXYpcWwZgm70$5$0$7$4$6(4/ZWYasmwuXasmuZgdWF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(\
2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B\
$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$\
1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$\
1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYW~WXXiZlmuWepWeU0$5$0$7$4$6(4/cWchemw\
YcqkkmaopmnyeiW~WXXgpcWarZpcnvYgqcoarx30$5$0$7$4$6(4/YWYcmjntXskjmy10$5$0$7$4$6(4/ZWYcmjntbqkkWXY\
gmjntdWazwz10$5$0$7$4$6(4/bWYcmjntbqk_mYihyzXrfWlnmZihyjZrpheWwWeleeYsb__nwz10$5$0$7$4$6(4/ZWYcmj\
ntbqkkWXYgmjntXkWzwz10$5$0$7$4$6(4/ZWYWdmXrdaWexrdeejU0$5$0$7$4$6(4/aWYqsWyZealWWqbiezYz10$5$0$7$\
4$6(4/aWYWtWnZeqkjyXWmsWnagqkjU0$5$0$7$4$6(4/bWYeejyYbiezwYfiezwujeqmwubgezWqXm_XncgqkjU0$5$0$7$4\
$6(4/ZWYWteWZgtsuWZgtseXZgtcF0$5$0$7$4$6(4/XWXadWmWZmkF0$5$0$7$4$6(4/eWYeumwsntmnZagx_WYrjZloZegq\
szXsnhemuqXmsoZZip70$5$0$7$4$6(4/aWYW~WXuhWakXXYpcWwcgimjU0$5$0$7$4$6(4/ZWXakWwYghdWmXYlejXZgpsF0\
$5$0$7$4$6(4/ZWYatmXvZWWjXXjpmzmnx30$5$0$7$4$6(4/YWYdmkWXYckjX_10$5$0$7$4$6(4/YWXetWnXgZtuWrXacjm\
Zw30$5$0$7$4$6(4/YWXamjntrZeWXsb_kim_10$5$0$7$4$6(4/bWYemjnthlejYvXaWnwYcusuxrhq70$5$0$7$4$6(4/ZW\
YusmwXWusuxnbqsmWWihyzwsv30$5$0$7$4$6(4/cWYemjnthlezmvXsm_ZcgqckXXgdquxWcqcnwrfdquxWcqknwrZp_WYbi\
hyzweg~eF0$5$0$7$4$6(4/bWYqkeyWbednYcihyzwXfhekXXedWmwqhuuXxYltcnwXx30$5$0$7$4$6(4/eWXetmXagddnYr\
fuezyeoWtYYuveX_YagtumwqbyejwXkqcjWdgp_ncrnumowrx30$5$0$7$4$6(4/aWXetmXwZWezYaihezYZihezU0$g2$3$q\
3$p3(3/aWYaiiXrhtcmXYgdkjyWYeeuuZgtkzWaglezuy10$g2$3$q3$p3(3/aWYWdmXrfqkyXXYccnwrhlmWYrZtcF0$5$0$\
7$4$6(4/bWYW~WYvfeWkZdmleiXqZacjWqhWfF0$5$0$7$4$6(4/bWYqsmwXmpenwXaq_mwuZWWzYcglWF0$5$0$7$4$6(4/a\
WYWtmXagZdnYrZctmWqXm_mmz10$5$0$7$4$6(4/bWYqkeyWbednYvlmWkYdmpuWXrfdunwqXuezuqlafzmz10$5$0$7$4$6(\
4/ZWYqcWXnhddmWYgdumwnx30$5$0$7$4$6(4/ZWYqcWXrZdduWZgdlWWqbiejmz10$5$0$7$4$6(4/ZYXqkWXqpdquxWgdeu\
mYlxsmwXb__mwqx30$5$0$7$4$6(4/ZWYeduXwZWejYYgpumwz10$5$0$7$4$6(4/ZWYW~mWvdWikXXeZWzYWx30$5$0$7$4$\
6(4/aWXauiXrpdyWYrpdWmwXfqejxYcismwrXs70$5$0$7$4$6(4/cWYeejyagWluZsfqkeyamyejyZYhmnwqZWfjwWiqkiwd\
iqcXaqv30$5$0$7$4$6(4/cWYaajyZeqWjyXYZunwqfyejXshyezXsjxunwXjp70$5$0$7$4$6(4/ZWWYteXrdqcuXrndeiWq\
bkejYrbuceU0$5$0$7$4$6(4/YWWYteWYgtsuWrbqceXrv30$5$0$7$4$6(4/ZWYeWjyWYdeiXndacjU0$5$0$7$4$6(4/ZWY\
eauwsbgejxvXamWnZgxkF0$5$0$7$4$6(4/bWYqsmXrfpejWXeqkjXZeqkjwz10$5$0$7$4$6(4/eWYa~WYXedtnZegdXjycm\
afzybsWdnXqbaczWqXm_naz10$5$0$7$4$6(4/XWYYdmuXZyF0$U/YWXelWnYgdleuYm_vzWrZYsWqlkZejwmbi_XuYe~uzXr\
fdaiXe~ycjmZy30$5$0$7$4$6(4/eWYcmjXrZiejwvZqmnwufWvnwujeXowudeeiwXeZenwqZqezuqnafzmbihfowrhifowrf\
t70$U/bWYeejyaaWtXYubakmZrfZWnwqjyezXy10$5$0$7$4$6(4/aWYW~WXubqekXnZmcWwbiq70$U/bWYmsmyaYetnXvbaW\
jWqZosnZqhu70$5$0$7$4$6(4/eWYqsWyXZucnwbm~mXYqndXoyXfu_nwagqczbvfa_muqbmkWwWelXpU0$5$0$7$4$6(4/aW\
Ya~WXvhaquxuZgyjXrZgyzWrfhWmwnfZemwqZwmzYrjiejwaw30$5$0$7$4$6(4/cWYW~WYrZatXYdgZlXarhuezyZamkWwWe\
ZfnU0$5$0$7$4$6(4/bWXatmXvfqekYdmlmmwZYqcjWagdcjYegpunwz10$5$0$7$4$6(4/ZWYWtWmuXoekXXeZWzXbw30$5$\
0$7$4$6(4/YWWcejzWYWqF0$5$0$7$4$6(4/YWWgdmWWbqsF0$5$0$7$4$6(4/cWYeumwqplWnwZYsckXcmpWoyZamkmuqXmc\
oacet70$5$0$7$4$6(4/bWYeumwqplWnwZYsckXcmheWwWYp_XYbet70$U/bWYW~WYujqWkYdqlmmuqZmcWwXfpmXV0$U/YWY\
alWXwXhuplmbWzpxXgdaiXe~ycmwqZYsWqlkpseXrZosuXrZosF0$U/bWYW~WYubwejnqdqWjyYYdeiwWehynwYfleXwy10$l\
1/XYXqsewYXqsewy10$l1/aWYeejyYeWlWWagpsmYagp70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYqsWyZeWtWZrbiejyY\
YmcWwZkqsXU0$5$0$7$4$6(4/YWXedeXwZWWjmYcmkF0$5$0$7$4$6(4/ZWYeyjzZaeyjzXWmcXXqdq70$l1/YWXedeXwZWWz\
WWgpkewWbiejV0$l1/aWYdejXvfWa_WWedazYaaiejwz10$l1/aWXaezyZealWWrZocXXZgtkXXZgtkF0$l1/aWbYezWrbqkk\
maodWmwXfZiXnYglejYrht70$l1/ZWbYezWrpZyWzXWaejwXfZqeXrdqcnwz10$l1/YWXadeXwbcejnWYqkjwXfZqeXrdqkF0\
$l1/dWYdejXrdaduYcgdtnZrneumwagpkkXXeZWzmqbc_mwagtejZfet70$l1/dWYqsmXagtejwvfaknwcg~ekaaeZikXXeZW\
zmqdmejnckqcowrx30$l1/ZWYqsmyWYokWXrdq70$l1/YWXedeXwbcejnWgpsuWWgtcjnqXgqmwZgx70$l1/aYXqkmwYcqkzX\
YbqcmwXgtcF0$l1/ZYXqkmwYghamWrbqkjU0$U/YWaocuWqdokjWYfduewrv30$U/cWYqsmXWhpk_YZm~uWyYYacjWZgpkewZ\
mq_nU0$U/bWYW~WYubqWkYdmleiXnfdWjWnfZnXU0$U/YiXqkmyWZediXvzY_WmxbykmwmbathuYm_vjWrfZ_mpiaW_Wmxby_\
mwqZYsWqlkpcvXz10$U/XaXaleuYWw~jWrXhud~mbWq~xXgpkeuYm_vjwWZu70$U/ZWYmajyYeo_myXWmkewYeq70$U/baXqk\
mwYgpamwXglezyaecejXrhte_WWedajoYglejYrjq70$U/aaXqkmwYgle_XaZqsmwZgdlWWqZocnYz10$U/YWYedWXqZokWnY\
gx70$U/bWYWkWerrhumybiatnYYdpejyZWdWaXrfdWjWnfdajYey30$U/YaXadiXvzYsWm_lZejXXgpciXd~WsWm_ldejwXXh\
WwdtfheewXgpajXXfhimwrx30$U/bWYa~mWehhlXZvjmmuvZgZdwXrbmkWwWYpkewcmu70$l1/YWYdeiwWpZeewWZeWzU0$l1\
/YWYacjmvXaazWYw30$l1/ZWYackXZodeiWqZocnuYw30$l1/YWYackmYodWWwXfhWuU0$l1/YWYadmmqZeeiwWx30$l1/YWY\
ackWnZokmuYYpcuU0$l1/YWYackWXfdmWwWx30$U/YWYWlmmuZYsWqlkdezmmbWzpxWgdcjuYk_XiXe~y_mwqZYsWqlkpcuX_\
10$U/ZWYeejXqrZmewXceeewrx30$U/eWYaejyZeq_mYcYokzwvfuejaqlaazwZcqk_XgoleiXqZmcWwgoqczmqjyejbqtq70\
$U/aWYWtuWrdmcXyYZqkiWqfmkewZcmknU0$U/bWYeuWwrfmkkWXfdmmXrbmejwbet70$U/bWWYdWXZgpsWYrftWzmqZeuWYq\
htWzU0$U/bWYWtWXZemkzYqpdWWwXfhuWYbetsXwz10$U/iWYWtmXagZtnZeeZtoZZeZdpbvriXzZegpspdqXXgjarfdlXYqd\
msWwXeZWzmqzyXawnYrkowqx30$l1/YWYclWXuZWeiwXfleuU0$U/bWYWlmXuhiW_YdmleiXqZmcWwdmm70$U/cWYW~WYujeW\
kZamdnXyaYlWjXnfdWjWqraXF0$U/ZWYa~mWabskjXabskjwwncejWqZocnXmZWgjV0$5$0$7$4$6(4/WXZoyzmalpk_mmbm_\
nxWgdaiXe~ycjmWz30$5$0$7$4$6(4/gWYeejxZeeejxvXwm_YceqsjafeqszyeYsWzwhmtnnwaoxmZbqpZaoycgmcXwZehWz\
WWgpsparxyXzU0$5$0$7$4$6(4/eWYqcWXrdmcnwvjyezWegdtmarbiezyYYmcWweoq_mYrjm_nwz10$5$0$7$4$6(4/aWYai\
zwYYs_WwXgddmWYglWXwYgt72$YA/$ig3#0(1/$zh3#1$pF#1$iX3#1$lg3#1#0(2(2(2$jg3#1#0(2(3/aWYeejyYcqcXyXW\
msmYy12$YA/$ig3#0(1/$zh3#1$pF#1$iX3#1$lg3#1#0(2(2(2$jg3#1#0(2(3/YWYYdWXrZeejXy12$1/$tJ$C#0(1(1/$g\
2$z2#1#0(2$_2#1#0(2$f~3#1#0(2(3/YWYukuuXWukjU0$5$h1$c5$q5$r5(4/aWYeejyaYW~WYrZoejyYYmcWwcgm70$5$h\
1$c5$q5$r5(4/ZWYWtmmuZmejWagpsWYrZoejU0$5$h1$c5$q5$r5(4/ZWYetmXvZWWjXay30$5$h1$c5$q5$r5(4/aWYe~WX\
uhmWkXXYpcmuqdumF0$U/dWYW~WYujyWkabemckbdemckYZYpsmuqZacjWqtaXF0$U/ZWYYtmmZeZlmuWelmWYqv30$U/YWYa\
ajyWYaqWwy10$U/ZWYW~WmuZWeiwYeiWjU2$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2(2$sb1#1$df1#1#\
0(2(2(2/aWYeejyacqsmXrndqWyYYacjWqZwenwy12$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2(2$sb1#1\
$df1#1#0(2(2(2/ZWYWdmXrZiejXZgp72$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2(2$sb1#1$df1#1#0(\
2(2(2/XWYYdmuXZm70$U/aWYaajyZYYtWYbeZtmWnfZeiwcem72$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(\
2(2/bWYusmwZgpWkWXau_WYrhtWF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYWdmXrdaejXZgp\
70$5$0$7$4$6(4/aWYW~WXuhmWkXnZmcWwccq72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYeej\
wZmtmmXrn~mmmrnheWwWeZvXwcu30$l1/cWYqsmXrfpenwrXmezWbgtsmYrdmezwqv30$5$0$7$4$6(4/aWYYtmmufeWkZaml\
eiXqZacjWqlueF0$5$0$7$4$6(4/aWYWtmXYlpmjyXWmsWYYltmjU0$5$0$7$4$6(4/YWXetmWYlhlentZqcWwYa_kiXYllmj\
V0$5$0$7$4$6(4/YWXedWXYldmjXYlx70$5$0$7$4$6(4/ZWYcckXXmlWfYpdq_eYrjZteXrbcejwYXqkiwYhqkexpbeinwYf\
tceU0$5$0$7$4$6(4/XYXqkexWndquxWgdeentv30$5$0$7$4$6(4/XWXeluntXqcuWZlt70$5$0$7$4$6(4/XWXetuntXqkm\
ntZu70$5$0$7$4$6(4/XYXqsewWndquxWglquxqZaquxz10$5$0$7$4$6(4/XXb_cmzXWaquxXw30$5$0$7$4$6(4/YXbskeW\
rhdquwqZYijxYZcezmWgxkjwYZaiixnhpceU0$5$0$7$4$6(4/YWYeteXrboceyYZqcWwXbskuXrhdquwqZYijxYZgezmZgxk\
jwWz30$5$0$7$4$6(4/XWYccknWgdsuWXZxkywWv30$5$0$7$4$6(4/ZWYackWZgdsmXrZdumwy10$5$0$7$4$6(4/ZWYac_W\
ZYwk_WnXmkeYsdq70$5$0$7$4$6(4/YWYYtmmuZacWwZaq70$5$0$7$4$6(4/bWYeezXagpckYbgpeuwudmezXWhZtmWqXm_W\
Zy10$5$0$7$4$6(4/XWaclentXqkWntZs70$5$0$7$4$6(4/aWacejXrndWXyWbkejYrrheyWqXmceZ_10$5$0$7$4$6(4/YW\
a_kuyYYeyjyXWm_mmz10$l1/YYXqkewXilsmnXchejwYbYuiXrbYejwYXqkmwsZusuWpbqczwXfp70$l1/bYXqcmwcZqkmwqj\
YezWrbmkewwfaakZYbguiXrjgezXrjxymvYgpkjyYhqsXwdmdaiXqly_mwXXhWwdtbqkiwXXhWwdtZqczmmbWzpxWgpkeuYm_\
vjwWXw70$l1/bcXqkmwYedajnWgZejpXgdejwvfaakZYbguiXrjgezXrjxymvYgpkjyYhqsXwdmdaiXqly_mwXXhWwdtbqczm\
mbWzpxXgdczmmbWzpxWgdczmmbWzpxqXYqF0$l1/ZWchuuWpbqcjXqbaijWpbiimvYgpcjxWv30$5$0$7$4$6(4/YWYeyiWtf\
ZeWwy10$5$0$7$4$6(4/bWYeizwWgZW_XYglezXudeijXrdeizwZasckYbgpejYubkunwrZhunwqZgyzWdgxejZrhpcfWdgpe\
jYrhdczWdgpejZrfhqmZrfqknwrZpcoZagp_XYrfZvXZrfp70$5$0$7$4$6(4/bXfskeWrhdimwsZoizmYgtkuWrjpkeorZke\
zwXZqsjwXfskeYrhdimwsfpiuWrZYezmYgpkuXrfdanwqjtcjmy10$5$0$7$4$6(4/baXqkWxWrpymwYiZqkobglmjmwf_ejY\
sXg~WXqZmcWwXfskeYrhdinwsZoizmdgtkuYrjpkeorZwezwXhqsjwXfskearhdinwsfZqF0$5$0$7$4$6(4/bWYeWzXqfmsj\
mvfYejoXZqkeXrZkejwXfqczmbgpszwWx30$5$0$7$4$6(4/YWYWdmuYekcmWrx30$5$0$7$4$6(4/XWakcmxWu30$5$0$7$4\
$6(4/aWXetWoZgdlXXahZtmWrXqezuqdmejZbgt70$5$0$7$4$6(4/dWYa~WYvjeWXwvfuWjafgZ~WXqZmcWweoefzU0$5$0$\
7$4$6(4/XYXismwXfZqeWpbqkew_10$5$0$7$4$6(4/fYXaejXZgtkjXZgtseWXgpumwbcqczwrfiezYZgpkjyYZeezXagtkz\
ZeetsuWYgtWnwceqczwrhmejZagpkjygagumwagqkzweomkzyYYdWjWqteyWYrhuezwrhuezwz10$5$0$7$4$6(4/aWYqsWza\
YeezyXWmkXY_10$5$0$7$4$6(4/bWYeezyWfqejzXWqkXZrbqkXZrdmezwz10$5$0$7$4$6(4/ZWYWtmXZgZlWWqbmWnwy10$\
5$0$7$4$6(4/cWXedeXwfqezmub_uiXrZocnwXndnXZrnpumwaaqczWggtejarnqcjWbgxejarnqkiwWgqcowegpsmYrjqcow\
dgdcjXbgZfzZrfhenwcgdcjbYhuezaegtkzaegtkzYz10$5$0$7$4$6(4/bWYqsmXqnteWyXWiejwccqcnYqv30$5$0$7$4$6\
(4/cWYeuWxrntmmwZaqckYZg~uWYbitcjyYYdWjWqlmejaZep70$5$0$7$4$6(4/aWYW~WXrbeuWYshpc_WnXmcnXrbiWnYsh\
pcF0$5$0$7$4$6(4/ZWYemzwWYaqzwuXasmWrZammXshpcF0$5$0$7$4$6(4/ZWYqkmWWWwkjwubauWxrbaWexrndWmuqbiez\
XZammzwqv30$5$0$7$4$6(4/aWWYtmXrXkmWYshpc_WnXm_WYrbmumYshpcF0$5$0$7$4$6(4/ZWYqcuWWYwkjwubauWxrbae\
exrndWmuqbiejmZammzwqv30$5$0$7$4$6(4/ZWYemzwWYWqzwuXasmWrXcmmXshpcF0$5$0$7$4$6(4/bWWYtmXrfiejybeq\
sXmqnheyWqXmcnYrliWjU0$5$0$7$4$6(4/ZWYqkuWrndqmwZWoc_WWehumwaWocF0$5$0$7$4$6(4/YWYWdmuXbqkWmqv30$\
5$0$7$4$6(4/YXXqcemqnhWeyXWaczmYglWewy10$5$0$7$4$6(4/ZWYqcuWrnZqmwZWoc_WWehumwaWocF0$5$0$7$4$6(4/\
YWXqcWmqnheWyXWacjmYglWewy10$5$0$7$4$6(4/YWWYdmuWbqkWmqv30$5$0$7$4$6(4/iWYW~WYujyW_agsmnzwuhuW_db\
omc_bimhgaydimkXwaelWjXqZmcWwpsyXqeshpcF0$5$0$7$4$6(4/XWYckzuWu31$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(\
2/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/aWWYdeXZemkzyXWmsmXagmkzU0$5$0$7$4$6(4/ZWXadeXwXoekXXgZemwqXoumYq\
ht70$5$0$7$4$6(4/aWWYtmmsZlejmvZacWwZWsezwZYwsjYrbq70$5$0$7$4$6(4/YXXadeXvZWejXXjd_mwWx30$5$0$7$4\
$6(4/cWYeizWXjdeexqjhezwWcmWzwvjamWnrbaqjXXjpszXrhZlWWqleeXZqht70$5$0$7$4$6(4/dWYeezwWYwszXrXmmmw\
rXaqjxZgpkXZqpheXwZgha_WWaqknwnfhmuwYYwsmmsfxknwdmmkF0$5$0$7$4$6(4/bWYeyjXYhheexYYwcjxZgtc_YYa_c_\
WYXqezwnfhmXYYhpeexaYwcjxbgtcF0$5$0$7$4$6(4/aWYqkeyWcqkyXXa_cXnrfaqjYXjpszXYgtkjU0$g2$3$q3$p3(3/b\
WYqcWxYcucnwsXocmWXjhuWxshZWXxYcukjwWfxceU0$5$0$7$4$6(4/aYXqkmzWaiW_YaagkjyXb_smwXb_kmwqXaczXcy30\
$5$0$7$4$6(4/ZWYaduWvfWaknYghimwqXmkXnagt70$5$0$7$4$6(4/ZWXatWmufiWkXXeZWzYZw30$5$0$7$4$6(4/cWYat\
mXaeZlXZuhWX_XYedWjWqfaXYwz10$5$0$7$4$6(4/YWacezyXb_cmwXa_smU0$5$0$7$4$6(4/bWYemjyYcmWzycgWtmWqXa\
czXdw30$5$0$7$4$6(4/aWYemzuudeWXwvZWWjXbw30$5$0$7$4$6(4/bWa_kmyZWclXZvhmmzucohymwYbqcjnXgpseWrfpm\
earx30$5$0$7$4$6(4/ZXXqkuWrjhqmwXXqkumrhxczWYbqsjwWv30$5$0$7$4$6(4/bWYe~WYvdmmevrnhqmwXehamwqZ_ez\
mcgxsuXrZ_ezmXhtsjwWz32$j1/$i8#0(1/$u6#1#0(2/WXXkkmwWv30$U/YWYokWwWYaajwy10$l1/XXXacjWnZcsjzXXhWw\
dtXqkeuYm_vjwWXw70$l1/XWYdiixXXacjzXXhWwdtXqkeuYm_vjwWXw70$U/aWYa~WYYeZlWWnfdazYYepeF0$U/YWYaajwX\
odaiXe~ycmwXXhWwdtZqczmmbWzpxqXYqF0$5$0$7$4$6(4/aWYWlmmZgpezyXYZWzXXfqknwz10$5$0$7$4$6(4/aWYcejXr\
plWXyXWiejwYYkezYrx30$g2$3$q3$p3(3/XWXYejU0$g2$3$q3$p3(3/YYXqkWxWnZeiXYZqcF0$g2$3$q3$p3(3/ZWWYdWX\
rZeejmZgp70$g2$3$q3$p3(3/aWYmsmXqhZeWxYcukjwYXeezWZgpkjU0$U/aWYmsWyXeWlWWnfleXwau30$U/aWWYtmXXfht\
mYubaWjWnfdajYceteF0$U/aWWYtmWZedlWWqhmkewZeqWzU0$U/ZWYmsWyWamkewXcaajV0$U/aWYmsWyYem_WyXWacjXbu3\
0$U/aWYmsWyZeaWzyXWmkewZgq70$U/ZWYeeewqpZeewXaaazXqx30$U/XWWkdmmmbWzpxWgdaiXe~ykmwqZYsWqlkpcem_10\
$5$0$7$4$6(4/XWi_cWstXmzjwy10$5$0$7$4$6(4/aWYemjyWYhWXxZeuszWy10$5$0$7$4$6(4/XXXksWWrfdaF0$5$0$7$\
4$6(4/dWYeejnZgtcXxqhatnZvZWWjXZeqsenbgtkjncgxcjaZeqsuYrhxmjwz10$5$0$7$4$6(4/cWXetmXrfqsmXrbcinwr\
hZlWWqliWnwbghqmwsf~uWYrbwezwYipkF0$5$0$7$4$6(4/eWYeWzXqfqWjZdlpczZbjyyzwqfxuvxqf~eXwceZmWwXemczX\
qfxcuU0$5$0$7$4$6(4/aWYW~WYuZacWwZgusWYsv30$5$0$7$4$6(4/aWYeejyaaiejyXYZWjmYgucF0$5$0$7$4$6(4/aXt\
ssgWrZgijrXgtczmahtiuwbbqszoXgdszoXgdszoZgtiuwqjtcjxgZYezmZhdimwrfdquwXdqkjxrflqwWrZ_ijxrfhjumrbg\
ejxrfZaF0$5$0$7$4$6(4/aWYac_XaYZlnXvbaeiwWelenU0$5$0$7$4$6(4/ZWYdemwYgddmWnbeumwrx30$5$0$7$4$6(4/\
aWYakjXvfmezWuZWumwnfpeyYbglezU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWY\
eejyXeW~WZubakWwWgqkiwdgqsXU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWYeej\
yYcqcXXbgtc_WWehenXcgtcF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWYeezwXcW\
WnwrhZdWXXcqkjXaYqezwrv33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cWYeezXrhd\
WXWYgtkjyYcqsXyXWeezYrZpsmZbgt_WZYeqkzwy13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2\
#1#0(3/aWYeezXrhduWWYgtkjU0$5$0$7$4$6(4/cWYeyjyZYac_YaimckaaimcknZgdsWwXeZWzaammcF0$5$0$7$4$6(4/Z\
WWmkWXqpZmuWrbiWzU0$5$0$7$4$6(4/bWYW~WXqfadnuZexeknYgdWjWqdiWzZcet70$5$0$7$4$6(4/aWYWtmXvdqeknYgd\
WjWqdiWjZbet70$5$0$7$4$6(4/bWYW~WYqbeWzYqnhimwnXmcnYqbgejZqv30$5$0$7$4$6(4/cWYeWjyaaqWjyaim_XyYYm\
cWwccmcXYqnmcF0$5$0$7$4$6(4/bWYeWjyYfqkXyZgalXZvdeWzWqXmcXaz10$5$0$7$4$6(4/dWYW~WYbeZ~XXvfafkZfop\
umuqbmkWwWeZfYwhw30$5$0$7$4$6(4/ZWYWteXrdatuWrXmseXrfq70$5$0$7$4$6(4/cWYemjyaasejZqntmeZrjhekXXYp\
cWwbmmcnU0$5$0$7$4$6(4/YYXqkmyWWgmuWrjt70$5$0$7$4$6(4/bWYYtmmufqWkZamZnXyaYlWjXqZmcWwfgq70$5$0$7$\
4$6(4/YWYdmjWXihamwsx30$U/YWYidmmmbWzpxWgZsmplWhWwdtbqczmmbWzpxXgpkeuYm_vjwWbu70$5$0$7$4$6(4/dWYe\
ejyagW~XardmejydcW~WXqZacjWqlanowy10$5$0$7$4$6(4/bWYW~WYujiWkZZmlmWwXYpcWwcmm70$5$0$7$4$6(4/bWYW~\
WXuhuW_ZZmlmmuqZmcWwdim70$U/bWYidmXXmtuWydgW~WXqZacjWqZocoZ_12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(\
2/aWYemjyaYWlWWqhiWXxy12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYqcWXZitckWXaqkmXrZmejxy12$j1/$tY1\
#0(1/$u6#1$~F#1$tC#1#0(2(2(2/bWYqsWyZeWtnYubakmuqXm_nXagp72$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/b\
WYW~mWagZlWZrhqcWZrfxWnwccqezwy10$5$0$7$4$6(4/ZWYctmWuZWWzXacZeF0$5$0$7$4$6(4/ZWYqkuyZYWlWWZgpcnX\
rZs72$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/fWYqcuWrnlmmwamxuXasnxeYyagqsnYrnpnYykqWtnYnfpeiwZYpsmu\
qZmcmuqzyXF2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/cWYW~mWagZlXZubWfzZrZWfjwWmq_mwqnqejaakqkjU2$j1/\
$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/bWYWdmXrfqcmXrhqkiwZYmeXxrhlmWYrbqejxrv30$5$0$7$4$6(4/bWYe~mmvXg\
ekZbmZvXyaceejwXgqcjWbgpkoYrjq70$5$0$7$4$6(4/dWYctmXuhiW_ZemhvXYrn~mowXntWXZrtqczXcglfjwYuqczWhgp\
cWZrfhXpwXx30$5$0$7$4$6(4/cWYeejyaaqezwaiqc_XagleXZrhdtmWqXm_WZegt70$5$0$7$4$6(4/aWYeejyWeqkiYZaq\
kjYXgp72$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/ZWYcejyWYiuiWYgp72$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2\
(2/XWYYejU2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/bWYeejyYcqcnYrndWWwYguejU2$j1/$tY1#0(1/$u6#1$~F#1\
$tC#1#0(2(2(2/bWYeejyaaqejyXiqcWYrZpsXXrhmejU0$5$0$7$4$6(4/YWYikmyWYeeF0$5$0$7$4$6(4/cWYWtmXuhuWk\
ZWnmckZempuWwYYpkWwWetmYU0$5$0$7$4$6(4/cWYeWjyagWtWZubWfzWegpcWarZpcYZrnmeXwrv30$5$0$7$4$6(4/bWYW\
~WYXftejzZeqmnwsnheWwWelunU0$5$0$7$4$6(4/XXZdiuwXXqcjnWhxcjmWipceU0$5$0$7$4$6(4/Zmhy~fsctdaWxrXtu\
~pijkdmmXexkjwmhWWgsctdezmXhxcjXWjpkuWsbucjmy10$5$0$7$4$6(4/aWWaszWqbW~WntZucnyXaYejwZasezU0$5$0$\
7$4$6(4/Ymle~leffjqpmnhZmwviYismwsZpcyZw~dqqqcwbiWxrfhamwXbssuWrhxsuWrZYejwsfZ_XWWYbbrnkWciWxXZuk\
jxrfZaF0$g2$3$q3$p3(3/ZWYskmwYYsckWXYssmwZu30$g2$3$q3$p3(3/aWYW~WYuhaakXXcqcjWZgp_mmrhqcnmrv30$5$\
0$7$4$6(4/lWYeyzyZeqmXxsnZfYntpxuYcsntfomqzm_ZwuxafewnehYjynen_ayryeyzuea_kixvnasqyr_alYaqlmsXwbY\
pcXwZYpsWwXeZWjchw30$5$0$7$4$6(4/lWYeyzyZeqmXxsZZdoaYldtnbiiZlpaXfxXzdqntfomqZnsawuZnYzfuzeyzuea_\
kixnhbtaav~akryfmm_XwcYpkXwaYp_WwYedWjWqvifF0$5$0$7$4$6(4/ZWXalWXZeZduXvheakuY_yZiXm_z_mwXXhWqltb\
qkiwXXhWqltZqczmmbWwtxWgdczmmbWzpxqXomF0$5$0$7$4$6(4/ZWYeejyXbiejxXdqc_WnXmkeXsZoejU0$5$0$7$4$6(4\
/bWYqkeyZeqWjycYYluXrZwmewrnleiXbgdczWbgdcjWbgpkeZbgxkuYrv30$5$0$7$4$6(4/aXXukuWrndyWzXbuknyYYqki\
WXgpknmsZoezwbYwsnwz10$5$0$7$4$6(4/ZWYaqzurbaeexnhdeexYWukjwy10$5$0$7$4$6(4/bWYeejyYeWlXZrZYtmZrZ\
denwdgdcjWbgdczmbgleuZrhp70$5$0$7$4$6(4/ZWWYlWXZeZduXvhea_mmbWwtxZgdaiXm_zsmwnfdaiXm_zkmwqZYsWe~k\
ZezuqZYsWqlkpcem_10$5$0$7$4$6(4/bWYeejyaYwkuYrhhumwYidlmuWeteexXjqkjXZit70$5$0$7$4$6(4/cXXqkmmYgt\
ckYXjdymwrfaqzYrpZymycYw_nwXfZf_XnbaejwWYqczXdgp_nmsZoezwboqkXxz10$5$0$7$4$6(4/dWYa~mmudqmXxunaqz\
ardW~XZuXcn_YaelWjXqZmcWwisaqzwXx30$5$0$7$4$6(4/YWkcezyXbatuWrjYejwZfdqmmqbscjuXejezU0$U/XWYYleuY\
m_vjWrZZsmplWhWwdtZqczmmbWzpxqZceF0$5$0$7$4$6(4/aWiocvWrfZrWotZokjwWiocvWrfZbzXrpZWgwaZgWzwXakejw\
YfpkWtqfgejwagt70$5$0$7$4$6(4/dWYeejxZeeejxuZmmjZrZYdYYrZYtmarnqkmarZpcWYrnqcjWdgZfzuqpmuXxegp77$\
~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$zf1$~4#6#5#4#3(4$bP#6#5#\
4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$\
d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(3$gn\
1$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#\
3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0\
(3(6$~i1$bP#6#5#4#3#2#1#0(7$_1$bP#6#5#4#3#2#1#0(7$c8$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#\
5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(\
1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(2(2$jT$bP#6#5#4#3#2#1#0(7$mO$bP#6#5#4#3#2\
#1#0(7(1$Xk1$bP#6#5#4#3#2#1#0(7(1$X1$bP#6#5#4#3#2#1#0(7$cL$bP#6#5#4#3#2#1#0(7$lA$bP#6#5#4#3#2#1#0\
(7$u9$bP#6#5#4#3#2#1#0(7$nJ$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#\
1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1\
(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(2(2(2(2$B$1$1$C#0(1^$~4#6#5#4#3(4(3(3(4(3(3(2/ZWYW~WXXiZlmuWepWeU0\
$5$0$7$4$6(4/aWYWdmuYcmejwXcmejwy10$5$0$7$4$6(4/dYXqkWXZgpkjYvjyuWYrfZ~WaubeimXrhpseWZgtkiwYdqcow\
dw30$l1/WmfaeoxXWlWuzYWpWeYwZq70$5$0$7$4$6(4/fWYeezXYhpezYrjukzwWkqkkWfaiezWrfeizYrjq_XxrfdfWarft\
70$5$0$7$4$6(4/bWchemvYaiezwvhismXagZlWWZglezuqbismXpbuuiXrx30$5$0$7$4$6(4/ZWYateXrdatuWrXmseXrfq\
77$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$d~5#5#4#3#2#1#0(6/$X3$oZ\
2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2$y6$d1$1$1$1$aI$1$XW2(2$E$1$1$1$r4$1$cV(2$m1$1%2$q8%\
2(1(3$re3#6#5#4#3#2#1(6(6$m1$1%1$q8%1(1(3(6#0(2$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$\
t2$1$1$1$f6$1$r6(2$y6$d1$1$1$1$aI$1$XW2(2$E$1$1$1$r4$1$cV(2$m1$1%2$q8%2(1(3$re3#6#5#4#3#2#1(6(6$m\
1$1%1$q8%1(1(3(6#0(2$nh1#6#5#4#3#2(5(6(7(2/aWYeejyaYW~WYrXYtmWqXmsXmy17$~2/$~3#0(1/$bB#1#0(2/$1/$\
vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$d~5#5#4#3#2#1#0(6/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t\
2$1$1$1$f6$1$r6(2$y6$d1$1$1$1$aI$1$XW2(2$E$1$1$1$r4$1$cV(2$m1$1%2$q8%2(1(3$re3#6#5#4#3#2#1(6(6$m1\
$1%1$q8%1(1(3(6#0(2$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2$y6$d1$1$1\
$1$aI$1$XW2(2$E$1$1$1$r4$1$cV(2$m1$1%2$q8%2(1(3$re3#6#5#4#3#2#1(6(6$m1$1%1$q8%1(1(3(6#0(2$nh1#6#5\
#4#3#2(5(6(7(2/YWWYdWXrZeejmy10$5$0$7$4$6(4/cWYa~mWaitmnwqpdWWwacqmjZdgpkF0$5$0$7$4$6(4/jWYW~WYbi\
Z~XXeiZtYYuvifZxu~evXxuZvX_cmmpoayekacjZqhacjYnflWjXnfdeiwWetYbcjixkF0$5$0$7$4$6(4/bWYqsWyXeqkXyX\
WacjXZgukjYcip70$5$0$7$4$6(4/eWYqsWyXeqkXyYkqsmYZiZfYxshZtmuXeZWzXeg~eXxZoq_WbrjxcF0$5$0$7$4$6(4/\
cWYemjyaYWlWWqhuuXxsdmmjZdixcF0$5$0$7$4$6(4/gWYemzXagpk_XcmtmnwbmafzwuniXkYjmpumuqbmkmuqXacjdcwus\
zbeuqkzU0$5$0$7$4$6(4/eWYW~WYuduWkafmhnXyauq_WcrZpsWcrfdWpwnfZWpwnfpfXbshpfYashp72$~2/$~3#0(1/$X3\
#1$c3#1#0(2(2/bWYWtmXagqkjyXWmsWYbiqkjU0$U/dWYW~WYujiWkafe~uWwulqmuwufieiwYedWjWnfhvYwdu30$U/bWWY\
tmXuhuWzXYeZtmWqXmsnZqhm70$5$0$7$4$6(4/aWYeejyYcqkeYsdqc_WWeheuYsfqcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(\
2/eWYW~WYujyWkYbmhXYyggWlocujqWjYqdmsWwXeZWzcku32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeejyYcqsWYrndWWw\
YcqejU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYqsmXrhpejWXaiWnwrhtcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYeejy\
YcqsWYbgtc_WWehumYcgtcF0$5$0$7$4$6(4/bWYqsmXrhZumwuZmezYagZlWWqbiejYbgtsnYrv30$l1/bWYeumwsnZenwbY\
qkXXZeqszwy10$l1/cWYW~mWuhuezYdgZtmWqXaczYckqsjYcmqsjU0$l1/bWYeqmwXfpsjnZgdajYqjZeWxaihqmuXjlmzwq\
v30$U/bWYqsmwXdqskYbqdWWwYfhumwagxmF0$U/XZXqkewWXYaznWgZejwqXYajWXfpcjnWghajwZXqcmwZXqcznWglajwz1\
0$5$h1$c5$q5$r5(4/eWYeWjyaguWjyeaWtYZudasWwXYpcWwhqucoYspumjwy10$l1/aXZZemwnZoseXrjpsuXrZqcmWrjps\
eXWYlWzWrjtcjmy10$5$h1$c5$q5$r5(4/YWWYtWmuZWWzXYeZaF0$5$h1$c5$q5$r5(4/bWYeWzXqnhuWwaeheXwWfZlWWqb\
imXwy10$5$h1$c5$q5$r5(4/aWYqcWmrnlWnwWfqc_WnXmcnYrbiejxWv30$U/YmbWWaWrZaleuYWWwjWrXhu~dmbWWqxYgpk\
ewXaq70$5$0$7$4$6(4/ZWWamjXqb_szWYWamjXqb_sjxy10$5$0$7$4$6(4/fWYeejyachenvYacejxcchWjycchmuXagtsz\
ZpbmkuXsjismwZiisWnagxcovYetczXXdukjapbqsjygiWdpvYmisWncgxsovYeZteYrZlWjXqZmfjwWiqkiwXmqcjcpbaqXx\
fchejZjchejwcYwmzwhchejxy10$5$0$7$4$6(4/cWYW~mWagZlmXrhqknwWeqczWagtejwWcqknwqjisWnZkqkjxachWzmZi\
xuiXrduuiXYlqszYpbmkjwZYkmzwbchejxy10$5$0$7$4$6(4/cWYqcWXrnpeXydamejyekW~muYedWjWnf~WnYrv30$l1/iW\
YmsWyagW~XauriXkcjmlvZygYXdqaudbX_ffmdXYwdexeiwbYpcXwZeheiwXeZWzdjedYF0$l1/mWYW~WYujyW_agsqc_chyq\
ckeiYrc_apmZfbyjkXtbgunXYkjqmlYchqhlYrwuva_Ywgedfiwee~WjZqhacjYqdmsmuqZmcWwlYnkZU0$l1/ZWYmsWyXWg~\
WmwbakWwWehazYWz30$l1/kWYmsWyagW~XauriX_cbm~vnuuZveiylWXdZgu~uYkhqmZpbyhqmkouqnm_XwceteiwaelWjXnf\
dWjWnflwZwnu30$l1/jWYmsWyagW~XauriX_ccm~nXyniac_dpmpnaylaXtrgurakouqnm_XwceteiwaelWjXnfdWjWqbXYjd\
y10$l1/kWYmsWyagW~XauriX_cam~vnuuZzeiylcXdpgu~eY_hrm~gbyhqaczaqnm_XwceteiwaeleiwYedeiwWelgawlu30$\
l1/jWYmsWyagW~XauriX_ccm~fXynkac_dmmxnayjgXtrgurakYweYp_XwceteiwaelWjXnfdWjWqbvXjey10$l1/iWYmsWya\
gW~XauriX_cam~nXynmWlZfuveY_eomdXYwdYpsXwbepWzXnfheiwXeZWzeje~XF0$l1/YWYqceyWbedeXwZYsWqlkhezmmbW\
zpxXgpkeuYm_vjWrfdaiXe~ykWWrhpkeuYm_vjwWXw70$5$h1$c5$q5$r5(4/iWYmsWyagqsXyeiqkYyhkqcZykmqsYarnhfX\
yjmWdaaudnfzbmepfjyekmsnuqhmcnuqdmsmuqZmcWwqwq_qcrv30$5$h1$c5$q5$r5(4/aWYeejyWeqkWYrbiejYrv30$5$0\
$7$4$6(4/aWYW~mWsfemzyXWmcnYz10$5$0$7$4$6(4/dWYatmXaitejyYkWnjZrnheWwWYpcoaslqkXZslqkF2$j1/$xG#0(\
1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YWWYdWXrZeejmy10$5$0$7$4$6(4/aWchemvYagejwZchWjyWYaejXY\
ghymwqfmejwy10$5$0$7$4$6(4/YWWctmmvZWejXZaqkF0$5$0$7$4$6(4/ZWXWtWmuZacWXrfqkiwYamezXrv30$5$0$7$4$\
6(4/ZWYqsmwWmZeyWXaq_mwy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(\
2(2(2(2(3/$aB#3#2#1#0(4/aWYeyjzZaeyjzbeeWzyYYmcWwceu70$5$0$7$4$6(4/ZWYqcWmrnleWXrndWWwaWo70$5$0$7\
$4$6(4/ZXXukmwXXucuwudaiWxYgZlWWqfWaF0$U/bWYaeewXfhazWXfhazwqdokmWXfdajnqZaajnqhp_ewrZokewrfcemmq\
ZosewXYosewrflazWXYokewYfdeewYftcznqhdazmqhZlWXYYokewYfheewYftcjnqbeeewXfhajXXfhazwqbokjXYflajXYf\
lazwXfpkewXftcfXYYokewYfheewYftcjnqbeeewXfhajXXfhazwqbokjXYflajXYflazwXfpkewXftckoZcaazmqbo_mmqbo\
kjwZflummqZosewZYosewrflazwXfdazwZcaajnqdaajnqhluWnqhpkewqZocnYadieewXfhazXXfhazwqbo_mXXfdajnqdaa\
jnqhpsewrdeaznqdeaznqhdajwXfdazwqZoczmqfdajwXfxmkXXeZWjnqdmWnmqZosewaYosewrflajYaYokewYfpeewYftcz\
nqhdazmqhpWnmqbocnmqbokjYaaokjwXfpkewbiiWXYXfdajnqfaajnqhpsewaeaazmqbocnmqbokjwYftcXnqdocXnqdokzm\
qfdazmqhpkewqZoczmqfdazZz10$5$0$7$4$6(4/YWYatWntZelWnWgpceXz16$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1\
#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$X3$rv1#5#4#3#2$rV#5#4#3#2#1(5#0(6$c3$rv1#5#4#3#2$rV#5#4#3#2#1\
(5#0(6$he1#5#4#3$yz1#5#4#3#2$rV#5#4#3#2#1(5#0(6(4(2(2/XWWm70$5$0$7$4$6(4/aWYcmjXrZiejwvbmejXWhZlu\
XsfqkuXsXsckXXeZWzXWx30$U/cWYaeWwYftkewrfcemWqbokzmqhZ~WXagmkewYfpeXwYftcjnqbmeXwXfhajYbehazwqbok\
jwXfhmWXqbosWXqbokjwXfpqWXYehazwXftczmqfdajZwZWWjnqfieXZqZosewbimsewrfhazXbimkewYftmXwYftcjnqhpke\
wZciWjnqdiWjnqhpkewYciuWwYftkewrfdajwXf~eF0$U/YWYokWwWYcWjwy11$1/$X3$cH$M$1$1$1$p8$1$hB(2#0$m1$1%\
1$q8%1(1(3(6(1$lR$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(1(2/ZWYqcmWrXgejwy10$5$0$7$4$6(4/cWYWtWmu\
ZmezYrjqkWYrlqsnwnfZWnwbgxejwWeq_nwcgdcjYbkusXXrhtcXmrv35$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/\
$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$bq1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2(2/ZWWYdW\
XrdqsmWZgtsWmrv32$j1/$i8#0(1/$u6#1#0(2/XWWWajU0$5$0$7$4$6(4/YWWokWxWWokWxy10$l1/eWYeWzmqrpeeycWYd\
YmubwezaqrWtuYrpmcpbqnhynwfetX_mmbm_nxcgdaiXe~yknwnfdaiXe~ycnwqXhewdmbWzpxZgdczmmbWzpxYgpkeuYm_vz\
WrZpkeuYm_vjWrfdaiXe~yczmiw30$l1/eWYmkewYopeeycWYdYmubsezaqrWtuYrnmcZyYnqsYwjumc_mmbm_nxcgdaiXe~y\
knwqZYsWqlkpezuqXhuvdmbWzpxZgdczmmbWzpxYgdczmmbWzpxXgdczmmbWzpxWgpkeuYm_vjwXvq70$U/aWYeWjXZgpckXY\
cms_WnZYsWqlkZejwmbyyZuYm_vjYrfpenwqZYsWqlkp_WX_10$l1/bWYeeewsnhWnybeusnyYYmcWwXfluXV0$l1/bWWYtmX\
wfqekmdo~eXxeopeeuYm_vzXrfdaiXe~ysmwqXhuvdmbWzpxXgpkeuYm_vjWrfdaiXe~yczYfy30$l1/ZWWYtmXwZWWzmqdaa\
jXqfq70$l1/aWWYlWXuboezXqhWtmWnfZeiwcasejU0$U/ZWYocuWrZmckXZsdWXXvZYsWqlkhezmmbWzpxXgpkeuYm_vjWrf\
daiXe~ycjmWz30$U/ZWWYtmXxZWyWzbcaleuYm_vzXrZYsWqlkhejwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$U/YWYWW\
jyWYhWeU0$U/YWWYdmuYYeWjU0$l1/ZWYokWwYmZqmyXWmkewYeu70$l1/bWYemzmsnleewaetW_YYqhemuqXmkewdeu70$l1\
/bWYokWwYmhWXzbWY~nXsZwsnyWhadnuZehemwqdaejwXWqczmqlanF0$l1/ZWYukexYoZeewXaukexZw30$5$0$7$4$6(4/c\
WYqsmXagtkjWbghuWYrhtsjWXghezXrfqcWXrdqcnwbgxcF0$5$0$7$4$6(4/cWYeuWxagqkzwrZeejWrfqknwXWqcnwbglej\
xy10$U/aWYW~mWqfeWjyXYZWjYbu30$l1/beXqkWnqhhezXYgdtmXrZemewrdqkkncgteiYrpdquxYgdWzmYlZejwXf~WnYrf\
lymwaaokzYrZt70$l1/ZWYaazuqbetmmqZadXmuZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$g2$3$q3$p3(3\
/bWYeumwqntmmuZeqcjyXWacjXYdqsjZy10$g2$3$q3$p3(3/bWYeumwnfZlXXndmezuqndWmuqbeymwsjm70$l1/bWYemjyZ\
YocXwbmtmWzYYacjWqZo_XYz10$l1/bWYokWwYmhWXzbWY~nXsjaduYvfa_WwYYqczXXgpkWWrfdazZfw30$l1/XYXalWmuZY\
sWe~kdezmmbWwtxWgpkeuYm_vjwWXw70$l1/YWWgduWvZYsWqlkdejuYo_XiXe~ycmwqZYsWqlkp_muYcusF0$l1/YWXeduWv\
ZYsWqlkdejuYk_XiXe~ycmwqZYsWqlkp_muYcusF0$U/YWYmcWyWaWaF0$U/aWYelmXqfWlWWnfdazYZemsF0$U/aWYeWjzac\
mkWyXWmkewbcu70$l1/ZWYadmmqZiWjXZet70$l1/ZWYmsmWqpZeewXcq70$l1/ZWYokyWqbelmmqbadXmuZYsWqlkhezmmbW\
zpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$l1/XWWYlmmuZacWwWZo70$l1/XWYYlWmuZacWwXXo70$5$0$7$4$6(4/ZWYaqjXpb\
eyjwuZkuiXYlxsWzXYZWjmYy30$l1/bWYeeewsnhWXzbeukexcoheWwWedazXdy30$l1/bWWYtmXwfqmkmdo~eXxXjZfkYXXh\
WwdtdqczmmbWzpxYgpciXd~WsWqlkdejwXXhWwdtXqczmmbWzpxqhanF0$U/ZWYelWXvdmm_mmbWzpxYgZsmplWhWwdtZqcjW\
qZYsWqlkp_mmqhu70$U/ZWYetmWvdmm_mmbWzpxYgdaiXe~ykmwqXmkeuYm_vjwaYokXV0$U/YWYaajwWYcWjwy10$l1/bWYd\
eiwYcqcnwvXaazXagtezuYYmkF0$l1/ZWYmsWwWpZeewZYmsWwWx30$l1/bWYqsmwndmWzyWYoknuaYpkWXrdqkF0$l1/ZWYm\
sWwWpZeewYcmkWwWx30$l1/eWYYtmXqfetnmunaakndgpWjbheZteZrpm_YyYnq_YwjmdaiXe~ysnwnZYsWwdktejwXXhWwdt\
fqczmmbWzpxZgpkeuYm_vjXrfdaiXe~ykmwnfdaiXe~ycmwnfdaiXe~ycjmWz30$l1/eWYYtmXaedtnmunaaknbgpWjbheZtu\
Zrpm_YyYpq_YwjmdaiXe~ysnwXXhWzZthqczmmbWzpxagdczmmbWzpxZgdczmmbWzpxYgdczmmbWzpxXgpkeuYm_vjWrfdaiX\
e~ycjmWz30$U/YWYmkWyWYWaF0$l1/YWacezmqnZeinYgdazWy10$l1/ZWYmsWyWbalWWqZosWYz10$l1/bWYaajXsnlWXwbm\
tmWzYYacjWqZo_XYz10$l1/bWYmsWyYeelXmulaazXsjaduYvfa_WwYYqcjWXgp_mWrfdazZfw30$l1/ZWYokWxYoZeewXYos\
WxZw30$5$0$7$4$6(4/YmbqhWmWitkmmmbmiWWrjxczmWeZbmwsZucjmy10$l1/aWYdmjXqdmceyaYuceyXYZWzXau30$U/ZW\
Ye~mWrZm_WXrbms_WWehajYYghWjXqfiezXqdmsF0$U/ZWYa~mWrZm_WXrbmk_WWedajYYghWjXqfiezXqdm_V0$U/XWYYlWm\
uZWeiwWZo70$l1/bWYemjyYealnmqfusnyYYmcWwXfluXV0$l1/ZWWYtmXvZWWzmqdeWjYz10$l1/bWWYtmXvhie_YXfxmzZv\
deWzWqXmkewamu70$5$0$7$4$6(4/bWYcmzwWgZW_WpbiW_XXhqkzmuZgyjXrZgyzWrZpkentXqezwqZgyzWagpejZrhpkent\
XiezXrfqkzuqlaknwYldiyXrZdynwaYwezwqZomzwakqkuurjtejxYlp70$5$0$7$4$6(4/bmZWayWrWqkzWrZhekYboZkWmm\
ZqomwrdqcyWWXdebXrhhizmtnheWwWexeXxdWhWmgZgpkF0$l1/bWYdmjXqdmcfYrZllWmXohmXzakedeZvXYf_mmbWq~xbgd\
aiXm_zcnwqdYsWm_llejwXXhWe~tbqczmmbWq~xXgpkeuYWw~jWrfdaiXe~ycjmWz30$l1/baXqkmuYilWjYqtdWeXvdemkmb\
o~WXzfgeleuYWw~zYrdYsWm_lpejwXXhWqltdqczmmbWq~xYgpkeuYWw~zWrfdaiXWz~cmwqZYsWqlkpcem_10$l1/aWYaajz\
YWYdnYXfhtnmqdqWzyXXhWwdtdqkeuYm_vjXrfdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$U/ZWWYtmXXfhdnmqbiWzyXX\
hWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$U/XWYYlWmuZacWwXXo70$l1/bWYemjyZemkXybaetmWnfZWzmqlmm\
F0$l1/bWYmsWyYeelXmulimjZvXsekYndmsmWrflemwqZWejwXf~eYV0$U/XWWklmmXsZeeuYWzxzWrZYsWe~kZejwXXhWwdt\
fZaeV0$5$0$7$4$6(4/YWYedWmXYheix_10$l1/ZWchuuWpbqcjnYbismwYbqcjnYgdejxXihimvYgpkzmqnZemvYcguiXrfh\
quXpbqsuXrfhymwYgxsWxYbismwqhdajU0$U/dWacejzZeWlnmubkejZqlisWyahqkYwechW_mmbm_nxaglWjuYo_XiXe~ysm\
wqZYsWqlkdezuqZYsWqlkZejwhedaiXe~ysowqZYsWqlkp_nbz10$U/dYXqkmyZeWtnZujaakoagZXjbpbWteZrnm_ovYmdai\
XqlyknwaedaiXe~y_mwqXhuvdmbWzpxYgpkeuYm_vzWrZpkeuYm_vjWrfZsmplWhWwdttqczmmbWzpxqnifF0$U/ZWYWtWmuZ\
WWjYqZosWYz10$U/dWacezmqrlWXyckWdomuboezZqrisWyajqkYwhchW_mmbm_nxbgdaiXe~ycnwnfdaiXe~y_mwnfZsmplW\
hWwdtbqczmmbWzpxXgdczmmbWzpxWgpciXd~WsWqlkZfjwXXhWwdtflXoU0$U/dYXqkewXolWXybYYdvXrhm_nvYmhinwfeZv\
iXuZYsWwdkpezmmbWzpxZgpciXf~WsWqlkhejwXXhWwdtZqkiwXXhWwdtXqczbqZYsWqlkhfjwXXhWwdtfZvoU0$U/ZWYYtmW\
ufaakXXeZeiwagm70$U/kWYeWzmqrpeXwcchWkafmlXZykYYdqdu~aakdWnpaowketviXufgfzeqhjsmvYmpapwre~wiXpbWt\
phpbisWymojsmvYmdaiXqlycpwXXhWqlttqczmmbWwtxggpkeuYWzxzarZpkeuYWzxjarZpkeuYWzxzZrZpciXl_XsWe~kxej\
wXXhWqlthqczmmbWwtxagdczmmbWwtxZgpkeuYWzxjXrfdaiXm_zkmwnfdaiXm_zcmwnfdaiXe~ycjhWx30$U/jWYmkewYope\
XwcchWkafmlfeyjuWdpmufwejcqXjsmvYmpaowmehwiXpbWdfbrfnkpvYmpvqvYchWkdrchuiXuZYsWwdkhfzmmbWwtxfgdcz\
mmbWwtxegpkeuYWzxzZrfdaiXm_zsnwqXheqlmbWwtxbgpkeuYWzxjYrZpkeuYWzxzXrZpkeuYWzxjXrfdaiXm_zkmwqZYsWe\
~kZejwXXhWqltlrczmmbWzpxqbXiF0$U/kWYeWzmqrpeXwcchWkafmlXZykYYdqdu~aakdXnpaowketviXufgfzeqhjsmvYmp\
apwre~wiXpbWtphpbisWymojsmvYmdaiXwdycpwXXhWwdttqczmmbWzpxggpkeuYm_vzarZpkeuYm_vjarZpkeuYm_vzZrZpc\
iXd~WsWqlkxejwXXhWwdthqczmmbWzpxagdczmmbWzpxZgpkeuYm_vjXrfdaiXe~ykmwnfdaiXe~ycmwnfdaiXe~ycjhWx30$\
U/kWYmkewYopeXwcchWkafmlXZykYYdqdu~aakdXnpaowmepwiXpbWdfbrfnsrvYchWkoigZYzdpbWtphpbisWymojsmvYmda\
iXktycpwXXhWktttqkiwXXhWkttrqkiwXXhWkttpqczmmbWtxxegpkeuYmxzzZrfZsmykXhWkttjqczmmbWtxxbgdczmmbWtx\
xagdczmmbWtxxZgdczmmbWtxxYgpkeuYmxzzWrfdaiXuz_cmwqZYsWqlkpsbmz10$l1/ZWYeezmYgpskWXfdmmXrdmsF0$l1/\
ZWYeejXqrZeewXaiezmZgpsF0$U/YWWaWjyWYhWeU0$l1/aWYaajyXcaajYsnpeXzWfaleuYm_vzXrZdaiXe~ysmwqZYsWqlk\
dejwXXhWwdtXqczmmbWzpxqXYqF0$l1/bWYemjyYeelXYsjatmWqXmkewZku70$l1/bWWYtmXvfqmkmdo~eXxeopeeuYm_vzX\
rfdaiXe~ysmwqXhuvdmbWzpxXgpkeuYm_vjWrfdaiXe~yczYfy30$5$0$7$4$6(4/ZWYateXrdalWWqbmeiwZYt70$5$0$7$4\
$6(4/bWYeejyaaqejyXiqcWYrZpsWZrhmejU0$l1/aWWYtWnZgpmjzYcqWjnagxc_mmbWzpxYgdkeuYm_vzWrfdaiXe~ycmwq\
ZYsWqlkpcem_10$l1/aWWYteXrducXzYgmWjnZgxc_mmbWzpxYgdaiXe~ykmwqZYsWqlkZezuqZYsWqlkpcem_10$l1/ZWYe~\
WXXiZdXmuZYsWqlkhezmmbWzpxXgdczmmbWzpxWgpkeuYm_vjwWXw70$U/cWYmsmXqntWnmqn~ummqnhemuqXm_WaqhyWjU0$\
U/cWYmsmXqntWnmqn~mmmqnhemuqXmcYYqhyWjU0$l1/YWXaezyWZa~WmxXeeWWrfdazXWx30$l1/YWXaezyWbatWmxXeeWWr\
fdajYWx30$5$0$7$4$6(4/bWYWdmWZeakzYrjhuWYrZtejxy10$5$0$7$4$6(4/aWYeeywZgpcmWYgd_mwqv30$5$0$7$4$6(\
4/aWWYdmWYcqkiYrjZqmXrZpejxy10$5$0$7$4$6(4/ZWXaezuYgxcmWrZhezuy10$5$0$7$4$6(4/bWYeumwnfqcjyWYiWnw\
nhqsjXZeqkyYrflWnwnhqsjU0$5$0$7$4$6(4/aWYeezuZgpkWXrZlejxWu30$U/dWYeezXrfqckXZgpezYrjyejyXWmsmZeg\
p70$U/kWYqsmwZgpenwcg~ejafghfzbrhZlpagglfjcrn~nnZrnqkowubaWqwnfZuowigtfjdrZp_WYrhqsnwm_qcF0$U/hWY\
eejyaguejyeoefjyYuqkpwgg~ezbrnqkWcrxqkowZgpcWcrxq_mwdgZfjwiwqkowZgxejcggpezZrxifzYrnqkjU0$5$0$7$4\
$6(4/fWYeezyaaqezydYYlYZeeZ~YYfeZlZcheZlXYqbkejwYedWjWqzyWowdqqczmXfpkF0$5$0$7$4$6(4/dWchemvYehqm\
vYcisWwrntuiXcchWjndchWnvYetc_WWYpsmvYiisWxZchunvYipseYpbWviXshp70$U/ZWcpemvaehuiXpbWdmWpbisWXpbi\
sWwZchuiXy10$U/iWYeWzmqrpeXydchuiXechuiXqpismvYmlXZykYYdqdu~aa_bWnpaowhe~viXpbWdfbrZnspvYchWkoigt\
YjepbisWyXXhWzZtrqkeuYWzxzarfdaiXm_zcowqZYsWe~k~ezuqZYsWe~kxezuqZYsWe~ktezuqXhuplmbWwtxagpkeuYWzx\
zXrfdaiXm_zsmwnfdaiXm_zkmwqZYsWe~kZejwXXhWwdtfpYuU0$U/hWYmkewYopuiXpbquiXpbmsnvYchWkafmlfeyjuWdpm\
ufwejcqpismvYmpaowmelviXpbWdfbrbnkpvYchW_mmbm_nxegdaiXm_z_nwnfdaiXm_zsnwqZYsWe~ktejwXXhWqltfqcjuY\
YzZiXm_z_mwqZYsWe~khezuqZYsWe~kdezuqZYsWe~kZejwXXhWqltdrczmmbWzpxqXXiF0$U/iWYeWzmqrpeXydchuiXechu\
iXqpismvYmlXZykYYdqdu~aa_bXnpaowhe~viXpbWdfbrZnspvYchWkoigtYjepbisWyXXhm_XtrqkeuYm_vzarfdaiXe~yco\
wqZYsWqlk~ezuqZYsWqlkxezuqZYsWqlktezuqXhuvdmbWzpxagpkeuYm_vzXrfdaiXe~ysmwnfdaiXe~ykmwqZYsWqlkZejw\
XXhWwdtfpYuU0$U/iWYmkewYopeXydchuiXechuiXqpismvYmlXZykYYdqdu~aa_bXnpaowmetviXpbWdfbrfn_pvYchWkoig\
tXzepbisWyXXhmxbtrqkeuYmxzzarZpkeuYmxzjarZpkeuYmxzzZrfdaiXuz_snwqZYsWykltejwmbathuYmxzjYrfdaiXuz_\
_mwnfdaiXuz_smwnfdaiXuz_kmwnfdaiXuz_cmwqZYsWqlkpcbmz10$5$h1$c5$q5$r5(4/ZWYWdeXvfeWkXnZmcmuqXseF0$\
l1/YWWYtmWwXke_mmbWzpxYgdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$5$0$7$4$6(4/XWYskezWYaqF0$5$0$7$4$6(4\
/ZWYeejyXYgdnmubakWwWeqkiwaYskeV2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/ZWYqsWyWYleWXrv30$l1/XWYglenXgxceyX\
XhWzZtZqkeuYm_vjWrfdaiXe~ycjmWz30$l1/XXXalenXgxceyXXhWzZtZqkeuYm_vjWrZpkeuYm_vjwWXw70$5$0$7$4$6(4\
/aWYeuWxrrZmWYrZmsmXrz30$l1/XWYgduWwXhewdmbWzpxXgZsme~WhWwdtXqczmmbWzpxqdgeF0$l1/XWagluWwZYsWqlkd\
ejuYo_XiXe~ycmwqZYsWqlkp_eXz10$l1/XYXeduWwXhewdmbWwtxXgZsmplWhWqltXqczmmbWzpxqdgeF0$l1/ZWchuewXaq\
ckmYYwkWxYYwkWwrplymyYYdWjnWgpsewagqcXYrz30$5$0$7$4$6(4/YWXelmvZYatmvbaadnXuXhuzXmbmbnxZgdqvxYgpk\
euYecuzWrfdaiXaZycWYrfqcnwagtczmmbmimxWgqknwbgtezwqZYsWoXkZWnwagpezYrhpkeuYecujWagtezYrhqkjwXXhWv\
WtXmejYrhqknwrfZaXYpduyjxbctWiXaZysjV0$X3$y1$Wq3$y1$yd4(2(2/YWYWdmuYYm73$j1/$i8#0(1/$XK#1$e3#1$p7\
#1#0(2(2(2/$u6$s9#2$y9#2#2$A#2$W2#2#1(2(2$u8#2$A#2$W2#2#1(2(2(2$~7#2$A#2$W2#2#1(2(2(2(5$bA#2$W2#2\
#1(2(2#0(4$_X2#2#1#0(3(2/XWWm70$X3$y1$Wq3$y1$yd4(2(2/ZWYWlmXuZacWwZem70$X3$y1$Wq3$y1$yd4(2(2/ZWYW\
tmXuZWWjXau30$5$0$7$4$6(4/XaXqceyXf_cmwXWs70$5$0$7$4$6(4/YWWluWxYWlWakYkZtmWuZWWzXmdimjXmdWYdXtv3\
0$5$0$7$4$6(4/XWksyjyWYyivxy10$5$0$7$4$6(4/YWWhmucmbakoxubaW_WWelWiXYxWsmufkp70$5$0$7$4$6(4/aWYee\
zyWde~mpblZtnnblZ~votdqkeuXozsmwqlsyjXXgtcjWagdcjnaiukzZagt70$5$0$7$4$6(4/ZWecejyYXiezwnnkejXrbke\
zWrv30$5$0$7$4$6(4/YWXatmpblZ~votZqkWWrZpcuXYgt70$5$0$7$4$6(4/aWYatWmvfWakXXeZmnwnflmnYrx30$5$0$7\
$4$6(4/ZWecejyeXiezwnXdWuXrbqcwXrZqcF0$5$0$7$4$6(4/YmZmYmyYksyjydr_kmwXXdWwxXWqkjwmZqYyWelZmmwrZp\
ciXpaezjwWdemuxXb_czw_10$5$0$7$4$6(4/ZWYa~mpblZ~votZqcWXrfZumwnfpmmwacqkF0$5$0$7$4$6(4/bWYeyjXqph\
WnycksyjybYgyzydh__mwdr_smwqZgyzWrZp_votXqczWagpkentZyezwnfZXnwekeyzmYlpkzU0$5$0$7$4$6(4/bWsgzjyY\
cmezyagqsnyYYdWjWqtgzjwakiWzU0$5$0$7$4$6(4/aWYeeewrbokkuXeje_Xdh_ckZZh_c_nbllejomZaxjXrflaiXaZysm\
WrhdcjuX_ZsWoXkdmnwrfZWnwqXdeduXozczZagxeF0$5$0$7$4$6(4/eWYa~WnagpcvYrfxekaXbmWjnbgpcfZrftkkbfolm\
WwXeZWzbbomkF0$5$0$7$4$6(4/ZWYadiXrYeezXvbWkmmmZe_jymZirmwXb_kmwqXdugWrZpciXnhWkWvtfZkmgagmsuxz10\
$5$0$7$4$6(4/bmbqgWWrZa~mWvfWkmmmZe_jycsgzjyegqcnYqb_cnZqfmcjxWpdXyXZibWyXmufujymbi~XuaucnvXthqci\
XfgW_WwheycnwqXheoYmdm_YYtdqkiwmbmiWuZcjomxYgpciXaZW_mfpaykmwqXhWvWmdiwaXtXyezwnfdaiXe~ycjmWz30$5\
$0$7$4$6(4/YWogyjyYds_iXYbq_iXvncejWqbeyyXrbkezvYw30$5$0$7$4$6(4/XWogyjyeXqkiuXeocuWYdlejV0$5$0$7\
$4$6(4/fXb_cWzYcalnrglZlnpglZdomurifYwubg_nurxq_nuu~iaowqbsfjxWphynwZjqczYnflanwqbkezuqbgezuqbcez\
uqXmcanfgpcvmeidfixYbdfywlgxsuxja_szwqtq70$5$0$7$4$6(4/XWWYlmqYlZleuZevemxXgdayXqiaujWrZpkeuYm_vj\
wWXw70$5$0$7$4$6(4/XWkYkWqtnZeymYlduiXrfZkmtmZWzjwWZcWzWpbeyjwz10$5$0$7$4$6(4/XWkYkWqtnZeypmZWzjw\
WZq70$5$0$7$4$6(4/ZWkgzjyYeYdnpmZWzjyYY~ayWeldejwWeqcjYbglWF0$5$0$7$4$6(4/XWkYkWqtnZkWqdlZezumdiz\
komdWXhYtZaezvYgpciXdbWsWeXkdemwXglsmwqZYkWetZaezWrZq_iXrfZsWmdWdeyxWYqkzuqXhWmxmbygnxWYqkmwrZpci\
XmmZsmmblZemwXgdezwnftamWrZqkmwXgtkiwXb_cmWrZqkmwXgdezWrhdcjnXZmkmvYa_czvaw30$5$0$7$4$6(4/YWYatmp\
glZlWWqdgzjwYYs70$5$0$7$4$6(4/dWYYtWnXlZlWYrbq_mwbgdkWYrjq_nwegpkWYrdqknwnfZWnwbgdcjYYiq_nweghuiX\
Zgtejxrfuunweghinwshp70$5$0$7$4$6(4/ZWWluWhXWlWakYkZteWYgtsuWYglmzwYXluWhXWlWakYkhezXshp70$5$0$7$\
4$6(4/dWcpemwYcqyzwch_kzvYotuWydgqyjyfisyjyZYYkmitbefjbrjq_nwdgtkiwXmqcowfghfjbrZpkeuXozcWbrjqsnw\
dg~ezwnfdayWvkhWowgghfzZrlqkzuqZsyzWegZfjbrrq_nwrZpsfuYwdujWcgxezZrlqkzuqficnYrnafjbrdheF0$5$0$7$\
4$6(4/XWWdeeuYWvujyWWhuxYmbWonxqXceymqx30$5$0$7$4$6(4/XWWdeeuYWvujyeXqciXnaXkWvtZismwqXhenvmZe_zW\
XglsmwqXhurgmZe_zWXgdezvYgpkmWrZqkmwpbmcyWuXaezWrhpcyWuXaezWrZqkmwrfZbmWrZqkmwXgdezWrhpcyWnWdmyxq\
XceymqdZnF0$5$0$7$4$6(4/XWWdeeuYWvujymbWvWuXY_cmwmjqeefjfgWyYofonuXtZaezvYgpciXtgXkWvtZaezWrdhejw\
XYqkmwXglsWwmdWWaZmbaeqxWYqkzuqXpWmtzkW_mmnnycmWrZqkjwmhWmh_qYWcnWYZoujWXgdezWrhdcjuXmZemwXgdezWr\
hpcgWXgdezWrZqkmwXgtcjnoZakewpnq70$5$0$7$4$6(4/bWYa~WuXYYsWeckZlXuXYYkWvtnlunuuhWrnurjZikYedqkiwY\
edeiwWeZfoU

AEMeasurable.coe_nnreal_ennreal 1 s1$ujC/
AEMeasurable.ennreal_ofReal 1 y1$xp4/
AEMeasurable.exists_ae_eq_range_subset 4 sE#0/b9$x1.hL.iK!XM!xN(4/z6$x1.hU.XU!sU#0(4/4!wU/
AEMeasurable.prodMk 1 y5$oo8#A#9#8#7#6#5.m3!o5!x5(9/
AbsoluteValue.IsEquiv.eq_one_iff 2 W6$Zi2#A#8#9#7#6#5#3#2(8/6$Zi2#A#8#9#7#6#4#3#2(8/
AbsoluteValue.IsEquiv.log_div_log_eq_log_div_log 32 qf1$x1.~e1.Zf1!mf1#2(4/0&q_3.ba1.qa1.ea1.na1!\
qf1(5/0$Y1.qb1.nb1!hd1!rf1(4/jU&c9.Xn1#7(2/z5&c9.rp1#6(2/n5$k2.po2.Xp2!ip2!np2(4/X4$nt1$0.rn2._s2\
.hq2.tW1#1$mm5#2(1(7/0$x1.vn2._n2!rp2!st2(4/2&n_3.gk2.Zn2.vl2.~k2.bm2.rk2!vm2!ll2!tt2(9/0$x1.le2.\
oe2!ck2!wt2(4/0$Y1.ur1.pr1!de2!xt2(4/2&os2.ll1.yk1$G$0$P._k1(3!km1!_t2(5/g8&c9.sv2#4(2/p5&c9.ov2#\
3(2/o4$xh2$0.fe3._s2.hq2.tW1#0$mm5#2(1(7/0$x1.ge3.ke3!ye3!ng3(4/2&_u8.ec3.Zn2.de3.jc3.bm2.bc3!pd3\
!yc3!og3(9/0$x1.rW3.uW3!Xc3!rg3(4/0$Y1.yw2.uw2!jW3!sg3(4/2&zu8.gu2.au2$G$0$P.cu2(3!su2!vg3(5/Y3$W\
n3$0$e1.yi3.Zj3!xj3#3(6/d7&uP$l4$G$0$P.Zm3(3(1.op3.to3!ar3!Xr3(5/F&uP$l4$G$0$P.qp3(3(1.rp3.xo3!qr\
3!or3(5/K$jW1$0.yo3.sp3.Zp3!as3#2(6/b2&~u8.Zm3#0(2/2$Y1.Zt3.ft3$dg6$0.ok1$e1!~c1.Xt3!~t3(6!nu3(4/\
0&do1.~l3$G$0$iL$0.pk1(2.Xt3(3!Zo3!pu3(4/m5&uP$l4$G$0$P.rw3(3(1.~y3.ty3!a_3!Y_3(5/F&uP$l4$G$0$P.X\
z3(3(1.Yz3.wy3!q_3!o_3(5/~1&~u8.rw3#0(2/2$Y1.q~3.v~3$dg6$0.ok1$e1!~c1.o~3!eW4(6!sW4(4/0&do1.nw3$G\
$0$iL$0.pk1(2.o~3(3!xx3!uW4(4/
AbsoluteValue.IsEquiv.lt_one_iff 2 d6$Zi2#A#8#9#7#6#5#3#2(8/6$Zi2#A#8#9#7#6#4#3#2(8/
AbsoluteValue.IsEquiv.one_lt_iff 2 k6$Zi2#A#8#9#7#6#5#3#2(8/A$Zi2#A#8#9#7#6#4#3#2(8/
AbsoluteValue.IsNontrivial.exists_abv_gt_one 1 rL$by4#C#A#9#D.gK.rJ$ah4#C.yH.kH#D$mp4#D.gK(2#6(6#\
4(8/
AbsoluteValue.IsNontrivial.exists_abv_lt_one 2 mJ$by4#A#8#7#B.oG.qH$ah4#A.jF.ZF#B$mp4#B.oG(2#4(6#\
2(8/w1$~m3#A.xF.sH.fG.bF!mJ!gL(7/
AbsoluteValue.comp._proof_2 1 u3$fo3#9#7#6#5(4/
AbsoluteValue.comp._proof_3 1 _4$fo3#A#8#7#6(4/
AbsoluteValue.comp._proof_4 2 X7$fo3#A#8#7#6(4/m1$XX4#8#A.~1.Y2#2#1#0(7/
AbsoluteValue.isEquiv_iff_exists_rpow_eq 12 Yj1&ix1.nF$G$0$P.qF(3(2/t2&jx1.nF$G$0$P.qF(3!ul1(3/G&\
hx1.XG$a1$0$0$0.p2.zF$E$0$0$0.Zt1.wD$G$0$P.zD(3(6(6$a1$0$0$0.p2.mG$E$0$0$0.Zt1.wD$G$0$P.zD(3(6(6!\
am1!yH!Wm1(6/h3&kx1.bn1$a1$0$0$0.p2.vm1$E$0$0$0.Zt1.nF$G$0$P.qF(3(6(6$a1$0$0$0.p2.Xn1$E$0$0$0.Zt1\
.nF$G$0$P.qF(3(6(6#0!lp1!ip1(6/W7&_2.Yu1.pv1.bn1!_v1!ow1(5/1&_2.Ws1.xs1.bn1!wt1!vw1(5/q1&8/u2&lx1\
.i_1.yz1.wz1!~_1!Z~1!y_1(6/u2$kA.qW2!yX2(2/L!oY2/L#2/7&mx1.WW2.u8._y1!zY2!mZ2!xY2(6/
AbsoluteValue.isEquiv_iff_lt_one_iff 8 aF$XdA#A#8(2/V#0/e1$Y1$i1#A.zA.hC(3.kQ$zi6#B#A.aA.fA.u9#5#\
2(7!wF(4/WA$u_2#B#A.aA.fA.u9#6#2!dR(8/m3$u_2#B#A.aA.fA.u9#5#2!dR(8/_3$t_2#B#A.aA.fA.u9#6#1.yV(8/w\
2$t_2#B#A.aA.fA.u9#5#1.yV(8/D$Y1.xI.iI!hJ!cc1(4/
AbsoluteValue.isEquiv_of_lt_one_imp 11 dZ1$u_2#I#H.gP.lP._O#C#6!WZ1(8/t7$t_2#I#H.gP.lP._O#C#3.ie1\
(8/x1$t_2#I#H.gP.lP._O#D#3.ie1(8/e3$u_2#I#H.gP.lP._O#D#6#5(8/W2$Y1$WJ#H.WP$YY1#H#H#H.nU.yh1.ck1(6\
.nh1(4$WJ#H.WP.yh1$YY1#H#H#H.nU.nh1.bk1(6(4$Yf6#H.iU._O!xW1.nh1.yh1.bk1!cm1(8!ao1(4/2$cf4#H.ch1.~\
h1.nh1.WP!xi1!do1(7/1$Xn3#H.qR$j6.nP#I.qP.wP#C.yf1(6.ke1.WP!fo1!~g1(7/2$x1$WJ#H.WP$YY1#H#H#H.nU.z\
P$fa3#H.XV.pQ(3(6.qR(4$WJ#H.WP.zP$YY1#H#H#H.nU.qR.pQ(6(4$Yf6#H.iU._O!xW1.qR.zP.pQ!fZ1(8!io1(4/0$d\
f4#H.zP.sR.pQ.WP!jo1!vT(7/Y4$qpC#I.lS.wr1.jT!ms1(5/1$We6#I#F.wq1.oi1!os1(5/
AbsoluteValue.map_neg 2 Y8$Y1$i1#9.l5.X7(3$i1#9#1.X7(3$jnC#9.g5#1(3#0(4/dC$al6#8.xH(2/
AbsoluteValue.map_units_int_smul 2 _E$wf6$2#9$~r1.f9.gD#1(6/r1$~i6#9#8#6.X4!rF#7#3!mG#1(9/
AbsoluteValue.monoidWithZeroHomClass 1 x4$cj6#7#6#5#4#3(5/
AbsoluteValue.nonpos_iff 2 s6$p4.n5$bj6#6#5#4#3#2#1#0(7(2/C$Y1.r2$r1.q2.Y2(2$pH.Y2.q2(2$i3.q2.Y2!\
z6(3(4/
AbsoluteValue.not_isNontrivial_iff 1 v7$i3.j4.W3!n7(3/
AbsoluteValue.sub_le 2 i6$la2#7.x2.~2.e4.Z3.i4!Z6!h6(8/j2$xW4#8.s6._2.d4.Y3.h4!Y6!g6(8/
AbsoluteValue.sum_le 1 g4$Yj6#8#7#6#5#4#2(6/
AbsoluteValue.toNormedRing._proof_3 1 u8&Xp5$dF.X1#5.a1.h1#3$y4#5#5#5.n4#0#2(6(6$dF.X1#5.a1.h1#3$\
y4#5#5#5.n4#0#1(6(6.r4.q2.b3.W3!t8!v5!y6!q6(A/
AbsoluteValue.toNormedRing._proof_6 1 m5!l5/
AbsoluteValue.trivial._proof_1 5 nA$p4.e8!fA(2/w2$rP#4.l3.r8!mB.a5(5/d6$p4.sH!jJ(2/K$ea1#5.q6.rE.\
ZI!bK(5/t2$q6.qL$rlC#9.kL.e6#6#3#2#1#0(8(2/
AbsoluteValue.trivial._proof_2 1 Y7$ZfC#4,p2F.p1,d3F,r2F,x3F,c2F$ef9#4,p2F,b2F(3$fxC#4,p2F,v3F,c2\
F;z6F(5(9/
AbsoluteValue.trivial._proof_3 2 a6$p4.h2#0(2/G$nT.o3.h2!b6#0(4/
AbsoluteValue.trivial._proof_5 4 nB$uU#6.o8.a5.q8.c5.t3.g4!cB(8/k8$uU#7.oH.dE.qH.fE.X7.k7!tJ(8/o6\
$p4.oO#0(2/v1$ij1#8#7#6#5(4/
Absorbs.exists_pos 1 kC&x4#2#1(2/
AbstractCompletion.isDenseInducing 1 n1$ze8#2.E#1.P.V!g1!m1(7/
AbstractCompletion.uniformContinuous_extension₂ 1 j7$Y1.W2.q2!k3!i7(4/
AddAction.mem_orbit_self 1 W4!t3/
AddAction.mem_orbit_symm 1 l4$tzB.O.t1.p1(3/
AddAction.orbit_vadd 1 X6$xw2#4.d2.f2!n2!W6(5/
AddCommGroup.intIsScalarTower 3 mS$eZA#9#7#1(3/f3$vnC#9#8#7#6#5.zA(6/z2$~uC#8._3.Y6#1(4/
AddCommGroup.toDistribLattice._proof_1 6 x6$at9#6.v3.h3#3.c4.~2.Z3(7/2!z6/~7$Y1.mB.hC!rC!zE(4/x1$\
Y1.oB.YF!iF!vG(4/1$be1#6#5.pA#1#0!_E!wG(7/0$x1.rA.a7!eB!yG(4/
AddCommGroup.toGrindIntModule._proof_1 1 j3!a3/
AddCommMonoid.nat_isScalarTower 2 fL$rg4#9.uD#3#1(4/x1$fh6#8.qC.yE#1(4/
AddCommMonoid.toGrindNatModule._proof_1 1 h6$rg4#3.Q#0#1(4/
AddCommute.add_nsmul 1 o2$q4$e~2#0(1#1#2$hh4#3$vq2#3$f4#3$x5#3#2(2(2(2#1#0(4$1$hx6$of1#5(1$Yc3#5#\
4(2#3#2#1#0(6^^^^^^/
AddCommute.add_nsmul._f 2 j8$sB#8.d7.q4$nt7#8.x2(2(4/q4$te1#8.z2.g9.ZC.i9.iC!zC!XD(8/
AddCommute.nsmul_left 1 a2$q4$e~2#0(1#1#2$hh4#3$vq2#3$f4#3$x5#3#2(2(2(2#1#0(4$1$jx6$of1#5(1$Yc3#5\
#4(2#3#2#1#0(6^^^^^^/
AddCommute.right_comm 1 j3$YA$Wp6#0(1#1#2$ih4#3$dj4#3#2(2#1#0(4#4$lx6$bz1#5(1$W_8#5#4(2#3#2#1#0(6\
^^^^^^/
AddCommute.symm 1 Y1$YA$bh4#0(1#1#2$ih4#3#2#1#0(4$ox6$bz1#4(1$bZ5#4#3(2#2#1#0(5^^^^^/
AddCon.addSubgroup_quotientAddGroupCon 1 X9!W9/
AddCon.ext' 1 l1$ck6#4#3#2#1#0(5/
AddCon.instCompleteLattice._proof_9 1 z4$j1$gc2#0(1#1#2#3#4$Yx2#5$YH$aV#5(1$z_3$aV#5(1$_3$aV#5(1$\
r2$aV#5(1$lO$aV#5(1$XD$aV#5(1$ni1$aV#5(1$bo2#5(1(2(2(2(2(2$ex1$aV#5(1$_3$aV#5(1$r2$aV#5(1$lO$aV#5\
(1$XD$aV#5(1$ni1$aV#5(1$bo2#5(1(2(2(2(2(2$rm4$aV#5(1$bo2#5(1(2(3(3(2#3#2(4$Yx2#6$YH$aV#6(1$z_3$aV\
#6(1$_3$aV#6(1$r2$aV#6(1$lO$aV#6(1$XD$aV#6(1$ni1$aV#6(1$bo2#6(1(2(2(2(2(2$ex1$aV#6(1$_3$aV#6(1$r2\
$aV#6(1$lO$aV#6(1$XD$aV#6(1$ni1$aV#6(1$bo2#6(1(2(2(2(2(2$rm4$aV#6(1$bo2#6(1(2(3(3(2#2#1(4$gy6$vL#\
7(1$Wf2#7#6(2#5#4#3#2#1#0(8^^^^^^^^/
AddCon.ker._proof_1 1 a7$sB#C.z2.x5!z6(4/
AddCon.lift._proof_3 2 Z9$tt1#8#7.x2.Y4#3#1#0(7/6!Z9/
AddCon.map_of_add_left_rel_zero 3 YG!xF/u4$Y1.jK.gK!tK#1(4/c1$x1.z3.k3!n4!XM(4/
AddEquiv.arrowCongr._proof_1 1 uB!lB/
AddEquiv.arrowCongr._proof_2 1 vB!mB/
AddEquiv.arrowCongr._proof_3 2 ~5$lo3.Y1#8#7#6#5.l1!w5#3.m3.q3(A/8!~5/
AddEquiv.distribSMul._proof_1 3 XB$kd2#9#8#7.e2.y5#2.f3(7/p4$kd2#9#8#7.e2.y5#2#1(7/2$kd2#9#8#7.e2\
.y5#2#0(7/
AddEquiv.instEquivLike._proof_1 1 m4$er4#7#6.i4.k4#1#0(6/
AddEquiv.linearEquiv._proof_2 1 a9!Y9/
AddEquiv.module._proof_1 3 xC$kd2#A#9#8.y9.q7.s3#0(7/b3$kd2#A#9#8.y9.q7#2#0(7/3$kd2#A#9#8.y9.q7#1\
#0(7/
AddEquiv.module._proof_2 3 aA$kd2#8#7#6.~5.v6.o3#0(7/z3$jk6#6#7.g6.X4.XE(5/9$r3.c4!aE(2/
AddEquiv.moduleIsTorsionFree 1 p4$se7.~2#7#6.s3.X4(5/
AddEquiv.piCongrRight._proof_3 1 x3$lo3.f1.b1.U.R.I.t1!s3.K.9.N(A/
AddEquiv.symm_map_add 1 ~2$ol6#5#6#3#4.y2#1#0(7/
AddEquiv.toIntLinearEquiv._proof_1 1 vD$cO#9#9$S^.h9#5#4#3(6/
AddEquiv.trans._proof_1 3 t6$lo3.t1#9#8#6#5.a2!o6#3#1#0(A/r1$sk6.W1#8#7#5#4.j1!e8#2.r3.t3(A/6!j8/
AddGroup.fg_iff_addMonoid_fg 4 p2$xk6#2#1#0(3/1$yl6#2.Q!q2(3/B$xl6#2.Q#0(3/1$vk6#2#1!Y3(3/
AddGroup.instFGInt 1 k3!b3/
AddGroupFilterBasis.cauchy_iff 4 pB$rlB.e1#5._1.p6.r5(5/cI$plB#7.u2,fNF#0#7#8$H#9,u2I,fNH#3$y4#9#\
9#9,qPH#0#1(6(5^^(5/f7!Zb1/c2!Yb1/
AddGroupFilterBasis.isTopologicalAddGroup 4 XD!WD/zN$qlB#9#9.j9.o9#0(5/_5!zg1/i6!gn1/
AddGroupFilterBasis.nhds_eq 2 aW1$bs4#G.lS.hT.bT!ZW1!oV(6/5$bs4#G.lS.bT.dT!fW1!aW1(6/
AddGroupNorm.funLike._proof_1 1 s3$a~2#4#3.o3.q3#0(5/
AddGroupNorm.toNormedAddGroup._proof_1 1 a4$kl6#5#4#3.u2#0(5/
AddGroupSeminorm.instMax._proof_1 3 k8&X7.k2.i2!a8!r5(4/0$kq2$0$ya1.i2.k2!k8(5/1&0.i2.z1!r5!l8(4/
AddGroupSeminorm.instMax._proof_3 2 k5&oa4.e3.o2.g3.q2.u1!e5!i5!i4(8/R&oa4.d5.o2.h5.q2.x1!b6!e6!t\
5(8/
AddGroupSeminorm.instZeroAddGroupSeminorm._proof_2 1 w2&nx1.o2(1/
AddGroupSeminorm.toSeminormedAddGroup._proof_8 3 ~I&jQ/I$Yo4.H.H$~X3$j1.H(2#4#4$~X3$j1#4(2.K.K$Ww\
4#4$~2|.K(2.O.O$vZ3$rn4.H#4.K(3.O(2#2#2$vZ3.H#2(2.Z2.i2$od4#4.Z2.i2!nJ(4(I/L&b7.j2.f2.a2!dK!pJ(5/
AddGroupSeminorm.toSeminormedAddGroup._proof_9 2 rN$Yo4.K.K$~X3$j1.K(2#5#5$~X3$j1#5(2.N.N$Ww4#5$~\
2|.N(2.R.R$vZ3$rn4.K#5.N(3.R(2#3#3$vZ3.K#3(2.c2.b3$od4#5.c2.b3!qN(4(I/T&Yp5.c3.p2.u2.d2!oO!sN(6/
AddGroupSeminormClass.toNonnegHomClass 1 j6$na4/
AddLECancellable.add_le_iff_nonpos_left 1 z4!s4/
AddLECancellable.add_tsub_assoc_of_le 2 j9$rl6#B#9#A#6#5.u7#3.y3#2!m8(A/6!l9/
AddLECancellable.lt_add_of_tsub_lt_left 3 X4!W4/i5$xdB#B.q6#4.b8$pl6#B.q6#9#8#7#4#5#3(8(5/F$x1.m4\
.e3$ek1.k4.Y3.d3!v5(4!z9(4/
AddLECancellable.lt_tsub_iff_left 1 Z5$oiC#8#3#2#1#6.k3#5#4(8/
AddLECancellable.tsub_add_eq_add_tsub 1 z6!s6/
AddLECancellable.tsub_eq_iff_eq_add_of_le 3 u6!n6/0$i5.s3.d5.o3!~5!u6(5/0$i5.X3.s3.o3!W5!v6(5/
AddLECancellable.tsub_le_tsub_iff_left 1 z8$ffC#B.h4.~2#8#3#4#5#0(8/
AddLECancellable.tsub_lt_iff_left 1 z8$td6#B#B.u2.u2#2.a3.s3#4$ql6#B#A#9#8#7#6#5#3#2#4#1#0(C;p5F(\
A/
AddLECancellable.tsub_lt_self 1 eC$x1.y9.~9!qA!dC(4/
AddLECancellable.tsub_right_inj 1 dA$bp2.x4.u4(2/
AddMonoidAlgebra.algHom_ext 3 kD$Ws5#E.W7#C#A.x8.a9#8#6(8/jA$qk4#I.vG#G#E.WH#C.fH#A#8#3#2(B/L$qk4\
#I.vG#G#E.WH#C.fH#A#7#3#2(B/
AddMonoidAlgebra.algHom_ext' 1 pD$Ws5#E.e9#C#A.l9.u9#6#5(8/
AddMonoidAlgebra.coeff_mapDomainAddEquiv 1 YB!vA/
AddMonoidAlgebra.coeff_mul_add_of_uniqueAdd 6 hH$bzA#7#8.kE(3/j4$xr7#7#8#7.d4.Z8.aI.sJ(7/k6$hn7#8\
#8.XO.r8#0(5/W6$uU#8.pM$Y5.rM$kd1.WN.cN!WY1(8/u5$rP#B.ZB.za1!Xd1.~a1(5/o1$ea1#B.ZB.za1.~a1!~e1(5/
AddMonoidAlgebra.coeff_mul_antidiag 9 aH$h7#9$vp7.~5#9.a6.cA.~5#1#0(1^(5.~A$zr7#8#9#8.a6.ZA.bA#0(\
7(4/a4$bc4.sH.cI.fI.oI#0(5/M$in7#9#9.z6.b7#0(5/T$bc4.sH.cJ.uJ#3#0(5/wA$rP#D.YT.sT#0.zT(5/x8$Xy2#E\
#F.cb1.jf1.of1(5/6$Xy2#E#F.cb1.qb1.tf1(5/I$bc4.wY1.gd1.xd1#6#3(5/l2$ea1#D.YT.sT.zT!fj1(5/
AddMonoidAlgebra.coeff_mul_apply_right 5 fM$uU#A.qB.WJ.sB.YJ.jE.m7!tK(8/q1$r_5#7#8.q3.Y4.d5(5/8$u\
U#8.YI.~M.jI.ZN.WH.zG!_N(8/M$rm3#8.eF.oG.zG.WH(5/w1$p4.hG$h7#9$n5#9#9#9$a7#9$nY2#9.d9(2(2.bG.fG(6\
.oP$rP#9.d9.bG#0.fG(5(4(2/
AddMonoidAlgebra.coeff_mul_single_add 2 f6$Xy2#8#9.l2.r2#0(5/c1$p4.z5!e7(2/
AddMonoidAlgebra.coeff_mul_single_eq_coeff_mul 9 kE!bE/E!rE/0!zE/g4$uU#B.k6.l4.m6.o4.lG.m5!fI(8/6\
!fJ/g9$r3.pQ!qS(2/y3$r3.oU!nW1(2/6$uu4#8#9#9.e1.d4.k1#1.p5!jT!_W1(A/G!fX1/
AddMonoidAlgebra.coeff_mul_single_zero 2 Z6$Xy2#6#7.Y2.e2#0(5/h1$r3.t5$x1$F$S.p5.s5(3.t5$eV.p5.s5\
(2!e7(4(2/
AddMonoidAlgebra.coeff_single_mul_apply 1 p7$r_5#7#8.x2.X3#0(5/
AddMonoidAlgebra.coeff_single_mul_eq_mul_coeff 9 sE!jE/8!uE/0!~E/k4$uU#B.k6.l4.m6.o4.mG.m5!lI(8/7\
!lJ/m9$r3.sQ!XT(2/n3$r3.~U!pW1(2/6$uu4#8#9#9.e1.d4.k1#1.p5!wT!WX1(A/G!hX1/
AddMonoidAlgebra.coeff_single_zero_mul 2 Z6$Xy2#6#7.Y2.e2#0(5/h1$r3.t5$x1$F$S.p5.s5(3.t5$eV.p5.s5\
(2!e7(4(2/
AddMonoidAlgebra.domCongr._proof_1 2 qH$ko3#9#8.hD.hA#2(5/G!yH/
AddMonoidAlgebra.erase_add_single 1 X7!u6/
AddMonoidAlgebra.erase_zero 2 ~6!v6/C!Z7/
AddMonoidAlgebra.ext_iff 1 o5$Y1$r1.N.h1(2$r1.h1.N(2$pH.N.h1(2$lm6#4#3#2#1#0(5(4/
AddMonoidAlgebra.instIsLeftCancelAddZeroOfIsCancelAddOfUniqueSums 3 tw1$vi4#U#T#S#P#N.Xp1.ep1(7/3\
$vi4#U#T#S#P#N.lq1.ep1(7/y4$w_1.Xo1.vo1.Xp1.lq1.ep1.ep1!n~1$rr3.Xo1.ep1(2(8/
AddMonoidAlgebra.isScalarTower_self 1 jO$p4.uK!bO(2/
AddMonoidAlgebra.mapAddEquiv._proof_1 3 x3$ui4#5#6#2#3(4/m1$xo3#6#5#3#2(4/r9;oEF/
AddMonoidAlgebra.mapAddEquiv._proof_2 3 w3$ui4#6#5#3#2(4/h1$xo3#5#6#2#3(4/w9;nEF/
AddMonoidAlgebra.mapAddEquiv._proof_4 1 g2$pm6#2#3#0#1(4/
AddMonoidAlgebra.mapAddEquiv._proof_5 1 n3$xo3#5#4#2#1(4/
AddMonoidAlgebra.mapDomainAddEquiv._proof_1 3 uA$zx1.s3#5.w3.~3.u5.~8!rA#0(8/e1$ou4#5#4#6.l6.n2$c\
r4#5#4#2(3.y5#0(8/9!YC/
AddMonoidAlgebra.mapDomainAddEquiv._proof_2 3 fA$zx1.s3#4.w3.~3.v5.m8!cA#0(8/Z2$ou4#4#5#6.m6.~A$c\
r4#4#5.m2(3.z5#0(8/9!kC/
AddMonoidAlgebra.mapDomainAddEquiv._proof_3 2 iE$w_1.h4.YD.rD.bD.vD.dD!eE!hE(8/X1$bM#9.y7.xE.aA.W\
F.dA!fF!jF(8/
AddMonoidAlgebra.mapDomainAlgHom._proof_1 1 WC$p~2#8#7.b9.q5#1(5/
AddMonoidAlgebra.mapDomainAlgHom_comp 3 sd1$tn6#C#B.vE._E#3(5/N$un6#B#A._E.ZF#2(5/0$Xn6#C#B#A.vE.\
_E.ZF#2#3(8/
AddMonoidAlgebra.mapDomainRingEquiv._proof_1 4 pI$lh4#5#6.j6.n7.iA(5/g2$ko3#6#5.n7.j6#1(5/C$p4.aB\
!ZL(2/r3$p4.iM!xO(2/
AddMonoidAlgebra.mapDomainRingEquiv._proof_2 4 pI$lh4#6#5.j6.n7#1(5/g2$ko3#5#6.n7.j6.b9(5/C$p4.aB\
!ZL(2/r3$p4.iM!xO(2/
AddMonoidAlgebra.mapDomainRingEquiv._proof_3 1 o1$qm6#2#3#0#1(4/
AddMonoidAlgebra.mapDomain_add 1 jA$mo4.s3#5.w3.~3._4.f9!gA#0(8/
AddMonoidAlgebra.mapDomain_mul 6 XO$p4.sL!vN(2/Y5$Y~1#F#C#3#1#0(5/G$p4.qQ!kT(2/i5$p4.iW1!xY1(2/g4\
$Z~1#F#C#3#2#0(5/R$p4.xa1!Ze1(2/
AddMonoidAlgebra.mapDomain_one 1 Y6!v5/
AddMonoidAlgebra.mapDomain_single 2 d6$mo4.b2#5.f2.k2._2.Y4!a6#0(8/8!d6/
AddMonoidAlgebra.mapDomain_zero 1 b8$x1$wX3.q1.k1.d2(3$wX3,d3F.t2.v2(3$om6#4#2#1.k1.d2(5$c6$wX3,d\
3F.t2$jr9,d3F%0$WYB,d3F$tt7#2#4.n2(3(2(3(3$wX3.q1.k1.d2(3$km6#4#2#1.k1(4;t7F(4(4/
AddMonoidAlgebra.mapRingHom._proof_1 1 c1$Xb2#3#2.F.K(4/
AddMonoidAlgebra.map_add 1 aB$kn6#8#7.p7.X7#3.v8._8(7/
AddMonoidAlgebra.map_id 1 j5!a5/
AddMonoidAlgebra.map_mul 6 h3$tt5#8#7.p1.s1(4/yD$yn5#9#8.l6.o6#3(5/oK$laA#E#D.fa1.ia1#8#3#1(7/g1$\
yn5#E#D.fa1.ia1#8(5/gF$p4.iq1!fs1(2/d5$p4.Wv1!ox1(2/
AddMonoidAlgebra.map_one 3 Y3$tt5#6#5.g1.j1(4/ZB$uaA#7#6.f6.i6#1(5/H;eEF/
AddMonoidAlgebra.map_single 1 k9!b9/
AddMonoidAlgebra.map_zero 1 y9!p9/
AddMonoidAlgebra.nonAssocRing._proof_1 1 y3$r3.i2!q3(2/
AddMonoidAlgebra.nonAssocRing._proof_2 1 sB$wW4#4#2#0(3/
AddMonoidAlgebra.nonAssocSemiring._proof_1 2 pE$r3.xA!hE(2/s1$r3._1!aG(2/
AddMonoidAlgebra.nonAssocSemiring._proof_2 2 YE$r3.uB!wD(2/b1$r3._1!XF(2/
AddMonoidAlgebra.nonAssocSemiring._proof_3 1 i5$r3.r2!a5(2/
AddMonoidAlgebra.nonAssocSemiring._proof_4 2 x6$jh3#4#2#0(3/H$r3.o3!b7(2/
AddMonoidAlgebra.nonUnitalCommSemiring._proof_1 2 gH$czA#4.T.qE(3/t1$cq7#4.T#4.d2.bA.u2.XJ(7/
AddMonoidAlgebra.nonUnitalNonAssocSemiring._proof_1 6 xI$kt4#8.nC.gD.jD#0(5/R$ak3#8#9.aD.fD#0(5/8\
$ak3#8#9.aD.iD#0(5/X2$r3.cI!wL(2/Y8$fg1#B#9#3#1#0(5/G$r3.wR!lU(2/
AddMonoidAlgebra.nonUnitalNonAssocSemiring._proof_2 6 aH$kt4#6.w9.pA.sA#0(5/R$ak3#6#7.jA.oA#0(5/8\
$ak3#6#7.jA.rA#0(5/o3$r3.lG!qL(2/sA$kR#B#9#3#2#0(5/W1$r3.zS!jX1(2/
AddMonoidAlgebra.nonUnitalNonAssocSemiring._proof_4 1 y6$r3.t1!q6(2/
AddMonoidAlgebra.nonUnitalSemiring._proof_1 8 iN$r3.oJ!aN(2/Y7$kR#B#9#3#2#0(5/W1$r3.qQ!fV(2/dL$r3\
.fn1!nq1(2/b7$r3.tw1!ux1(2/e2$fg1#B#9#3#1#0(5/B$r3.ny1!j_1(2/s9$r3.bd2!Ze2(2/
AddMonoidAlgebra.ofMagma._proof_1 2 qE$r3.xC!iE(2/t2!aH/
AddMonoidAlgebra.opRingEquiv._proof_4 7 Wa1$wy8#5.mY1(2/g2$eeB.R.O.pY1.ma1.mJ(5/vR$r3.o~1!zX2(2/f\
4$tp2.ee1.hZ2.tp1.jZ2.vp1.dq1.cf1!bc2(8/Z5$r3.me2!ih2(2/d3$tp2.ee1.di2.zc1.fi2.~c1.ye1.cf1!nk2(8/\
m4$ltB.ee1#A.kn2.zc1.~c1.ye1.cf1(7/
AddMonoidAlgebra.ringHom_ext 1 w7$XuA.~5#9.d6.g6(4/
AddMonoidAlgebra.ringHom_ext' 1 _9$vtA.~6#8.c7.w6(4/
AddMonoidAlgebra.singleZeroAlgHom._proof_1 1 eF$jm6#6#5#3$hm6#6#5#3.r2<0vr9.r3(1(4(4/
AddMonoidAlgebra.single_add_erase 1 X7!u6/
AddMonoidAlgebra.single_inj 2 p3$mm6#6#5#4.N.R(5/X1$i3.S._1!j4(3/
AddMonoidAlgebra.single_mul_single 3 eB$r3.k9!WB(2/v2$r3.mC!xD(2/A!cE/
AddMonoidAlgebra.smul_single 1 u7!l7/
AddMonoidAlgebra.sum_coeff_single 1 w6;i6F/
AddMonoidAlgebra.supDegree_single 3 XC$qI.iA.iA,lBH^$ts3#9#0(2(3/Z2#0/9!cE/
AddMonoidAlgebra.supDegree_single_ne_zero 2 n5#0/L!_5/
AddMonoidAlgebra.sup_support_coeff_mul_le 2 WB!~A/Z2$zqB#F.aB.y9.cB.XA#A.t8#9#8!hC!WD(B/
AddMonoidAlgebra.support_coeff_mul_subset 2 iH!hH/h3!tK/
AddMonoidHom.add._proof_1 1 y5!p5/
AddMonoidHom.add._proof_2 1 dB$Yp2#6.v9.a3.f3.c3.h3(6/
AddMonoidHom.comp._proof_1 1 w5!n5/
AddMonoidHom.comp._proof_2 3 l6$yi4#9#8#6#5#2#1#0(7/P$tt1#8#7#5#4#3.f4.i4(7/8$r3.X3!g7(2/
AddMonoidHom.comp_add 2 l9$bo6#8#7.j5.u4#3.j7.n7(7/8!l9/
AddMonoidHom.comp_zero 2 Z6$Yo6#6#5#3#2#1(5/8!Z6/
AddMonoidHom.coprod_comp_inl 1 n8$sn6#7#6.c6.m3#1(5/
AddMonoidHom.coprod_comp_inr 1 u8$rn6#8#6.b6.l3#2(5/
AddMonoidHom.eqLocusM._proof_1 2 l6$xi4#9#8.x2._2#5#3#2(7/L$xi4#9#8.x2._2#4#3#2(7/
AddMonoidHom.eqLocusM._proof_2 2 f6$sB#4.i3.k4!Y6(4/1$k2.s2.j3!W4!g6(4/
AddMonoidHom.eq_iff 5 h9$m~2#7#5.r4.j5#3.Z5#2(7/d5$tiC#7#5.k5.r4.j5.s5!c9#3.Z5#1!iD(B/2$Y1.c5.c6!\
~6!rE(4/d4$m~2#7#5.r4.j5#3#1.mH(7/k1!eK/
AddMonoidHom.flip._proof_1 2 f6$zx1.c2#6.f2.l2.b4.t5!c6#0(8/8!f6/
AddMonoidHom.flip._proof_2 3 f8$jn6#9.d2.u2.Z3#3#1#0(7/2$zx1.d2#8.g2.m2.f4.w6!f8#2(8/8!i8/
AddMonoidHom.functions_ext 1 nH!eH/
AddMonoidHom.inl._proof_2 1 q3$j1$q4$wj4#1(1$wq2#1(1#3#4$aw8$vL#5(1$of1#4(1$cZ5#5#3(2$ww3#4#2(2#1\
#0(6^^^^^^/
AddMonoidHom.inr._proof_1 1 o3$j1$q4$wj4#1(1$wq2#1(1#2#3$bw8$vL#5(1$of1#4(1$cZ5#5#3(2$ww3#4#2(2#1\
#0(6^^^^^^/
AddMonoidHom.instFunLike._proof_1 1 t4$kw5#6#5.Y1.c1.p4.r4#0(7/
AddMonoidHom.instNSMul._proof_1 1 b8!y7/
AddMonoidHom.instNSMul._proof_2 2 x8$tt1#7#6.W2.e2#3#1#0(7/J!c9/
AddMonoidHom.instNeg._proof_2 2 u6$tt1#6#5.z1.e2#2#1#0(7/9!v6/
AddMonoidHom.instSub._proof_1 3 r8$tt1#7#6.h2.o2#3#1#0(7/4$tt1#7#6.h2.o2#2#1#0(7/g1$uf4#6.t5.z5.W\
6(4/
AddMonoidHom.instZSMul._proof_1 2 y8$pn6#5#4.d2.o2#1(5/H!b9/
AddMonoidHom.instZSMul._proof_2 2 ~9$tt1#7#6.e2.q2#3#1#0(7/J!gA/
AddMonoidHom.ker._proof_1 1 g7$h7#4.l4.r3!Z7(4/
AddMonoidHom.ker._proof_2 1 Y9$uiC#5#3.y1.w1.h1.b2!r5#1#0.v2!x7(B/
AddMonoidHom.ker_eq_bot_iff 4 j4!i4/W2!j6/W1!k7/a3$x1.XA.t7!mA#0(4/
AddMonoidHom.liftOfRightInverse._proof_1 3 a9$W~9#9#6#8#5#3#1#0(7/N$qn6#8#7.p4.x3#2(5/9!z9/
AddMonoidHom.liftOfRightInverse._proof_3 1 ZL!wK/
AddMonoidHom.liftOfRightInverseAux._proof_1 5 cC!bC/hD$YV#B.k6.kN#1.mN#0!kP!nP(8/8$Y1._M.dM!eN!wP\
(4/2$Y1.fH.dI!tI!zP(4/1$~_9#C#9#A#7#3.uE!~P(7/
AddMonoidHom.liftOfRightInverseAux_comp_apply 5 YA!XA/lE!fO/0$Y1.WN.fM!gN!oO(4/2$Y1.qH.aI!qI!rO(4\
/1$X~9#B#8#9#6#2.zE!tO(7/
AddMonoidHom.map_finsum_plift 1 lE!eE/
AddMonoidHom.mk'._proof_1 2 _4!z4/a3$h7#4.n3.l2!y7(4/
AddMonoidHom.mulRight._proof_2 1 R$jl2#4#3#1#0#2(5/
AddMonoidHom.normal_ker 5 X8$m~2#7#5.X3.Y4#3.c3.t3(7/a2$m~2#7#5.X3.Y4#3#0#2(7/t2$dn6#7#6#5#4#3#0(\
6/6!_C/4$Y1.v3.y4!r5!fD(4/
AddMonoidHomClass.antilipschitz_of_bound 1 wB&Wv8._3.Z6.W4.~8.q4.m7!j8!uB!v8!rB(A/
AddMonoidHomClass.lipschitz_of_bound 1 uB&kh1.a4.~5.x8#3.i7.m4!f8!sB!r8!nB(A/
AddOpposite.forall 1 J$j1$ap3#0(1$S|$vy8#1#0(2^^/
AddOpposite.unop_inj 1 L$j1$ap3#0(1$ap3#1(1$xy8$vL#2(1#1#0(3^^^/
AddSemiconjBy.add_right 1 q6$j1$cj4#0(1#1#2#3#4#5$bj4#6$nF#6#5(2#4#3#2(5$bj4#7$nF#7#6(2#5#2#1(5$w\
cA$vL#8(1$dZ5#8#7(2#6#5#4#3#2#1#0(9^^^^^^^^^/
AddSemiconjBy.nsmul_right 1 t9$q4$e~2#0(1#1#2#3$~o6#4$vq2#4$f4#4$x5#4#3(2(2(2#2#1#0(5$1$_cA$of1#6\
(1$Yc3#6#5(2#4#3#2#1#0(7^^^^^^^/
AddSemiconjBy.zero_right 1 k4$q4$wq2#0(1#1$zcA$of1#2(1$ww3#2#1(2#0(3^^^/
AddSubgroup.closure_induction 3 XJ$ej4#H#G.yF#7#6#3#1(7/f2$ij4#9#8.y7(3/y2$bp3#D#C.XB#3#1(5/
AddSubgroup.closure_toAddSubmonoid 2 qH$x1._D.vD!vE!pH(4/n3$eY4#2#0.~1.dJ!sK!_K(6/
AddSubgroup.closure_univ 1 f2!X2/
AddSubgroup.coe_iSup_of_directed 2 X7!W7/y1!a8/
AddSubgroup.comap_map_eq 4 sL$_o3#B#9.gF.hI#7.rF#5(7/i1$mn6#B#9#A.XM#7#3(6/F$x1$hO#9.vK$pc5#9$sc5\
#9$rY4#9$iZ4#9.XM(2(2(2.xK(3(3$hO#9.yK$qN#9%0$YR#9$zd9#9$rY4#9$iZ4#9.XM(2(2(2(2(3(3$e_B#9#8.vK.xK\
(4!gN(4/A$Y1.ZI.aJ!mJ!qN(4/
AddSubgroup.copy._proof_3 1 k3$nj4#4.W3.b3#1#0(5/
AddSubgroup.fg_iff_addSubmonoid_fg 5 t7$Y1.k3.o4!e5!s7(4/e5!~C/0$Y1.v9.dA!rA!WD(4/r2$Y1.gE.WF!kF!\
sF(4/1!uF/
AddSubgroup.index_comap_of_surjective 1 YF$bM#8.u6.mA.g7.oA.j4!xE$xA#8.j4(2(8/
AddSubgroup.index_map 1 z7&kW4.Y6.o3.w1.z3!r7!w6(6/
AddSubgroup.index_ne_zero_of_finite 2 e4$nQ.y2!d4(2/7;f4E/
AddSubgroup.instBot._proof_1 4 y6!x6/0!y6/c1!Z8/0!a8/
AddSubgroup.instCompleteLattice._proof_7 1 W4$c6$H#4$jj4#4$o1#4$c1#4$W1#4#3(2(2(2(2$b1$jj4#4$o1#4\
$c1#4$W1#4#3(2(2(2(2#4$up6#4$o1#4$c1#4$W1#4#3(2(2(2(2(3$hj4#4#3#2(3#1(5$H#4.c3.i3#2#1(5$ep6#4#3#2\
#1(4$tp6#4$o1#4$c1#4$W1#4#3(2(2(2$hj4#4#3#2(3#1#0(5(4/
AddSubgroup.instInfSet._proof_1 1 Y6!i5/
AddSubgroup.leftCosetEquivAddSubgroup._proof_4 1 hH$hY4#4.X3,hAF,XCF#0(1(1#0$gc4#4#3#1$xB#4,d6E#0\
(3(4(5/
AddSubgroup.leftCosetEquivAddSubgroup._proof_5 1 lC!cC/
AddSubgroup.leftCosetEquivAddSubgroup._proof_6 1 oB!fB/
AddSubgroup.leftCosetEquivAddSubgroup._proof_8 1 uF$x1$K#4$xB#4.m1,t7F,qAF#0(1(1(3$xB#4.m1#0(3(3$\
K.n1,t7F,qAF#0(1(1#0(3$xg2#4.m1,t7F,qAF#0(1(1#0(4$of6#4#3#1$xB#4.m1#0(3(4(4/
AddSubgroup.mem_biSup_of_directedOn 5 lC!kC/zN$ej4#T#S.hZ1#J#I!fa1!ia1(7/d4$bp3#G#F._d1#6#0(5/w3$\
Zp6#B#A.p5(3/b4$tZ6.Z6.ak1.kA.zk1#1(5/
AddSubgroup.mem_closure_singleton 1 r7$jp6#4#3#2(3/
AddSubgroup.mem_iSup_of_directed 5 h4$rd4.a2.h2.p2(3/b9!mD/b5!sI/5$Y1.oA.yA!iB!yI(4/k2$i3.m8.Y6!a\
L(3/
AddSubgroup.mem_sup 8 ZD!wC/_1!yE/Xj1$fj4#T.Zp1#R#I#8#G#6(7/J$fj4#T.Zp1#Q#E#4#C#2(7/j4$v~5#T.bz1#\
I#8#E#4(6/j9$gj4#H.bV#F#8#6(5/G$gj4#H.bV#E#4#2(5/q2$sB#H$il2#H$iu2#H$wS#H$xS#H.ui2(2(2(2$gf1#H#H#\
H.Wj2#8#4(6(3$gf1#H#H#H.Wj2$il2#H$iu2#H$wS#H$xS#H.ui2(2(2(2#8(3$il2#H$iu2#H$wS#H$xS#H.ui2(2(2(2#4\
(3(6$WnC#H.ti2#8#4(4(4/
AddSubgroup.mk_le_mk._simp_1 1 y5$cz2.n4.x4.a5.X5(4/
AddSubgroup.neg_subset_closure 2 ~4$x1.k3.b2!W4!_4(4/0!~4/
AddSubgroup.normal_bot 1 ~7$gi2#2#1(2/
AddSubgroup.normal_of_isAddCommutative 2 a7$Y1$K#5.e5#1(3$K#5.x4.a6(3$bW6#5#4.x4#0#1(5!w6(4/N$eZ6\
.m1#4$Yq6#4#4#3$Wl6#4#3(2(4(3/
AddSubgroup.orderIsoAddCon._proof_4 1 ~4$xi3.L.D,o2F,W3F#0(1(1#0$jh4#2#1$xB.L.R#0(3$gvA.L.R#0(3(4\
(5/
AddSubgroup.orderIsoAddCon._proof_7 5 W8$xi3.Y3.x1,s5F,X6F#0(1(1#0$jh4#4#3.g3.l3(4(5/~E!~M/L!rN/5\
!xN/x5$fb4$Y5,gOH^(1/
AddSubgroup.quotientEquivOfEq._proof_3 1 t4$hp6#5#4#2#3;h3C#0(6/
AddSubgroup.quotientEquivOfEq._proof_4 2 d3$fp6#9#8#7#6#5#2#1#0(8/O$gp6#9#8#7#6#5#2#1#0(8/
AddSubgroup.quotientEquivProdOfLE'._proof_1 2 wK$x1._J.cK!qK#1(4/7$Y1.y6.c8!z8!XL(4/
AddSubgroup.quotientEquivProdOfLE'._proof_2 2 ZG$x1.iE.qF!~F#0(4/3$Y1.u6.j7!b8!cG(4/
AddSubgroup.quotientEquivProdOfLE'._proof_3 1 vT!mT/
AddSubgroup.quotientEquivProdOfLE'._proof_4 3 nm1$ca2.fN.xN.ij1.yk1#0!mm1(6/K$Xx2.i8#C.n8#9#1(5/Z\
1!Xo1/
AddSubgroup.relIndex_ker 1 h7&o2.x5.~2.o3!Z7!o6(5/
AddSubgroup.relIndex_mul_index 2 g7&wc5.j5.v4.Z5.d5!c6!Y7(6/2&vc5.p1.k1.s1!i7(4/
AddSubgroup.relIndex_sup_left 1 p3&Y1.s1.n1!i3(3/
AddSubgroup.relIndex_sup_right 1 nH&r3.l4.aA.j4.c5!cB!w9!lH(7/
AddSubgroup.zmultiples_le 1 g6!i5/
AddSubmonoid.addSubmonoid_smul_bot 3 _9!z9/U!sA/1$Y1.o7.Y7!z7!_A(4/
AddSubmonoid.addSubmonoid_smul_sup 1 _R$mp6#G.iM.sN.yO._O#1#0(7/
AddSubmonoid.closure_induction 2 bF$mj4#G#F.tC#7#6#3#1(7/s1$_~2#8#7.v3(3/
AddSubmonoid.closure_mul_closure 2 xH$x1.d9.r6!aA!wH(4/Z1!_I/
AddSubmonoid.closure_neg 7 o7$x1.c5.i5!w5!n7(4/0!o7/t2$x1.r9.x9!aA!gA(4/0!hA/0$Y1.x7.m8!x8!iA(4/0\
$Y1.t7.x7!f8!jA(4/0$op6#2.J.m1.v1!p7!kA(6/
AddSubmonoid.closure_pow._f 2 aB!zA/y6!yH/
AddSubmonoid.coe_iSup_of_directed 2 Y7!X7/y1!b8/
AddSubmonoid.fg_iff 1 r7!i7/
AddSubmonoid.instBot._proof_1 2 a7!z6/2$Y1.~2.a3!p3!c7(4/
AddSubmonoid.map._proof_1 1 mJ!fJ/
AddSubmonoid.mem_iSup_of_directed 4 w8!~7/d2$_~2#8#7.t3(3/vB$mj4#L#K.pM#D#C!uM!xM(7/Z3$np6#8#7.t3\
(3/
AddSubmonoid.mem_sup 3 mK!lK/~2!lN/D$i3.y1.~3!sN(3/
AddSubmonoid.mk_le_mk._simp_1 1 z3$cz2.k2.u2.X3._2(4/
AddSubmonoid.neg._proof_1 1 j8$Y1.t4.z4!q5!i8(4/
AddSubmonoid.one_eq_closure 2 mC$gqC#1.D.l1(3/9!vC/
AddSubmonoid.prod_bot_sup_bot_prod 1 qI$lp6.a6.qC.cF.o7.Z8!wH!pI(7/
AddSubmonoid.semigroup._proof_1 2 kK$jl2#A.~E#1#0#3(5/x4$jz2#A.~E#5#1#0(5/
AddSubmonoid.smul_induction_on 2 v9$oj4#B.t5#6(3/J$yp6#A.e5#5(3/
AddSubmonoid.subsingleton_iff 2 t6$_~2#5#4#2(3/C$_~2#5#4#1(3/
AddUnits.addCommute_coe_neg 3 ~5!u5/1$k2.i1.q2!X3!W6(4/0$k2.b1.i1!W2!X6(4/
AddUnits.add_neg_cancel_left 1 f5!Y5/
AddUnits.add_neg_cancel_right 1 Z5!y4/
AddUnits.instAdd._proof_1 1 f7!Y7/
AddUnits.instAdd._proof_2 1 f7!Y7/
AddUnits.instAddMonoid._proof_1 1 n7!e7/
AddUnits.instAddMonoid._proof_2 1 n7!e7/
AddUnits.instAddMonoid._proof_4 5 W7!r6/7!W7/I!u7/2!x7/q1!g9/
AddUnits.instAddMonoid._proof_5 9 q7!f7/7!q7/I!i8/2!l8/a1!l9/7!t9/G!jA/2!mA/v1!aC/
AddUnits.instSub._proof_1 1 x5$Zq6#3#2#0#1(4/
AddUnits.instSub._proof_2 1 v5!o5/
AddUnits.instSubNegAddMonoid._proof_4 1 g5!X5/
AddUnits.instSubNegAddMonoid._proof_5 1 u5!l5/
AddUnits.neg_add_cancel_left 1 f5!Y5/
AddUnits.neg_add_cancel_right 1 Z5!y4/
AdicCompletion.AdicCauchySequence.mk._proof_1 1 i9!h9/
AdicCompletion.evalₐ._proof_1 1 hB;_AF/
AdicCompletion.factor_eval_eq_evalₐ 1 pO#0/
AdicCompletion.instAdd._proof_1 1 ca1$p4.bL!_Z1(2/
AdicCompletion.instAlgebra._proof_1 2 oS&Wm9#9#7#5#1$t6$Wn5#8.XK.eB.fK(4#8#8,XKH^$an5#8.XK.eB.fK(\
4$vk4#8.XK.cB.eK$rw4#8.cB#9#7#4.WK(6(5#3(6(5/4&Wm9#9#7#5#2$t6$Wn5#8.hM.eB.mM(4#8#8,hMH^$an5#8.hM.\
eB.mM(4$vk4#8.hM.cB.lM$rw4#8.cB#9#7#4.gM(6(5#3(6(5/
AdicCompletion.instAlgebra._proof_10 1 zN$ex2#6.nD.wD.dE(4/
AdicCompletion.instAlgebra._proof_11 4 aZ1$dk4#7#6#5#4#3#2(6/~E$ek4#9#8#7#6#5#4#1#0(8/j3$fk4#7#6#\
5#4#3#2(6/i4$ck4#9#8#7#6#5#4#1#0(8/
AdicCompletion.instAlgebra._proof_12 4 da1$dk4#7#6#5#4#3#2(6/~E$ek4#9#8#7#6#5#4#1#0(8/j3$fk4#7#6#\
5#4#3#2(6/i4$ck4#9#8#7#6#5#4#1#0(8/
AdicCompletion.instAlgebra._proof_6 1 hN$ti6.nD#6.vD.cE(4/
AdicCompletion.instNeg._proof_1 2 hQ$ts5#9#9._4.i4._1._1.d5.f5.n5.p5.v4(B/bA$p4.XL!fa1(2/
AdicCompletion.instOne._proof_1 2 fG$dr6#5#4#3#2#1#0(6/7$p4.sC!fG(2/
AdicCompletion.instPowNat._proof_1 2 sW1$er6#7#6#5#2#1#3#0.yU(8/yA!gh1/
AdicCompletion.instSMul._proof_1 1 pf1$p4.WN!hf1(2/
AdicCompletion.instSub._proof_1 2 XR$ts5#A#A.b5.p4.b2.b2.k5.m5.u5.w5.W5(B/_A$p4.hL!ub1(2/
AdicCompletion.isAdicCauchy_iff 1 oH$yrA#D.qE#D.bC.tF#A.iC#8#8!YD.dG.sD._D!ZH(E/
AdicCompletion.liftRingHom._proof_2 6 ZL$sc2#A#8#7#0(4/g8$sc2#9#7#6#1(4/e2$jQ#9#7.WR(3/o1$sc2#9#7\
#6#2(4/I$jQ#9#7.oX1(3/x3$jQ#9#7.ob1(3/
AdicCompletion.liftRingHom._proof_3 3 zM$sc2#6#4#3#0(4/uB$ow2#7.oN#5.vN.sO(5/WL$x_1.Xr1.hq1.kr1.s\
r1.st1(5/
AdicCompletion.liftRingHom._proof_4 3 aN$sc2#8#6#5#0(4/fI$bo1#9.vN#7.WO.zO#2#1(7/b1$za1.oW1.aW1.y\
W1.aX1.xX1.ZY1.cY1(7/
AdicCompletion.liftRingHom._proof_5 4 zM$sc2#6#4#3#0(4/kC$pw2#7.oN#5.vN.sO(5/W3$ss5#6#6.eH.gH.xG.\
xG.nH.pH.wH.yH.XH(B/z1&Yn3#6#4#3#0(4/
AdicCompletion.liftRingHom._proof_6 2 aN$sc2#8#6#5#0(4/dE$on2#9.vN#7.WO.zO#2#1(7/
AdicCompletion.ofAlgEquiv._proof_1 2 ga1$za1#6.lP.XQ.lQ.gS#2#1(7/T$WR.dK.bO.eO.la1.gO.na1!ab1!db1\
(8/
AdicCompletion.of_injective_iff 4 gk1!fk1/t5$brA#8#8#5.dA.uk1.uk1.a6.nA#3.aB.~9(B/C!cq1/5$x1.tY1.\
qZ1!ia1!qq1(4/
AdicCompletion.of_surjective_iff 1 bY2$k2.xq1.Zr1!tr1!aY2(4/
AdjoinRoot.aeval_eq_of_algebra 10 qZ1$Wh3.~P.fL.bQ.eQ.rQ.sR.vR(7/6&Xv8#9#7#5$ir2.mO.pN.sO.~O.fP#2\
(6.wR$ir2.mO.pN.sO.~O.fP#3(6.tR.YR.hX1.uP#0#1!xX1!qZ1!hW1(F/~9&Zv8#9#7.zd1.wh1.fd1.vc1$i_2.dK.Zd1\
.fd1#2(4(7/W3$bw2#9.qC.bK.qK.ZL.xh1.fd1.yL(8/f9$wj1.cM.qt1.Zu1.rs1.bu1.ft1!Yv1!bw1(8/Z1$Xh3.cM.qC\
.iM.lM.yM.rs1.ft1(7/Y1$ah3.cM.qC.hM.qK.yM.dt1#2(7/A&av8#8#6#4._h1.yL.ir1.rf1.fg1.yh1!zq1!ly1#0(C/\
q1$Xh3.cM.qC.iM.lM.yM.ut1.dt1(7/O&Yv8#8#6#4.~d1.ai1.fr1$ir2.aL.dK.gL.pL.zL.fd1(6.Ye1.rf1.fg1.yL!a\
k1!ym1!W~1!uy1(F/
AdjoinRoot.instField._proof_3 1 fD$h7.c1.Y8$n5.c1.c1.c1,sCE$b4.~2.h2.e3.k3.p3.~7(6.r3(6$za1.h2.c1\
.p2._2.p3.~7#0(7(4/
AdjoinRoot.instField._proof_5 1 YD$h7.c1.x7$n5.c1.c1.c1,lCE$b4.z2.f2.c3.i3.n3.u7(6.p3(6$za1.f2.c1\
.n2.y2.n3.u7#0(7(4/
AdjoinRoot.isRoot_root 2 m5&hb9#2#1#0.h3.x1!e5!t4(7/0$k2.p1.h2!~2!m5(4/
AdjoinRoot.lift._proof_1 3 pG$xj1.s9#A.kH.dA.tA#8#1(7/v3&zi4#A#7._G.WH#4(5/1&yi4#A#7.wB.wE.yE!pG!\
kK(7/
AdjoinRoot.liftAlgHom._proof_1 1 y2$uY4#6#7#5.n1.s1#1.x1#0(8/
AdjoinRoot.liftAlgHom._proof_2 2 pC$hi3#B#C#A.i7.n7#6.l6#5(8/d4$hr6#C#A#9#4#7.rC#2#1.~D(9/
AdjoinRoot.minpoly_root 13 _E$ew9#4.v6.m4.i8.m7#2.k6.r7(8/W8&mW4#4#3#2.nA.wF.pA!dL!_L(8/0&lW4#4#3\
#2.o9.zG.pA!_E!~M(8/WT$Y1$fu2#8.Zc1.gn1(3$fu2.ma1#6.un1(3$tx9#8.la1#6(3#5(4/0$pcC#8$xX7#8$~cA#8.i\
V(2(2.Zc1!Xq1(4/0$Y1$fu2.ma1.bc1.un1(3$fu2#8.ac1.gn1(3$nv9#8.ac1.la1(3!Yq1(4/0!Zq1/kB$fbA.sU.bT.W\
V.uT._V(5/4&oW4#8#7#6.ay1!p~1(5/1&oW4#8#7#6.zt1!v~1(5/n1&nW4.gr1.tc1.qk1.he1!tr1!bq1!fX2(7/0$Y1.a\
i1.fh1!bk1!iX2(4/1$ZW2.yZ1.Za1.fc1.uc1.dc1!kX2$Xx9#8.ea1.cc1(3(7/
AdjoinRoot.powerBasis._proof_2 1 ~9$qu8.i2#4.~1.f2.x6.Y7.s8!d9!l9#0(A/
AdjoinRoot.powerBasisAux._proof_1 5 dA$Y1$o8#3.Y4.f7(3$o8.v1#1.Y6(3$sx9#3.r1#1(3#0(4/0$ocC#3.j8.Y\
4!dA(4/0$Y1.Z6$o8#3.Z4.f7(3$mv9#3.Z4.r1(3!eA(4/0!fA/i2&ip1.r4.c4.e4!eB!hA(5/
AffineMap.apply_lineMap 1 kG$r_4#F#E#C.z3.iB.r7#8#5.sD#0.~B(B/
AffineMap.decomp 2 cJ!bJ/5!dJ/
AffineMap.instAddCommGroup 2 l7$Ww7.Z2#7#6.Y7(4/B$lo2#7#6$v_6.Z2#7.j6.Y7$b_1.Z2%0$l~1.Z2.z2(2(3(5\
(3/
AffineMap.instAddCommGroup._proof_3 1 Y2$_v7$ir6#9#8#7#6#6#5#4#3#2#1#0.X2(C#7#6$jr6#9#8#7#6#6#5#4\
#3#2#1#0.X2(C(4/
AffineMap.instFunLike._proof_3 1 qa1!ia1/
AffineMap.instNeg._proof_1 1 aC!xB/
AffineMap.linearMap_vsub 2 mH!lH/4!mH/
AffineMap.mulAction._proof_1 1 nE!eE/
AlgEquiv.ofBijective._proof_2 1 X2$uY4#7#6#5#4#3#1#2#0(8/
AlgEquiv.toLinearEquiv 2 c6$gd7#8#7$oh4#8#7.i4.p4$mk4#9#8#7#6#5#4#3#2#1(9(5(3/A$td7#8#7$oh4#8#7.i\
4.p4$mk4#9#8#7#6#5#4#3#2#1(9(5(3/
AlgEquiv.trans._proof_1 1 Y9!x8/
AlgEquivClass.toAlgHomClass 1 i8!~5/
AlgHom.card_of_powerBasis 1 e8&o2.n7._5.s5!W8!b7(5/
AlgHom.card_of_splits 1 Y9&o2.h8.g6.x5!w8!~7(5/
AlgHom.codRestrict._proof_1 1 r7$XpA#B#A#9#8#7#6#5#4(8/
AlgHom.coe_ringHom_injective 1 s5$nx9#A#9#8#7#6#5#4#3(8/
AlgHom.comp._proof_1 1 i5$lx9#D#C#B#9#8#7#5#4(8/
AlgHom.comp_algebraMap_of_tower 1 v5$mx9#E#D#C#A#9#8#6#5(8/
AlgHom.ext_iff 1 o8$oW7.t1#8,g2F,q2F#1#0(6/
AlgHom.fieldRange._proof_1 1 j3$uY4#7#6#5._1.b2#1.i2#0(8/
AlgHom.instNonUnitalAlgHomClassOfAlgHomClass 1 p8!n8/
AlgHom.map_algebraMap 1 wD!pD/
AlgHom.natCard_of_powerBasis 1 hI&qf7.hB.i5.XF.wE.~6.XA.W5!jC!gF!eE!XB!x8!~H(D/
AlgHom.natCard_of_splits 2 o8$~p2#A#8(2/3&2.n6.z5.g5!q8!k7(5/
AlgHom.ofClass 2 u4$fi5#B#A._3.Y4$iY5#B#A.j3.t3$ibA#B#A.z2.W3$Xo5#4#B#A#3.z2.W3$sk4#4#C#B#A#9#8#7\
#6#5#3#2(B#1(8(5(5(5/T$gbA#B#A.z2.W3$Xo5#4#B#A#3.z2.W3$sk4#4#C#B#A#9#8#7#6#5#3#2(B#1(8(5/
AlgHom.ofLinearMap._proof_1 1 bE$di8#A#9#8.e5.p5.s5.y5.Y6#2#0.yB(B/
AlgHom.pi._proof_1 2 oC$_r5#B#6.l5#9#5#4.W7.b1(8/W2$_r5#A#5.t1#8#4#3.b1.t3(8/
AlgHom.restrictScalars._proof_1 1 n6$hi3#F#E#D#B#A#7#9#6(8/
AlgHom.restrictScalars._proof_2 1 X2$hi3#7#6#5#4#3#1#2#0(8/
AlgHom.toMonoidHom'._proof_2 1 X2$ix9#7#6#5#4#3#2#1#0(8/
Algebra.FiniteType.of_surjective 2 dE$yzB.y2._3.nC(3/l2$uvB.y2.y2$S^.r2._3.q5!sG(6/
Algebra.IsAlgebraic.algHom_bijective 1 tO$iY4#G.vL#2#1!sO(5/
Algebra.TensorProduct.basisAux._proof_3 1 _2$aWC#4#4#3$ps1#2.W1.~1.n1.i2.~1!y2(B/
Algebra.TensorProduct.basisAux._proof_4 1 W2$xu5#4#2#3.V.c1(5/
Algebra.TensorProduct.basisAux_map_smul 1 hI$s~1#D#C#9#8#7(5/
Algebra.TensorProduct.basisAux_tmul 3 t9$s~1#B#A#7#6#5(5/~e1$xu5#C#8#B.kD.rD(5/0.iW1/
Algebra.TensorProduct.includeLeftRingHom 2 Y6$mxA#7#4.t1.n2.u5(5/c9$bYB#7.f7.tD.XE$do6#7.f7.sD.WE\
$Xj8#8#8#7.f7.h6.h6.v6.p7.Y7.c8.n6$n_6$wg8#8#8.h6.h6.n6#6.d8.y6$h_4#8#8#7.f7.h6.h6.v6.p7.Y7.c8.n6\
(B.e7$w_4#8#8#8#7.f7.h6.h6.v6.p7.Y7.c8.n6.h6$sZ4#8#5#7#6.v6.y6.Y7.e7(8$tk4#8#7#6#5#4#3#2#1(8(F(B#\
6#6,d8H^$lh8#8#8#6.d8.h6.h6.y6$h_4#8#8#7.f7.h6.h6.v6.p7.Y7.c8.n6(B.e7$w_4#8#8#8#7.f7.h6.h6.v6.p7.\
Y7.c8.n6.h6$sZ4#8#5#7#6.v6.y6.Y7.e7(8$tk4#8#7#6#5#4#3#2#1(8(F.n6(B$jh8#8#8#8#8.h6.h6.h6.h6#7#6.f7\
.v6.y6.p7.Y7.e7.c8$sZ4#8#5#7#6.v6.y6.Y7.e7(8$vp3#8#7#6#5#4#3#2#1(8.n6.n6$nu5#8#5#8#7#6.h6.v6.Y7.Y\
7.b8.y6.e7(C(M$hr9#6%1$tr9#6$lo6#6$Zk6#6$ee9#6.uB(2(2(2(2(3(6(C(5(5/
Algebra.TensorProduct.includeLeftRingHom._proof_1 5 r8$mx2#9#6#8#7.c1.g1.n1.u1(8/0$~i3#9#6.v1.x2.\
v6(5/WH$cX3.iJ#7.lJ.uJ.XM.zO!qP.oD(8/k1$cX3.iJ#7.lJ.uJ.nQ.zQ!ZR.oD(8/N$cX3.iJ#7.lJ.uJ.fR.rR!xR.oD\
(8/
Algebra.TensorProduct.includeLeftRingHom._proof_3 1 v5$tZ4#7#4.u1.j2.l3(5/
Algebra.TensorProduct.includeLeftRingHom._proof_4 1 a3$lx2#7#4#6#5.g1.k1.w1.Z2(8/
Algebra.TensorProduct.includeLeftRingHom._proof_5 2 o8$mx2#7#4#6#5.Z1.d1.k1.r1(8/0$~i3#7#4.s1.u2.\
s6(5/
Algebra.TensorProduct.includeLeftRingHom._proof_6 1 j6$~i3#7#4.t1.s2.Z6(5/
Algebra.TensorProduct.includeLeftRingHom._proof_7 1 Y6$~i3#7#4.t1.n2.u5(5/
Algebra.TensorProduct.includeRight 1 tD$cYB#6.f7.bC.lC$eo6#6.f7.aC.kC$Yj8#8#8#6.f7.h6.h6.y6.p7.e7\
.z7.n6$m_6$vg8#8#8.h6.h6.n6#7._7.v6$i_4#8#8#6.f7.h6.h6.y6.p7.e7.z7.n6(B.Y7$x_4#8#8#8#6.f7.h6.h6.y\
6.p7.e7.z7.n6.h6$qu5#8#8#5.h6#7#6.v6.y6.Y7.Y7.e7$up3#8#7#5#4#3(5(C$vp3#8#7#6#5#4#3#2#1(8(F(B#7#7,\
_7H^$kh8#8#8#7._7.h6.h6.v6$i_4#8#8#6.f7.h6.h6.y6.p7.e7.z7.n6(B.Y7$x_4#8#8#8#6.f7.h6.h6.y6.p7.e7.z\
7.n6.h6$qu5#8#8#5.h6#7#6.v6.y6.Y7.Y7.e7$up3#8#7#5#4#3(5(C$vp3#8#7#6#5#4#3#2#1(8(F.n6(B$nu5#8#5#8#\
7#6.h6.v6.Y7.Y7$up3#8#7#5#4#3(5.y6.e7(C$gr9#7%1$sr9#7$ko6#7$Yk6#7$de9#7$weA#7#4(2(2(2(2(2(3(6(C(5\
(5/
Algebra.TensorProduct.includeRight._proof_1 1 u7$mx2#9#6#8#7.c1.g1.n1.u1(8/
Algebra.TensorProduct.includeRight._proof_2 5 t7$mx2#8#5#7#6.b1.f1.m1.t1(8/YG$js6#8#6#5#2#1#0(6/e\
1$ei8#8#6.u1.i3.f1.w2.t1.w3.ZJ#0.bF(B/y3$is6#8#7#5#4#3#0(6/q2$wu5#8#5#7#6.b1.f1.m1.t1#0.aB.bF(B/
Algebra.TensorProduct.includeRight._proof_3 1 r7$mx2#7#4#6#5.Z1.d1.k1.r1(8/
Algebra.TensorProduct.instAddCommGroupWithOne._proof_1 1 y5!p5/
Algebra.TensorProduct.instAddCommGroupWithOne._proof_2 1 wD$nn1#7.s6#0(3/
Algebra.TensorProduct.instAddCommMonoidWithOne._proof_1 1 a7!x6/
Algebra.TensorProduct.instAddCommMonoidWithOne._proof_2 2 W8$nn1#7.d2#0(3/P!n8/
Algebra.TensorProduct.instCommSemiring._proof_1 4 zM$Yp5.pJ.aK.pK#3#2(5/u1$Zp5.pJ.aK#3#2.pK(5/m3$\
Zp5.aA.oC#3#2#4(5/Q$Yp5.aA.oC#4#3#2(5/
Algebra.TensorProduct.instMul._proof_2 1 W3$lx2#7#4#6#5.p1.s1#2#0(8/
Algebra.TensorProduct.instNonAssocRing 1 uG$ce9.eD#2(2/
Algebra.TensorProduct.instNonUnitalNonAssocSemiring._proof_2 1 YJ!vI/
Algebra.TensorProduct.instNonUnitalNonAssocSemiring._proof_4 2 jK$ni3#C#C.k8.aC.iB.iB.t9.nD.YC.iE\
.qB(B/E!pK/
Algebra.TensorProduct.instNonUnitalNonAssocSemiring._proof_5 2 aF$ni3#C#C.k8.k8.eB.eB.u9.u9._B._B\
.mB(B/Z4!~I/
Algebra.TensorProduct.instSemiring 1 aA$XZ9.s1.v9(2/
Algebra.TensorProduct.instSemiring._proof_11 1 m3$lx2#7#4#6#5.m1.w1.c2.l2(8/
Algebra.TensorProduct.instSemiring._proof_3 3 sG$ni3#8#8.o5.w7.Y7.Y7.X6.v9.u7.qA.g7(B/5$_~6.w7.o5\
.y8.f9.sC.fD!vG#0(8/8!yG/
Algebra.TensorProduct.instSemiring._proof_4 2 xA$ni3#8#8.o5.o5.w6.w6.f7.f7.q7.q7.Y7(B/r4!eF/
Algebra.TensorProduct.instSemiring._proof_5 1 ~F!sF/
Algebra.TensorProduct.instSemiring._proof_8 1 m3$lx2#7#4#6#5.m1.w1.c2.l2(8/
Algebra.TensorProduct.isScalarTower_right 6 gh1$qn3.iY1.zY1.hb1!ch1.yd1.We1.oa1(7/E$_g3.iY1.hb1._\
d1.mb1.Ye1.qb1#1#0(8/J$qn3.iY1.zY1.Ya1!ch1#3#2.oa1(7/l7$an3.bL.sL.cl1!vp1.vk1#3#2(7/E$_g3.bL.cl1.\
Zo1.ql1.bo1.tl1#1#0(8/G$an3.bL.sL.cl1!vp1#5#3#2(7/
Algebra.TensorProduct.leftAlgebra._proof_1 1 ~Q!_Q/
Algebra.TensorProduct.leftAlgebra._proof_2 1 ~M!_M/
Algebra.TensorProduct.lift._proof_1 1 jK!cK/
Algebra.TensorProduct.lift._proof_2 3 cB$~bA.z2#D#B.g3.x3.~5$zr6.z2#E#D#B#9#8#4#7#3.g3!ZB(B(7/u2$\
XcA.i4#C#B.v4.f5.~5$~r6.i4#F#C#B#A#6#4#5#2.v4!yD(B(7/k1!dF/
Algebra.TensorProduct.lift._proof_8 1 W7$uk4#B#A#9#8#7#6#5#4#3#2(A/
Algebra.TensorProduct.lift._proof_9 1 e6$uk4#B#A#9#8#7#6#5#4#3#2(A/
Algebra.TensorProduct.mul_apply 1 yC$uu5#F#C#E#D._7.X8#A#6(8/
Algebra.TensorProduct.mul_one 2 kF$uu5#D#A#C#B.fA.kA#8#4(8/mZ1$p4.jh1!uo1(2/
Algebra.TensorProduct.one_mul 1 im1$p4.zg1!bm1(2/
Algebra.TensorProduct.ringHom_ext 2 kk1$fn5.ie1#A.of1.rf1#8#3#2(7/K$fn5.ie1#A.of1.rf1#7#3#2(7/
Algebra.TensorProduct.sMulCommClass_right 6 of1$qn3.vX1._Y1.lZ1!kf1#3#2._Z1(7/d1$_g3.vX1.ta1.bd1.\
xa1.ed1._a1#1#0(8/3$qn3.vX1._Y1.lZ1!kf1#3#2.Ya1(7/r7$an3.WL.bM.lj1!mo1#5#3#2(7/O$_g3.WL.dk1.lm1.h\
k1.om1.kk1#1#0(8/K$an3.WL.bM.dk1!mo1#5.tl1.wl1(7/
Algebra.TensorProduct.tmul_one_eq_one_tmul 1 kH!dH/
Algebra.adjoin._proof_1 1 y3$tv2.k2.n2$lkA#5#6.~1#0(4(3/
Algebra.adjoin_eq_span 4 rY1$msA#D#C.oF._M.aN.wO(6/rF!go1/vM$x1.qe2.te2!Xf2#0(4/Wd1!~l3/
Algebra.adjoin_induction 5 hP$uoA#K#J#I#H#G(5/r5$sY4#D#C#B#A#9.jE#0(7/4$zr3$kb3#B.u9.XA.eA.oR(5$k\
b3#B.u9.XA.eA.oR(5#7,oRH#0(2^$sY4#C#B#A#9#8.eA.nR(7#4.nR(1(4/e4$poA#K#J#I#H#G(5/X2$zr3$kb3#B.u9.X\
A.eA$qq3.nQ#C.qQ.vQ.~Q.mb1(6(5$kb3#B.u9.XA.eA$qq3.nQ#C.qQ.vQ.~Q.mb1(6(5#7$qq3,nQH#D,qQH,vQH,~QH,m\
b1H(6#0(2^$sY4#C#B#A#9#8.eA.mb1(7#4.mb1(1(4/
Algebra.adjoin_union_coe_submodule 2 vM!nM/i3!fO/
Algebra.algebraMapSubmonoid._proof_1 1 t1$dx2#3#1.J.N(4/
Algebra.det_lsmul 3 a6$tu5#6.u1#5.j4.p2(5/i4$tu5#6.u1#5.j4.p2(5/e9$nw8.r2#6.c3.m3.Y4(5/
Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two 1 _L&bt7#A#7.rI.q7!rK(5/
Algebra.discr_eq_discr 5 wC$_J#9#9$S^.i8#5#4#3(6/e9&dY8#6#5#3.x5.i3!zL(6/0$tvB.nI.nI$2^.j2.i3.x5!\
ZM(6/xE$cY8.pU#0(2/l1&eY8.pU.eU!Wb1(3/
Algebra.discr_not_zero_of_basis 4 WC$meB#B#9#8#A#6.bB(6/nk1$zg8#E#D.tR.fS.oS.yd1#H.hj1.ri1.tl1(A/\
WF$re2#G#F#G.Xp1.op1.rp1.xp1._p1.mX2.rY2.yY2(B/p3$uq3.dT#C,ga1F,ji1F.aY1.XZ1!bj2#0(8/
Algebra.discr_of_matrix_vecMul 1 eI&ib9#9#5.ZB._4.ZA.bB.f5!XD!xB!xG(A/
Algebra.finite_iff_isIntegral_and_finiteType 1 f3$ds6#5#4#3.i2#1#0(6/
Algebra.gi._proof_1 1 Z4$fw1#5#1.d3!X4#0(5/
Algebra.gi._proof_3 1 h4$fw1#5#1.l3!f4#0(5/
Algebra.isAlgebraic_iff_isIntegral 1 n5!g5/
Algebra.isAlgebraic_of_not_injective 1 yF$mX6.w8.w8$S^.r4.o5._7!xF(6/
Algebra.isIntegral_iff 1 o2$os6#4#3#2#1#0(5/
Algebra.leftMulMatrix._proof_1 3 YJ$~r5#8#7.a7#6#5#4.j7.l8(8/1$acA.m8#7.a7.h9.aA.wH!YJ(7/k2!iL/
Algebra.leftMulMatrix._proof_2 1 sO!lO/
Algebra.leftMulMatrix._proof_3 2 mJ$~r5#8#7.a7#6#5#4.j7.l8(8/o5$Y1$dq4.n1$r_6.f5.w2.m5.b6.v6.nA(6\
.rB(3$f9.w2.nA.vK(3$ea7.f5.w2.n1.cC.pB.b6$ye7.f5.w2.n1.a6(4$io6.f5.w2.n1.nL.tL$yr3.f5.w2.n1.a6(4$\
mX7.f5#8#8.pM.w2.n1.f8.f8.lL.rL._M.bN$yr3.f5.w2.n1.a6(4$wdA#8#8.w2.n1.f5.u1.u1.e3.n3.y4.e5.W2$yr3\
.f5.w2.n1.a6(4$ldA#8#8.w2.n1.f5.u1.u1.e3.n3.y4.e5.W2.W2!b2!b2.a6!rO(H(E(E(7.v6.nA(A!qJ(4/
Algebra.leftMulMatrix._proof_4 1 wQ!pQ/
Algebra.leftMulMatrix._proof_5 2 ~L$nxA#B#9#A._C.bD(5/zF$h7#B.xW1.kU$cn8#6#B#4#4.fU.uW1.hU!ea1#1#\
1$vP#6#1(2#0#0$vP#6#0(2(E(4/
Algebra.leftMulMatrix_eq_repr_mul 1 yK!rK/
Algebra.left_comm 1 p7$tr3#6.x6.l3$fx6#6.u2.b2#2$ms6#7#6#5#4#3#1#2(7#0(6(4/
Algebra.linearMap._proof_1 1 ZA$qsB#6#5#4#3#2#1#0(7/
Algebra.lmul_algebraMap 1 X3$lxA#5#3#4.R.Y1(5/
Algebra.lmul_isUnit_iff 1 w7!v7/
Algebra.lsmul_eq_smul_one 1 s5$kxA#A#7#8#4#3(5/
Algebra.map_leftMulMatrix_localization 2 md1$wi6#I#N.kH.fJ(4/8$cW7.iV#6.lV.qV.uZ1.pa1!sd1#1(8/
Algebra.mem_adjoin_iff 1 d8!c8/
Algebra.mul_smul_comm 1 e7$XmC#7#6.W1.n1$ts6#7#6#5#4#3(5#2#1#0(8/
Algebra.norm_algebraMap 1 rC$su5#6.f2#5.w4.W5(5/
Algebra.norm_eq_prod_embeddings 1 sY3&ot2#H#G$tm8.e~1.fd2.hd2#H.Xc2$yz7.nj2.nj2.nj2.lX3.oz2#4(6(6\
.pX3.lw2.nu2.dt2.Xs2#0!mY3!aX3!iz2(C/
Algebra.norm_eq_zero_iff 3 al1$zx1.hZ1.zW1.lZ1.qZ1.af1.pf1!Xl1#0(8/rL$my3#F,_l1F.aV!pY1#7.qX1!va2\
(7/W9$sB#G.tf2.Zf1!qj2(4/
Algebra.norm_localization 1 ym1;rm1E/
Algebra.norm_ne_zero_iff 1 _5$XH.r4.e5!z5(3/
Algebra.norm_zero 2 xN$yY4#8#8#7.hE.i5.i5.dE.vE.z7.nF.j7(B/b2$gh8#8#7#6.r7.z7#2#1#3(8/
Algebra.subsingleton_id 1 n5$rr6#4#4#3#2.O.T#1#0$jv5$noA#4#4#2.O.T(5$woA#4#2(2(2(9/
Algebra.toModule._proof_2 2 X7$dX4.m3#5#4.h3.l3.v3!~6(7/P!o7/
Algebra.toModule._proof_3 1 o5$r3.z1!g5(2/
Algebra.toModule._proof_4 1 c6$W~1#6#4.r4#1#0(5/
Algebra.toModule._proof_5 1 WA$lg2#6#4.g5.k5#0(5/
Algebra.toModule._proof_6 2 k7$rP#4.Z3.b5!b7#0(5/8$r3.j2!l7(2/
Algebra.traceMatrix_localizationLocalization 1 ic1$xi6#F#O.hJ.uF(4/
Algebra.traceMatrix_of_basis_mulVec 7 tn1$re2#9#8#9.WB.sE.XB.zE.WF.sF.nd1.me1(B/9&ap5#9#7.ok1.nd1\
.ld1.oe1.em1!~k1!tn1!bm1(A/s3$us5#8#8#7#8.w4.w4.g7.x4.n7.q7.X7(B/nQ&w2#7#5.md2#1.l9!am2(6/2&bp5#7\
#5.l9.rl2.he2.ro1#1!xe2!nc2!gm2(A/2$o~6.r7#7#8.b8.i8.ro1.m9!jm2(8/1&Zp5#8#6.so1.qe1.qd1.n9!yr1!ao\
1!mm2(9/
Algebra.traceMatrix_of_matrix_vecMul 6 ez1$re2#B#A#B.lH._H.XI.dI.gI.aq1.hn1.iu1(B/vN$re2#B#A#B.lH\
._H.XI.dI.gI.aq1.ck1.oo2(B/O&ft7#B#9.hn1.ck1.ae1.to2.u_1!or2!ar2(9/B&dt7#A#8.de1.iQ.yl1.ca1.fQ!rm\
1!bs2!rk1(A/6&ct7#9#7.u7.lQ.iP.zR.jY1.ea1!qR!fU!wa1!wZ1!gs2(D/4&jJ#9#7.u6.lC.u7!nE!os2(7/
Algebra.trace_localization 1 kn1;dn1E/
AlgebraNorm.instFunLikeReal._proof_1 1 o6$hcA#5.h6.k6.m6#0(5/
AlgebraNorm.restriction._proof_1 1 zB$x1$K#6.t6$xB#6.e5.n6(3(3.o6$xg2#6.e5#1.n6(4!yB(4/
AlgebraNorm.restriction._proof_6 1 h6$_q2.p2#8#7#6#5#4.v4!e5#2#1.g6(B/
AlgebraicClosure.Monics.map_eq_prod 3 ~R!_R/eI!dk1/r3&cp5#3#2.mS.~U!zn1(5/
AlgebraicClosure.hasEnoughRootsOfUnity 1 i6$hg9#3#2.m1.v1.v5(5/
AlgebraicClosure.instCharZero 1 Y3$zs6#2#1(2/
AlgebraicClosure.instField._proof_1 1 lB!cB/
AlgebraicClosure.instIsAlgClosureOfIsAlgebraic 1 i4$jsB#5.p1#4.w1.a2(5/
AlgebraicClosure.isAlgClosed 1 g3$np4#1.9.j2.c3.a2(5/
AlgebraicClosure.isAlgebraic 5 l2$vs2#2#1(2/oZ1$YX4.tO.nP.YR.rR.dT#4.iZ1(7/vX1&hY8#9#8.m_1.yW2.Za\
1!jd2(6/4&gY8#9#8.Xp1.yx1.mn1!ty1!xw1!~d2(8/2&fY8#9#8.dg1.bh1.zl1!~h1!qm1!Ye2(8/
AlgebraicClosure.le_maxIdeal 1 q3$Yl4#1#0(2/
AlgebraicClosure.maxIdeal.isMaximal 1 q3$Yl4#1#0(2/
AlgebraicClosure.spanCoeffs_ne_top 9 ze3$uZA#J#C.ut2.zt2.Wu2#6;me3F(7/oG&ox1#C#A.gs2.k_2.Yu2!yW3!\
kv3(7/p8$YX4.lm2#D.xv3.tf3.~q2.Wy3.ry3(7/_5&rx1#D#B.db4.iW4!Zd4(5/1&qx1#D#B.iW4.xY4.kW4!ae4!~a4(7\
/1&px1#D#B.ty3.iW4.jZ4!aY4!be4(7/a2$fZ4.oY2#A.se4.ev1(4/Z9$oaA.oY2#A.se4.ev1.ef4(5/X1!nq4/
AlternatingMap.instAdd._proof_1 2 ~8!_8/8!~8/
AlternatingMap.instAddCommGroup._proof_1 2 t4$sj2.i1.k1#3.h4(4/i5$k~1.o5#5$xx1.W6.o5.Z6.j6$ty1$1.\
W6.W6$z~1$1.W6$dx1#A#9#8#7#6#5.z5#3#2$1.m9.w9!XA(D(3#0#1(6(5(3/
AlternatingMap.instAddCommGroup._proof_2 3 x5$sj2.i1.k1#3.l5(4/m3$k~1.s6#5$xx1.a7.s6.d7.n7$ty1$1.\
a7.a7$z~1$1.a7$dx1#A#9#8#7#6#5.X7#3#2$1.v8.Y9!f9(D(3#0#1(6(5(3/a1$k~1.s6#5$xx1.a7.s6.d7.n7$ty1$2.\
a7.a7$z~1$2.a7$dx1#A#9#8#7#6#5.X7#3#2$2.g3.t9!kA(D(3#0#1(6(5(3/
AlternatingMap.instAddCommGroup._proof_3 3 x5$sj2.i1.k1#3.l5(4/m3$k~1.s6#5$xx1.a7.s6.d7.n7$ty1$1.\
a7.a7$z~1$1.a7$dx1#A#9#8#7#6#5.X7#3#2$1.v8.Y9!f9(D(3#0#1(6(5(3/a1$k~1.s6#5$xx1.a7.s6.d7.n7$ty1$2.\
a7.a7$z~1$2.a7$dx1#A#9#8#7#6#5.X7#3#2$2.g3.t9!kA(D(3#0#1(6(5(3/
AlternatingMap.instAddCommGroup._proof_4 2 y4$sj2.i1.k1#3.m4(4/_2$k~1#2#9|#5$xx1$iW3#A#9#8#7#6#5.\
s6#3#2(9#2#9|#2#9|#6^$Wt6#A#9#8#7#6#5.s6#3#2(9$ty1$2$iW3#A#9#8#7#6#5.s6#3#2(9$iW3#A#9#8#7#6#5.s6#\
3#2(9$z~1$2$iW3#A#9#8#7#6#5.s6#3#2(9$dx1#A#9#8#7#6#5.s6#3#2$2.h2.X7!u7(D(3#0#1(6(5(3/
AlternatingMap.instAddCommGroup._proof_5 3 k6$sj2.i1.k1#3.Y6(4/g5$k~1.f7#5$xx1.t7.f7.w7.a8$ty1$1.\
t7.t7$z~1$1.t7$dx1#A#9#8#7#6#5.q7#3#2$1.cB.lB!sB(D(3#0#1(6(5(3/a1$k~1.f7#5$xx1.t7.f7.w7.a8$ty1$2.\
t7.t7$z~1$2.t7$dx1#A#9#8#7#6#5.q7#3#2$2.W4.aC!xC(D(3#0#1(6(5(3/
AlternatingMap.instAddCommGroup._proof_6 2 W4$sj2.i1.m1#3.q3(4/o3$k~1.x4#5$xx1.f5.x4.i5.s5$ty1$1.\
f5.f5$z~1$1.f5$dx1#A#9#8#7#6#5.c5#3#2$1.~6.f7!m7(D(3#0#1(6(5(3/
AlternatingMap.instSMul._proof_1 2 sA!rA/8!sA/
AlternatingMap.instSub._proof_1 2 m9!l9/8!m9/
AlternatingMap.map_perm 4 WB$_x7#5#B#1(3/fE!aP/0$Xt6#I#H#G#F#E#D#C#B#A#9.XN#8#3#2!gP(F/u3$fc7#A#8\
#7#3#2!aP(6/
AlternatingMap.map_swap_add 1 lJ$Yt6#E#D#C#B#A#9#8#7#6#5#4#3#1#2!kH.X5(G/
AlternatingMap.map_update_self 1 w4$sB#C.m2.c2!p4(4/
AlternatingMap.map_update_update 1 h5!a5/
AntilipschitzWith.comap_uniformity_le 1 vK$xh2$d2#3$E$d2$d2$d2.l8.jD.zB(6.kD.k2!uK$sr2.jD.zB(2(7/
AntilipschitzWith.ediam_preimage_le 3 n7$Xf1$d2.f4.k4.y1$YK$d2.s3(2!~5!m7.u3(8/2!n7/0$WM.W5.g4.l4\
!a5!q7(5/
AntilipschitzWith.injective 1 s5$qM$d2.y3.l2.b3!l5(5/
AntilipschitzWith.properSpace 2 p5$ku8#C#2.r4#8#1#0(6/X5$ko1.bA.bA$S^.z5.X6.f6!qA(6/
ArithmeticFunction.IsMultiplicative.iff_ne_zero 3 vD$rP#9.eA._A!_C.WB(5/m5!fJ/G$ea1#A.m8.zH.v9!fJ\
(5/
ArithmeticFunction.abs_moebius 2 e3&yX3.Z2.g2!d3!X3(4/s2&Zn3$Y6$2$xV$wO.n4(4.g2.Z2!q5!v3!j5(6/
ArithmeticFunction.abs_moebius_le_one 2 q3!p3/Z2&fm4.a1.~1!q2!t5(4/
ArithmeticFunction.cardFactors_eq_one_iff_prime 1 gA$rl8$1#1(2/
ArithmeticFunction.coe_mul 1 z3$WR.b1.x1.z2#1.~2#0!v3!y3(8/
ArithmeticFunction.coe_mul_zeta_apply 1 o6!h6/
ArithmeticFunction.coe_zeta_mul_coe_moebius 5 dK!WK/oE&jY8.kU.mU!oW1(3/0&iY8.eT.cW1.kT!uV!wY1(5/t\
U$ns3$1$1$yI.m_1.X_1#5!iX2(7/Y5!mc2/
ArithmeticFunction.coe_zeta_mul_comm 1 qB$kY9#5._A.XB.pB(4/
ArithmeticFunction.coe_zeta_smul_apply 2 jO!cO/y5!XT/
ArithmeticFunction.convolution_vonMangoldt_const_one 1 Y3&Xm9$uf8$3$o7.T$1$X1$3$cX1$q2,c2H$1,f2H,\
i2H$bt6#0(6(3^(4.w2.v1$Zt6!~2(5/
ArithmeticFunction.isMultiplicative_moebius 2 d4!c4/k4$pe4$1.f7(2/
ArithmeticFunction.moebius._proof_1 1 Z4&X2.i2!w3(2/
ArithmeticFunction.moebius_apply_one 1 g5$pe4$1.z3(2/
ArithmeticFunction.natToArithmeticFunction._proof_1 1 q3!h3/
ArithmeticFunction.ofInt._proof_1 1 Z4!w3/
ArithmeticFunction.vonMangoldt._proof_1 1 y1$kf1$1$ZM$iz1(3/
ArithmeticFunction.vonMangoldt_apply_one 1 l4&0$l4$m1$0%1$uA$0$Yw1(2(3(1.l2$yW1!i4(4/
ArithmeticFunction.vonMangoldt_le_log 3 i4&J$X1$0$cL$0.c3(2.i1(3$_P$0.c3(2(2/G&Yk6$l4.y1(1.j1.m1$\
Zw1!p2!j4(6/e3&b3.~5.p5.m5!u6!b8(5/
ArithmeticFunction.vonMangoldt_mul_zeta 1 v5&_2.Y2.i5.b2!q4!u5(5/
ArithmeticFunction.vonMangoldt_sum 12 x5$iH/1&J$X1$0.oU.o1(3$_P$0.t4(2(2/3&0$l4.p2(1.u1$Zw1!_5(4/\
iE&lQ.nD.jH.dH$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.s9(2(2(2(3#1.uF(6.cB.eB.pC$at6!XJ!vJ!pJ!wI(C/2&kQ.y\
9.sF.uF.~7.pC.sC!_B!iD!lK(9/1&_2.Y7.~7.b7!u8!oK(5/_B$bh2#6#4(2/0$bN#6!oW1(2/G$bh2#5#3(2/0$bN#5!aX\
1(2/6&rJ.uT.rQ.bS!dX1(4/3&mQ.rO.~Q.kS.rQ.bS.sL!lQ!~R!lT!jX1(A/
Array.foldlM.loop.eq_1 1 ~5!w5/
Array.foldlM_toList.aux 2 tC&an3.p3#2#1(3/yD&n2#3.lO#0(3/
Array.toList_push 1 j3!a3/
Associated.of_eq 1 e4!d4/
Associated.of_mul_left 1 ZI$pw3#D.d7#8.ZA.ZA(5/
Associated.pow_pow 3 nB$cO#A#A$S^,g7F#5#4#3(6/x2!eE/R!aF/
Associated.prime 2 xC$Y1$K#A.rB#8(3$K#A.oB.vB(3$Wa4#A.a9#4.oB#8(5!nC(4/8!xC/
Associated.refl 1 i3!Z3/
Associated.symm 1 s6$pv5#6#5#1#0(4/
Associated.trans 2 j6$oz5#9.e5#2.z3.W4(5/0!j6/
Associates.FactorSet.prod_eq_zero_iff 3 c6$nT.u4.W5$ht6#4#3(2$xA.x4.~4(2(4/~9!bG/J$ZR.XA.n6$Y1$R.\
XA(1.eF$XH.XA.aC!rC(3!tG(4!XF(4/
Associates.FactorSet.sup_add_inf_eq_add 4 eA$bM.V.l5.f6.d6.q6#0!g9!dA(8/v1$bM.V.l5.sA.d6.vA#0!vB!\
XC(8/o9$Y1.qJ.vK!hL!qL(4/2!tL/
Associates.FactorSet.unique 7 c7!b7/u3!vA/1$x1.a8.h8!_8!WB(4/t2$x1.wC.~C!dD!uD(4/fF#4/w2$x1.aG.ZF\
!vG!zV(4/0$k2$K$o5.hC(1.jC$e7.hC#1(2(3.ZF$hWB.hC#3#1(3!_V(4/
Associates.coe_unit_eq_one 1 y2$dz4.P.W1.Y1!t2$v_A.P.W1#0(3(5/
Associates.count_mul 1 cW1&ip3.ZP.aT.YN.YT.cS.hQ!yV!iV!qT!zS(A/
Associates.count_ne_zero_iff_dvd 4 b9$xp3#9#8#3#1(4/a3!fC/o1&ch1.Y6!yD(2/0$nQ.Y6!zD(2/
Associates.count_some 1 uA$vb2.q8#3#5#2#1#0(6/
Associates.count_zero 1 gA$vb2.c8#3#4#2#1#0(6/
Associates.factors'_cong 4 y7!x7/r1!n9/e8$x1.lF.zF!fG!wH(4/2$x1.dB.sA!yB!zH(4/
Associates.factors._proof_1 1 hC$dt1.iB.iB,jBH^.lB.pB.sB!fC(6/
Associates.factors_eq_some_iff_ne_zero 1 n5$zzB.u1._1.s2(3/
Associates.factors_eq_top_iff_zero 2 W7$it3.p1.a3.e3$x8$kw7.p1.a3.e3(3$ucB.p1.a3!t6.e3(4(2#1.p4.X\
4,_CF(8/d4$Y1.a8.jA!ZB#0(4/
Associates.factors_mul 1 Z7$bM.i3.v4.y4.g5._4.g5!~6!Y7(8/
Associates.factors_prod 1 wA#0/
Associates.factors_subsingleton 2 w8$cO#9#9$S^.i4#5#4#3(6/d5$dt1._1._1,i1H^.n1#1.k3!XE(6/
Associates.finite_factors 1 jC!iC/
Associates.instCommMonoid._proof_10 1 h6$kW3#5#4#2#1#0(5/
Associates.instCommMonoid._proof_11 1 m6$kW3#6#5#2#1#0(5/
Associates.instIsBotOneClass 1 y1$YqC.T.b1#0(3/
Associates.irreducible_mk 2 mP$sZB#9.pE#4#2(4/P$WU.a3.X4.o1!fQ(4/
Associates.isUnit_iff_eq_one 1 p5$WeC.H.N#0$kv5,l2F$it6#2#1(2(2(4/
Associates.isUnit_mk 1 s5!l5/
Associates.le_of_count_ne_zero 1 ~6$Zh2.t3(1/
Associates.le_singleton_iff 1 m9$i3.y7.~4!e9(3/
Associates.mk_dvdNotUnit_mk_iff 3 p8.j8/hG$x1$r1.cN$vE#A.xJ#5(3(2.dN$fz2$vE#A.xJ#5(3.cN#3(3$w_A#A\
.oI#5#1(4(4/c5$WU.h3.Z4.x1!bU(4/
Associates.mk_dvd_mk 2 e6.Y6/W2!e8/
Associates.mk_eq_one 1 s4!l4/
Associates.mk_ne_zero' 3 p8$XH.Z7.u7!i8(3/0!p8/0!q8/
Associates.mul_mono 2 sB$kW3#B#A#9#3#1(5/c2$kW3#B#A#9#7.o8(5/
Associates.prime_pow_dvd_iff_le 1 xB!qB/
Associates.prime_pow_le_iff_le_bcount 1 yR!rR/
Associates.prod_add 1 zH!sH/
Associates.prod_le_prod 1 l7!e7/
Associates.quot_out_zero 2 u2!t2/m1!Y4/
Associates.rel_associated_iff_map_eq_map 1 u6$Y1.r3$r1.q3.N(2$pH.N.q3(2$i3.q3.N!o6(3(4/
Associates.sup_mul_inf 2 nG$oY6.b2!aG.~7.Y8(4/d7!oN/
Associates.ufm 1 m3$x1.j2.Z2!c3!l3(4/
Associates.unique' 1 lF$x1.dB.jB!_B!kF(4/
Asymptotics.Filter.Tendsto.isBigOTVS_one 4 iV!hV/hK$gi6$g3$dz1$Yx3$fj1.ap1.tp1(6/Wx1$Y1.ik3.ck3!q\
k3#2(4/y3$WM.gb3.jb3.~b3!xk3!ro3(5/
Asymptotics.IsBigO.mul_isLittleO 1 oI$bl4#I#H#F#A#8#C.aD.dD#6.iE!nI(B/
Asymptotics.IsBigOTVS.prodMk 1 yi1!xi1/
Asymptotics.IsBigOWith.add 4 Y5!X5/n2$al4#C#A#B#6#2#5#4.s1#9#0(A/l3$al4#C#A#B#7#3#5#4.s1#9#1(A/c8\
&yQ.yH#A.~H#9!rI(5/
Asymptotics.IsBigOWith.exists_pos 1 p4&x4.n2.o4(2/
Asymptotics.IsBigOWith.isBigO 1 v2$k2.f1.u1!m2!u2(4/
Asymptotics.IsBigOWith.mul 3 zS&mY8.rL.gM.jM#6#5!hR(6/y1&lY8.dM#5.jM.bM#6.gM#0#1.tU!bU(A/1&kY8.wK\
.bM.dM#6.gM#5.jM.rL!yL!wU!zS(B/
Asymptotics.IsBigOWith.pow'._f 3 kK&lw2.kB$G$0$P.YH(3!uJ(3/a1$nt6#G#F#D.xA.bG.ZH.kB.kH.uH#9!oL!kK\
(C/o2&~d1#9(1/
Asymptotics.IsBigOWith.right_le_add_of_lt_one 1 t9$x1$nr3#8$xv4#8#8#8$ra6#8$tj4#8$zj4#8$li4#8$sr5\
#8.s3(2(2(2(2(2.~3$ud9#8$xd9#8$loA#8$ruA#8$fl6#8.r3(2(2(2(2.w3(3(6.z3(3$nr3#8.~3$xv4#8#8#8$ra6#8$\
tj4#8$zj4#8$li4#8$sr5#8.s3(2(2(2(2(2.z3.w3(6(3$prB#8.r3.~3.w3.z3(5$Xe7#8.r3.x3.z3(4(4/
Asymptotics.IsBigOWith.right_le_sub_of_lt_one 2 jO&mf2.X8.qN.c8$G$0$P.n4(3#7!eO$Y1$V$0.vF$m1$0%0$\
i2$0$u2$0.rD(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.oD(2(2(2(2.n4(3(4$V$0.vF$m1$0%0$i2$0$u2$0.rD(2(2(3.n4(\
4$p5$0.oD$e1$oU$0.zE$e1$pU$0.YF.cF$4$qW1$0$g1$e1$6(4(5(4.n4(5&zV#7#2(2(4$_5$0.oD.n4$mA$0$v4.n4$m1\
$0%0$i2$0$WI(2(3&zV#7#2(2(5(4$WpC#9$ZeA#9#8(2.W8(3!YO(A/2&lf2.X8.c8$G$0$P.n4(3!jO(4/
Asymptotics.IsBigOWith.rpow 4 xE$Yd1.XD(1/d1$Yd1.cD(1/V&_y1.nD.cF.jD!yG(4/1&pt2.aD._D.gD.jD.cF.nD\
!ZE!aG!_E!ZH(A/
Asymptotics.IsBigOWith.trans 3 e6$lt6#F#D#C#7#5#4#3#A#9#1(A/w2$kt6#F#E#D#8#6#5#3#B#A#2(A/g7&WZ3.e\
E#B.yE#A.hE#1!pF(7/
Asymptotics.IsBigOWith.trans_isLittleO 1 v7$qt6#H#F#E#8#7#6#C#B#4.~5#0(B/
Asymptotics.IsBigOWith.weaken 1 W6&iS#8#7.W5#2.~5(5/
Asymptotics.IsLittleO.add 2 n8&W8#1#0(2/f1&h6#1(1/
Asymptotics.IsLittleO.def' 1 q4$ot6#A#9#8#7#6#5#4#3#2!p4(A/
Asymptotics.IsLittleO.isBigOWith 1 r2&8/
Asymptotics.IsLittleO.mul_isBigO 1 nI$bl4#I#H#F#B#9#C.aD.dD#7.hE!mI(B/
Asymptotics.IsLittleO.pow 3 uK$_vB.mH.mH$S^,XGF#5#4#3(6/i4!aO/Y3!dR/
Asymptotics.IsLittleO.right_isBigO_add 2 x6&bn3/7&cn3/
Asymptotics.IsLittleO.rpow 2 s6$qj1.r3!g6(2/5$mt6#9$0$0$zW1$zW1.t3#1.c3.h3#7!x6!m5(C/
Asymptotics.IsLittleO.trans_isBigOWith 1 v7$pt6#H#G#F#9#8#6#D#C#5._5#0(B/
Asymptotics.IsLittleOTVS.prodMk 1 ak1!Zk1/
Asymptotics.IsLittleOTVS.smul_left 1 ss1$Xf1$d2.sg1._q1.mL$YK$d2.~r1(2!fs1#0._f1(8/
Asymptotics.IsLittleOTVS.trans_isBigOTVS 1 oh3$Xf1$d2.jg3.ng3.lN$YK$d2.dg3(2!bh3#0.ci2(8/
Asymptotics.IsLittleOTVS.zero 2 wS$izB#F.uS#E#B#9#3;eSA(7/y3$qM$d2.zP._S.eV!mW1(5/
Asymptotics.isBigOWith_const_const 2 hA&Zz6.W3$G$0$P.m3(3.m3!YA(4/0$Y1.j6.q3!u6!hA(4/
Asymptotics.isBigOWith_iff 1 s3$i3.W1.X2!m3(3/
Asymptotics.isBigOWith_of_le 1 a4&sP.z1.h2!Z4(3/
Asymptotics.isBigO_iff 1 s4$i3.T.a2!k4(3/
Asymptotics.isBigO_iff_isBigOWith 1 _2$i3.T.k1!u2(3/
Asymptotics.isBigO_one_iff 1 x6&cx4#1.~3!k6(3/
Asymptotics.isLittleOTVS_iff_isLittleO 27 jC$gi6$g3$dz1$Yx3$fj1.vB.iC(6/uR$ug7#D#C#B#A#9#8.fT#6#5\
.kT#3#2#1#0$0$0.dI.dI.sc1.~c1.ad1.fd1(M/ls1$c6.Zw2,Zo49$_Z5#3(1#1(4/jT!Zy3/S!Wz3/b4!cX4/Z1!gY4/w1\
!ba4/s8$c_2$d2.cm3.pl3.sM.Wl3!Xo3!ti4.rk3(8/t1!ik4/n4$cB.bm4.um4.bm4&6,ij2H,yk4H$G$0$P,ij2H(3,Zl4\
H#9#0$_5$0,mv4H,ij2H$mA$0$v4,ij2H,cIH#9(5(4$_oC#V,np4H,xk4H(3(8^.um4&7,yk4H,ij2H,Zl4H$G$0$P,ij2H(\
3#0$Y1$V$0$l2$0,hl4H(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,mv4H(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0,m\
v4H(2(2(2(2,ij2H(3(4$V$0$l2$0,hl4H(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,mv4H(2(2(2(2(2(3,ij2H(4$p5$0\
,mv4H$e1,xn4H,ij2H(5#9(4$_5$0,mv4H,ij2H$mA$0$v4,ij2H,cIH#9(5(4$~oC#U,uX4H,xX4H(3(8^(4/2!fp4/_1$ZW\
2$d2.~k3.zX4.fq4.tp4#0$iY7#A.qp4(2(7/o2&8/Y3$pg1$g3#1$fj1.iw4$Xs1$g3.wv2(2#0(6/f1#5/1&9$G$0$P.fv4\
(3#3.rz1$Y1$V$0$l2$0.hl4(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.mv4(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$\
0.mv4(2(2(2(2.fv4(3(4$V$0$l2$0.hl4(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.mv4(2(2(2(2(2(3.fv4(4$p5$0.m\
v4$e1.xn4.fv4(5!gy4(4!Xx4(5/qZ1!~~5/Q!wW6/w1!rY6/d2!za6/n3!le6/w9$c_2$d2.lp5.pl3.sM.Wl3!Xo3!eo6.w\
m5(8/2$c_2$d2.np5.ap5.sM.Wl3!Xo3!ho6.ym5(8/b1!jp6/I$Xf1$d2.ym5.Wp5.sM.Wl3!xn3!cq6.wm5(8/0$WM.um5.\
zm5.Xp5!rp6!dq6(5/
Asymptotics.isLittleOTVS_iff_smallSets 1 xV$Xf1$d2.gU.kU.uD$YK$d2.qQ(2!YV!wV.YT(8/
Asymptotics.isLittleOTVS_iff_tendsto_div 4 ~j1$jmC$g3#0.iF(3/i2!hm1/e3$r3.dp1$pX3#2(1(2/k1$r3.hq1\
$Y1.Wq1$i7$g3#2.sq1(3$bX2#2(1#1(4(2/
Asymptotics.isLittleOTVS_insert 1 fJ!YJ/
Asymptotics.isLittleOTVS_one 12 wF!vF/qR!kh1/rV$c6.gc2.bc2$_Z5#5(1#3(4/~2!yj2/ic1$la1$0$g1$e1$6(4\
/6$r3.ro3$~w1$0$WI$Yw1!pq3.po3!jp3(6(2/8$Xf1$d2.eh3.gi3.zO.tw4!gk3!Xr3.wb2(8/2$~z2$d2.jW2.mX2.qh3\
.fh3#2!Zr3(7/0$~z2$d2.jW2.mX2.fh3.Wg3!br3#0(7/eI&8/uN$WM.ky4$aa7#K$mW9#K.xz4(2#6(3.om2!f_4!d~4(5/\
e3$WM.ky4.om2.pz4!e~4!mY5(5/
Asymptotics.isLittleO_iff 1 ~5$i3.T.o2!t5(3/
Asymptotics.isLittleO_iff_forall_isBigOWith 1 i3$i3.T.y1!c3(3/
Asymptotics.isLittleO_one_iff 2 Z9&cx4#1.v6!s8(3/r3$Xh7#5#4$0#3.dB.j3.cC#0.iC(9/
Asymptotics.isLittleO_pow_id 2 e9$nb7#4.f3#0!X9(4/2$~vB#3#4|#3#4|$S^.b3.c3.g3!g9(6/
Asymptotics.isLittleO_pow_pow 1 x5$on1/
Asymptotics.isLittleO_zero 1 e9&aX1#2.n8#1.d9(4/
Balanced.smul_mono 1 hl1&lh1.Xf1$G$0$t4$0$l5$0$m5$0$d6$0.rj1(2(2(2(2.Wg1(3.~e1!fl1!xg1(5/
BddAbove.union 1 l9$k2.z5.a6!t6!k9(4/
BddBelow.insert 1 k1$j1$rN#0(1$ia3#1$_3#1#0(2(2$I#2(1#3$sW2#4$_3#4#3(2#1(3$tt6$vA#5(1$oX1#5#4(2$v\
f3#5$_3#5#4(2#3(3#2#1#0(6^^^^^^/
BddBelow.union 1 WA$j1$rN#0(1$ia3#1$_3#1#0(2(2$I#2(1$I#3(1$sW2#4$_3#4#3(2#1(3$sW2#5$_3#5#4(2#1(3$\
ut6$vA#6(1$oX1#6#5(2$vf3#6$_3#6#5(2#4(3#3#2#1#0(7^^^^^^^/
Bool.beq_eq_decide_eq 2 ~3$x6$y1.e1$aD$YX1.a1.d1!m3(3(4/k2$x6$y1.e1$f7$iP.a1.d1!w5(3(4/
Bool.cond_eq_ite 2 b3$gu1#4.c2#1!_2(4/j1$gu1#4.x3#2!k4(4/
Bool.cond_neg 1 l2!e2/
Bool.cond_pos 1 l2!e2/
Bool.countable 1 t1$kk7$y1$bD(2/
Bool.decide_eq_true 1 k5$Y1.a1$r1$F$y1.Y1$f7(3.W1(2$el4.Y1#1(2$hxB.W1#0(2(4/
Bool.decide_or 2 W5$YX1#6.q1#1(3/a3$iP#6.~5#1(3/
Bool.eq_false_of_ne_true 1 b1$~p3#1#0(2/
Bool.eq_iff_iff 3 s2$nd1/E$wJ.i1.d1$i3.i1.d1!~2(3(3/h1$wJ.q3.I$i3.q3.I!i4(3(3/
Bool.false_eq 1 w3$nhB$y1$aD#0(3/
Bool.fintype._proof_2 2 _4$r3.n3$zw3$y1$aD(2(2/f2$k2.q5.t5!y5$Z~8$y1$f7.d1(3(4/
Bool.instFinite 1 y4$x9$y1$uc2(2/
Bool.instTransOrd 3 r8#2/A#1/j5#1/
Bool.ite_false_left 2 t4$YX1#4.n1#1(3/b3$iP#4.w5#1(3/
Bool.ite_false_right 2 g4$YX1#4.l1#1(3/w2$iP#4.f5#1(3/
Bool.ite_true_left 2 h4$YX1#4.l1#1(3/v2$iP#4.g5#1(3/
Bool.not_eq_eq_eq_not 4 q4$pl3$y1.d1$aD(3/x1$nT.Y5.b5$zp3$x6$y1.a5$aD$_p3(4(4/e2$nT.n7.p7$_p3$x6$\
y1.d1$f7$zp3(4(4/d1$pl3$y1.a5$f7(3/
Bool.not_not 1 y1$k2.R$F$y1.O.O(3$zt6.O#0(2$_6$y1.O(2(4/
Bool.toNat_le 1 z2$ta9,FF.N$k2$F$1,FF.N(3$F$y1#1$f7(3$_t6#1(1#0(4(3/
Bool.true_eq_false 2 m1$q6.9$xo1$f7$_6$y1$f7(2(2(2/8!m1/
BooleanAlgebra.toBiheytingAlgebra._proof_1 1 r6!k6/
BooleanAlgebra.toBiheytingAlgebra._proof_2 1 a5!z4/
BooleanAlgebra.toGeneralizedBooleanAlgebra._proof_1 1 W8!v7/
BooleanAlgebra.toGeneralizedBooleanAlgebra._proof_2 1 p7!i7/
Bornology.IsBounded.measure_lt_top 1 e4$sp1#7#6#3.t2!d4#1!j3(7/
Bornology.IsBounded.subset_ball_lt 2 Y7&lc3#3.h3.r4(3/o1&lc3#1.h3.p8(3/
Bornology.IsBounded.thickening 2 wA$x1.x9.YA$mu8#7#9#8#6#1#4(6#0(4/B&jb9.p7.v7.z7#7!g8!wA(6/
Bornology.IsBounded.uniformContinuousOn_smul 3 oK&A#1$G$0$P.eF(3#0$Y1$V$0$l2$0.ZJ(2$m1$0%0$i2$0$u\
2$0$p6$0$y5$0$o6$0.uH(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.uH(2(2(2(2.eF(3(4$V$0$l2$0.ZJ(2$m1$0%0$\
i2$0$u2$0$p6$0$y5$0$o6$0.uH(2(2(2(2(2(3.eF(4$p5$0.uH$e1.tI.eF(5&x8#5#3(2(4(4/_p1&Zm9#E#I$G$0$P.zg\
1(3#D$_5$0.uH.zg1$mA$0$v4.zg1.a2&x8#I#G(2(5(4(5/6&Ym9.XT.~V.YW1.cT.WU.gU.gT#I#E$G$0$P.zg1(3!yW1!q\
V!oT!qj1!pk1!Xd1!ug1!ne2(I/
Bornology.cobounded_eq_bot_iff 2 Y5$wJ.q3.K!x4(3/2$i5.K.W1.O!a5!c2(5/
Bornology.comap_cobounded_le_iff 1 lA$c6$yQ.Y2.lB.nB.s3$qm4.Y2.bB,Z4F(3(5,a4F$XkB#6#4,Z4F(3$c6.z3\
$yQ.Y2.lB.nB.s3$qm4.Y2.bB,Z4F(3(5$ahB#7#6#3.s3#1(5!j4(4(4/
Bornology.isBounded_biUnion 2 Y5$lhA#4#5,a1F#5$H#6.V.Y1#3#0(5#3#1(1^^(4/l1$Yu6#8#2#1#5#0#3(6/
Bornology.isBounded_compl_iff 1 t4$i5.K.f1.P!d2!s4(5/
Bornology.isBounded_empty 1 Y3$qfA#1#0.F$Xq5#1(1(4/
Bornology.isBounded_singleton 1 k2$Y1.J.d1!z1!j2(4/
Bornology.ofDist._proof_3 2 ~N&xc5.rL.vL.jM#4.yL!pM!sN!zN(8/c3&yc5.kP#5._J.mD.zO!YR!c1!bP!mQ(9/
CStarRing.to_normedStarGroup 1 W8&lS$nu2#5$ceA#5.q7(2$e2#5%0$f2#5$oV#5$wS#5$xS#5$no3#5$nX4#5.q7(2\
(2(2(2(2(2(3(3.k5.m5!r7!k7$ln3#5.q7#1(3(6/
C_p_pow_dvd_bind₁_rename_wittPolynomial_sub_sum 32 xV&eH.WN$_E.~M.eV!rV(3(2/K&u~5#5$hr2.oM$2.rM.v\
M.yM.jU(6$Wx4.Y1,jc1F$m1$2%1$ld1%1(1(3(3.XN!gW1!yV.lW1(7/~2$lr1.lO.rN.oO.wO.XQ.sS!jZ1#3(8/l5&~Y3.\
lR#7!ze1(3/7&w~5#6.lc1.ha1.mR.hR.wQ!wc1!Xf1!hc1(9/M&v~5#5.ZQ.pR.uS!if1(5/wE!vu1/~2$fx2.g5.bs1.r5.\
ks1(4/ZI$lr1.n_1.vz1.q_1.z_1.iW2.ke2!xj2.ZX2(8/y8$lr1.n_1.vz1.q_1.z_1.iq2.ke2!us2.ZX2(8/l4$oZA.g5\
.bs1.r5.ks1.ft1.km2.rl2#0(8/jR$lpB.kq1.ua2#A#1(4/y1$l~5$2$dB#A#1(4/bE$c6.jc4.lc4$bt1.l~1#1(2#0(4/\
0&fi1#1#4!yc4(3/7$Zl2#4#1.fd3!zc4!ad4(5/5&WW6#4.fd3#1!bd4(4/2&ql3.yx3.mr3.tx3.m~1!uy3!id4(6/xD$ey\
3#5#2!er4(3/5&XW6.vq3.he4.ip3#B!lr4$kW1$1$hA#B.hp3(4(6/~5!lx4/o2$fx2.yZ2.av4.~p3.kv4(4/e8$ah3.yZ2\
.av4.co3.rw4.fw4.dp3#B(7/d3!kf5/3&YW6#B#A#9.ky4$wx1.hW5.av4.kW5.tW5.xW5.sZ5(6.my4.uZ5.hw4!aZ5!ic5\
!d_4!qf5(C/H$x1.rj3.ak3!kk3!fg5(4/1&~~5#A#9#4.eg3.jd3.td3!wi3!gg5(8/9&_~5#8#7#2.rv1.tX3.__2.xW3!v\
b3!mX3!lg5(A/2&z~5#8#7#2.op2.aq2.sl2.me2.rv1!eq2!hx2!xs2!ug5(C/0&y~5#8#7#2.aX2.me2.rv1!_j2!vg5(8/\
0&y~5#8#7#2.pv1$wx1.n_1.vz1.q_1.z_1$uZ5#7.a5.~r1.as1#7$wx1,ls1H,g5H,vs1H,zs1H,ft1H$t_6,YFH,xDH,dF\
H,nFH$xZ5$1,a5H$2,zAH$1$Xl5#9$1#1#0(4^(5.gp1(6(6^(5.Zq2(6.rv1!ub2!wg5(8/1&x~5#8#7#2.ht1$wx1.ls1.g\
5.vs1.zs1.ft1$wx1.~X2.x6.YY2.gY2.jY2#5(6(6.rv1!_x1!xg5(8/
CanonicallyOrderedAdd.list_prod_pos._f 2 lA$qI.w6.w6,z9H^$vl8#A#0(2(3/x5$WU.qE._D.vD!YG(4/
CanonicallyOrderedAdd.mul_lt_mul_of_lt_of_lt 1 xC$mlC#B.a4#6#5#4#3.j4#7$yy8#B.a4#9#0(4#2#1$fi6#B.\
h6.b4!j6#6(5$fi6#B.h6.b4!j6#4(5(D/
CanonicallyOrderedAdd.pow_pos 1 c5$WrC#7.n3#5.z2!p4!b5(6/
CanonicallyOrderedAdd.toAddLeftMono 1 u9!t9/
CanonicallyOrderedAdd.toMulLeftMono 1 y6$yc5#A#9#6#5#2(5/
CanonicallyOrderedAdd.toMulRightMono 1 X8$oy3#A#9#5#2#6(5/
Cardinal.addRightMono 1 v1$bxB$rk1.Y1$~j6$rk1$qeA$rk1$cx6$rk1$tu6(2(2(2$ju6(4/
Cardinal.add_one_le_of_lt 1 s5!r5/
Cardinal.bddAbove_image 2 q2$x1.Y2.e2!m2#0(4/2$Y1.i1.T!r1!s2(4/
Cardinal.canonicallyOrderedAdd 2 c8$gfC$ki2#1#0.o6.W8$ku6!a8(7/Q$yiB#1#1.X7#0$nv6#1(1!a8(6/
Cardinal.exists_infinite_fiber 2 f6#2!i3(1/vA!yG/
Cardinal.infinite_iff 2 ~3$wJ.o2.5!u3(3/1$i5.5.Z1.G!W4!f2(5/
Cardinal.instCharZero 6 c6#0/0!c6/0$x1.e4.q3!o4!d6(4/0$x1.q3.q2!_3!e6(4/0$Y1.a2.q2!e3!f6(4/1&qy4.\
Y2#2.h1#1!j2!y1!g6(7/
Cardinal.le_mk_iff_exists_subset 1 v6$i5.J.u1.i1!Y3!u6(5/
Cardinal.le_range_of_union_finset_eq_univ 5 l4!t3/u3$Yo2.Z2#7#4.r6(4/d6$Yo2.zA#A#7#2(4/h3$Yo2.zA#\
A#7.uC(4/l4$iiC$vc2$ev6.pL.nL#3(5/
Cardinal.le_sum 1 h2!a2/
Cardinal.liftInitialSeg._proof_1 2 d5$wJ.p1.b3!W5(3/0$i5.w1.b3.p1!a4!d5(5/
Cardinal.liftInitialSeg._proof_2 1 z6$_u6#1#0(2/
Cardinal.lift_le_nat_iff 1 l3!e3/
Cardinal.lift_lt_aleph0 1 s2$lhC$dr1$ki2$cv6$av6$nu6.G$kl4#0$pu6#0(1(9/
Cardinal.lift_natCast 3 X5$r3.Z1!s4(2/r4!h9/m1$_iB#1(1/
Cardinal.lift_sSup 1 ~5$qgC$fu6$bv6.Y5#2#0(5/
Cardinal.lt_aleph0 1 _9$jfA$1#4#0(3/
Cardinal.mk_eq_nat_iff 2 Z4!y3/1!a4/
Cardinal.mk_finset_of_infinite 1 h3$rl4.D.9!f3!y1(4/
Cardinal.mk_fintype 1 a2&zo1.q1.B.V!y1!v1(5/
Cardinal.mk_le_aleph0_iff 1 l4!e4/
Cardinal.mk_list_eq_mk 3 dA$bb7$ki2$kl4.i8$ou6(4/J!oA/2$rl4.P.L!yA!W5(4/
Cardinal.mk_list_eq_sum_pow 1 ~4!s4/
Cardinal.mk_lt_aleph0_iff 1 Z3$hv6#0(1/
Cardinal.mk_ne_zero_iff 1 h1$XH.J.N!g1(3/
Cardinal.mk_setProd 1 W4!v3/
Cardinal.mk_vector 2 e6$Zv6#0(1/B!h6/
Cardinal.mul_eq_max 2 n6$lgC$rk1#3#2.x5.i2!j3!k6(7/Y1$kgC$rk1#2#3.x5.i2!p3!n7(7/
Cardinal.mul_eq_self 8 ZV$glC$rk1.qT.sP$wu6.dQ!lU!zU.sP(8/x4$hiC$rk1$dv6.lW1.yY1#0(5/lA!kk1/T!il1\
/4!jl1/eK$tv2.jY2.mY2$akA.pY2#Q.~X2#4#M#0(6(3/~b2$ziB.wS.wS.YW1.wS!iX1!wf4(6/Z1$pv6.lW1.dg4!zg4#0\
(4/
Cardinal.natCast_add_one_le_iff 1 c4$i5.a1.~1.n1!b4!c3(5/
Cardinal.natCast_eq_toENat 2 e4$wb2$_I.C.u1(3/e1$xzB$ki2.X2#1(3/
Cardinal.one_le_iff_ne_zero 2 W4!v3/0$i5.I.i1.U!d2!W4(5/
Cardinal.one_le_iff_pos 1 u3!n3/
Cardinal.one_lt_aleph0 1 j2!i2/
Cardinal.outMkEquiv._proof_1 1 m1!d1/
Cardinal.pow_le 2 i7#0/2!k7/
Cardinal.prod_eq_of_fintype 2 ZE!yD/pC$r3.lO!lQ(2/
Cardinal.succ_zero 2 Y6!y5/g1!f6/
Cardinal.toENat._proof_2 6 bB$Y1$F$_I.l8.d9(3$lr3$rk1.k8$hY9$rk1$yu6.c9(3(3$sv6.k8.c9(2!WB(4/Z5$Y\
1$F$_I.mE.~E(3$lr3$rk1.lE.mD(3$tv6.lE(1!bG(4/N$cN$_I.bF.oE$uv6.k5(5/p5!qM/7$x6$_I.zK.uH!sM(4/~3!u\
Q/
Cardinal.toENat._proof_4 1 kJ!dJ/
Cardinal.toENatAux_le_nat 1 _C$XiC$rk1.q3#4$mu6.x2#2.wC(7/
Cardinal.toENat_congr 1 Z8!y7/
Cardinal.toENat_lift 3 pB$k2.yA.dB!hB#1(4/0$Y1$F$_I$wn4.q9$dr1.t9.~9$rv6.u2(6.k8(3$if8$dr1$vu6$lu\
6.u2(4$yv6.u2(1!pB(4/H$Y1$F$_I.w3.k8(3.dB$xv6#2(1#1(4/
Cardinal.toNat_add 1 g8&ip3.b5#2.Z5#5$k_6.n1$ki2.q1.w1$zv6$gY9$ki2$xu6.g5(3(6.X5!X8!_7!n7!X7(A/
Cardinal.toNat_eq_iff 2 W6!v5/0$i5.c3.n4.w1!c5!W6(5/
Cardinal.toNat_eq_one 1 Z5!m3/
Cardinal.toNat_eq_zero 2 l7$rt1.y4.u1.Y5.W2!n6!d7(6/0$i5.j3.Z5.X2!s5!l7(5/
Cardinal.toNat_ne_zero 1 ~4$i3.g1.f2!t4(3/
CauSeq.Completion.Cauchy.divisionRing._proof_3 1 cE!bE/
CauSeq.Completion.Cauchy.field 2 t6$wX7.f4#1(2/R$tX7.f4#1(2/
CauSeq.Completion.instInvCauchy._proof_1 3 rI$nl3.Z9.sD.uD.nE._E!tF(6/Z1$nl3.Z9.YF.aF.cF.hF!XG(6/\
gT!_m1/
CauSeq.Completion.inv_mk 1 g7!Z7/
CauSeq.Completion.inv_mul_cancel 1 gB!aB/
CauSeq.Completion.inv_zero 1 g8!Z8/
CauSeq.Completion.mul_inv_cancel 1 hB!bB/
CauSeq.Completion.ofRat_inv 1 WD!tC/
CauSeq.abv_pos_of_not_limZero 3 yE&dn3#C#A#9#8#1#0(6/_N&bv8#K#I#H#G.yX1#9.wX1._V#2!uc1!fY1(B/g8&c\
v8#L#J#I#H.zc1#A!bl1(7/
CauSeq.add_limZero 2 jS&pW4#L#J#I#H.dO#7.fO.yI#1#0!sO(B/a5&dn3#F#D#C#B#1#0(6/
CauSeq.add_pos 1 ZQ&gm4#F#E#D#C#4#7#3#6(8/
CauSeq.const_equiv 2 z8!s8/0$i5.n4.s6.u3!o7!z8(5/
CauSeq.const_lt 2 ZD$cB.f7._3.f7&qt2#6#5#4#3#1#2#0(7^._3&rt2#6#5#4#3#2#1#0(7^(4/0$i5.n4.f7._3!X8!\
ZD(5/
CauSeq.exists_gt 3 WJ&oQ#6#5#4#3(4/dD&qQ#8#7#6#5.sV#3.hN!cW1$up2#8.sJ.XL.hN(4(9/4&pQ#8#7#6#5.eN#3\
.uM.hN!oP!fO!eW1(B/
CauSeq.inf_eq_right 1 Xd1&vk8#H#G#F#E#3.ca1#2!zc1(8/
CauSeq.instPowNat._proof_1 1 e8$r3.v6$h7#9.u6$Y3#9%1$xL#9$xv8#9.z5(2(2(3$tv8#9.z5.l6(3(4(2/
CauSeq.instSub._proof_1 1 w6$sh2#9.Z5.o4.u3.m4$vf4#9.Z5.u3.m4(4(6/
CauSeq.inv_mul_cancel 1 YP!yO/
CauSeq.le_inf 2 WG$vl4#B#A#9#8#7#5.oE#3!_F(9/n1$vl4#A#9#8#7#6#5.yA#3!mH(9/
CauSeq.le_of_exists 1 ZN&qt2#D#C#B#A.qG.tG!YN(7/
CauSeq.lt_irrefl 1 Y8$dw6#6#6#5#4#3.j4.v4!i5#2(9/
CauSeq.lt_of_lt_of_eq 1 bG&az6#8#7#6#5#2#4#3(7/
CauSeq.lt_trans 1 fE&B#8#7#6#5#2#4#3(7/
CauSeq.mul_inv_cancel 1 YP!yO/
CauSeq.mul_limZero_left 1 YR&tk8#M#K#J#I.mL.qL.wO#7#9.fM#0!_Q!oN(D/
CauSeq.mul_limZero_right 1 gS&dv8#M#K#J#I.vL.zL#7.yO#9.oM#0!~Q!xN(D/
CauSeq.mul_not_equiv_zero 4 _C$xl4#D#C#B#A#9#8#7#6#5!zC(A/n2$xl4#E#D#C#B#A#9#8#7#5!lF(A/fV&lb9#Y1\
#W1#V#U#C.ch1.ah1#I#0!vk1#1#A(C/1&kb9#Y1#W1#V#U.kf1.ah1.ch1#I#C!Xj1!wk1(B/
CauSeq.mul_pos 1 tS&am9#J#I#H#G#B#8.iR.eR#A#0#1#7(C/
CauSeq.not_limZero_of_pos 1 nH&qQ#E#D#C#B.ZG#7.aF#0$up2#E.x9.WA.aF(4(9/
CauSeq.pos_add_limZero 3 WL&dn3#B#A#9#8#3#2(6/ZH&en3#H#G#F#E#9.uZ1.xZ1#1!Yc1(9/y7&fn3#I#H#G#F#A.d\
f1.gf1#0(8/
CauSeq.ring._proof_1 1 w3$bw6#9#8#7#6#5#4#3#2#0#1(A/
CauSeq.smul_equiv_smul 3 lA$yg6#6.j4._9.b7!iA#1#3(7/2$yg6#6.j4._9.b7!iA#1#2(7/d1$cnA.j4.t4.m6(3/
CauSeq.sup_eq_right 2 qe1&uk8#H#G#F#E.sV.pV!oe1(7/V&vk8#H#G#F#E#3.ha1#2!mf1(8/
CauSeq.trichotomy 2 lk1&sx1#H#G#F#E#B.xg1.kZ1.cc1#1!bh1!hk1(B/b6&tx1#H#G#F#E#B.xg1.kZ1.cc1#1!lq1!\
bq1(B/
CauchyFilter.denseRange_pureCauchy 2 ~L$~rC#G#F#1#8#7(5/iF$fq5.h1.yW1.uW1(3/
CauchyFilter.inseparable_iff_of_le_nhds 3 WA$Y1.i9.c9!x9#1(4/X1$Y1.pA.mA!zA#0(4/~2$i3.Z6.~3!wD(3/
CauchyFilter.isUniformInducing_pureCauchy 2 zE$i3.c7.f7!rE(3/X3!sH/
ChainClosure.succ_fixpoint_iff 1 y3$vgA#4.q2#2!x3!w2(5/
CharP.cast_eq_iff_mod_eq 4 pC&xO.dB.m4#0(3/O$sb5#7#9(2/y2$wp1#A#4!eG(3/d3&Zh1#2#3#0(3/
CharP.char_is_prime_of_two_le 1 k5$gw6#9.r3#6#5(4/
CharP.char_ne_one 2 x5$k2.X2$s5!t2!w5(4/d1$cqC#6.o6.d6.X7#0(5/
CharP.char_ne_zero_of_finite 1 c3$kpC$1#7$yaC#3.r2!z2(6/
CharP.intCast_eq_intCast 3 f8$wJ.f1.t6!Y8(3/0$i5.X5.t6.f1!e7!f8(5/2$i5.U.j1.f1!h2!i8(5/
CharP.intCast_eq_zero_iff 7 Z9&lg3#1#0(2/W7$wJ.gA.WE!zF(3/0$i5.iC.WE.gA!YF!aG(5/5$i5.b5.r6.Z3!gG!\
l7(5/u2$nT.jH.lH!oI$dx4.d4(1(4/Z6$wJ.kK.jN!YP(3/0$i5.XM.jN.kK!gO!eP(5/
CharP.ofCharZero 1 i6$nY9#3#2#1#0(4/
CharP.quotient 3 tB$m~7#4.n2.s2!y4(4/t2$ea5#3!dE.eD!kE(4/e6$jm3#6.tE.o8!tK(4/
CharP.ringChar_of_prime_eq_zero 1 u2$ea5#2#1.q1!t2(4/
CharZero.NeZero.two 3 h5$aa5/0$Y1.g2.w3!j4!h5(4/0!i5/
Chebyshev.abs_psi_sub_theta_le_sqrt_mul_log 37 y9&ev8.W7.ZF.m7#0!u9(5/z3$la1$0.tD$e1$6(4/rV&fv8,W\
JF.qG.nG#1#0(5/YL&W7.q_1.rW2#9!lY2(4/c2&hQ.rW2!lY2(2/f5$k2$V$0.gH.qE$X1$0.WB.a_1(3(4.ne2$sU$0$g1$\
e1$v5$fB.a_1(6!Zg2(4/b1$aM.a_1#5!fh2(3/hM!rX3/Q!mY3/b3!sb3/B!Yc3/d1!Zc3/g2!rf3/4!wf3/P!xf3/s1!di3\
/3!ii3/P!fj3/2!gj3/2&iv8.az2.Yz2.Zy2!j_2!lj3(5/r8!bs3/0!cs3/oC!sY4/3!wY4/v1$Xf2.aZ4.wY3(2/X2!sc4/\
3!wc4/3&kv8.Wu3#O.bt3.ru3!Xd4!vw3(6/0&jv8.Yu3.hu3.Wu3.ru3.bt3!xv3!Yd4(7/t1&v~1.s_1.ac2!eZ2!we4(4/\
2&_6.ny1.bb2.yy1!wb2!ze4(5/2&_6.ow1.vw1.vv1!xx1!Wf4(5/r5&W7.q_1.~j4#9!lY2(4/V&hQ.~j4!lY2(2/X6$aM.\
aq4.t5!ur4(3/3&hv8,aFF.WA.dk1.uo4#0#3!vr4(7/3&gv8.om4.xm4.zn4.uo4.dk1.WA.cr1!cn4!io4!lp4!zr4!cm4(\
C/
Chebyshev.psi_mono 1 b3$vk7$1.l1.X2.a2$WP$cf2!a3(7/
CircleIntegrable.out 3 tJ$Yx1$0$3.tI.g5$tU(5/k3$iY1$3#7$t7.j3#2.j8.p5(7/~1&pg1.nN.kD.pM.pN.sD!nO!\
vN$px1(8/
ClusterPt.limsSup 2 wR$WZC.lN.~Q.WO(3/J!wR/
ClusterPt.of_le_nhds 2 a4$fa6.f1.W3.m1#2#1(5/4$k2.b1.p1!d2!e4(4/
ClusterPt.of_nhds_le 1 Z3$da6.W1.f2.d1#1#0(5/
CocompactMap.isCompact_preimage_of_isClosed 1 c9$_i7#6.W7.m8.x4!Z9$ya8#6#4#2#1(4(6/
Codisjoint.eq_top 1 j2$j1$iX4#0(1$iq1#1$_3#1$r2#1$lO#1#0(2(2(2(2#2#3$Zm4#4$lO#4#3(2#2#1#0(5$zW7$v\
A#5(1$X~3#5#4(2$hq1#5$_3#5$r2#5$lO#5#4(2(2(2#3(3#2#1#0(6^^^^^^/
Codisjoint.top_le 1 Y2$j1$iX4#0(1$iq1#1$_3#1$r2#1$lO#1#0(2(2(2(2#2#3$Zm4#4$lO#4#3(2#2#1#0(5$_W7$v\
A#5(1$X~3#5#4(2$hq1#5$_3#5$r2#5$lO#5#4(2(2(2#3(3#2#1#0(6^^^^^^/
CofiniteTopology.isClosed_iff 1 Y4$i3.I.W1!w3(3/
CofiniteTopology.isOpen_iff 1 rB$i3.o6.Z1$_q1.e6.M.h7,Y1F!x8!hB(6(3/
Commute.add_pow 8 bA!y9/_3$ea1#8.rA.fC.sC!zD(5/7!aE/dB$W~1#C#B.vI.pJ.yJ(5/gK$h7#D.ij1.zh1!vj1(4/u\
5$oZB#D.dX1.lL#A.qn1(5/rF$h7#9$n5#9#9#9,rh2E.kt1.kt1(6.kt1$n_A#9.Ys1(2(4/WB$lg2#B#A#9#8.~i2(5/
Commute.add_pow_prime_pow_eq 3 ja1!da1/A$WR#7.W3.o3.o3.g7.mE$xA#7.o3(2!sa1(8/1$bM#7.t1.t2.t2.h7.n\
E$xA#7.t2(2!ua1(8/
Commute.add_pow_prime_pow_eq' 3 XI$rk7$1$lQ$cf2.sE.w2$_p1.w2(1(6/m3$tk7$1$lQ$cf2.pJ.WK$sW1#5#0;hL\
E(3(6/ZU$bM#7.Y2.Y3.Y3._5.zY1$xA#7.Y3(2!qp1(8/
Commute.div_mul_div_comm 2 p9$gx6#7.X8.o6#3#0#5.o3(7/8!p9/
Commute.geom_sum₂_comm 1 YB&y3.m5!XB(2/
Commute.geom_sum₂_mul 1 YG$sh2#6.o8.v8.y8._8!WF(6/
Commute.geom_sum₂_mul_add 13 zD$h7#6.e6.kC!sD(4/w4$by3.mE.u2#1(3/r4!eN/iD$fz1#5.u2(2/Y1$by3#5.u2#\
2(3/o2$Xl2.bd1#5$hc5#2#5!me1(3(3/u3&nY8#3._e1#6#0(4/X1$fz1._e1.ze1(2/x2$vj3.oj1.u2#3(3/R$fz1.Zl1#\
3(2/u4$lg2#A#9#8#7.xp1(5/~2$lg2#A#9.js1.ms1#8(5/ZC$W~1#A#9#7.vY2.dX2(5/
Commute.invOf_left 2 g5$~e6#5#4#3#2#1(5/r3!v8/
Commute.invOf_right 2 u8$~e6#5#4#3#2#1(5/7!v8/
Commute.isOfFinOrder_mul 1 u3$wY2.t2.v2!q3!t3(4/
Commute.mul_geom_sum₂ 1 cC$h7#5.qA.b4$WR#5.c1.oA._1.a4.a4!~B$xA#5.a4(2(8(4/
Commute.mul_pow._f 1 r8$sB#8.l7.v4!k8(4/
Commute.mul_self_eq_mul_self_iff 2 xC$i5.a8.b9.x2!p9!wC(5/0$i5.m6.a8.x2!_8!xC(5/
Commute.pow_add_mul_le_add_pow_of_sq_nonneg._f 43 _H$rP#E.aE.fC!cG.jC(5/8$rP#E.aE.kC!_H#9(5/n3!xE\
/l2$ij1#E#D#C#B(4/p4$kR#E#D#A#A#9(5/Z2$fg1#E#D.hB#A#9(5/J$kR#E#D#A#9#A(5/8$kR#E#D#A#9#9(5/t5$wrC#\
E.db1.o9#A!zZ1#7#1(7/g8$h7#E.lh1$Y3#E%3$ibC#E%3.WB!uj1(4(3$ywC#E.~A(2(4/A$kR#E#D.qB.lh1.Xc1(5/G$k\
R#E#D.yR.lK.Xc1(5/M$kR#E#D.rg1.yg1#9(5/k4$kR#E#D.wg1.Xc1#9(5/F$kR#E#D.Xc1.Xc1#9(5/p4$fg1#E#D.bP.j\
R#9(5/J$fg1#E#D.bP#A#A(5/S$kR#E#D.bs1.gs1.oB(5/I$kR#E#D.Zs1.Zs1.oB(5/t1$fg1#E#D.rY1.or1.hd1(5/H$f\
g1#E#D.rY1.Yd1.Yd1(5/F$kR#E#D.qB.lK.Yd1(5/I$kR#E#D.qB.lK.hd1(5/u2$pm4#E.kc1.oB#9$ix6#E.eA#A#9#8#1\
(6#9(6/g4$jh3#E#D#1(3/5$kR#E#D.qB.lK.oB(5/E$kR#E#D.la2.oB#9(5/V$fg1#E#D.cV.Wc1.hY2(5/K$kR#E#D.aV.\
jP.Wc1(5/J$kR#E#D.~O.gP.Wc1(5/R$kR#E#D.YP.bP.Wc1(5/S$fg1#E#D.cV.fY2.be1(5/q1$pm4#E.kc1.cV.qB$sa5#\
E.zA.cV#1(4.be1(6/S$kR#E#D.aV.jP.be1(5/J$kR#E#D.~O.gP.be1(5/n1$kR#E#D.YP.bP.be1(5/M$fg1#E#D.qB.je\
1.me1(5/A$fg1#E#D.qB.tc1.Yd1(5/3$fg1#E#D.qB.Yd1.de1(5/C$kR#E#D.aV.jP.be1(5/F$kR#E#D.~O.gP.be1(5/L\
$kR#E#D.YP.bP.be1(5/h1$wm3#E.o9.zX1.mY1.uX1!lp2!Xp2(7/
Commute.sq_eq_sq_iff_eq_or_eq_neg 2 _9$_kC#5.x8#1.d7.g7(5/_3!sD/
Commute.sq_sub_sq 1 q9!j9/
CompleteLattice.Iic_coatomic_of_compact_element 4 xG$iY4#9.jE.yE.iF!wG(5/qB$lg1.pQ(1/X1$vYC#D(1/n\
C$iY4#E.oe1#3.Yg1#0(5/
CompleteLattice.copy._proof_2 1 h6$qx2#A.j7.f5(3/
CompleteLattice.copy._proof_4 1 i6$qx2#A.m7.g5(3/
CompleteLattice.copy._proof_5 2 k6$qx2#A.u7.i5(3/i3#7/
CompleteLattice.copy._proof_6 2 k6$qx2#A.s7.i5(3/i3#7/
CompleteLinearOrder.toLinearOrder._proof_1 2 Y5!v4/s1!o6/
CompleteLinearOrder.toLinearOrder._proof_2 2 z4!q4/s1!j6/
CompleteSpace.prod 1 tC$Y1.WC.nB!jC!sC(4/
Complex.Convex.rectangle_subset 20 ~V&lv8.uS#7.WI.dV.qS#9.XJ!lV!sT!jU(A/x7&pv8.qb1#C.gW1.eW1.bW1!\
cd1!td1(7/6&l5.qb1(1/7&mv8.qS#9.XJ.eW1.eb1.nR.qb1!sT!vb1!jU!Ze1(B/v1&mv8.uS#7.WI.eW1.ke1.nR.qb1!l\
V!bf1!wV!zf1(B/x3&ov8.uh1.YV.fV.aV.sh1.eT.gT!hj1!ji1!yi1!wj1(B/r2&sv8.qb1#C.gW1.jT.bW1.nR.eT!cd1!\
mW1!td1!hX1(B/7&rv8.sh1#9.eW1.gT.il1.qb1.nR#C!ji1!yl1!yi1!sm1(C/h1&sv8.qb1#C.gW1.dV.bW1.nR.YV!cd1\
!mW1!td1!hX1(B/7&rv8.uh1#7.eW1.aV.Yn1.qb1.nR#C!hj1!un1!wj1!go1(C/b1&qv8#9#7#C.qk1.sk1!np1!po1(7/b\
F&l5.v~1(1/7&mv8.h_1#9.mE.sW2.j_1.s~1.v~1!Z~1!_~1!k~1!~Y2(B/q4&l5.sa2(1/7&mv8.fZ2#7.mE.pb2.hZ2.pa\
2.sa2!Wa2!xa2!ha2!yd2(B/D&qv8#9#7.mE.sz1.uz1!je2!ae2(7/a4&sv8.v~1.qx1.gW1.jT.bW1.s~1.eT!bY2!zW2!s\
Y2!iX2(B/7&rv8.hg2#9.sW2.x_1.jg2.v~1.s~1.qx1!Xh2!zh2!mh2!si2(C/j2&sv8.sa2.gx1.gW1.dV.bW1.pa2.YV!Y\
d2!wb2!pd2!fc2(B/7&rv8.Xj2#7.pb2.x_1.Zj2.sa2.pa2.gx1!tj2!ok2!bk2!il2(C/
Complex.I_mul_I 1 n6$r3.u2!f6(2/
Complex.I_ne_zero 1 h2$cW2$0$v4.l1.d1$hn2(5/
Complex.I_sq 1 s3&nf2$z1$rW3(2/
Complex.IsConservativeOn.eventually_nhds_wedgeIntegral_sub_wedgeIntegral 2 wC&kD._6#5!vC(3/sD&XZ3\
#F.pO(2/
Complex.IsConservativeOn.hasDerivAt_wedgeIntegral 19 WB!~A/h4!hF/gA&W8#2#1(2/yh1&hn3#I.kX2.iy1#H#\
2(5/0&gn3#I.kX2.iy1.fX2!qb2!ra2(6/a4$tA$3$bR(2/t5&sh1.ti2.nj2.pj2.sj2.uj2#1!~j2!Yl2(8/K&fP$Y6$0$n\
K$0$~K$0$4(2(2$cE$0$YS(2$d1$0$0$0$aI$0$yJ$0$eD$0$cE$0$YS(2(2(2(2#1.dh2(6(4.Zh2._g2!cm2!sl2(5/f3&Y\
Z3.Yo2.rg2.uj2.sj2.pj2!qo2!cp2(7/b1&lS$Y6$0$t8$W5.Yn2(4.hm2.mm2!aq2!up2$Zi1$0$t8$W5.Zq2.pq2.lm2(6\
(6/_2$Wn1$3.rM$tP!ot2$0.bp1$t1$~t1$z1(9/~2&sh1.hv2.rv2.pj2.vv2.uj2.au2!Ww2!lw2(8/H&mS.ku2.pu2!ww2\
(3/i2&YZ3.jy2#1.uj2.vv2.pj2!_y2!kz2(7/D&fP$Y6$0$nK$0$~K$0$4(2(2$cE$0$YS(2$d1$0$0$0$aI$0$yJ$0$eD$0\
$cE$0$YS(2(2(2(2#1.nx2(6(4.kx2.hx2!Y_2!vz2(5/YN$bM#P._Z3.rg3._c3.ji3.Yd3!rp3!xl3(8/uC$iY1$3#Q$t7.\
qY3#O$z1.gy3(7/h2&jn3.yW4#F.sp1.wW4#1$px1(6/j3&in3.r~3#F.cZ3!ja4(4/
Complex.IsExactOn.with_val_at 2 oC!fC/x1.j2/
Complex.abs_im_div_norm_le_one 4 _5$Y1$F$0.b2.q4(3$F$3#1.w1(3$zm4#1(1#0(4/Z1&_K$Y6$0$t8$W5._2(4$Y\
6$0$t8$W5$E$0$0$0$r4$0$rA(2.Z2$G$0$P.b2(3(6(4!q6!c6(4/~7$myB$0.Z4$e1!lC.a8.b9$oH!WF$_m4#1(1(9/1&a\
Z6$Y6$0$t8$W5$E$0$0$0$r4$0$rA(2.Z2$G$0$P.b2(3(6(4.a8$G$0$P.c8(3$G$0$P.b9(3!w8!v9!YF(7/
Complex.abs_im_le_norm 1 X8&rf7.W1.t2.4!r3(4/
Complex.abs_re_le_norm 2 i7&C.M.m6.F.G!b7!g7!p5(7/0$moC$0$g1$4!W3!d3.G.M!X4!i7(9/
Complex.addCommGroup._proof_1 2 u9&gl3.g1.i1.l1(3/Y5&gl3.XA.ZA.cA(3/
Complex.addCommGroup._proof_10 2 X3!u2/L!n3/
Complex.addCommGroup._proof_11 2 Y8&g7.c1.e1(2/g3&g7.h8.j8(2/
Complex.addCommGroup._proof_2 2 e2!~1/O!w2/
Complex.addCommGroup._proof_3 2 e2!~1/O!w2/
Complex.addCommGroup._proof_5 6 w7&iI.k6.v3.b7.c4.j7.r7(6/R&vx1$c7$1$0$0.f6#1.c4(6.q4.c4.~7!o8!l8\
(6/zA&wx1.v3.c4(2/i1&iI.k6.v3.b7.zJ.j7.r7(6/N&vx1$c7$1$0$0.f6#1.zJ(6.q4.zJ.cL!rL!pL(6/p3&wx1.v3.z\
J(2/
Complex.addCommGroup._proof_8 9 h8&zQ.r1(1/X3&iI$n8$0.j9$M$2$2$2.W6.r1.j6(6(3.w3$n8$0.ZA$m1$2%1$l\
d1%1(1(3(3.f4$ss2$0.k3.r1.j6(4.eB(6/1&ux1$c7$2$0$0.a9$M$2$2$2.W6.r1.j6(6.f4(6$n8$0.ZA$M$2$2$2.cA.\
r1.j6(6(3.f4$o2$c7$2$3$3.vB$M$2$2$2.W6.r1.j6(6#0(6(1.~1.w3!u9!r8!l8!jB(A/i1&vx1.dC.w3.f4.oB!kC!aC\
(6/XB&wx1.w3.f4(2/p1&iI$n8$0.j9$M$2$2$2.W6.r1.j6(6(3.w3$n8$0.ZA$m1$2%1$ld1%1(1(3(3.dO$ss2$0.k3.r1\
.j6(4.eB(6/1&ux1$c7$2$0$0.a9$M$2$2$2.W6.r1.j6(6.dO(6$n8$0.ZA$M$2$2$2.cA.r1.j6(6(3.dO$m2$c7$2$3$3.\
vB$M$2$2$2.W6.r1.j6(6#0(6(1.YO.w3!mP!dP!XP!oP(A/T&vx1.cQ.w3.dO.tP!hQ!aQ(6/p3&wx1.w3.dO(2/
Complex.addCommGroup._proof_9 9 tA&pf2.p7.e9.s4.w9.w4!l9!YA!fA(8/l2&zQ$X1$2$u1#1(3(1/i2&iI$n8$0.n\
7$M$2$2$2.iB$X1$2$u1#1(3.vB(6(3.s4$n8$0.e8$m1$2%1$ld1%1(1(3(3.w4$ss2$0.g4$X1$2$u1#1(3.vB(4.lF(6/2\
&qf2$c7$2$0$0.e7$M$2$2$2.iB$X1$2$u1#1(3.vB(6.w4(6$n8$0.e8$M$2$2$2.jE$X1$2$u1#1(3.vB(6(3.w4$o2$c7$\
2$3$3.U$M$2$2$2.iB$X1$2$u1#1(3.vB(6#0(6(1.s4!bE!xD!qF(8/wH&of2.h7.g8.w4.w1.s4.y1!y7!w6!tA!uF(A/h1\
&pf2.p7.e9.s4.w9.wX1!l9!YA!fA(8/U&iI$n8$0.n7$M$2$2$2.iB$X1$2$u1#1(3.vB(6(3.s4$n8$0.e8$m1$2%1$ld1%\
1(1(3(3.wX1$ss2$0.g4$X1$2$u1#1(3.vB(4.lF(6/2&qf2$c7$2$0$0.e7$M$2$2$2.iB$X1$2$u1#1(3.vB(6.wX1(6$n8\
$0.e8$M$2$2$2.jE$X1$2$u1#1(3.vB(6(3.wX1$m2$c7$2$3$3.U$M$2$2$2.iB$X1$2$u1#1(3.vB(6#0(6(1.s4!xZ1!qZ\
1!zZ1(8/r5&of2.sY1.g8.wX1.rX1.s4.tX1!yY1!qY1!_Y1!Xa1(A/
Complex.addGroupWithOne._proof_3 2 l2&1.Q(1/E&pY1/
Complex.addGroupWithOne._proof_4 1 s7!j5/
Complex.add_conj 2 h6!d6/o1&1.c3(1/
Complex.arg_conj 4 e4$rB$0.i1.o2.m1.z2$h8.t1!w3(8/~c1$r3.fg1$Y1.fg1.ig1$snC$0$W5$hE!vg1.bD(5!ch1(\
4(2/wB$r3.dm1$Y1.dm1.cm1$cJ.Zm1.cm1#2(3#0(4(2/w1$udB$0$v4.fu1.Yg1$xf4$0$YS$e1$vV.iE#0(6(5/
Complex.arg_eq_pi_iff 9 e4$q6.v1$jW1$0.t1.T$h8!w3!c4(6(2/u1$r3.X2!v5(2/z9&uv8.a9.c9.k7$z1$vm4$Xn4\
(6/N&tv8.k7.a9.c9$z1!~F(5/n1$cS$0$WV(2/c3$r3.n9!gL(2/o4&uJ#6#2(2/z1&wv8.bP.fQ!fR(3/7&vv8.fO$h8.eP\
.bO$vx6!aQ!YS(7/
Complex.arg_mem_Ioc 3 Z7$r3.e5$xf4$0$YS$e1$vV$h8#1(6(2/sG&po4$h8(1/j6&mb9.YR.sP.WR.tH.gQ$z1!ZU!uT\
(8/
Complex.arg_mul_cos_add_sin_mul_I 16 p9&rr4.u6.h7.j7#4!_7!b9(6/wJ&bm9#5.sP$G$0$P#5(3.XB!iT!sS(6/v\
_1$Y7.qf1.tf1&cm9$h8#4#0#1(4&dm9#4$h8#1(3(4/2&pa7.xe1.zb1!hf1!fy2(4/Y8&em9#5$h8#2#1(4/jE&gm9$h8#6\
#2#3(4/z2&hm9#6$h8#3(3/Y1&zr4.Yd3#6$h8!xr3(4/2&fm9.ab3._a3$h8.bb3#6!wc3!Zc3!_s3(8/bD&im9#4$h8#0#1\
(4/h7$Y7.ia4.la4&jgA#5$h8#1#2(4&Q#5$h8#1(3(4/c8&lm9$h8#6#3(3/x7&mm9#6$h8#2#3(4/P&km9.fi4#6$h8!sx4\
(4/2&jm9.ab3._a3$h8.bb3#6!Xi4!Zc3!my4(8/7&_2$u5$0.x2.~2$ZQ$E$0$0$0.f7.l3$G$0$P#3(3(6(1$u5$0.q3.s3\
$M$0$0$0.z3$ZQ$E$0$0$0.f7.Z4$G$0$P#3(3(6(1$h8(6$d1$0$0$0.n4$ZQ$E$0$0$0.f7.Z4$G$0$P#3(3(6(1$h8(6(5\
(5.sG#1!WU!vy4(5/
Complex.arg_neg_one 1 dG$r3$V$0$l2$0$W4$0$e1(2(2.w1.c1(4$hn2(2/
Complex.arg_ofReal_of_nonneg 1 Z6&l5$G$0$P.n2(3(1/
Complex.arg_one 1 f6&l5$G$0$P.q2(3(1/
Complex.arg_zero 1 s6&l5$G$0$P.o2(3(1/
Complex.basisOneI._proof_1 1 t8$gn8$0.W8(2/
Complex.basisOneI._proof_2 1 cA&vP.Y8#1.n5.n8.p5!v8!r9(7/
Complex.basisOneI._proof_4 2 vF&sh1.zB.jD.lD.oD.qD.r9!xD!fF(8/z1&YZ3.eG.nA.qD.oD.lD!wG!iH(7/
Complex.borelCaratheodory_zero 22 dB&bz6.c8$G$0$P#9(3.n8!cB(4/n7$la1$0.mI$e1$6(4/r7$zI.kC#3(2/E$z\
I.t5.jC(2/p2$xC$0$~9(2/o2&kz6#C.lK#9$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2#3(3(4/pN&d\
z6.lK.uJ$G$0$P#B(3#1;nt1F(5/r3&jz6.Wv1.lK.pO!jx1!sw1(5/eD&lL$G$0$P#B(3.uJ$Y1$V$0.hX1.wW1$G$0$t4$0\
.Xa1(2#B(3(4$V$0.hX1.wW1#B(4$p5$0.zS$e1.oT#B(5#6(4$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(\
2(2#A(3(4/x3&gz6#B$G$0$P#B(3.uJ$_5$0.zS#B$mA$0$v4#B.F#6(5(4#2$Y1$V$0.hX1.wW1$G$0$t4$0.Xa1(2#B(3(4\
$V$0.hX1.wW1#B(4$p5$0.zS$e1.oT#B(5#6(4(6/D&fz6#C.lK$G$0$P.nK(3.uJ$G$0$P#B(3$G$0$P$d1$0$0$0.uE.Y9$\
E$0$0$0.x8.uJ$G$0$P#B(3(6(6(3#9!Wj2(8/r4&z5.uJ$G$0$P#B(3(2/9&hz6#C.uJ$G$0$P#B(3$G$0$P$d1$0$0$0.uE\
.Y9$E$0$0$0.x8.uJ$G$0$P#B(3(6(6(3(4/q8!sw2/o2!fz2/l2!u_2/O&qE/Z3&iz6#C.uJ$G$0$P.aK(3(3/b3!tN/K$F$\
0.jD.dd3(3$ZF$0$v4,FH&kO#0(1(4^/B$fB/B&ez6.hP.jP$G$0$P.pO(3.pJ#C,qZ1F$G$0$iL$0.ys1(2.nK(3.uJ$G$0$\
P#B(3$G$0$t4$0.Xa1(2$d1$0$0$0.uE.Y9$E$0$0$0.x8.uJ$G$0$P#B(3(6(6(3$G$0$P.aK(3!sP!ZO!iS!Yj2!fe3!mx1\
(H/
Complex.commRing._proof_1 1 uB$ux6#1#0(2/
Complex.commRing._proof_10 2 aT&xx1.j2.l2.o2.s2.u2.x2(6/q8&yx1.j2.l2.x2.s2.u2.o2(6/
Complex.commRing._proof_11 2 YL&rf2.Q.l1.j1.r1.p1.O!x2!t2(8/s5&sf2.cL.l1.p1.r1.j1.aL!dM!ZM(8/
Complex.commRing._proof_2 2 rj1&ln3.U.n1.m5.t1.p5.S.v3.z1.z3.k2.p1.v1!u5!b4!l6!d6!g5!z4(I/yA&mn3.\
vj1.n1.p5.t1.m5.tj1.v3.k2.z3.z1.p1.v1!nl1!vk1!~l1!xl1!bl1!Yl1(I/
Complex.commRing._proof_9 2 iT&lz6.a2.j2.l2.q2.s2.u2(6/Y9&mz6.a2.s2.u2.q2.j2.l2(6/
Complex.conj_eq_iff_real 1 r4&ph1.h3.g3!k4(3/
Complex.continuous_cos 4 z7$yU$3.N.Z4!y4(4/2$_W3$3.N$uk1!z7(4/0$Wn1$3.N$tP!~4$3.N.W2!W8$z1(9/3$bn\
4$3$3$wm4.N!~4.c2.N!a8.l3(9/
Complex.continuous_cosh 4 l4$fs5$3$q3.N!j4(4/q1$tA$3$bR(2/T$yU$3.N.r3!k4(4/2$_W3$3.N$uk1!Y7(4/
Complex.continuous_exp 2 Z3&8/X9&nn3.m7.l9(2/
Complex.continuous_sin 4 g7$yU$3.N.b4!_4(4/2$_W3$3.N$uk1!g7(4/0$Wn1$3.N$tP!X5$3.N.w1!j7$z1(9/6$bn\
4$3$3$wm4.N!X5.e2.N!q7.n3(9/
Complex.continuous_sinh 3 l4$fs5$3$q3.N!j4(4/y1$yU$3.N.r3!k4(4/2$_W3$3.N$uk1!i6(4/
Complex.cos_add 3 W4$tW3#1#0$z1(3/xA&tf7.d4.e1.j4.k1$z1.b4.c1.h4.i1!j6!~7!t5!c7$rW3(E/2&sf7.t1.I.\
c1.e1.i1.k1!u2!_E(8/
Complex.cos_add_sin_I 1 y3&rQ.e1.F.h1.R$z1.a1!p3!X3!g2(9/
Complex.cos_antiperiodic 2 q7&dp5.K.Q.l3.p3.r3!y3!y6!s5(8/7$r3.S!q7(2/
Complex.cos_arg 11 eV&ht7.b4$G$0$P.b4(3$G$0$P.cA(3.t4$_5$0$z9$0$pA$0.d9(2(2.b4!wH(4$hk1$0.XF.b4.p\
7(4(6/sA&Zd1.Z4(1/P&L.zG$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2#2(3(2/c8&gt7$Wa1$ZQ$E$\
0$0$0$r4$0$rA(2.t4$G$0$P.b4(3(6(1(1$ad1$d1$0$0$0.h3.w6$a1$0$1$0.h7$E$0$0$0$r4$0$rA(2.t4$G$0$P.b4(\
3(6.p7(6(6(1$Wa1$u5$0.p4.r4$ZQ$E$0$0$0$r4$0$rA(2.t4$G$0$P.b4(3(6(1$u5$0.y4._4$M$0$0$0.r2$ZQ$E$0$0\
$0$r4$0$rA(2.X5$G$0$P.b4(3(6(1$h8(6$d1$0$0$0.h3$ZQ$E$0$0$0$r4$0$rA(2.X5$G$0$P.b4(3(6(1$h8(6(5(5(1\
$ad1$E$0$0$0$r4$0$rA(2.gA$G$0$P.cA(3(6(1$ad1$E$0$0$0$r4$0$rA(2.kd1$G$0$P.cA(3(6(1.ld1$G$0$P.nd1(3\
.Z4$G$0$P.b4(3!f8!i6!ge1!Xg1!xg1!gV(F/WI&ht7.Z8$G$0$P.Z8(3$G$0$P.ZK(3.bq1$_5$0$z9$0$pA$0.d9(2(2.Z\
8!vx1(4$hk1$0.XF.Z8.p7(4(6/tB&_4.fR(1/j1&Zd1#0(1/y1&oX6.X8#1(2/v7&it7$Wa1$ZQ$E$0$0$0$r4$0$rA(2.bq\
1$G$0$P.Z8(3(6(1(1$ad1$d1$0$0$0.h3.w6$a1$0$1$0.h7$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6.p7(6(6(1$Wa1\
$M$0$0$0.r2$ZQ$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1$h8(6(1$Wa1$u5$0.Wq1.Yq1$M$0$0$0.r2$ZQ$E$0$0$0\
$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1$h8(6$d1$0$0$0.h3$ZQ$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1$h8(6(5(1$a\
d1$E$0$0$0$r4$0$rA(2.Zk2$G$0$P.ZK(3(6(1.vo2$G$0$P.ck2(3.X8$G$0$P.Z8(3$ad1$E$0$0$0$r4$0$rA(2.du1$G\
$0$P.ZK(3(6(1!ys1!bs1!er1!lo2!gr2!Xn2!Zb2(H/e1&it7$Wa1$ZQ$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1(1$\
ad1$d1$0$0$0.h3.w6$a1$0$1$0.h7$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6.p7(6(6(1$Wa1$d1$0$0$0.h3$ZQ$E$0\
$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1$h8(6(1$Wa1$u5$0.Wq1.Yq1$M$0$0$0.r2$ZQ$E$0$0$0$r4$0$rA(2.bq1$G$0\
$P.Z8(3(6(1$h8(6$d1$0$0$0.h3$ZQ$E$0$0$0$r4$0$rA(2.bq1$G$0$P.Z8(3(6(1$h8(6(5(1$ad1$E$0$0$0$r4$0$rA\
(2.Zk2$G$0$P.ZK(3(6(1.vo2$G$0$P.ck2(3.X8$G$0$P.Z8(3$ad1$E$0$0$0$r4$0$rA(2.du1$G$0$P.ZK(3(6(1!ys1!\
Yz2!py2!lo2!gr2!Xn2!Zb2(H/2&XK$Wa1$u5$0.p4.r4$ZQ$E$0$0$0$r4$0$rA(2.t4$G$0$P.b4(3(6(1$u5$0.y4._4$M\
$0$0$0.r2$ZQ$E$0$0$0$r4$0$rA(2.X5$G$0$P.b4(3(6(1$h8(6$d1$0$0$0.h3$ZQ$E$0$0$0$r4$0$rA(2.X5$G$0$P.b\
4(3(6(1$h8(6(5(5(1$Wa1$u5$0.y4._4$M$0$0$0.r2$ZQ$E$0$0$0$r4$0$rA(2.X5$G$0$P.b4(3(6(1$h8(6$d1$0$0$0\
.h3$ZQ$E$0$0$0$r4$0$rA(2.X5$G$0$P.b4(3(6(1$h8(6(5(1.Z4$G$0$P.b4(3!tp1!fz2(6/
Complex.cos_bound 20 mR&uY8$w1$1$3$qO.xN$1$E$3$3$3,f5H$a1$3$1$3,v2H,zBH#0(6$G$3$yB$X1$3$cX1$YM#0(\
1(3(3(6^(5#1$z1$G$3$yB.YO(3!hO!sP(6/_1!iT/6!lT/q2!eW1/x3&tY8$w1$1$3$qO.xN$1$E$3$3$3,f5H$a1$3$1$3,\
v2H,w6H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5#1$z1$G$3$t4$3.iD(2.YO(3!rZ1!aa1(6/f1&sY8.m8._B$w1$1$3\
$qO.u8$1$E$3$3$3,f5H$a1$3$1$3,v2H,w6H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5$w1$1$3$qO.oI$1$E$3$3$3,\
f5H$a1$3$1$3,v2H,w6H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5#1$z1$G$3$yB.~I(3$w1$1$3$qO.yM$1$E$3$3$3,\
f5H$a1$3$1$3,v2H,w6H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5$w1$1$3$qO.WN$1$E$3$3$3,f5H$a1$3$1$3,v2H,\
w6H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5$G$3$t4$3.iD(2.dN(3$G$3$yB.iM(3$w1$1$3$qO.yM$1$E$3$3$3,f5H\
$a1$3$1$3,v2H,zBH#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5$w1$1$3$qO.WN$1$E$3$3$3,f5H$a1$3$1$3,v2H,zBH\
#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5$w1$1$3$qO.XM$1$E$3$3$3,f5H$a1$3$1$3,v2H,zBH#0(6$G$3$yB$X1$3$\
cX1$YM#0(1(3(3(6^(5$w1$1$3$qO.rX1$1$E$3$3$3,f5H$a1$3$1$3,v2H,zBH#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6\
^(5$w1$1$3$qO.u8$1$E$3$3$3,f5H$a1$3$1$3,v2H,o5H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5.j9!hH!WY1!aZ1\
!nY1!iN!nM!kL!ab1!eL!za1!hU(S/hL&rY8.a7.x6.yv1$s8$3.Xo1$w2$3$jB$3$Z8$3$a8$3$kP$3$Xa1$3.Wo1(2(2(2(\
2(2.yB(3(3.p5#0!Yw1!iw1!tv1!ov1(A/u1&pn2/Y3&qY8.a7.x6.yv1#0!Yw1!iw1(6/A&pY8.u9.x6.X6.j6.f9.p5!y~1\
!ty1(8/0&oY8.dC$s8$3$YE$M$3$3$3.kA$t2$3$3$3.b2$d1$3$3$3.k1._B$M$3$3$3.sC$M$3$3$3.sC.nD$t2$3$3$3.b\
2.WE.t3(6(6$t2$3$3$3.b2.dE.qE(6(6(6.t3(6$t2$3$3$3.b2$d1$3$3$3.k1.j9$M$3$3$3.sC$M$3$3$3.sC.yE$t2$3\
$3$3.b2.~E.t3(6(6$t2$3$3$3.b2.aF.qE(6(6(6.t3(6(6(3.zq1.u9$G$0$P.sp1(3$s8$3$YE.xp1(3.xo1$s8$3.Xo1$\
M$3$3$3$p8$3$pk1$3$lW1$3$pO$3$XR$3$eD$3$Xa1$3.Wo1(2(2(2(2(2(2(2.nA.qA(6(3.Zo1.x3.f9.p5.X6.j6.x6!o\
n1!Zr1!lq1!lo1!cr1!vq1!pH!wr1!hq1!aW2!ob1(Q/_4$la1$0$g1$e1$6(4/p3!rc2/C!xe2/W1!ag2/4!fg2/F&vY8.a7\
(1/2!yg2/q1&wY8.a7(1/B!vi2/
Complex.cos_conj 1 y9&vQ.t1.a1.d1!o2!x9(5/
Complex.cos_eq_zero_iff 4 mZ1&_v8#0$z1(2/z4&zv8#0$z1(2/A$cB.yB.b3.yB&xv8,d1H$G$3$yB,m1H(3,cDH,y2H\
,dFH#0;_DH;le1H;nZ1H(9^.b3&yv8,y2H,cDH,d1H$G$3$yB,m1H(3,dFH#0;_DH;le1H;nZ1H(9^(4/jT$cB.dk1.ml1.dk\
1&~v8$z1#3,pf1H,if1H#0(5^.ml1&Ww8$z1#3,if1H,pf1H#0(5^(4/
Complex.cos_neg 3 r6&hw8#0$z1(2/B&nb9$wQ$w2$3$uk1.u2(3(1.w2.f4.k4.~1!Z6!W6!s6(8/F&ob9$wQ$w2$3$uk1\
.u2(3(1.w2.f4.~1!Z6!W6(6/
Complex.cos_ofReal_im 1 m2&J.Q!f2(2/
Complex.cos_pi 2 u3!l3/1&mh1.S.8!r1!v3(4/
Complex.cos_sq 1 c9&zx1.a3.Q!x5(3/
Complex.cos_sq_add_sin_sq 1 z3&tf2.l1.Z1!r3(3/
Complex.cos_two_mul 1 rA&ZZ3.z2.g2.i1!Y6!x3(5/
Complex.cos_two_mul' 1 g8&on3.k3.g2.o2!~5(4/
Complex.cos_zero 2 b6&mZ3$z1(1/T&qW4$wQ.D(1.n2.w2$yo1!s4!c6(6/
Complex.cosh_add 3 hM&~c5.V._5.Y9.T.y5.W9.Z1.b1!cK!bE!iG!wL(C/3&_c5.X8.kD.mJ.T.V.Z1.b1.y5._5!s9!h\
M(B/3&zc5.l4.y5._5.I.s4.T.V.Z1.b1!s6!t5!mM(C/
Complex.cosh_add_sinh 1 hB&ZW6.F.M.p5.I!k6!p7(6/
Complex.cosh_conj 4 p8$Zm1.H$3$3.lE.lE.Q!m8(7/v7&lx4.oC.uA$G$3$yB.qD(3!tE!iG(5/3&ak6.W2.y8.~3.x9.\
oD.d1!r9!nA!dC!kG(A/1&Zk6.a1.W2.d2.d1!j3!oG(6/
Complex.cosh_mul_I 1 a8&nz6.L.c4.l5.I.j4!b6!d5!X8(8/
Complex.cosh_neg 2 l5&uf7.c3.v1.f3.p1!Y4!a5(6/F&vf7.c3.v1.p1!Y4(4/
Complex.cosh_sq_sub_sinh_sq 3 YA&F.j8$yo1(2/3&E.z6.y4.Y6.Z1.l1!o7!ZA!s6!u5(9/0&D.Z1.l1!cA(3/
Complex.cosh_sub_sinh 1 _B&sQ.F.u6.R.I!q7!l8(6/
Complex.cosh_three_mul 3 zD&ep5#0(1/ym1&gp5.nK.uF!mb1(3/3&fp5.hF._E.hG.lG.nG!aH!~I!tI;w_1F(9/
Complex.cosh_two_mul 1 _7&jt7.e3.g2.o2!s5(4/
Complex.cosh_zero 1 m5&xY8.b2.i2$yo1!p4(4/
Complex.cpow_add 1 qE$wx6.s2#2#1(3/
Complex.cpow_int_mul 3 WI$rf4$3$tP$sg1$jh1$3$fx1$3$gx1$3$dO(2(2!aG(3.y9#3$Y1$i7$3._G.Y7(3$i7$2#4.\
c3(3$ge2$3$um4$p3#4(4#1(4#0(8/P#0/K#1/
Complex.cpow_mul 5 mP$am3.YP.jD#2#0$ju2$3$q7$3$pG$3$qU$3$pd5$3$fx1$3$gx1$3$dO(2(2(2(2(2(2$sg1$jh1\
$3$fx1$3$gx1$3$dO(2(2!gO(3#8#7#3(7(5/d1$x1.aK$s5$_a1.aK#0(2$_6$3.k2(2(4/s6#2!bX1(1/3$x6$3.eC$m1$3\
%0$i2$3$u2$3$p6$3$_~1$3$o7(2(2(2(2(3$~_B$3$_~1$3$o7(2$k2$F$3$m1$3%0$i2$3$u2$3$p6$3$_~1$3$o7(2(2(2\
(2(3$m1$3%1$uA$3$wE$3$aC$3$iU$3$_~1$3$o7(2(2(2(2(2(3(3$s5$hi6$3$u2$3$p6$3$_~1$3$o7(2(2(2$wE$3$aC$\
3$iU$3$_~1$3$o7(2(2(2(2.oG(4;lX1F(4.eC(4(4/q1$x6$3.lB.k2$uQ.h8.k8$Yi2$3.pI#7#6#2(5$3.X3.k2(6(4/
Complex.cpow_nat_inv_pow 1 _7$Y1$i7$3$X1$3.p6#1(3.a7(3$i7$1#1.C(3$eT$3.o6$p3#1(4#0(4/
Complex.cpow_neg 2 lC&aZ3.w9._9!xA!yA(4/c2&bZ3$G$3$iL$3$pW1$3.XE(2(2.dE(3.w9._9!mE!jD!kD(6/
Complex.differentiableOn_compl_singleton_and_continuousAt_iff 14 iF$fq3#C#B#A(3/z2!fI/tE$xcC$3#E.\
ZV.WX1,mVB;jW1B.tM(7/a1$yvC$3#C.w1#8#6.uG._G!WY1(8/nW1$tA$3$bR(2/gM$pu2$3.qY2(2/oc2&dx4#3#R.qe3#8\
.ke3$_5$3.ZV.pe3#1(4$_5$3.ZV.je3#0(4(7/_2!kY5/v4$yX7$3#V.YV.~Z3.ca3(5/G!We5/q1$wh8$3$_c2#V.~Z3.ca\
3.ae5.bf2.uY5(8/p6!am5/j4$id5$3.c2#J(3/Z8$tA$3$bR(2/
Complex.dist_le_div_mul_dist_of_mapsTo_ball 18 XI&pz6._E#B$G$0$P#C(3!pG(4/0&oz6.qE#B$G$0$P#C(3._E\
!zF!XI(6/w4$xC$0$~9(2/j1&lL$G$0$P#A(3#9$Y1$V$0.~m1$m1$0%0$i2$0$u2$0.~n1(2(2(3$G$0$t4$0$l5$0$m5$0$\
d6$0.fM(2(2(2(2#A(3(4$V$0.~m1$m1$0%0$i2$0$u2$0.~n1(2(2(3#A(4$p5$0.fM$e1.zM#A(5#2(4!ZO(4/7&oz6.tJ#\
9$G$0$P#A(3.gJ!iL!oO(6/wM$iY1$3#N$t7.je1#K#1.mh1(7/j5$x1$V$0.~m1.mk1$t2$0$0$0.cn1#H.ul1(6(4$V$0.~\
m1$E$0$0$0.Xo1.mk1.ul1(6#H(4$bf4$0.fM$e1!Yp1.mk1#H.ul1#2(8!xq1(4/0&Yb4.mk1.mn1#H.ok1!yq1!qm1(6/0&\
ew5.Yj1.mk1.Ym1#H!kl1!zq1(6/1$Y1.ph1.fi1!yi1!~q1(4/gP$x1$n3#N$k3#N(1$j9#N(1$iu8#N.iY2.dc2#H(4.bc2\
(5$~1$0$hE.uj2#H(4$akC#N.hY2.dc2.bc2#H(5!gk2(4/1&rz6.zc2#H.tc2!hk2#5(5/0&qz6.gc2.oe2.uj2#H!od2!jk\
2(6/y9&gZ3.ap2!au2(2/e3!px2/3&sz6.pu2#G$G$0$P._d1(3!_v2!tx2(5/0$Y1.yu2.ru2!Zv2!ux2(4/~B&tz6.Zy2.u\
y2#G$G$0$P$E$0$0$0.o7#H$G$0$P.ul1(3(6(3.ul1$G$0$P#H(3.e_2.__2!qz2!xc3!r_2!i~2!_a3(D/
Complex.div_im 3 xA&ip5.s7.t2.c4.r2!dA(5/P&if1.v7.s1.c4.p1!mB(5/Y2&wf7$m2$E$3$3$3$r4$3$tP(2#1.r7(\
6(1.r2.z9.p1.fB.M.s1$G$0$P.o2(3.t2!~8!x8!rB!xA(D/
Complex.div_ofReal 2 w5$Wu1.h1.e4!r5!v5(4/k2&G.Y6#1.n7$G$3$yB.L(3.h1!_7!~6!w5(8/
Complex.div_re 3 WA&if1.w6.r1.f4.p1!v9(5/c1&ip5.z6.t2.f4.r2!rA(5/e2&hp5$o2$E$3$3$3$r4$3$tP(2#1.v6\
(6(1.p1.o9.r2.hA.M.r1$G$0$P.n2(3.t2!Z8!~7!WA!dB(D/
Complex.equivRealProdLm._proof_1 1 iA&vP.n7#1.q5.r8.u5!z8!x9(7/
Complex.equivRealProd_apply_le' 1 _5&sP.e1.W2!y5(3/
Complex.equiv_limAux 2 bI&aW6.lD#7.yD#1#0(5/Z3&W8#1#0(2/
Complex.eta 1 U$Wu1.B#0$_6$0.7(2$_6$0.A(2(4/
Complex.exists_root 17 r7&uz6#5.s5#0(3/gB&vz6$~m2$3.W8#7$q2.v9$3.y9.WA.YA.wC(6(4.wC.nH!uI!gI(5/9$\
k2.mE.~F!dG!WJ(4/0$Y1.xE.mE!cF!gJ(4/0$nQ.zC!hJ(2/wF&xz6.fV.sW1$a1$3$1$3.kT$E$3$3$3.gT#1#3(6.YR(6.\
nT.qT.vT!_W1.YZ1!xY1(9/4&wz6.YS.gS$~m2$3.W8.qQ$q2.v9$3.y9.WA.YA.wQ(6(4.wQ.tQ.jW1.gR.ZR.cR#0!uU!nU\
!pV!dZ1(E/_3$we9$3.qb1(2/m2$gt2$3$bR(2/N$Wn1$3.pe1$tP!lg1$0.ja1$t1$~t1#2(9/sA#0/c6$ca8$0.ja1$4$zd\
4$0.ja1.ns1$_f2$0.ja1$4$mR(4(4._s1.rJ.nx1(7/ZE&yz6.cZ2.WW2.ba2.tZ2.wZ2.x~1.qZ2.mZ2!xb2!Xf2!~d2!rd\
2(C/i6$zI.qh2.kh2(2/U$zI.uh2.Zi2(2/n4&_z6.gm2.ik2.oh2.em2.go2.gk2.gn2#6#1!Xp2!sp2!bo2!pq2(D/2&zz6\
.qj2.rn2.ch2.sj2.qo2.tq2.hj2!Zm2!Yn2!_j2!qr2(B/
Complex.exp_add 1 nc1&yY8.wN$G$3$t4$3$l5$3$m5$3$d6$3.bX1(2(2(2(2.vL(3$G$3$yB.ZI(3.tH.iH.oH.yN.tP$\
_5$3.bX1._Q#1(4(9/
Complex.exp_antiperiodic 3 Z7&Yw8.f3.i4.l4$z1.c1!s4$Xn4$vm4(8/O&Xw8.W1.c1.f3!l3!Z7(5/7$r3.e1!y7(2/
Complex.exp_bound 4 Wb1$c6$t5$1.fT.rT$mj2$1.tT.ga1.kK(4#1(5.lZ1$upB$1.tT.ga1.kK#1(5#0(4/2$Xl2#5#1\
!Yb1(3/~B$pE$0$g1$e1$v5$fB.l4(6/Z5$prC$0$iI$v4.zK$oH!ci1!bs1#3(8/
Complex.exp_bound_sq 3 WS&om9.y1._1.u2#1!Y7(5/F$zI._1.Y3(2/m1&nm9.f4.s2.Z3.t3.j2!mS!WU!XS(8/
Complex.exp_conj 6 yB$Zm1.H$3$3.vE.vE.Q!vB(7/f4$tbA.H$3$3.vE.vE.Q!vB(7/Z2&wy9._C$G$3$yB.XD(3$G$3$\
yB.sD(3.qD!eI!gG(6/0&vy9$q2.H$3.K.Q.W1$E$3$3$3$r4$3$tP(2.bD$G$3$yB.XD(3(6(6.qD$G$3$yB.sD(3._C$G$3\
$yB.XD(3!XF!gI(7/3&_x1$q2.H$3.K.Q.W1$w1$1$3$qO.~5$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,_6H#2#0(6$G$3$yB$X\
1$3$cX1$YM#0(1(3(3(6^(5(6$w1$1$3$qO.~5$1$q2,HH$3,KH,QH,W1H$E$3$3$3$r4$3$tP(2$a1$3$1$3,_6H#2#0(6$G\
$3$yB$X1$3$cX1$YM#0(1(3(3(6(6^(5$w1$1$3$qO.~5$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,_6H,u3H#0(6$G$3$yB$X1$\
3$cX1$YM#0(1(3(3(6^(5!WC!kI(5/5&uy9.k3.d2.a1.Z2.d1!a4!~2!d3!pI(9/
Complex.exp_eq_exp_iff_exists_int 1 p6$i3.B.o2!h6(3/
Complex.exp_eq_exp_iff_exp_sub_eq_one 1 p4$Y1.s1$r1.r1.B(2$pH.B.r1(2!i4(4/
Complex.exp_eq_one_iff 6 XM&s8.XK(1/c3&dZ3.iI.yJ.ZK.XK._J.dI$h8.gI.bI!_N!fK!YM!zO(D/u3&eZ3$h8(1/i\
2&fZ3$c7$2$0$0$Y9$2$0$ia4$0$qY4$0$eD$0$md1$0.~Q(2(2(2(2(3#3$h8(6.YR$h8$c7$2$0$0.cU#3$M$0$0$0.bQ$h\
8$h8(6(6.yP.i7!fV!xU!oU(9/~4&gZ3.hZ1$Wy6(2/6&cZ3#5.q9.Y2$z1.v8!pa1!kA(7/
Complex.exp_int_mul 5 ~5&mR$wQ$E$3$3$3.I$n8$3$zo1$X1$2$u1#1(3(3#3(6(1.e3$a1$3$2$3.j1.l1$X1$2$u1#1\
(3(6!m5!u5(5/b9&rn3.n6.gD.n4.eE#3!nD!mE!tE(8/z1&qn3.n6#3.n4!bF(4/s2&aD.bJ.e3.l1$kW1$3.Y3.l1#1(4(4\
/D&pn3.s6$G$3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.q7(2(2(2(2(2(2.jI(3$G$3.X8$E$3$3$3.z7.e3.l1(6(3._6$G$\
3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.q7(2(2(2(2(2(2.e3(3$wQ$M$3$3$3$p8$3$uW3(2.l9.s9(6(1$wQ$w2$3$uk1#3\
(3(1.vH.q6!rI!XK!eH!xJ!cI!aH(F/
Complex.exp_int_mul_two_pi_mul_I 1 t3&pu2$wQ$m1$3%0$i2$3$sg1(2(3(1.s2$yo1!q3(4/
Complex.exp_log 4 bL&km4.u7.cD$G$3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.~F(2(2(2(2(2(2.eD(3.o5.dE$z1#1.y\
9!YE!ZF!vK$_5$3$z9$3$pA$3.~F(2(2.y9!sH(4(C/0&jm4.y9.u7.o5$z1#1!bL(6/1&im4.q8.u7.o5$z1#1.u2!dL!j9(\
8/4&hm4.z1.u2.x2._2$z1#1!n3!iL(8/
Complex.exp_nat_mul._f 5 z7&bW6.a5.v1$yo1(3/j4&cW6.gA#4(2/j3&dW6.mC.oC.v1.c2!uF!dE(6/0&qb2.oB.a2.\
oC.c2.v1!dD!vF(7/2&l~3.i8.c2.v1.g8!v9!yF(6/
Complex.exp_ne_zero 3 j7&dk6.l4.n4#1#0(4/0&ck6.g3.l4.n4#1!g5!j7(6/1&bk6.g1$yo1!l7(3/
Complex.exp_neg 3 q2!p2/m5.m2/8&xf7$wQ$m1$3%0$i2$3$sg1(2(3(1.Z3.H.B.I$yo1!y3!W7!c8(9/
Complex.exp_ofReal_im 1 m2&J.Q!f2(2/
Complex.exp_ofReal_mul_I_im 3 g6&s8.e4(1/I&tQ.u2.w2.Z4.b4.e4.g4.Q!t3!n4!h6(A/9&P.N.Q!_6(3/
Complex.exp_ofReal_mul_I_re 3 Z7&jp5.o4!q6(2/G&sh1.v2.i4.k4.o4.q4.Q!x4!a7(8/9&P.N.Q!r7(3/
Complex.exp_re 3 y8&jp5.w6!j8(2/G&sh1.v5.r6.t6.w6.y6.R!Y7!z8(8/r2&ha1.Y4.a4.r6!z9(4/
Complex.exp_sub 1 p5&tu1.I.W1$wQ$w2$3$uk1#0(3(1.u1!y4!a5(6/
Complex.exp_zero 8 _B&pm9/~B&qm9$w1$1$3$qO.XJ$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,kEH,DH#0(6$G$3$yB$X1$3\
$cX1$YM#0(1(3(3(6^(5$G$3$t4$3.WI(2.rI(3$w1$1$3$qO.oF$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,kEH,DH#0(6$G$3$\
yB$X1$3$cX1$YM#0(1(3(3(6^(5!uK!YM!nK(6/L&0$s8$3$eg1$3.fO(2$m1$3%0$i2$3$eG$3$Z8$3$a8$3$kP$3$Xa1$3.\
fO(2(2(2(2(2(2(3(3.tF!gO!~N(4/_5&sc5#2(1/h6&sm9$w1$1$3$qO.dV$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,kEH,DH#\
0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5.hV$G$3$yB.kV(3$G$3$yB.XW1(3(4/9&rm9.jP.gW1.aP.cW1!tY1!qU!hY1!\
Wb1(8/L&un4#3.a6#2!qb1(4/6&dd5.E.p1!d2!bc1(4/
Complex.hasDerivAt_exp 1 YP$lw4$3.7$3$bR$ie9$3$je9$3$sw6$3$dO(2(2(2$wQ.s2#0$zx6#0(1(9/
Complex.hasMeasurablePow 4 n5$Y_2$3$3$wW2$wW2(4/2$k2._2.d3!n3!p5(4/V$Z_2$3$3$wW2$wW2(4/2$k2.X6.Z6\
!e6!s6(4/
Complex.hasStrictDerivAt_cos 3 f8&rW4.x2.u4.y4$z1!l7(5/r_1;~b2C/iw1&sW4.u4.y4$z1(3/
Complex.hasStrictDerivAt_cosh 2 aa2;aZ2C/YV&lm4.w3.X4(2/
Complex.hasStrictDerivAt_exp 16 mA!lA/i2!yC/y2$vz6$3.pE$_x6!~E(4/z2$ws2$0.oD$W5$kt1(4/m1$hl3$3$3.\
gD.n1(4/L$ty6$0.oD$uj1!uI.d3.iD.d3$nB$0$0$lB$0$0$E$0$0$0,wBH$s8$3$YE$wQ$a9$3$3#0(3(1(3$s8$3$YE$d1\
$3$3$3,tDH$nB$3$3#0(3$a9$3$3#0(3(6(3(6$s8$3$YE$d1$3$3$3,tDH$wQ$a9$3$3#0(3(1,hGH(6(3(4(3^.d3$a9$0$\
0$lB$0$0$E$0$0$0,wBH$s8$3$YE$wQ$a9$3$3#0(3(1(3$s8$3$YE$d1$3$3$3,tDH$nB$3$3#0(3$a9$3$3#0(3(6(3(6$s\
8$3$YE$d1$3$3$3,tDH$wQ$a9$3$3#0(3(1,hGH(6(3(4(3^!kK!zK(A/s5&eX1.sN$s8$3.tu1$m1$3%0$i2$3$eG$3$Z8$3\
$a8$3$kP$3.zu1(2(2(2(2(2(3(3.kP!mQ!qQ(5/X1&ex4#3$s8$3.tu1$m1$3%0$i2$3$eG$3$Z8$3$a8$3$kP$3.zu1(2(2\
(2(2(2(3(3.xN.nN.sN#2!qQ!cR!sQ(9/w3&fx4$s8$3.tu1$m1$3%0$i2$3$eG$3$Z8$3$a8$3$kP$3.zu1(2(2(2(2(2(3(\
3.sN!qQ!mQ(4/hG&oh4.xY1.bZ1(2/1&u9.tZ1.cZ1.gZ1.yY1!ia1!Wm1(6/h8&ix4.Zo1.xp1.~n1.Yo1.WW1(5/t2$zI.Z\
o1.~p1(2/S$zI.ro1.mo1(2/l4&hx4.jo1.no1.so1#8#2.nW2(6/0&gx4.hv1.so1.yo1.fv1.jo1$s8$3$YE.~p1(3.dv1#\
8.ho1!Yy1!bx1!pv1!oW2!lz1!mu1(F/
Complex.hasStrictDerivAt_sin 3 ra2;rZ2C/mg1&Xd5$z1.W4.f4$rW3(4/2&Wd5.W4.f4$z1!cl3(4/
Complex.hasStrictDerivAt_sinh 2 Wa2;WZ2C/~V&eW6.w3.X4(2/
Complex.hasStrictDerivAt_tan 3 hX2;hW2C/gW2&fk6.a8.k4$G$3$yB.s4(3!v~2(4/0&ek6$G$3$yB.s4(3.k4.a8!s\
X4(4/
Complex.horizontalSegment_eq 5 eF&sh1.gB.zC.~C.YD.aD#3!hD!uE(8/o1&YZ3.iF#6.aD.YD.~C!_F!mG(7/0$zZ1\
$0$0.kA.o9!eF!xG(6/j8$xK$3$tP.ZO.fO$z1$z1!dP$_6$3$z1(2(8/C&yf7.XO.fO$z1#6.ZO!kP!gP(7/
Complex.imLm._proof_1 1 o6$p4.n2!g6(2/
Complex.instAlgebraOfReal._proof_1 1 Z3&rh1,l2F#0(2/
Complex.instAlgebraOfReal._proof_3 1 pC&rh1.j2.n2(2/
Complex.instAlgebraOfReal._proof_4 2 s8&uf2.i5.e4.g4.f3.h3.t6.v6!y5!p5!W7!_7(B/n2&vf2.i9.e4.v6.u8\
.w8.t6.g4!r9!p9!iA!uA(B/
Complex.instAlgebraOfReal.match_1 1 N#0$o2#1(1$m2#1(1(2/
Complex.instDenselyNormedField._proof_3 1 ~3$eXA#4#3#2#1#0(5/
Complex.instField._proof_1 3 pC$kA.gA!kC(2/W2&wk8.n1.W3$G$0$t4$0.w9(2.Y3(3.p1.u3$G$0$P.e6(3.i6$G$\
0$t4$0.w9(2.s8(3!l4!t6!e9!W9!zD!rC(E/k3&xk8.tE.i6.u3$G$0$P.e6(3.g5$G$0$t4$0.w9(2.s8(3!aG!YH!qH(9/
Complex.instField._proof_3 3 wC$kA.rA!rC(2/W2&wk8.t1.t2$G$0$t4$0.bA(2.X3(3.v1.z3$G$0$P.j6(3.n6$G$\
0$t4$0.bA(2.X9(3!q4!y6!p9!h9!aE!yC(E/k3&xk8._E.n6.z3$G$0$P.j6(3.l5$G$0$t4$0.bA(2.X9(3!hG!fH!xH(9/
Complex.instFiniteDimensionalReal 1 h1$ts4$3$~m1(2/
Complex.instIsScalarTowerOfReal 2 s5&sn3.c4.l3.u2.w2.~4!v4!j4!c5!k5(9/w1&sn3.k6.X6.v5.x5.z6!t6!r6\
!a7!h7(9/
Complex.instNormedAlgebraOfReal._proof_1 3 mB$zI.u9#0(2/m2&kp5.cD.~2.pA.X3!tD!jC(6/1&ik2.W6.ZC.X3\
.~2!mB!XE(6/
Complex.instStarRing._proof_1 2 y2!u2/8!y2/
Complex.instStarRing._proof_2 4 q6&gW6.k1.q1(2/ZI&fW6.y1.o1.i1.q1.k1._1.t4.v4!c4!~4!r6(B/Y3&hW6.e\
1.o1.k1.q1.i1!iR(6/b7&iW6.o1.k1.q1.i1(4/
Complex.instStarRing._proof_3 2 b5&~t1.k1.q1(2/6!b5/
Complex.inv_cpow_eq_ite 15 ~9$rB$3.v2.y8.z2._8.j3.g5!t9(8/Z4$rB$3.nC.pC.wC.yC.h3.u2!xD(8/qB$bZ1$3\
$3.jL.cB.fB.yB.tB(7/B$bZ1$3$3.jL.pC.yC.h3.u2(7/q1$bZ1$3$3$wQ.~6.Y7.qI.uI(7/j2$bZ1$3$3.wK.cB.fB.eN\
.gN(7/B$bZ1$3$3.wK.pC.yC.iM.kM(7/O$bZ1$3$3.H.cB.fB.m6.sE(7/9$bZ1$3$3.H.cB.fB.h3.u2(7/u2$gH$3$3.~K\
.~K.iL(5/r2$iK$3$3.~K.~K.iL(5/uB$gB$3$3.m1.m1.X2.eE.lC(7/mA$x6$3$u5$3.~6.Y7.m6.m6(5.m6$wc6$3.~6.Y\
7.m6(4(4/k3&mR.hp1.gp1.mp1!ay1!py1(5/I&lp5.h5.X9._3.dF._H.uQ.yb1.nA.nL.og1.~i1.y4.Ye1.nS.hW1.bZ1.\
rM!~9!z7!nG!xR!ed1!dM!sJ!mk1!xE!ri1!wY1!cg1!nb1!XW1!lQ!Y~1(X1/
Complex.inv_one_add_tan_sq 9 YB&qh1$G$3$yB$M$3$3$3.V.d1$E$3$3$3$r4$3$tP(2.~4$G$3$yB.Y5(3(6(6(3(1/\
m6$bS/3!sH/z1&ti8.h2(1/3&yk8.z2$G$3$yB.Y5(3(2/h4!aO/v3$~w1$3.d8$ox1!uR.l7!vQ(6/w1!vT/M$ar2/
Complex.inv_re 1 g8&hI.C.Q.g2!y7(4/
Complex.isCauSeq_conj 1 uB$Zm1.l4$3$3$W6$3$o7(2$W6$3$o7(2.u4!rB(7/
Complex.isCauSeq_norm 1 z6&__1$s8$3$YE$d1$3$3$3.e3.m6.o6(6(3#5$Y6$0$t8$W5$d1$0$0$0.h4$s8$3$YE.m6(\
3$s8$3$YE.o6(3(6(4!Z5!x6(5/
Complex.isCauSeq_norm_exp 6 h5$~z2$0$v4.m4,j6F.i4#0!f5(7/~7&nj2$X1$0.d1#2(3$G$0$P.l6(3.j6$_5$0.y6\
.l6$mA$0$v4.l6.i4#0(5(4#1$Y1$V$0.G.h8$G$0$t4$0$l5$0$m5$0$d6$0.y6(2(2(2(2.l6(3(4$V$0.G.h8.l6(4$p5$\
0.y6$e1.t7.l6(5#0(4(6/tI$ef2#4#1#0(3/6&jZ3.oE$G$0$P.kS(3.qR$G$0$P.qE(3.oR!fW1!eT(7/0&iZ3.tQ.wS.cG\
.oE$G$0$P.qE(3!fS!gW1(7/8&hZ3.YE.XF.oE$G$0$P.qE(3.zE!XG!pW1(7/
Complex.lim_conj 6 g5.k5/a1.j6/4.j6/p2.c9/F.c9/b5.gE/
Complex.lim_eq_lim_im_add_lim_re 2 xB&sh1.b8.n9.p9.t9.v9.x6!WA!hB(8/o2&YZ3.xC.gC.v9.fD.p9!nD!ZE(7/
Complex.lim_im 1 x7&YZ3.y4.n1.n5.q5.s5!z5!f7(7/
Complex.lim_re 1 p8&sh1.y4.e6.g6.k6.m6.n1!t6!Z8(8/
Complex.locally_lipschitz_exp 5 ~6$of4$0.z3$WI$v4.y2.y2#6!u5!~5!y6(A/0&K.y2#6!~6(3/i6$ga8$0$g1$e1\
$3$o7.Z1$~x6#2.z8(9/h1&M$s8$3$YE$d1$3$3$3.h1._8.wB(6(3.Z9.X9.xB.~8#0!jD!rE(8/hM&N.aH.sF.uF.oF#8!q\
I!fI!zJ(8/
Complex.log_conj_eq_ite 4 bA$XO$3$3.F.F.W1.m7.r7(7/X2$gB$3$3.F.F.W1.p7$z1(7/ZB&lt7.eH$z1.p7.kA.iE\
.rE.m7!mJ!gK!dI!jI(B/6&kt7.i2.W3.u2$z1.e5.nA.nC.q6.e3!q4!e6!xD!gC!dA!jN(F/
Complex.log_im 1 b5&YZ3.c2.C.x2._2.W3!d3!p4(7/
Complex.log_inv_eq_ite 13 y9$gH$3$3.f1.f1.w1(5/6&aw8._7.e8!u8!y9(4/B&bw8.l8.z7$ym4!r8(4/F&Zw8.l8.\
p6.t2.b3$ym4!tA!~5!nA(8/W7$Y1.qH.lH!xH#0(4/0&5.iC$Y1.WG.hF.cH!WI(4(2/a1$Y1.mI.dI!XJ#0(4/Y9$XO$3$3\
.f1.f1.w1.YQ.cQ(7/e3$gB$3$3.f1.f1.w1.aQ$z1(7/o2$rE$3$uW3.wS.YQ.oU.pX1!vX1!aY1(8/ZE&ew8.bf1.gf1.XO\
.Wc1.iK.fZ1.jg1.mW1.ZZ1.ii1.sW1.mT.pi1._k1.uO.sT._O!_f1!ee1!yc1!ch1!ja1!wj1!Xb1!dY1!ul1!rV!xY1!tk\
1!fW1!~l1(V/4&dw8.xD.XN.nJ.iK.b3!sN!~K!hm1(8/2&cw8.t2.vD.xD.b3!dJ!lm1(6/
Complex.log_ofReal_mul 2 h6$zI.s2#2(2/x9&tm9.bC.d3.~3.t3$z1.Y4.r4._6.p3.YA!eE!t9!d8!j6!dD!mB(G/
Complex.log_re 1 b6&sh1.a2.t3.v3.z3.~3.H!c4!r5(8/
Complex.measurable_arg 7 v6$_v3$3$0$0$wW2$WA$WA.Z5!s6$Yy6(9/1$k2.i3.r3!W4!w6(4/o4$yjC$3$wW2$bR!cB\
(4/U$_v3$3$0$0$wW2$WA$WA.eC!s6$Xy6(9/1$k2.zB.~B!aC!kC(4/X1$ws2$0.j5$W5$kt1(4/Q$yU$0.j5.s8$ca1(4/
Complex.measurable_exp 1 d1$Wd2$3$3.M.M$wQ$yx6(6/
Complex.measurable_ofReal 1 l1$Wd2$0$3.B.c1$t1$~t1(6/
Complex.mk_eq_add_mul_I 3 g7&sh1.q3.X5.Z5.c5.e5#1!l5!w6(8/X2&YZ3.z7#0.e5.c5.Z5!l8!X9(7/A$x6$3.a1.\
9$Wu1.a1.9!g7!i9(4(4/
Complex.mul_conj 4 aA&W_6.f4.j4.o6!W9(4/8$r3.n4!bA(2/Z3&X_6.s2.f4.o6.j4.l6!vB!cD(7/5$r3.vA!nD(2/
Complex.mul_cpow_ofReal_nonneg 11 Z5&_f7.d3.f3!~4!Y5(4/J&zf7.b3.d3.f3!i4!Z5(5/c6&~f7.u9.d8!cB(3/1\
&aD.Y8.b8.d8!~B(4/X4&Wg7.fE.iD!lF(3/1&aD.fD.iD.kD!ZG(4/P$br2.j7#1(2/p5$tW3.lK.nJ#5(3/l2&Xg7.ZH.vM\
.yC.tM!xO!YO(6/0&qb2.rL.tM.vM.yC.ZH!dN!YP(7/3&jl1.XH.jH.yC.ZH!~I!cP(6/
Complex.mul_inv_cancel 2 mB$Wu1.X7.g1!sA$_6$0$m2.g1(1(2(4/3!pB/
Complex.ne_zero_of_re_pos 1 W2!y1/
Complex.normSq._proof_3 1 wp1&~x1.q1.a2.n2.e2.j2.l1!h5!y4(8/
Complex.normSq_add 1 we1&tt2.g4.i4.o4.q4(4/
Complex.normSq_conj 1 b6&tn3.s2(1/
Complex.normSq_eq_norm_sq 2 h4.d4/7&mm4.s1.V!h4(3/
Complex.normSq_neg 2 y5&tn3.v1(1/S&tn3._1(1/
Complex.normSq_nonneg 1 n2&Y_6.F.K(2/
Complex.normSq_zero 1 a3&J.d1!x2(2/
Complex.norm_add_le' 3 hL$ay6#1.ZD(2/_2&nt7.bD.fJ._8.~H!qM(5/B&mt7.y1._8._1.x9.~4.bD.g1.~G!s9!kA!\
vD!~5!vH!iO(E/
Complex.norm_conj 1 v3&P.e1.g1!k3(3/
Complex.norm_cos_add_sin_mul_I 6 jA&jp5.i8!XA(2/N&sh1.n6.d8.f8.i8.k8.p5!r8!kA(8/c2&s8.i8(1/B&tQ.o\
B.qB.d8.k8.i8.f8.t5!ZC!lC!jD(A/e2&zk8.t5.p5.k5.f5#0!xD!eB(7/D&X3.w4.z2$wYA!YG(4/
Complex.norm_cpow_eq_rpow_re_of_pos 1 j4$br2.b1#1(2/
Complex.norm_cpow_of_ne_zero 1 fB&eq4._1.Z8$G$0$P.m2(3!YB(4/
Complex.norm_deriv_le_div_of_mapsTo_ball 1 oA&lp1.h5.m8#5$G$0$P#6(3!o9!nA(6/
Complex.norm_deriv_le_of_forall_mem_sphere_norm_le 17 fT&wH.dN#8!eT.jN(4/rn1&uh1$s8$3.hO.Zk2(3.zi\
2.gk2#K#0#1(6/i3&kD.Yl2#K#7(3/c2&XC.iq2#M#3#J(4/dS&vh1#N.wv2#K#A(4/H&zh1#N.wv2.te3#K#3(5/J&a6.wv2\
$G$0$P.~v2(3!tl3$Y1$V$0$l2$0.sm2(2.Yi5$G$0.yc6.~v2(3(4$V$0$l2$0.sm2(2.Yi5.~v2(4$p5$0._j3$e1.wk3.~\
v2(5&th1#N.wv2!xm3(3(4(4/2&yh1.kd3$G$0$P.Xg3(3.Wh3$G$0$P.~v2(3#M!Zo3(6/5&wh1$pd3.~q2.ar2$ps2$3.~q\
2.~q2.ox2.zx2.~g3(6(3.W_2.mi3.wv2$G$0$P.~v2(3#M!c~2!fo3(8/Y3&~h1.Zp3.aq3.cq3.bp3.wq3$h8!hq3$px1!z\
q3!cr3!sq3(B/L&_h1.qo3.Zp3.bp3$h8!hp3!jr3(6/xM&Wi1$pd3.xa2,ar2B$puB.xa2.Xh4.dh4$3$h_7,xa2H,xa2H,x\
a2H,rr2C$ps2$3,xa2H,xa2H.Xi4$G$3$yB$d1$3$3$3,iVH#0#8(6(3$Xo4,vz3H#N,a_3H,j_3H#D#H#0(1(6(6$ps2$3,x\
a2H,xa2H.Xi4$G$3$yB$d1$3$3$3,iVH#0#K(6(3$Xo4,vz3H#N,a_3H,j_3H#D#H#0(1(6(6(6^#J#I(6(3$h8#I.ct3$G$0\
$P.ht3(3#H$pd3.xa2.gx3$ps2$3.xa2.xa2.hg4.tu1.ba4(6(3.qo3.ca4#1#2!hh4(C/jP&Xi1$G$0$P.zw3(3$G$0$P.b\
i2(3$G$0$t4$0.mu4(2#J(3#J.ai2#I$yS$0.tt4.bi2#J(4$_5$0._j3#J!lX5(4(8/l7&Yi1$s8$3$eg1$3.rl3(2$m1$3%\
0$i2$3$eG$3$Z8$3$a8$3$kP$3$Xa1$3.rl3(2(2(2(2(2(2(3(3.wh5#B!rj5!nj5(5/jR&ai1.oZ6#E$G$0$P.__5(3.lc6\
!gf6(5/1&Zi1.pa6.oZ6#E$G$0$P.__5(3.mZ6!if6!~b6(7/1&tC.nW6.fb6$pd3#J.oz1.YY6(3#E$G$0$P.__5(3!ga6!j\
f6(7/
Complex.norm_dslope_le_div_of_mapsTo_ball 6 YE&lp1.r9.oA#A$G$0$P#B(3!sB!XE(6/_7$iY1$3#B$t7.h8#9.i\
J.yJ(7/rB!sX1/X1&wf2.qQ.yO#7$G$0$P#8(3.aL!tY1!yR(7/1&Zi1.nM.aL#7$G$0$P#8(3.YL!wY1!dO(7/0&tC._J.hN\
.gR#7$G$0$P#8(3!XM!xY1(7/
Complex.norm_eq_one_iff 2 u5&vt2.q2.e2$dy6(3/4&ut2.h2.e2#1!y5!v5(5/
Complex.norm_exp 2 y6&un3.x2.H.z2!k4!i5(5/0&q_1.t1.x2.z2.H!l3!y6(6/
Complex.norm_exp_I_mul_ofReal_sub_one 13 r7$x6$0._3.b3$fg2._3.b3$qW4$mq1._3(1$mq1.b3(1!k7(3(3(4/r\
E&tW4.W1$z1(2/c1&uW4.W1$z1(2/f7&vW4.r6.~T.jQ$z1.W1$G$3$yB.i5(3!uU!oU(8/O&wW4.W1$G$3$yB.i5(3.r6.pQ\
$z1!_6!nV(7/p9&h6#0(1/q1&xW4.xk1$z1(2/XC&zW4.kp1.WO.vj1.pk1!Yq1!zs1!yn1(7/3&yW4$s8$3$YE$E$3$3$3.p\
F$wQ$E$3$3$3.Q$w2$3.tf1$t1$E$0$0$0.u1#0$G$0$P.o2(3(6(1(3$z1(6(1.ic1(6(3$s8$3$YE$wQ$E$3$3$3.Q$w2$3\
.tf1$t1$E$0$0$0.u1#0$G$0$P.o2(3(6(1(3$z1(6(1(3.vj1.WO.bh1!dk1!Xt1$px1(8/0&un1$s8$3$YE$E$3$3$3.Q$E\
$3$3$3.pF$wQ$E$3$3$3.Q$w2$3.tf1$t1$E$0$0$0.u1#0$G$0$P.o2(3(6(1(3$z1(6(1.ic1(6$z1(6(3$s8$3$YE$E$3$\
3$3.Q$wQ$E$3$3$3.Q$w2$3.tf1$t1$E$0$0$0.u1#0$G$0$P.o2(3(6(1(3$z1(6(1.ic1(6(3.bh1.WO!ph1!at1(6/4&P.\
WO$s8$3$YE$E$3$3$3.Q$E$3$3$3.pF$wQ$w2$3.xC$E$3$3$3.Q$t1$E$0$0$0.u1#0$G$0$P.o2(3(6(1$z1(6(3(1$d1$3\
$3$3.XH.cX1$wQ$E$3$3$3.Q$t1$M$0$0$0.jO$E$0$0$0.u1#0$G$0$P.o2(3(6$E$0$0$0.u1#0$G$0$P.o2(3(6(6(1$z1\
(6(1(6(6$z1(6(3!ft1(3/1&v7.uM$s8$3$YE$E$3$3$3.Q$E$3$3$3.pF$wQ$w2$3.xC$E$3$3$3.Q$t1$E$0$0$0.u1#0$G\
$0$P.r5(3(6(1$z1(6(3(1$d1$3$3$3.XH$wQ$E$3$3$3.Q$t1$M$0$0$0.jO$E$0$0$0.u1#0$G$0$P.r5(3(6$w2$0$wB$E\
$0$0$0.u1#0$G$0$P.r5(3(6(3(6(1$z1(6(1$wQ$E$3$3$3.Q$t1$M$0$0$0.jO$E$0$0$0.u1#0$G$0$P.r5(3(6$E$0$0$\
0.u1#0$G$0$P.r5(3(6(6(1$z1(6(1(6(6$z1(6(3.k1!yV!ht1(5/B&v7.b3.n5.k1!r7!tt1(5/
Complex.norm_exp_ofReal_mul_I 1 e3&jr1.u1!X3(2/
Complex.norm_exp_sub_one_sub_id_le 10 pB&Zd5.r1#1(2/h4!yF/6!~F/M&cd5#1$G$3$yB.aD(3!jG(3/q3&ed5$w1\
$1$3$qO.hH$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,o5H#2#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5#1$G$3$t4$3.g9(2\
.oH(3!xH!wI(5/G&bd5$w1$1$3$qO.t4$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,o5H#2#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(\
3(6^(5#1$G$3$t4$3.g9(2.aD(3$w1$1$3$qO.dD$1$E$3$3$3$r4$3$tP(2$a1$3$1$3,o5H#2#0(6$G$3$yB$X1$3$cX1$Y\
M#0(1(3(3(6^(5.r1!nD!pK(7/d1&zE/b4$la1$0$g1$e1$6(4/g4&ad5.t3.Z4.y2!nS(4/p1&Yd5.X6.y2.t3$G$0$t4$0$\
l5$0$m5$0$d6$0$z9$0.dO(2(2(2(2(2.Y4(3.W2.p7!iM!qB!yU!aL(A/
Complex.norm_fderiv_le_div_of_mapsTo_ball 1 m8&a6#6$G$0$P#7(3#0$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2\
$0$u2$0$p6$0$y5$0$o6$0.i7(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.i7(2(2(2(2#7(3(4$V$0$l2$0$W4$0$e1(2\
(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.i7(2(2(2(2(2(3#7(4$p5$0.i7$e1.j8#7(5#1(4(4/
Complex.norm_le_abs_re_add_abs_im 1 l6&Z_6$s8$3$YE.o1(3.x2.i4.r4.t4.a2.z2.p2!b4!z4!k6!u5!t3(D/
Complex.norm_le_sqrt_two_mul_max 9 v6&av4#1#0(2/1&P.n2._3!w6(3/d7&Yg7#1.uB#3#0!XE.sK$YU$0$t8$W5#3\
(4$zV$0$W5$4.b9#3(5(8/n1&Yg7#1.iE#2#0!pF.j9$YU$0$t8$W5#2(4$zV$0$W5$4.b9#2(5(8/d4&tb1/V&u8.~H#1.zH\
!uK(4/0&k_1.wG.p1.~H#1!~J!zK(6/1&op2.y7.z9.p1#1!uF!~K(6/1!XL/
Complex.norm_mul_cos_add_sin_mul_I 1 g3&mp5.K.o1#0.Z1.c1$z1!Y3!m2(8/
Complex.norm_mul_exp_arg_mul_I 5 w5&nh1.l2.r2!h5(3/c9&dK.n7$G$0$P.n7(3.W8$_5$0.lD.n7#0(4(4/V&l5.h\
9(1/t2&dK.n7$G$0$P.n7(3.eF$_5$0.lD.n7#0(4(4/C&l5.b9(1/
Complex.ofReal_add 1 v3$x6$3.V.J$Wu1.V.J$_6$0.b1(2!k3(4(4/
Complex.ofReal_cos_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.ofReal_cosh_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.ofReal_cpow 2 y6$rB$3.Y6.b6.i6.l6.f3.l3!n6(8/f5$bZ1$0$3$t1.b6.l6.f2.D(7/
Complex.ofReal_exp_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.ofReal_inv 3 X7&wn3#0(1/Y3&vn3.d8.j8$G$0.v2.x4(3$G$0.v2.l5(3!q8!z9(6/A$x6$3.I.C$Wu1.I.C!f\
7!aA(4(4/
Complex.ofReal_mul 1 X8$x6$3.V.J$Wu1.V.J!j5!s7(4(4/
Complex.ofReal_neg 1 v3$x6$3.I.C$Wu1.I.C$_6$0.O(2!k3(4(4/
Complex.ofReal_sin_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.ofReal_sinh_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.ofReal_sub 1 d4$x6$3.V.J$Wu1.V.J$_6$0.b1(2!y3(4(4/
Complex.ofReal_sum 1 b5$Zm1.S$0$3.N.R.Y1!Y5(7/
Complex.ofReal_tan_ofReal_re 1 k3&vQ.t1.d1.c1!o2!j3(5/
Complex.one_cpow 2 e6&F.u4!h5(2/Q&jW6.u4#1!x6(3/
Complex.partialOrder._proof_1 1 v9$x1.q6$s5$_a1.q6#3(2$Y1.q6.n6$cJ.k6.n6#0(3;s9F(4(4/
Complex.reLm._proof_1 2 n6&vP.f4#1.l2.v4.x4!Y5!W6(7/7$r3.n2!n6(2/
Complex.re_add_im 3 i7&sh1.s3.Z5.b5.e5.g5.G!n5!y6(8/a2&YZ3.Y8.T.g5.e5.b5!q8!c9(7/C$Wu1.Y1#0!i7!n9\
(4/
Complex.re_eq_add_conj 1 l7&xn3#0.z1.8!g5(4/
Complex.re_sq_le_normSq 1 m2&jx4.K.F(2/
Complex.sin_add 4 X3!W3/h2$tW3#1#0$z1(3/m8&U.o4.~7.bB.WC.gA.b1$z1.T.W1.Z1!oD!_A!r8!wB!rC(F/1&T.o4\
.T$z1.W1.Z1.b1!_D(7/
Complex.sin_antiperiodic 2 h7&np5.K.Q.d3.g3.i3!p3!p6!j5(8/7$r3.S!h7(2/
Complex.sin_arg 2 qL&ot7$vj1$M$0$0$0.f2$w2$0$wB$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(3$h8(6(1$vj1$w2$0\
$wB$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(3(1.fD$Wa1$w2$0$wB$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(3(1.kD$Wa1\
$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(1$vj1$u5$0.cA.eA$M$0$0$0.f2$ZQ$E$0$0$0.hC.hA$G$0$P.jA(3(6(1$h8(6\
$d1$0$0$0.~2$ZQ$E$0$0$0.hC.hA$G$0$P.jA(3(6(1$h8(6(5(1$vj1$M$0$0$0.f2$ZQ$E$0$0$0.hC.hA$G$0$P.jA(3(\
6(1$h8(6(1.bA$G$0$P.jA(3!_F!wK!nB!wF!ZJ(F/l5&pt7$vj1$M$0$0$0.f2$w2$0$wB$ZQ$E$0$0$0.hC.bA$G$0$P.jA\
(3(6(1(3.XN(6(1$vj1$w2$0$wB$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(3(1.eP$Wa1$w2$0$wB$ZQ$E$0$0$0.hC.bA$G\
$0$P.jA(3(6(1(3(1.YQ$vj1$u5$0.cA.eA$M$0$0$0.f2$ZQ$E$0$0$0.hC.hA$G$0$P.jA(3(6(1$h8(6$d1$0$0$0.~2$Z\
Q$E$0$0$0.hC.hA$G$0$P.jA(3(6(1$h8(6(5(1$vj1$d1$0$0$0.~2$ZQ$E$0$0$0.hC.hA$G$0$P.jA(3(6(1$h8(6(1$Wa\
1$ZQ$E$0$0$0.hC.bA$G$0$P.jA(3(6(1(1.bA$G$0$P.jA(3!oO!fM!tQ!mO!lP(F/
Complex.sin_bound 16 nT&uY8$w1$1$3$qO.yP$1$E$3$3$3,f5H$a1$3$1$3,s2H,tBH#0(6$G$3$yB$X1$3$cX1$YM#0(\
1(3(3(6^(5#1$z1$G$3$yB.ZQ(3!iQ!tR(6/_1!jV/6!mV/W2$znC$3.yD.lB.sB(4/J!fY1/f5&tY8$w1$1$3$qO.yP$1$E$\
3$3$3,f5H$a1$3$1$3,s2H,X7H#0(6$G$3$yB$X1$3$cX1$YM#0(1(3(3(6^(5#1$z1$G$3$t4$3.kD(2.ZQ(3!ad1!pd1(6/\
dL&_Y8.js1.rw1$G$0$P.Yu1(3$s8$3$YE.du1(3.Wu1.p9.a9.Zt1.hs1!xw1!Xv1!ux1!iy1!lw1!zu1(F/1&zY8.aC$s8$\
3$YE$d1$3$3$3.n1$t2$3$3$3.Y2$E$3$3$3.f5$d1$3$3$3.n1.uB$M$3$3$3.sC$M$3$3$3.sC$M$3$3$3.sC.pD$t2$3$3\
$3.Y2.bE.fA(6(6$t2$3$3$3.Y2.iE.t3(6(6$t2$3$3$3.Y2.oE.aF(6(6(6$z1(6.fA(6$t2$3$3$3.Y2$E$3$3$3.f5$d1\
$3$3$3.n1.e9$M$3$3$3.sC$M$3$3$3.sC$M$3$3$3.sC.kF$t2$3$3$3.Y2.nF.fA(6(6$t2$3$3$3.Y2.sF.t3(6(6$t2$3\
$3$3.Y2.xF.aF(6(6(6$z1(6.fA(6(6(3$s8$3.fs1$d1$3$3$3$aI$3$yJ$3$eD$3$Xa1$3.es1(2(2(2(2.gA.lA(6(3.hs\
1.js1.x3.a9.p9!wr1!ts1!wI!_y1!gf1(D/y3&XZ8.Y7.h7.jv1$s8$3.fs1$w2$3$jB$3$Z8$3$a8$3$kP$3$Xa1$3.es1(\
2(2(2(2(2.sB(3(3.p5!nW2!uW2!eW2!ZW2(9/5&rY8.h7.Y7.jv1$s8$3.fs1$w2$3$jB$3$Z8$3$a8$3$kP$3$Xa1$3.es1\
(2(2(2(2(2.sB(3(3.p5#0!nW2!uW2!eW2!ZW2(A/u1&WZ8/Y3&qY8.h7.Y7.jv1#0!nW2!uW2(6/A&~Y8.p9.Y7.z5.f6.a9\
.p5!Yc2!zY2(8/x4$la1$0$g1$e1$6(4/j3&YZ8.h7(1/F!rk2/
Complex.sin_conj 3 g3!f3/z9&~k8.q5.f8.l7.d1.q4!v8!Y8!cD(8/2&_k8.n3.a1$z1.d1!f4!gD(6/
Complex.sin_neg 6 t8&hw8#0$z1(2/W1&gw8$wQ$w2$3$uk1.l3(3(1.n3.w6.s6.f2$z1!i9!f9!u8(9/R&fw8.s6.w6$z\
1.f2.n3!u9(6/o2&kw8$wQ$w2$3$uk1.l3(3(1.n3.w6$z1.f2!i9!f9(7/F&jw8.w6.f2$z1.n3!dD(5/t3&iw8.D.n3$z1.\
f2!uD(5/
Complex.sin_ofReal_im 1 m2&J.Q!f2(2/
Complex.sin_pi 2 v2$Y1.P$F$0.M.y1(3$by6.M(1$mYA(4/0&xy9.N.8!m1!v2(4/
Complex.sin_sq_add_cos_sq 1 yC&bi1.f2.k1.k2.Y1$z1!e4!~4$sW3(8/
Complex.sin_sub 1 z6&Wy1.I.T$gq3$w2$3$uk1#0(3(1.Z1$ey6$w2$3$uk1#0(3(1.W1.b1!d5!v5!e6(A/
Complex.sin_sub_sin 3 s8&yf2#3(1/~6&yf2#2(1/uT&xf2.Y4.s4.u4.n4.g4.W4!wK!iE(8/
Complex.sin_two_mul 1 j8&wt2.j2.k1.o1!x4(4/
Complex.sin_zero 3 p7&mZ3$z1(1/O&lZ3.h3$wQ.D(1.d3$z1!W8!q7(6/A&kZ3.d3.h3$z1!i8(4/
Complex.sinh_add 3 fM&pm4.W1.d6.h9.T.b6.f9.b1.Z1!WK!lE!wG!uL(C/3&om4.g8.uD.cG.T.W1.Z1.b1.b6.d6!~9\
!fM(B/3&nm4.u4.b6.d6.I.~4.T.W1.Z1.b1!~6!W6!kM(C/
Complex.sinh_conj 2 p8$Zm1.H$3$3.eE.eE.Q!m8(7/t7&kx4.W2.y8.~3.x9.hD.d1!r9!nA!~B!eG(A/
Complex.sinh_mul_I 2 gE&gd5.e4.l4.i7.L$z1!bE!X8$rW3(8/2&fd5.I.e4.l4.L$z1!h5!gE(7/
Complex.sinh_neg 3 v5&kW6.z3.m1.W4.l1!p4!r5(6/o1&mW6.z3.m1.l1!p4(4/Z3&lW6.D.l1.m1!j7(4/
Complex.sinh_sq 1 dP&gk6.l1.Q!~2(3/
Complex.sinh_two_mul 1 qJ&wt2.j2.k1.o1!x4(4/
Complex.sinh_zero 1 r6&Zg7.z2.s2!Z6(3/
Complex.smul_im 1 y3&V.X1.t1(2/
Complex.smul_re 1 Y4&wQ.X1.t1(2/
Complex.sq_norm_sub_sq_im 1 g4&qt7.a1.s1.m1!z2(4/
Complex.sq_norm_sub_sq_re 1 d9&ZZ8.q2.m1.s1.a1!y4!p3(6/
Complex.sum_div_factorial_le 26 zI$lb1#1#4!yI(3/B$r3.rG$Wd3#1#3#4!yI!cJ(5(2/i3$r3.kL$k2.kL.gM$xcB\
#3.aK(2#0(4(2/k3$qw5#4#1(2/x1$r3.yQ!zI(2/n1$fz1#1#4(2/4$r3.lS!pT(2/mK$Y1.pm1.hm1!Zn1!eo1(4/1&_b9#\
8#7#6#5.bl1.Zd1.bi1.oZ1.rd1!am1!fo1!qk1(C/Z8&zb9#8#7#6#5$cG#8.ft1$n5#8#8#8.dt1.Zd1.vt1(6(3.wt1.yt\
1.us1!dw1!Xw1(A/Y2&yb9#6#5#4#3.ZC.nY1$vu1$1#6.rp1.f9$1$n5#7#7#7,fp1H,np1H$cG#7,lp1H$r8#7$1#7,h7H.\
kq1#0(6(3(6^(5.d9.pq1.oA.eB.~4!sZ1!ww1!hy1!ow1!lo1!cY1(I/n2.nz1$j8,i1H&rb9#3#0#1(3(2^/5$Y1._y1$i7\
$1.f6.dv1(3$cx7$1#6.d6$pa5#6.b6!_z1(3.f6.dv1.zy1!f~1(8!a~1(4/m2$K#7.jA.q~1(3$zm3#8,XW2H,q~1H&sb9#\
8#7#6#5,jAH,iq1H#0$nn1#8,l4H#4(3$sY2#8,u9H,WW2H,aX2H#4(5(9(4^/b4&tb9#9#8#7#6.~a2.~Y2.gZ2!jb2!cb2(\
9/qM&xb9#A#9#8#7.kd2._g2.wu2.dg2.di2!tw2(A/1&wb9#A#9#8#7.kd2._g2.ts2.dg2.di2!ty2(A/1&vb9#A#9#8#7.\
kd2._g2.~q2.dg2.di2.ld2._h2!vy2!ls2(D/1&ub9#A#9#8#7.kd2._g2.ld2._h2.dg2.di2!wy2(B/0$Y1.pm2.cm2!~m\
2!yy2(4/5$yp2#6.~4.pA.u8.a2!oy1!Yz2(7/z2&pb9#6#5#4#3.g6.s8$sY2#6.u2.Y2.ma1.f6(5$nn1#6.b6#2(3$sY2#\
6.u2.Y2.ma1#2(5(9/O&Wx1#6#5#4#3$cG#6$jO#6$rO#6$lP#6$ff1#6.gz2(2(2(2(2.g6(3$Y1$e5#6.W~2$Y3#6%0$u3#\
6$a6#6,~l2C(2(2(3$cG#6$jO#6$rO#6$lP#6$ff1#6.gz2(2(2(2(2.g6(3(4$e5#6.W~2$Y3#6%0$u3#6$a6#6,~l2C(2(2\
(3.g6(4$gk1#6.gz2.Y2.tW3.g6(5&pb9#6#5#4#3.g6.s8$sY2#6.u2.Y2.ma1.f6(5$nn1#6.b6#2(3$sY2#6.u2.Y2.ma1\
#2(5(9(4(6/4&qb9#6#5#4#3.g6.l8!zW3(7/N$ulC#6.lz2.q8.s8.Z2$_d8#6.u2.Y2!ma1(4$sY2#6.u2.Y2!ma1.p8(5$\
sY2#6.u2.Y2!ma1#2(5(8/1&ef2#6#5#4#3,om2C.x8.~4!uX3!Zz2(9/
Complex.tan_zero 2 s2&_f2.r1$G$3$yB.u1(3$fy6(3/L&zf2.r1$G$3$yB.u1(3!s2(3/
Complex.tendsto_exp_nhds_zero_iff 1 X5$WY3.p3.Z4.G$yx7#2$3$3$wQ#0(5(4/
Complex.two_cos 1 d3&nZ3._1.d2(2/
Complex.two_cosh 1 v2&nZ3.o1.v1(2/
Complex.two_sin 1 f3&qm4.Z2.d2$z1(3/
Complex.two_sinh 1 v2&mx4.o1.v1(2/
Complex.verticalSegment_eq 2 aF&sh1.cB.vC.xC._C.WD#8!dD!qE(8/o1&YZ3.eF#3.WD._C.xC!wF!iG(7/
Complex.wedgeIntegral_add_wedgeIntegral_eq 3 wA$ke4#5#4.q2.d4._3.t3.v3(7/Z1$ke4#5#4.q2.u6._3.X4.j\
6(7/A$bM#5.f1.X9.s7.e9.~7!wA!eC(8/
Con.ext' 1 l1$hy6#4#3#2#1#0(5/
Con.rel_mk 1 g2$j1$eh1#0(1$aV#1(1#2#3#4#5$Yx2#6#4#3#2(4$Yx2#7#5#2#1(4$Yx2#8#6$n5#8#8#8$a7#8#7(2#5\
#3(6$n5#8#8#8$a7#8#7(2#4#2(6(4||||||#3#4$ik6$uC#5(1$qg1#5#4(2#3#2#1#0(6^^^^^^/
ConditionallyCompleteLinearOrder.isCompact_Icc 7 lQ$Y1.ZQ.pM$njA#C.jM#8#7(4#6(4/0$bi1._O#2#8!lQ(2\
(2/4$r3.xM$kA.wM!nQ(2(2/XS!os1/s1!hu1/uJ$_fA#7.W6#3#2#1(5/s3$m~B#7(1/
ConditionallyCompleteLinearOrder.toLinearOrder._proof_2 1 d5$zn3#4.d2#1(3/
Continuous.add_const 1 X2$j1$bb2#0(1$gc2#1(1$nh3#2#1#0(3$q4$cb2#0(1#1#6|$Zn4#2#6#1#5#0(5#7$wy6$vL\
#8(1$rz2#8#7(2$Wf2#8#6(2$fm3#8#7#6#5(4#4#3#2#1#0(9^^^^^^^^^/
Continuous.closure_preimage_subset 1 v3$zW6#6#4.b1.i1!t3!Y3(6/
Continuous.const_add 1 X2$j1$bb2#0(1$gc2#1(1$nh3#2#1#0(3$q4$cb2#0(1#1#6|$Zn4#2#6#1#5#0(5#7$ny6$vL\
#8(1$rz2#8#7(2$Wf2#8#6(2$fm3#8#7#6#5(4#4#3#2#1#0(9^^^^^^^^^/
Continuous.continuousOn 1 e2$Y1.i1.a1!Z2#0(4/
Continuous.exists_forall_le 1 s3$rh7#8#9.b3#2.v2#0.k3(7/
Continuous.integral_hasStrictDerivAt 1 fz1&W1.ur1.lr1#A!ps1!dz1(5/
Continuous.le_induced 1 g2$x1$ky6#5#4#3#2#1(5.w1$swB#5#4#1#3#2(5#0(4/
Continuous.matrix_det 1 pE$oy6$2#A#C#8.X4$_k6#A._3#8$ge8#A.lB#8!uB(4(4#9.wC!jE.oE(A/
ContinuousAdd.of_nhds_zero 4 o7!n7/v8$voB#A.nF#3#2#0(5/qF!yV/l4!ia1/
ContinuousAt.comp_lowerSemicontinuousAt 1 Y7$k2.l4.w4!f5!X7(4/
ContinuousAt.comp_lowerSemicontinuousWithinAt 2 vR$p4.lQ$xhC#L#K#5.sN.uN#3#0(7(2/p1$p4.~R$kkC#L#K\
.sN.uN(4(2/
ContinuousAt.eventuallyEq_nhds_iff_eventuallyEq_nhdsNE 1 iC$x1.Y9$s5$_a1.Y9#0(2$c6.kA.Y9$Zz5#E.z8\
(2!_B(4(4/
ContinuousAt.ne_iff_eventually_ne 1 XV$uo4#P#F#D#4(4/
ContinuousInv₀.of_nhds_one 3 pG$Y1.eB.aC!rC!oG(4/0$Y1.Y9.eB!wB!pG(4/2$k2.v4.b5!x5!sG(4/
ContinuousLinearEquiv.equivLike._proof_1 1 yk1$hg8#T#S#L#I#R#Q#J#G#F#E#P#O#N#M#9#4#1#0(I/
ContinuousLinearEquiv.ofFinrankEq._proof_2 1 X1$~p2#1.E(2/
ContinuousLinearEquiv.trans._proof_1 1 ZL$fz6#W1#V#T#S#N#M#L#K#A#9#8#7#6#5#3#2#0(H/
ContinuousLinearEquiv.trans._proof_2 1 oO$ez6#V#W1#S#T#M#N#K#L#7#6#5#A#9#8#2#3.nO(H/
ContinuousLinearMap.addCommGroup._proof_1 1 Y9$lo2#9#6$wi2.W3#9.c6.g8$rv2.W3%0$_x2.W3.e4(2(3(5(3/
ContinuousLinearMap.addCommGroup._proof_2 1 cA$lo2#9#6$wi2.W3#9.g7.k9$rv2.W3%0$_x2.W3.e4(2(3(5(3/
ContinuousLinearMap.addCommGroup._proof_3 1 cA$lo2#9#6$wi2.W3#9.g7.k9$rv2.W3%0$_x2.W3.e4(2(3(5(3/
ContinuousLinearMap.addCommGroup._proof_5 1 ZB$lo2#9#6$wi2.W3#9.e8.hA$rv2.W3%0$_x2.W3.e4(2(3(5(3/
ContinuousLinearMap.addCommGroup._proof_6 1 X8$lo2#9#6$wi2.W3#9.c5.f7$rv2.W3%0$_x2.W3.g4(2(3(5(3/
ContinuousLinearMap.comp_smulₛₗ 1 mQ!lQ/
ContinuousLinearMap.comp_zero 1 eJ!dJ/
ContinuousLinearMap.ext_iff 1 gB$nW7.z2#9,r3F,a4F#1#0(6/
ContinuousLinearMap.ext_ring_iff 1 oC$zi2.c5#9,~AD,jBD#2#1#0,wBD(8/
ContinuousLinearMap.extend._proof_1 3 uX1!_H/z3$jL#O.xX1.YV$iz6#S#S#E#E.cG#Q.vF.hG#O.yF#H#C#A#7#1\
#0(G(4/O$bM#P.bK.bV.bW1.dV.dW1!hc1!kc1(8/
ContinuousLinearMap.extend._proof_2 1 zi1$jz6#R#Q#F#E#8#P.mI.YJ#O._J.ZL#D#C#7#2#0(G/
ContinuousLinearMap.extend_eq 4 aI$p4.WH$Y1.WH.~G$cJ.vG.~G#2(3#1(4(2/0$Y1.WH.~G$cJ.vG.~G#2(3#1(4/\
0.ie1/bE$bv3#T#R#P#I.yV#4#5(7/
ContinuousLinearMap.extend_unique 4 gK$p4.cJ$Y1.cJ.bJ$cJ.~I.bJ#3(3#2(4(2/0$Y1.cJ.bJ$cJ.~I.bJ#3(3#\
2(4/0$bv3#R#P#N#G.hI#2#3(7/iD$bv3#U#S#Q#J.fX1#5#6(7/
ContinuousLinearMap.flip._proof_1 3 ma1$zx1.jF#G.mF.~F.wO.aS!ja1#2(8/R!ma1/8!ib1/
ContinuousLinearMap.flip._proof_2 3 ~c1$zx1.kF#G.nF.WG.tP.pU!yc1#1(8/V!~c1/8!~d1/
ContinuousLinearMap.flip._proof_3 1 uP&pb1.tN.WO.fO(3/
ContinuousLinearMap.flip._proof_6 1 gS&rm4.gO.YQ.gQ.pQ!oR(5/
ContinuousLinearMap.fst._proof_1 1 p1$owB#7#3#6#2(4/
ContinuousLinearMap.integral_comp_comm' 3 eQ$Y1.sJ.kL$XH.rJ.jL!ZQ(3#0(4/p5#0/b2#1/
ContinuousLinearMap.integral_comp_commSL 6 vg1$wiC#S#R#Q.nR.tS.pc1.YS!qg1#8#3.wS#0(C/W3$tWC#S.pj1\
.nh1.lW1#0(5/gA$ud1#Q.jr1.cr1!_t1(4/mP$xW4#S.ab2.wc2.qj2._c2.sj2#1#0(8/fd2&aZ8.br3.wX3.mo3.ne3.zY\
3.mh3!_r3!zu4!Zn3!fp3(A/1&lp1.xW3.xZ3.wX3.zY3!jc3!Xv4(6/
ContinuousLinearMap.isBoundedBilinearMap 2 wt1&x4.zo1.vt1(2/f2&~M.xr1.pr1.rr1.Zw1.xv1(5/
ContinuousLinearMap.map_add₂ 1 lS!kS/
ContinuousLinearMap.map_smul 1 u9!l9/
ContinuousLinearMap.map_smul₂ 1 fV!eV/
ContinuousLinearMap.mul._proof_1 1 XG&Xy1$W9#6$xe9#6#5(2.oD(3._C.XD.fC!WG!_E(6/
ContinuousLinearMap.norm_id_le 1 Z5&fp3.l3(1/
ContinuousLinearMap.norm_smulRight_apply 10 sB&qD.g9.o9.jB.rB(4/i7$Wg6#A#8.xD#6#3.rG#1(7/e1&zg2.m\
I.lH.tH.wH!bK.hK(6/xF&hk6.uG$W9#A,pk1F$z_6,ql1F#9.wF,cm1F#2#0(6(3.wH.lH.tH!ZJ!iK(7/q5&ik6.lH.wH.o\
d1!ze1.ik1(5/Z3!Wj1/i1&lL$G$0$P._g1(3.od1$Y1$V$0.xa1$m1$0%0$i2$0$u2$0.nh1(2(2(3$G$0$t4$0$l5$0$m5$\
0$d6$0.rg1(2(2(2(2._g1(3(4$V$0.xa1$m1$0%0$i2$0$u2$0.nh1(2(2(3._g1(4$p5$0.rg1$e1.dk1._g1(5#0(4.ik1\
(4/~D$Wg6#B#9.gP#7#4.sv1#2(7/N&jk6.lp1$G$0$P.lp1(3.gm1.nw1.ep1.op1$_5$0.rg1.lp1$mA$0$v4.lp1.qa1#1\
(5(4$kn3#B$uo5#B.xQ(2.fm1(3$Y1$V$0.xa1$m1$0%0$i2$0$u2$0.nh1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.rg1(2(2\
(2(2.lp1(3(4$V$0.xa1$m1$0%0$i2$0$u2$0.nh1(2(2(3.lp1(4$p5$0.rg1$e1.dk1.lp1(5#1(4!az1!oy1(B/0&rm4.g\
m1.ep1.op1$G$0$P.lp1(3!cz1(5/
ContinuousLinearMap.norm_toSpanSingleton 4 bC$Xj3#5.W6!nB(3/6$ol2#5.a1(2/4&fB.g9.Y5!kC(3/D&a_6.e8\
.g9.Y5!v9!nC(5/
ContinuousLinearMap.opNorm_add_le 1 jK&yQ.lH.dI.lI.oI!tJ(5/
ContinuousLinearMap.opNorm_extend_le 4 gI$Yq8#G#A(2/cT$tlC$0.iV.uC.lQ$v4!uV$hX9#3(1;kW1E(8/gH$ywB\
#H.qW2(2/wD&op5.uf2.Wx1.jg2.Ww1._f2!~g2!zh2(7/
ContinuousLinearMap.opNorm_le_bound' 1 kH&bZ8#4.mD.fD!~G!pG(5/
ContinuousLinearMap.opNorm_le_of_ball 1 ~H$Y1$nb3#K.~E.XF.iH#2(5$V$0$zE$uy3#K,cGF#2(3#9(4$ZkC#K.z\
G#2#9(4#0(4/
ContinuousLinearMap.opNorm_smul_le 1 mZ1&WZ3.cO.iO$vy3#G.~I$__6.XL#H.aL.pL#1#0(6(3.xO.aP!qV!eZ1(7/
ContinuousLinearMap.opNorm_zero 1 _E&ci1.sA.eB!hE(3/
ContinuousLinearMap.opNorm_zero_iff 2 ~M&Zy1.vJ.XK#1(3/0&Yy1.XJ.vJ$vy3#C$WeA#C.vE(2#0(3!pK!~M(5/
ContinuousLinearMap.snd._proof_1 1 p1$WxB#7#3#6#2(4/
ContinuousLinearMap.toSpanSingleton_apply_map_one 1 aA$hqC#8#6.a7.h9.f5(5/
ContinuousLinearMap.toSpanSingleton_inj 1 p7$i3.k3.p3!h7(3/
ContinuousOn.add 1 m2$j1$bb2#0(1$gc2#1(1$Yz6#2#1#0(3$q4$cb2#0(1#1#6|#2#7|$k3#3(1$~W3#4#8#3#7#2#0(\
6$~W3#5#9#4#8#2#1(6$qz6$vL#A(1$rz2#A#9(2$Wf2#A#8(2$_ZC#A#9#8#7(4#6#5#4#3#2#1#0(B^^^^^^^^^^^/
ContinuousOn.add_const 1 a2$j1$bb2#0(1$gc2#1(1$nh3#2#1#0(3$q4$cb2#0(1#1#6|$k3#2(1$~W3#3#7#2#6#1#0\
(6#8$rz6$vL#9(1$rz2#9#8(2$Wf2#9#7(2$fm3#9#8#7#6(4#5#4#3#2#1#0(A^^^^^^^^^^/
ContinuousOn.aestronglyMeasurable 1 kB$pz6#E#D#B#A#6#5#3(7/
ContinuousOn.aestronglyMeasurable_of_subset_isCompact 1 k5!j5/
ContinuousOn.comp_continuous 2 r4$qy6#B#A#8#7#4.b2#1(7/H$x1.c2.y1!Y3!c5(4/
ContinuousOn.congr_mono 1 Y5$xz6#C#B#A#9#8#7#5#1!n2;o3F;x4F(B/
ContinuousOn.const_add 1 a2$j1$bb2#0(1$gc2#1(1$nh3#2#1#0(3$q4$cb2#0(1#1#6|$k3#2(1$~W3#3#7#2#6#1#0\
(6#8$oz6$vL#9(1$rz2#9#8(2$Wf2#9#7(2$fm3#9#8#7#6(4#5#4#3#2#1#0(A^^^^^^^^^^/
ContinuousOn.continuousAt_indicator 4 t4$zX4#9.X3#1#0(4/~1$wy4#A#8#2.e5$wdC#A#8#5(3#0(6/y3$ep5#B#\
A.j7.v7#7.Z7!nA#0(8/d3$ep5#A#9.iC.a5.WB.v2!vD!zC(8/
ContinuousOn.exists_isMinOn' 1 kC$pdB#F.pB#A#6#5!iC(6/
ContinuousOn.if 1 qH$Y1.uF.xG!lH#0(4/
ContinuousOn.intervalIntegrable 1 Y5$sp2$0.I$WA#5#4(5/
ContinuousSMul.of_basis_zero 3 hE!gE/fg1!qu1/o1!dw1/
ContinuousSemilinearEquivClass.continuousSemilinearMapClass 1 mA$ndA#H#G#9#6#I#F#E#7#4#3#2#D#C#B#\
A#1!k6(H/
ContinuousWithinAt.leftLim_eq 1 Y5!v4/
ContinuousWithinAt.mem_closure 1 w2$np5#A#9#5#3#6#0(6/
ContinuousWithinAt.sdiff_iff 1 s3$gmA#9#4#3(3/
Convex.add_smul_mem 6 jF!iF/X1!kG/i9!xP/k1$bM#E.gC.kC.~8.tB#1!~Q!gR(8/~1$piB#E$ae9#E$xs1#E#C(2(2.\
z8#1(4/Y1$rZA#E.eA#1.bB(4/
Convex.centerMass_mem 7 ~I$~h1.gD.gD,oGH^$zm3#C.tC.eD(3(3/vM!mf1/e5.wv1/V&xt2#O#L#E#D.yj1.ni1.oh1\
#2!Yl1(9/m1$cu4#M#N#A#B.aZ1.yi1.og1#9(8/g8&yt2#O#L#E#D.yj1.ni1.oh1#2#6!wv1(A/jE$ij1#M.tR.fR!nX1(4/
Convex.combo_affine_apply 2 _C$_z6#D#C.j6#9#7#5#4#3#2#0(A/i1$~z6#D#B.j6#8#6.c9.g9#3#2#0(A/
Convex.combo_closure_interior_subset_interior 1 pF&~W4#F#D#4#3#0(5/
Convex.combo_eq_smul_sub_add 2 x9!q9/_2$te1#8.y2.f5.m5.h5#4$wlB#9#8.s3.m4#1#3#4(7!qC(8/
Convex.combo_interior_closure_subset_interior 4 gJ$ehA#E.kG.oH.uH.pI!fJ(6/c3!gM/O$ww2#E.vH.dI._H!\
oM!fN(6/c1$ww2#E.vH._H.WI!gN!mO(6/
Convex.combo_self 1 w9!p9/
Convex.linear_image 1 xp1$YV#Q.fj1.fl1.lk1.hl1.pk1!wo1!pp1(8/
Convex.linear_preimage 3 qL$q_4#K#J#I#H#F#E#D#C#9#4#8(B/v1$q_4#K#J#I#H#F#E#D#C#9#3#6(B/H$Y1.cC.nC\
!fD!~N(4/
Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le 1 cH!bH/
Convex.mapsTo_lineMap 1 uA$k2.Z7.n7!~7!tA(4/
Convex.mul_sub_le_image_sub_of_le_deriv 2 ZA&rt7#7#3._4(3/YE&kD#C#A#7(3/
Convex.mul_sub_lt_image_sub_of_lt_deriv 1 lJ&kD#B#9#7(3/
Convex.norm_image_sub_le_of_norm_hasDerivWithin_le 1 tH&fP.wF#7.qF!sH!bH(5/
Convex.norm_image_sub_le_of_norm_hasFDerivWithin_le 1 xc1$fe8$0#N#M$_m5#N$leA#N.aZ1(2(2.eK$v2$0$b\
2$0$g8$0$z6(2(2(2.pZ1.gc1(8/
Convex.span_tangentConeAt 1 eQ$Y1.X9.m9!dA!dQ(4/
Convex.vadd 1 v8!u8/
ConvexOn.add 1 vQ!oQ/
ConvexOn.convex_lt 1 vS$oa8#M.wO!kS(3/
ConvexOn.hasDerivWithinAt_sInf_slope_of_mem_interior 9 W5$jM/r3!r8/J$x1.w8.k7!c9#0(4/y7$qh2.cG$Zr\
5$0$v4#9(3(2/4$kA.cG!dH(2/i4$vF/8$k2.jK.mK!wL!XM(4/hA&_i3#3.mV#7#0.jW1(5/h2$Y1$gw4$0.a3$0.rC$if2$\
0$0.r3.zC$Wh1$0$0$~9.zC$Wm1$0$~9(2(5(5.kE$nk5$0$0.r3.rC$if2$0$0.r3.zC$Wh1$0$0$~9.zC$Wm1$0$~9(2(5(\
5.kE$nb6$0$0.r3.zC$Wh1$0$0$~9.zC$Wm1$0$~9(2(5(5(7#A.dC.fC#9(B$Zs2$0$0$un3$0$0$0.s3.rC$if2$0$0.r3.\
zC$Wh1$0$0$~9.zC$Wm1$0$~9(2(5(5.dD#A#9(9.dF.mE(5$lZ6$0.a3$0$W7$Wh1$0$0$~9.zC$Wm1$0$~9(2(5#A.dC#9.\
fC!iH(A!uY1(4/
ConvexOn.hasDerivWithinAt_sSup_slope_of_mem_interior 9 W5$jM/r3!r8/J$x1.w8.k7!c9#0(4/v7$qh2.ZG$Yr\
5$0$v4#9(3(2/4$kA.ZG!aH(2/i4$vF/8$k2.gK.jK!tL!_L(4/gA&gv3.hV#3#7#1.YW1(5/g2$Y1$gw4$0.a3$0.oC$if2$\
0$0.r3.wC$Wh1$0$0$~9.wC$Wm1$0$~9(2(5(5.hE$nk5$0$0.r3.oC$if2$0$0.r3.wC$Wh1$0$0$~9.wC$Wm1$0$~9(2(5(\
5.hE$nb6$0$0.r3.wC$Wh1$0$0$~9.wC$Wm1$0$~9(2(5(5(7#A.aC.cC#9(B$Zs2$0$0$un3$0$0$0.s3.oC$if2$0$0.r3.\
wC$Wh1$0$0$~9.wC$Wm1$0$~9(2(5(5.aD#A#9(9.aF.jE(5$lZ6$0.a3$0$W7$Wh1$0$0$~9.wC$Wm1$0$~9(2(5#A.aC#9.\
cC!fH(A!pY1(4/
ConvexOn.le_slope_of_hasDerivWithinAt_Ioi 3 g8$vF/O$jM/WA$kZ6$0._6$v4$mR#6#7#1(7/
ConvexOn.leftDeriv_le_rightDeriv_of_mem_interior 6 e6!d6/J$x1.i6.W5!u6#0(4/k9$vF/u2$Y1.WE.YE!mE!Z\
J(4/l8$Y1.gO.iO!tO!pR(4/o6&dm1.x8.lC.~8.ZB!nD!WC!bY1(7/
ConvexOn.map_centerMass_le 2 ej1!vh1/Z9!mr1/
ConvexOn.map_sum_le 2 WN&by1#M#I#H#G.dL!xM(6/f7&ay1#M#I#H#G.cL#1(6/
ConvexOn.secant_mono 13 Xe1&rt2#J#I#H#G#B#C#2(7/E&rt2#J#I#H#G#A#C#1(7/t1&rt2#J#I#H#G#B#A#3(7/5$x1\
.of1.rf1!gg1#0(4/~m1&XX4#J#I#H#G.pQ.mC#C#A.oC#B!kg1(B/0$Y1$b3#J.o8$zi1#J#J#J.tX1.jQ.mQ(6$zi1#J#J#\
J.tX1.sT.nV(6(4$b3#J.o8$n5#J#J#J.XX1.jQ.nV(6$n5#J#J#J.XX1.sT.mQ(6(4$iyB#J.wP.m8!aZ1.jQ.mQ.sT.nV!X\
e1!me1(A!kx2(4/2&ke2#J#I#H#G.vR.vQ.nQ!mT!nx2(9/D&WX4#H#G#F#E.pH.bF.jF!sJ!~x2(9/s6&rt2#I#H#G#F#B#A\
#1(7/M&YX4#I#H#G#F#A#9#B#2#1(9/l1$x1.ba3.ea3!wa3#0(4/fh1&ZX4#I#H#G#F.mN.aJ#9#A.YJ#B!_a3(B/0$Y1.Y_\
2.pz2!lZ3!em4(4/
ConvexOn.slope_le_of_hasDerivWithinAt_Iio 3 g8$vF/O$jM/uB$uhC$0._6$v4$mR#7#6#1(7/
ConvexOn.slope_mono_adjacent 8 mA&rt2#D#C#B#A#6#5#1(7/z4&rt2#E#D#C#B#6#5#1(7/g3&kk6#F#E#D#C#7#8#6\
#1#0(9/~D&mk6#G#F#E#D$zi1#G#G#G.gK.eV.eV(6#7#8#9$cG#G$fZ1#G,XY1F(2.eV(3$cQ#G,XY1F.eV.eV(4$Xr1#G.d\
K.eV$qe2#G.cJ.eV,go1F&lk6#G#F#E#D#7#8#9#0(8(5(4(B/vc1$vp2#H.xk1.~h1#9&ok6#H#G#F#E.~h1#8#9#A$cG#H$\
fZ1#H.XY1(2.xY1(3$cQ#H.XY1.zh1.xY1(4$Xr1#H.nh1.xY1$qe2#H.yk1.xY1.go1&lk6#H#G#F#E#8#9#A#1(8(5(4(B&\
pk6#H#G#F#E.~h1#8#9#A$cG#H$fZ1#H.XY1(2.xY1(3$cQ#H.XY1.zh1.xY1(4$Xr1#H.nh1.xY1$qe2#H.yk1.xY1.go1&l\
k6#H#G#F#E#8#9#A#1(8(5(4(B(6/4&nk6#H#G#F#E.yY1#A.se1.XZ1#8.vf1._Y1.ZZ1.~h1#9!nf1!eh1!mc1!nd1!vi1!\
pd2(K/tF&rk6#I#H#G#F.jp2.fe2.rl2.ul2.ke2.~l2.Xr2.wr2.wi2.de2!uq2!fp2!sr2!os2!el2!ht2(K/ni1&qk6#I#\
H#G#F.de2#9#A#B.fe2.ke2!nt2(B/
CovBy.Ioi_eq 1 p5!i5/
DFinsupp.add_closure_iUnion_range_single 1 fC$~jA.d9#B.oA.tA#5!dC(6/
DFinsupp.erase._proof_1 1 p4!g4/
DFinsupp.induction 1 iR$b_6#J#I.tM.iN.tO.iN.yO$~a7#J#J#0(1|.iN(2(8/
DFinsupp.liftAddHom._proof_1 1 mA;YAF/
DFinsupp.liftAddHom._proof_2 1 xD;hCF/
DFinsupp.liftAddHom_apply_single 2 ~7$y~6.g2.v1.j2.p2.Y5.a7!y7.g5(8/K!h8/
DFinsupp.lsum._proof_1 6 zH$~n6.a3#9.j3.t3.z4(5/W1$h7#9.nG.lG!tI(4/YK$Wj4.pQ#F.wQ.XR.aS.hW1.jW1(7\
/w2$Wj4.pQ#F.wQ.XR.aS.aU#3(7/jF$gi8#H.bi1#F#E.oi1#B.Zj1#A.bm1#7#4(B/5$bM#F.mb1.xq1.Wr1.ah1.eg1!gv\
1$xA#F.eg1(2(8/
DFinsupp.mem_support_toFun 2 gB$bqB#9.i9.l9.u9#3(5/m2!wD/
DFinsupp.single_add_erase 5 xC$ybB#7#6.o6#5#3.g7(6/X1$pm3.f6.bA.eA.l9.g7!gC(6/m6$XyB.qG.sG#0.qE.Y\
I.eH(6/0!kK/e1$_eC.qK.qL;YL8.qE.XG.uE(6/
DFinsupp.single_smul 5 x9!b9/Q!hA/e9!dH/E!XK/i2$vd1.x6.dL.Z7!tM(4/
DFinsupp.sumAddHom._proof_2 5 lp1$ao6.Yo1#J.eo1._h1.gp1.ip1.kp1(7/Y2$YV#H.qV.pj1.jl1.zj1.pl1!Wr1!\
nr1(8/wA$Wo6.zw1#K.Xx1.ex1.qx1(5/5!jW2/s2$YV#H.qV.zk1.jl1.Xl1.pl1!vW2!fZ2(8/
DFinsupp.sumZeroHom._proof_2 4 vW1$x1.bW1.XV$XH.aW1.WV!rW1(3#0(4/4$co4._J.nJ#H.dK.fK.uK.kL!yW1(8/\
o4$co4._J.nJ#H.dK.fK.uK.kL!lb1(8/9!wb1/
DFinsupp.toFinsupp._proof_2 1 v3$i3.x1.o2!n3(3/
DFinsupp.zipWith._proof_1 1 iK$j1#0$WF|#1$q4|#2$YA|#3$yx2#3#0(1(1|#4$we1#3#0(1(1|#5$pw1#3#0(1(1|#\
6#5#0(1#5#1(1#8#2(1|||$qJ#7#7#6#0(1^#2(3$xQ#8#8#6#0(1^#2(3$aN$X2#9(1$X2#9(1#A$Z2$H#B$X2#B(1$f5#B(\
1#1#0(5$i1#9#0(1$Yu1#B#B#A#0(1^#6#3#0(5$e2#9#0(1%0$f2#9#0(1#6#0(1(2(3(3(2|^(2$aN$X2#A(1$X2#A(1#B$\
Z2$H#C$X2#C(1$f5#C(1#1#0(5$f9#9#0(1$Zu1#C#C#A#0(1^#6#3#0(5$cD#9#0(1%0$iD#9#0(1#6#0(1(2(3(3(2|^(2#\
B$H#C$X2#C(1$f5#C(1$xB$X2#C(1$X2#C(1#D$Z2$H#E$X2#E(1$f5#E(1#1#0(5$i1#C#0(1$Yu1#E#E#D#0(1^#9#6#0(5\
$e2#C#0(1%0$f2#C#0(1#9#0(1(2(3(3(2|^#2(3#0(5$WQ$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(1$h3$X2#D\
(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$Yu1#F#F#E#0(1^#A#7#0(5$e2#D#0\
(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$Zu1#F#F#\
D#0(1^#9#6#0(5$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(6#1(5$hO#C#1(1#6#1$j6$qJ#D#D#C#0(1^#8(3#D#\
B$~L#D#B#8(3#5#1(6$WC$xQ#D#D#B#0(1^#7(3#D#A$fS#D#A#7(3#4#1(6(3$qN#C#1(1%0$YR#C#1(1#9#1(1(2(3(3$x8\
$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(1$h3$X2#D(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f\
5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|\
^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#\
6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(6#1(5$d8$S$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(\
1$h3$X2#D(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3\
#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5\
#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^\
#2(3(6#1(5$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#\
E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5$H#D$X2#D(1$f5#D(1$xB$\
X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#\
C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(2$Y5$yw3#D#1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0\
(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$\
X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#\
C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(4$d8$S$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1\
$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(\
2|^#3(3#1(5$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#\
0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(2$Z2$Y5$H#D$X2#D(1$f5#D\
(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0\
(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(2$Y5$bQ$S$S$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#\
E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0\
(1#A#0(1(2(3(3(2|^#3(3#1(5(1$Z2$Y5(1$w5$S$S$S|$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1\
$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(\
2|^#3(3#1(5$Y5$Z2$r3$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$\
qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5$a5$H#D$X2#D(1$\
f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3\
#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5$a5$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F\
$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1\
(2(3(3(2|^#3(3#1(5#0(2(2(2(6$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C\
#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(6$p_2$\
H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C\
$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(1(6(6(2(3^^^^^^^^^^^^^^/
DFinsupp.zipWith._proof_2 1 zJ$j1#0$WF|#1$q4|#2$YA|#3$yx2#3#0(1(1|#4$we1#3#0(1(1|#5$pw1#3#0(1(1|#\
6#5#0(1#5#1(1#8#2(1|||$qJ#7#7#6#0(1^#2(3$xQ#8#8#6#0(1^#2(3$aN$X2#9(1$X2#9(1#A$Z2$H#B$X2#B(1$f5#B(\
1#1#0(5$i1#9#0(1$Yu1#B#B#A#0(1^#6#3#0(5$e2#9#0(1%0$f2#9#0(1#6#0(1(2(3(3(2|^(2$aN$X2#A(1$X2#A(1#B$\
Z2$H#C$X2#C(1$f5#C(1#1#0(5$f9#9#0(1$Zu1#C#C#A#0(1^#6#3#0(5$cD#9#0(1%0$iD#9#0(1#6#0(1(2(3(3(2|^(2#\
B$H#C$X2#C(1$f5#C(1$xB$X2#C(1$X2#C(1#D$Z2$H#E$X2#E(1$f5#E(1#1#0(5$f9#B#0(1$Zu1#E#E#C#0(1^#8#5#0(5\
$cD#B#0(1%0$iD#B#0(1#8#0(1(2(3(3(2|^#1(3#0(5$WQ$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(1$h3$X2#D\
(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$Yu1#F#F#E#0(1^#A#7#0(5$e2#D#0\
(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$Zu1#F#F#\
D#0(1^#9#6#0(5$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(6#1(5$hO#C#1(1#6#1$j6$qJ#D#D#C#0(1^#8(3#D#\
B$~L#D#B#8(3#5#1(6$WC$xQ#D#D#B#0(1^#7(3#D#A$fS#D#A#7(3#4#1(6(3$qN#C#1(1%0$YR#C#1(1#9#1(1(2(3(3$x8\
$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(1$h3$X2#D(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f\
5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|\
^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#\
6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(6#1(5$d8$S$H#D$X2#D(1$f5#D(1$d3$X2#D(1$X2#D(1$X2#D(\
1$h3$X2#D(1$cs1#D(1(2$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3\
#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5\
#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^\
#2(3(6#1(5$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#\
E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5$H#D$X2#D(1$f5#D(1$xB$\
X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#\
C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(2$Y5$yw3#D#1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0\
(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3$xB$\
X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#\
C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3(4$d8$S$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1\
$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(\
2|^#3(3#1(5$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#\
0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5(2$Z2$H#D$X2#D(1$f5#D(1$\
xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$\
e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5$Y5(2$Y5$w5$S$S$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z\
2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#\
9#0(1(2(3(3(2|^#2(3#1(5$Y5$Z2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#\
D#0(1$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5(1$r3$\
H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C\
$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5$a5$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D\
(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#\
C#0(1#9#0(1(2(3(3(2|^#2(3#1(5$a5$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$\
f9#C#0(1$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#6#0(6$cD#C#0(1%0$iD#C#0(1#9#0(1(2(3(3(2|^#2(3#1(5#0(\
2(2(2(6$fq2$H#D$X2#D(1$f5#D(1$xB$X2#D(1$X2#D(1#E$Z2$H#F$X2#F(1$f5#F(1#1#0(5$i1#D#0(1$j6$qJ#F#F#E#\
0(1^#A(3#F#D$~L#F#D#A(3#7#0(6$e2#D#0(1%0$f2#D#0(1#A#0(1(2(3(3(2|^#3(3#1(5(1(6(6(2(3^^^^^^^^^^^^^^/
DFinsupp.zipWith._proof_3 1 YP$j1#0$WF|#1$q4|#2$YA|#3$yx2#3#0(1(1|#4$we1#3#0(1(1|#5$pw1#3#0(1(1|#\
6#5#0(1#5#1(1#8#2(1|||#7$hO#7#0(1#1#0$e2#6#0(1%0$f2#6#0(1#3#0(1(2(3$cD#5#0(1%0$iD#5#0(1#2#0(1(2(3\
(3$qN#7#0(1%0$YR#7#0(1#4#0(1(2(3(3|$qJ#8#8#7#0(1^#3(3$xQ#9#9#7#0(1^#3(3$aN$X2#A(1$X2#A(1#B$Z2$H#C\
$X2#C(1$f5#C(1#1#0(5$i1#A#0(1$Yu1#C#C#B#0(1^#7#3#0(5$e2#A#0(1%0$f2#A#0(1#7#0(1(2(3(3(2|^(2$aN$X2#\
B(1$X2#B(1#C$Z2$H#D$X2#D(1$f5#D(1#1#0(5$f9#A#0(1$Zu1#D#D#B#0(1^#7#3#0(5$cD#A#0(1%0$iD#A#0(1#7#0(1\
(2(3(3(2|^(2#C$i1#B#0(1$j6$qJ#D#D#C#0(1^#8(3#D#B$~L#D#B#8(3#4#0(6$e2#B#0(1%0$f2#B#0(1#8#0(1(2(3(3\
$f9#B#1(1$WC$xQ#E#E#C#0(1^#8(3#E#B$fS#E#B#8(3#4#1(6$cD#B#1(1%0$iD#B#1(1#8#1(1(2(3(3$x8$Z2$H#F$X2#\
F(1$f5#F(1$d3$X2#F(1$X2#F(1$X2#F(1$h3$X2#F(1$cs1#F(1(2$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#\
0(5$i1#F#0(1$Yu1#H#H#G#0(1^#C#8#0(5$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3$xB$X2#F(1$X2#F(1#G$Z2\
$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1$Zu1#H#H#F#0(1^#B#7#0(5$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3(\
6#2(5$hO#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#\
5#2(6(3$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(3(2$d8$S$Z2$H#F$X2#F(1$f5#F(1$d3$X2#F(1$X2#F(1$X2#F(1$h3$X2\
#F(1$cs1#F(1(2$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$Yu1#H#H#G#0(1^#C#8#0(5$e2#F\
#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1$Zu1#H#\
H#F#0(1^#B#7#0(5$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3(6#2(5$hO#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#\
F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#5#2(6(3$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(3(\
2$Z2$Z2$H#F$X2#F(1$f5#F(1$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$j6$qJ#H#H#G#0(1^\
#C(3#H#F$~L#H#F#C(3#8#0(6$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3#2(5$H#F$X2#F(1$f5#F(1$xB$X2#F(1\
$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1$WC$xQ#H#H#F#0(1^#B(3#H#E$fS#H#E#B(3#7#0(6$cD#E#0(1%\
0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3#2(5(2$Y5(2$Y5$pM$S$S$Z2$H#F$X2#F(1$f5#F(1$d3$X2#F(1$X2#F(1$X2#F(1$\
h3$X2#F(1$cs1#F(1(2$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$Yu1#H#H#G#0(1^#C#8#0(5\
$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1$Z\
u1#H#H#F#0(1^#B#7#0(5$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3(6#2(5(1$Z2$Z2$H#F$X2#F(1$f5#F(1$xB$\
X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$j6$qJ#H#H#G#0(1^#C(3#H#F$~L#H#F#C(3#8#0(6$e2#\
F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3#2(5$H#F$X2#F(1$f5#F(1$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(\
1#1#0(5$f9#E#0(1$WC$xQ#H#H#F#0(1^#B(3#H#E$fS#H#E#B(3#7#0(6$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(\
3#2(5(2(1$hO#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#\
9(3#5#2(6(3$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(3$Y5$w5$S$S$S|$H#F$X2#F(1$f5#F(1$d3$X2#F(1$X2#F(1$X2#F(\
1$h3$X2#F(1$cs1#F(1(2$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$Yu1#H#H#G#0(1^#C#8#0\
(5$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1\
$Zu1#H#H#F#0(1^#B#7#0(5$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3(6#2(5$Z2$H#F$X2#F(1$f5#F(1$xB$X2#\
F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$j6$qJ#H#H#G#0(1^#C(3#H#F$~L#H#F#C(3#8#0(6$e2#F#0\
(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3#2(5$H#F$X2#F(1$f5#F(1$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1\
#0(5$f9#E#0(1$WC$xQ#H#H#F#0(1^#B(3#H#E$fS#H#E#B(3#7#0(6$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3#2\
(5(2$Z2$yw3#F#2$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F#0(1$j6$qJ#H#H#G#0(1^#C(3#H#F$~\
L#H#F#C(3#8#0(6$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1\
#0(5$f9#E#0(1$WC$xQ#H#H#F#0(1^#B(3#H#E$fS#H#E#B(3#7#0(6$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3(4\
(6$d8$S$hO#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(\
3#5#2(6(3$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(3$hO#E#2(1$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3$qN#E#2(1%0$YR#E#\
2(1#B#2(1(2(3(3$Y5$kX6#E#2(1$S$hO#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D\
#0(1^#9(3#F#C$fS#F#C#9(3#5#2(6(3(2$hO#E#2(1$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(2$gX6#E#2(1#E#2(1$S|#8#\
2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#5#2(6(3$qN#E#2(1%\
0$YR#E#2(1#B#2(1(2(3$hO#E#2(1(1$yq4#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$WC$xQ#F#F\
#D#0(1^#9(3#F#C$fS#F#C#9(3#5#2(6(3#8#2$e2#D#2(1%0$f2#D#2(1#A#2(1(2(3$cD#C#2(1%0$iD#C#2(1#9#2(1(2(\
3(3$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3$WX6#C#2(1#E#2(1#8#2$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6(2\
#8#2$e2#D#2(1%0$f2#D#2(1#A#2(1(2(3(2$WC$xQ#F#F#D#0(1^#9(3#F#C$fS#F#C#9(3#5#2(6$cD#C#2(1%0$iD#C#2(\
1#9#2(1(2(3$ZX6#D#2(1#C#2(1#F#3(1|$j6$qJ#F#F#E#0(1^#A(3#F#D$~L#F#D#A(3#6#2(6$e2#D#2(1%0$f2#D#2(1#\
A#2(1(2(3#8#2(1#1(6#0(8#F#8#0(1^#2(1(6(6$qN#E#2(1%0$YR#E#2(1#B#2(1(2(3(6$vY6#E#2(1$qN#E#2(1%0$YR#\
E#2(1#B#2(1(2(3(2(6(8$fq2$Z2$H#F$X2#F(1$f5#F(1$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$i1#F\
#0(1$j6$qJ#H#H#G#0(1^#C(3#H#F$~L#H#F#C(3#8#0(6$e2#F#0(1%0$f2#F#0(1#C#0(1(2(3(3(2|^#4(3#2(5$H#F$X2\
#F(1$f5#F(1$xB$X2#F(1$X2#F(1#G$Z2$H#H$X2#H(1$f5#H(1#1#0(5$f9#E#0(1$WC$xQ#H#H#F#0(1^#B(3#H#E$fS#H#\
E#B(3#7#0(6$cD#E#0(1%0$iD#E#0(1#B#0(1(2(3(3(2|^#3(3#2(5(2(1(6(2^^^^^^^^^^^^^^^^/
DFinsupp.zipWith_single_single 2 cF$vd1.WB.hC.t7!~E(4/g5!hK/
DFunLike.coe_fn_eq 1 r4$ow7#5.G.N,d1F#1#0(6/
Decidable.and_forall_ne 2 l4$wV.n3.n3,OH^$uY6#4#0#2(3(3/B$i3.M.P!p4(3/
Decidable.and_iff_not_not_or_not 1 v2$rs2.A.H!t1(3/
Decidable.eq_iff_le_not_lt 1 Y3$xa7#5.p1#3#2#0(5/
Decidable.imp_or 2 p3$Y1.Y1$r1.U.9(2$pH.9.U(2$rt1.R#3.T#2!s2!h3(6(4/a3$nT$Y5.q5$ox2$x8.q5!p6(2(4/
Decidable.le_iff_eq_or_lt 1 v1$Yd6#4#3#2#1(4/
Decidable.not_and_iff_not_or_not' 1 s1$mn3#1#2(2/
Decidable.not_exists_not 1 d2$i3.J.L!~1(3/
Decidable.not_iff 2 r2$Y1.V$r1.S.Q(2$pH.Q.S(2!k2(4/e1$Y1.x2$r1.S.v2(2$pH.v2.S(2!u3(4/
Decidable.not_iff_comm 1 b3$i5.B.O.F!o1!a3(5/
Decidable.not_iff_not 1 c3$i5.C.O.F!p1!b3(5/
Decidable.or_iff_not_not_and_not 1 u2$rs2.A.H!s1(3/
Dense.borel_eq_generateFrom_Ico_mem_aux 3 fg2$Zz2.oO.oO$S^.~R.YS.wU!eg2(6/ZN$Zz2.YQ.YQ$S^.ro2.uY1\
.cp2!iX3(6/c4!pb3/
Dense.borel_eq_generateFrom_Ioc_mem_aux 1 dO$bwB$pT$pT$pT^$dp8#2#1#0(6/
Dense.exists_dist_lt 1 X2$k2.i1.p1!x1#0(4/
Dense.isSeparable_iff 1 d8.~7/
Dense.nonempty_iff 1 a3$tW7#5#4#3#2.Z2!p2$cr5#5#1(2(7/
DenseRange.comp 1 _3$k2.i1.r1!g2!z3(4/
DenseRange.piMap 1 o4$k2.i1.r1!f2!n4(4/
DenselyNormedField.toNontriviallyNormedField._proof_1 1 g5&gn1/
DerivingHelpers.deriving_lawful_beq_helper_nd 1 r3#1;n3F(1/
DiffContOnCl.circleIntegral_sub_inv_smul 2 dA$tA$3$bR(2/b3$fq3#A#9#8(3/
DifferentiableAt.const_mul 1 hB$vW7#B#A#9#8#7#6#5#4#3#9#1^#2$mxB#B#A#9.v3.Z4.g4#5.m4.Z5.g5#6#0(C#\
1(D/
DifferentiableAt.fderiv_norm_self 10 sI$iY1$0#5$z6.hB#3.rE#2(7/p4&rA.xH.sE.Z8.pD!sI!eN(6/e8$F$0._\
S.cT(3$ZF$0$v4,cTH&rZ3#0(1(4^/R$kxB$0.L.dC$0$qu2$0$z6(2.ZR.jR.Z8(8/k3&g5.lR.yW1.Z8!yZ1(4/y8&8/K&q\
Z3.Ye1.Z8!Xj1(3/H&pZ3.Ye1.Z8.yW1.ne1.vf1!mj1!jc1!dg1!ze1(9/2&oZ3.lR.Z8.yW1.zR.~N!_Z1!lW1!qP!Yk1(9\
/2&wV.k6.j5.l5!t8!dk1(5/
DifferentiableAt.hasFDerivAt 2 dA$Y1.j9._8!YA#0(4/1$x1._6.~3!_7!eA(4/
DifferentiableOn.deriv 5 h7$lu8$3.s4#1#5(4/u8&zt2#6#4(2/n2&W8#8#6(2/y4$fq3#N#M#L(3/lB$tA$3$bR(2/
DifferentiableOn.isConservativeOn 1 _E$ad4#8.d4.s3.k4!zE(5/
DifferentiableOn.isExactOn_ball 2 x5$tA$3$bR(2/b3$tx6#7#6#5(3/
DifferentiableWithinAt.hasFDerivWithinAt 1 XF$~xB.x7.z7#0.s4.n9.dA(6/
DirectSum.instAddCommMonoid._proof_5 1 b2$xi2$qJ#2.E#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(\
2(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/
DirectSum.instAddCommMonoid._proof_6 2 g2$xi2$qJ#2.E#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(\
2(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/4$mq3#2#1#2$j4#2#0\
(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3/
DirectSum.instAddCommMonoid._proof_7 2 g2$xi2$qJ#2.E#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(\
2(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/4$mq3#2#1#2$j4#2#0\
(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3/
DirectSum.instAddCommMonoid._proof_8 2 g2$xi2$qJ#2.E#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(\
2(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/4$mq3#2#1#2$j4#2#0\
(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3/
DirectSum.instAddCommMonoid._proof_9 1 b2$xi2$qJ#2.E#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(\
2(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/
DirectSum.instModule._proof_6 1 I$xi2$qJ#2#2#2#0(1^#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2\
(2(2(2^(3#2#1$~L#2#1#2$j4#2#0(1$f4#2#0(1$x5#2#0(1$b6#2#0(1#1#0(1(2(2(2(2^(3(4/
Directed.extend_bot 5 g7$nv4#9#A#B#6#5.n4#2#0(8/u7$nv4#C#D#E#9#8.yC#4#0(8/r9$kt3#I#J#K#F#C#E.yK#8\
(8/2$kt3#I#J#K#F#C#E.yK#3(8/N$kt3#I#J#K#F#C#E.yK#5(8/
Directed.finite_set_le 1 v7$x6$S.Z2.k1$_q1.Y2.e1,j1F,j1F!o7$_6$S,j1F(2(6(4/
Directed.finset_le 1 n4$~h1.j3.j3,~3H^$xt2#6#0(2(3/
Directed.measure_iInter 2 Z6$eX5#C#A#9.p5#1#0#2(7/dL$XmA#G.zM.tO.~M#1(5/
Directed.measure_iUnion 9 n7!h7/eB$x6$d2.cI.~C!pI(4/vC$WM.mO.vP.pO!dV!pV(5/D$WgC$d2$1.uJ.tO.mO#1!\
qV(7/5$WM.~C.wD.eE!kJ!dW1(5/f5$c6$K$eU#A(1$Zs3#A.jX1(2$Zs3#A.jX1(2(3$K.y3.jX1.jX1(3$ehB#A.jX1.jX1\
(3$xA$eU#A(1$Zs3#A.jX1(2(2(4/L$eYC.y3$1#9.bY1#3#2#6(7/x2$ux7#A$1.s5$d2#7.nZ1#4.fX1#0(9/0!af1/
DiscreteMeasurableSpace.toBorelSpace 1 o4$k2.~2$id8#5#4#0(3$bkB.i2#0.~3(3$sdC#5#4#3#0(4(4/
DiscreteTopology.of_predOrder_succOrder 1 kB!dB/
DiscreteUniformity.eq_pure_of_cauchy 1 sP;XPB/
DiscreteUniformity.instOfFiniteOfDiscreteTopology 2 t7$Y1.z3$r1.y3.q2(2$pH.q2.y3(2$i3.y3.q2!n7(3(\
4/Z7$k2.z7.k8!v8!wE(4/
Disjoint.aedisjoint 3 z5$uo4#5#2#1#0(4/X1!u6/1$k2.s1.w2!k3!W7(4/
Disjoint.hasSeparatingCover_closed_gdelta_right 3 rR$fw1#I#F.pG!~J!qR(5/m5$Y1.xU.rV!dW1!bX1(4/o3$\
h7.sH.kZ1#H$qa8#K#J#H#E(4(4/
Disjoint.of_span 1 a7!Z7/
Disjoint.sdiff_eq_left 3 l4!k4/4!l4/a2$sB#4.X5.a1!q6(4/
Disjoint.sup_sdiff_cancel_left 1 a6!z5/
DivisionRing.hasRankNullity 1 ~9$x1.n5.~4$Xv6.u4._4(2!_9(4/
DivisionSemiring.to_moduleIsTorsionFree 1 j8!d8/
EMetric.inseparable_iff 1 yE$i3.J.k1!qE(3/
EMetric.isOpen_iff 2 Y8!X7/L$i3.J.l2!d8(3/
EMetric.subset_countable_closure_of_almost_dense_set 1 qN$x1.~M.zL!mN#0(4/
ENNReal.LpAddConst_lt_top 2 lD$k2.iC$i7$d2#1.h1(3$ox5#1(1!kD(4/T&nW6.lB.sA._A$uZ7!fB!fE(6/
ENNReal.LpAddConst_ne_zero 2 t6&nz2$G$0$P._3(3(1/Y4$hX1$0$x2$v4$wT(4/
ENNReal.LpAddConst_of_one_le 1 p6!i6/
ENNReal.Lp_add_le 11 n7$rE$d2$fH.k5.f3.q5.q5#0$_6$d2.q5(2(8/Y3&x4#2#1(2/n9$~b2$0$v4.c9#4#1(5/i7$r\
3.iQ$~b6$0.oL$e1!iR#3#0(6(2/kE$rE$d2$fH.ke1.ze1.re1.~e1!zf1!Xg1(8/h5;Yl1E#1#0(2/T;Xm1E#1#0(2/1$rE\
$d2$fH.oi1.mi1.si1.qi1!ll1!jm1(8/e2$rE$d2$fH.ug1.ze1.~g1.~e1!wn1!so1(8/k2&um2$G$0$P#5(3$Y1$V$0.fQ\
.dM$G$0.sL#5(3(4.yq1$p5$0.oL$e1.iR#5(5#2(4(2/g4$rE$d2$fH.vs1.ug1.zs1.~g1!fu1!mv1(8/
ENNReal.Tendsto.const_mul 2 i5$cN$d2.e3#5#1.t2(5/O$cN$d2.e3#4#0#3(5/
ENNReal.add_biSup' 1 V$kw6#4#2#1(3/
ENNReal.add_halves 2 Z5$rr2#0.z2.z2(3/d2!a7/
ENNReal.add_iSup 2 gB$yL$d2.z1.t2$fH.l7!v7!fB#4(8/1!gB/
ENNReal.add_lt_add 2 w1$Wx3/i1.v1/
ENNReal.add_lt_add_iff_left 1 l1$Wx3/
ENNReal.add_lt_add_iff_right 1 a2$hX1$g3.d1.N$he8$g3$zt2$fj1$zW9(4(4/
ENNReal.add_rpow_le_rpow_add 7 s2&x4#3#0(2/x3$Y1.w5.t5!j6#0(4/w8$cX2#7#F;eFE(3/2$cX2#3#F;eFE(3/0$\
rE$d2$fH.nE.dC.rE.hC!jF!mF(8/2$cX2.zD#F;eFE(3/Q!kG/
ENNReal.add_sub_cancel_left 2 m3$hY7#2#0(2/9!n3/
ENNReal.ae_eq_zero_of_lintegral_rpow_eq_zero 3 _5$x1.d4.v4!w5#0(4/Z6!XC/t1$pg1$d2.aA$WW1$wU!tD#0(\
6/
ENNReal.biSup_add' 1 n4$eY7#4#3#2#1#0(5/
ENNReal.biSup_add_biSup_le' 2 s4$gY7#9._2#5#3#7(5/c2$fY7#A.k2#6#4#3(5/
ENNReal.coe_inv 1 v7!u7/
ENNReal.coe_inv_le 2 l6!k6/0$x1.m4.p4!Y5!l6(4/
ENNReal.coe_rpow_of_ne_zero 1 z5$x6$d2$u5$d2.i3.x3.W4.Y1(5.Y1$ei1$d2.i3.x3.W4.Y1!r5(6(4/
ENNReal.coe_rpow_of_nonneg 1 r3$sY6$0$e1.E#2#1(5/
ENNReal.coe_tsum 1 n5$x6$d2,s1F,g1F$yZ7#2,f1F#1$XwA$g3#2.B$mn1.R#1#0(7(4(4/
ENNReal.continuous_rpow_const 2 ~7&cy1#3(1/c3&dy1#5#1#2#0(4/
ENNReal.div_eq_inv_mul 1 g4!Z4/
ENNReal.div_eq_zero_iff 1 a5$i3.V.h1!y4(3/
ENNReal.div_le_of_le_mul 1 r3$qM$d2.p2#3#2#0(5/
ENNReal.div_mul_cancel 2 X2$c6$r1$Z2.U.k1(2.k1(2.V$ii1.U.k1(2$Xx1.U.k1#1(3(4/I$c6$r1$Z2.Z2.k1(2.k\
1(2.a2$ii1.Z2.k1(2$Xx1.Z2.k1#0(3(4/
ENNReal.div_pos_iff 1 m4$i3.d1.u1!e4(3/
ENNReal.div_top 1 w4$qM$d2.x3#0._1$gr3(5/
ENNReal.div_zero 2 d4#0/B!g4/
ENNReal.eq_inv_of_mul_eq_one_left 2 W7!w6/o3!iA/
ENNReal.essSup_indicator_eq_essSup_restrict 1 c7$qY7#5#4#3#1#2._4.z2#0(8/
ENNReal.exists_nat_pos_mul_gt 1 b8$x1.r6.m4!~7#0(4/
ENNReal.exists_nnreal_pos_mul_lt 2 lA!kA/W3$Y1$i7$g3.v5.jC(3$i7$1#3.Y1(3$eT$g3.s5$ft3$g3$zt2$fj1$\
yW9(4#3(4!fD(4/
ENNReal.exists_pos_sum_of_countable 2 X4$pg1$d2#3$WW1$wU!_3#2(6/cC$xh2$d2#L.p7.vE.T!xF!dG(7/
ENNReal.hasBasis_nhds_of_ne_top' 1 hR$yL$d2.hN.gN$fH.g3!vQ!gR#G(8/
ENNReal.hasMeasurablePow 5 f7$Y_2$g3$0$ez1$WA(4/p2$Z_2$g3$0$ez1$WA(4/7$_v3.j1$0$0.r1$WA$WA.e8!z9!\
aA(9/2$po8.j1.r1.b4!dA(4/P$Yp8$g3$0$ez1$WA$XX9$wW9(6/
ENNReal.hasSum_coe 1 q5!p5/
ENNReal.hasSum_iff_tendsto_nat 1 u5$ut4#2#1#0(3/
ENNReal.iInf_add 1 e3$~T$d2.b2.k1$fH.n3!x2!Y3#1(8/
ENNReal.iInf_ne_top 1 s4!l4/
ENNReal.instContinuousAdd 3 _3$rsC.l3$fH$YK.l3.p3(2$qr2.X1.c1(6/Z1$jfC.l3$fH$YK.l3.p3(2$qr2.c1.X1\
(6/X5$qe8$g3$mn1.y9$_W9(4/
ENNReal.instInvolutiveInv._proof_1 8 f5#0/b2!e7/e2$fn3$g3$d2$uX3#2.u4#0(6/6!v9/0$x6$d2.e8.b3$sp4#\
2!~9(2(4/~1$tz2$g3.yA#2!v9(4/0$x6$d2.b8.f8$sp4.Z8!WC(2(4/U!vC/
ENNReal.instMeasurableMul₂ 1 a7$rB$d2.~5.m4.b6.t4._4.s3!v6(8/
ENNReal.instMeasurableSub₂ 1 z4$xZ7#0(1/
ENNReal.instMetrizableSpace 1 W3$cd2$0.y2(2/
ENNReal.instT2Space 1 R$ku5$d2$du1$YZ7(3/
ENNReal.inv_mul_cancel_right' 8 o6#4#2(1/J$up4.k3(1/~3#5#3(1/7$qM$d2.y3#8.f9$gr3(5/4$cN$d2.y3.g9!\
kB.O(5/e3#1/F#0/L!xF/
ENNReal.inv_ne_top 1 e2$i3.G.W1!W2(3/
ENNReal.inv_ne_zero 1 e2$i3.L.W1!W2(3/
ENNReal.inv_strictAnti 1 p5$r3.Z5$pX3#4(1(2/
ENNReal.inv_top 1 ~4!v4/
ENNReal.inv_two_add_inv_two 2 q7$zl4$d2.T$ar3(3/D$fZ7.z2!r7!v7(3/
ENNReal.inv_zero 1 s7!j7/
ENNReal.isUnit_iff 1 p6$y_A$d2.m1$WZ7.x3(4/
ENNReal.le_div_iff_mul_le 4 W9$jn3$d2#B$WW1$wU!_8(5/p5#0/J$ZR.i9.Z7#0$kA.Z7!ZF(2(4/w7$Y1.pM.mM!_M\
#0(4/
ENNReal.le_inv_iff_mul_le 3 b6$g_2$d2$wU.f2!~5(4/N$vr2/8!~6/
ENNReal.le_of_add_le_add_right 1 p2$ec4$g3$dH$g3.e2(2.O$ek2$g3$yF$g3$zF$g3$dH$g3.e2(2(2(2$cS$g3$d\
~2$g3$v_2$g3$xW9(2(2(2$fj1$tW9(5(4/
ENNReal.le_of_forall_lt_one_mul_le 1 r4$yz6$d2$d2$du1$du1.x1.b2.L$Zz6$d2$d2$du1$du1.x1.b2.L!_3(8(\
8/
ENNReal.le_of_forall_pos_le_add 1 _9$Ye6$d2.S$Xy1#6#7#4(6/
ENNReal.le_rpow_inv_iff 2 _9&5.m8$Y1.n8.s8$p5$0.z3$e1.r9#1(5#0(4(2/7!~9/
ENNReal.limsup_const_mul 6 t7$qM$d2.n6#4.d7#0(5/8!t7/_4!_C/x4!tH/_1$ur2.kI.iG$cr3.kI(1!vJ(4/~6#0/
ENNReal.lintegral_Lp_add_le 9 b3&x4#5#0(2/fA&5.ZC$Y1.aC.dC$p5$0.kB$e1.cD#7(5#1(4(2/6$rE$d2$fH.w6.\
o9.W7.q9!nD!rD(8/t4$rE$d2$fH.nF.zG.tF.o9!gH!jI(8/z5$rE$d2$fH.gK.YL.mK.eL!rN!hO(8/y1$rE$d2$fH.YL.Z\
P.eL.bP!aQ!eQ(8/p3$rE$d2$fH.ZP.oQ.bP.rQ!XT!yT(8/V$Wn3$0$e1#9.g1#4#0(6/h6&vu1$G$0$P#C(3$Y1$V$0.xA.\
qB$G$0.XC#C(3(4.ja1$p5$0.kB$e1.cD#C(5&x4#C#7(2(4(2/
ENNReal.lintegral_Lp_add_le_of_le_one 9 sE$jt2#B#A#9.v9.yD!qE(6/v1&nx4.y9!YF(2/V$jt2#B#A#9.aA.yD!\
kH(6/U$jt2#B#A#9.iA.yD!jI(6/7$rE$d2$fH.dA.uA.lA.uA!tH!sI(8/0$xK$d2.o4.XA.bB.mA.eB!nG!tI(8/c2$~pC$\
d2.W5(2/XA&um2$G$0$P#6(3$Y1$V$0.z1.iD$G$0$t4$0$l5$0$m5$0$d6$0.cD(2(2(2(2#6(3(4$V$0.z1.iD#6(4$p5$0\
.cD$e1.xT#6(5#0(4(2/s1$WM.X4.hP.v6!ZV!tW1(5/
ENNReal.lintegral_mul_eq_zero_of_lintegral_rpow_eq_zero 1 cA$ht8#8#7#6.z5!aA(5/
ENNReal.lintegral_mul_le_Lp_mul_Lq 1 tJ$tg3#A#9.v3#8(4/
ENNReal.lintegral_mul_le_Lp_mul_Lq_of_ne_zero_of_eq_top 2 u9&5.g8$Y1.h8.k8$p5$0.r7$e1.k9#7(5#5(4(\
2/f5$p4.fE$aq2$0$v4.x7#6#4(5(2/
ENNReal.lintegral_mul_le_Lp_mul_Lq_of_ne_zero_of_ne_top 1 bA$tg3#A#9.b5#8(4/
ENNReal.lintegral_mul_rpow_le_lintegral_rpow_mul_lintegral_rpow 2 u9$xK$d2.z1.b4.l6.p4.o6!w7!t9(8\
/9$xK$d2.z1.b4.l6.w4.o6!w7!XA(8/
ENNReal.lintegral_rpow_add_le_add_eLpNorm_mul_lintegral_rpow_add 4 dP$qX3.tM.XM.oM(3/W2!ZR/1!fR/Y\
1$qX3.n5.u5.Z6(3/
ENNReal.lintegral_rpow_add_lt_top_of_lintegral_rpow_lt_top 3 k7$rr2.r5.u5.y5(3/z7!lD/L$Y1.mB.xD!h\
E!XG(4/
ENNReal.lt_add_right 2 w4$pg1$d2#2$WW1$wU!q4#0(6/0$Y1.a3.W3!t3!w4(4/
ENNReal.lt_iff_exists_add_pos_lt 1 e9$x1.o8.r8!a9#0(4/
ENNReal.measurable_ofReal 1 V$Wd2$0$d2.B$du1$aj2$mY7(6/
ENNReal.measurable_of_tendsto' 2 x4$WD$1$t9$1$YD(2(2/c2!X7/
ENNReal.mulLeftOrderIso._proof_2 2 x6!r6/d1!_7/
ENNReal.mul_div_cancel 2 X2$c6$r1$Z2.U.k1(2.k1(2.V$ii1.U.k1(2$Xx1.U.k1#1(3(4/I$c6$r1$Z2.Z2.k1(2.k\
1(2.a2$ii1.Z2.k1(2$Xx1.Z2.k1#0(3(4/
ENNReal.mul_div_cancel' 1 Z4!y3/
ENNReal.mul_iInf' 5 nI$qM$d2.W6.A.wF#2(5/o1!mI/0!aK/s1!xL/q1!mN/
ENNReal.mul_iInf_of_ne 2 s3$qI.Z1.Z1,a3H^#0(3/P$c6$r1$Z2.v3.a4(2.a4(2.y3$ii1.v3.a4(2$Xx1.v3.a4#1(\
3(4/
ENNReal.mul_iSup 6 W5$k2,uDB,dCD$sY7#3#1(2#0(4/6$qM$d2.b3#2.q2!W5(5/M$qM$d2.b3#3.o2!v4(5/z8!sE/Y1\
$wb2$d2.fA.zC(3/e2$ur2.XH.jH$cr3.XH(1!dI(4/
ENNReal.mul_inv_cancel 2 vA$fn3$g3$d2$uX3#3._7#1(6/N$x6$d2.n6.s5$Zr3.g5(1(4/
ENNReal.mul_inv_cancel_left 2 X2$c6$r1$Z2.U.k1(2.k1(2.V$ii1.U.k1(2$Xx1.U.k1#1(3(4/I$c6$r1$Z2.Z2.k\
1(2.k1(2.a2$ii1.Z2.k1(2$Xx1.Z2.k1#0(3(4/
ENNReal.mul_inv_cancel_left' 8 n6#4#2(1/B$yY7.m3(1/Y4#5#3(1/3$qM$d2.z3.Y9#7!XB(5/2$qM$d2.z3.L.a9!\
aB(5/h3#1/F#0/N!qF/
ENNReal.mul_inv_cancel_right' 8 o6#4#2(1/9$up4#6(1/9$cN$d2.y3.j3!y6.l3(5/~3#5#3(1/C$qM$d2.y3.f9.h\
9$gr3(5/e3#1/F#0/L!xF/
ENNReal.mul_lt_top_iff 1 c6$x1.q2.m2!j3!b6(4/
ENNReal.mul_pos 2 _2$pg1$d2#3$WW1$wU!x2#1(6/B$pg1$d2#2$WW1$wU!x2#0(6/
ENNReal.mul_rpow_eq_ite 21 zP$cN$d2.yJ.mH!fO.aJ(5/mA$cN$d2.yJ.tR!lZ1.wR(5/mA#1/1$wZ7#8#3(2/X2$r3.\
Xd1!lk1(2/N$q6.zc1#3(2/l1$qM$d2.yJ.xi1.lh1!ap1(5/m7#3/2$q6.yr1!yw1(2/3!yw1/W3$qM$d2.yJ.Xt1.ou1!gx\
1(5/v7$rB$d2.cY2.ZZ2.rY2.qZ2.l2.vY2!ib2(8/u3$rB$d2.ZZ2.ce2.qZ2.he2.l2.vY2!nf2(8/Q$rB$d2.ce2.gd2.h\
e2.ld2.l2.vY2!ig2(8/W6$x1.lw1$i7$g3#5.pU(3$bX2#5(1#3(4/h1$x1.sm2$i7$g3#2.pU(3$bX2#2(1#1(4/3$Wy1.l\
c2!Wo2#A(3/b2$rB$d2.gd2.ce2.ld2.he2.l2.vY2!cq2(8/z1$rB$d2.ce2.gd2.he2.ld2.l2.ko2!ig2(8/sC$sr2#5#4\
(2/u3$sr2.gc1.ic1(2/
ENNReal.mul_rpow_of_ne_zero 1 X8!u7/
ENNReal.mul_rpow_of_nonneg 1 p6!g6/
ENNReal.mul_top' 1 bX1$ft1#Y1,fSF,aUA$rB#Y1#V#V#S#A#Q#N#B(8(4/
ENNReal.nhds_top 1 r5!i5/
ENNReal.not_lt_top 1 f3$Xa3.K.Q!f2(3/
ENNReal.ofReal_add 2 z6!s6/0$Y1.q4.i5!y5!z6(4/
ENNReal.ofReal_add_le 1 b2$aX2.M.k1!a2(3/
ENNReal.ofReal_div_of_pos 1 e9&3.d6$Y1$V$0$l2$0.g7(2.w7.d6(4$V$0$l2$0.g7(2.w7#1(4$p5$0.X6$e1.z8#1\
(5#0(4(2/
ENNReal.ofReal_eq_ofReal_iff 2 o4!h4/0$i5.f2.Y3.W1!s3!o4(5/
ENNReal.ofReal_inv_of_pos 3 n5$jY7.a2!l5(2/o1!y6/0$Y1.X3.t5!b6!a7(4/
ENNReal.ofReal_le_coe 1 X4&L.N!d2(2/
ENNReal.ofReal_le_ofReal 1 t1$k2.M.d1!j1!q1(4/
ENNReal.ofReal_le_ofReal_iff 2 v4!o4/0$i5.f2.g3.W1!_3!v4(5/
ENNReal.ofReal_mul' 1 m5!f5/
ENNReal.ofReal_prod_of_nonneg 1 W4$k2.w2.n3!u3!~3(4/
ENNReal.ofReal_rpow_of_nonneg 5 n6#1/o3#2/5!aA/1$k2$F$0.x6.D(3$F$0#6.D(3$iYA#6#5#4!gA(4#1(4/a1#0/
ENNReal.ofReal_sum_of_nonneg 1 _3$k2.u2.l3!s3!z3(4/
ENNReal.ofReal_toReal 1 s2#0/
ENNReal.one_rpow 3 W4$Wy1.b1!z3#0(3/e1!W5/1!g5/
ENNReal.orderIsoIicCoe._proof_4 3 kB!cB/0!kB/7$i3.Z8.j8!lB(3/
ENNReal.orderIsoIicCoe._proof_5 1 h4$Wx2$g3.O.W4#0$rZ7$B$g3.d4#0(3(1(5/
ENNReal.orderIsoIicCoe._proof_6 1 k3!z2/
ENNReal.orderIsoIicOneBirational._proof_2 3 i3$lZ7#0(1/l3.u6/A!c7/
ENNReal.orderIsoIicOneBirational._simp_1 1 m1$jZ6.H.N.W1.T(4/
ENNReal.rpow_add 6 k7#2!o6(1/i2$Wy1#4#0.r4(3/C$bX9#4#0#8#7(4/E$Wy1#4#0#8(3/2$Wy1#4#0#7(3/0$xK$d2.\
d2.r7.c8.t7.f8!tA!wA(8/
ENNReal.rpow_add_le_add_rpow 1 v5$rE$d2$fH.X4.n4.a4.n4!r5!u5(8/
ENNReal.rpow_add_le_mul_rpow_add_rpow 3 l2&x4#1#0(2/mJ&gd7#6#5(2/a9!aV/
ENNReal.rpow_add_rpow_le_add 2 s9&5.v6$Y1.w6.~6$p5$0.a6$e1.W8#3(5&x4#3#0(2(4(2/q1$x1$~1$d2$tr2.m1\
$a1$d2$0$d2.U.Z2$G$0$P.i2(3(6(4.l2$aZ7.m1.Z2.i2!s9(4!gB(4/
ENNReal.rpow_eq_top_iff 9 c9$r3.j8$~b2$0$v4#2.s1#0(5(2/s5$r3.p9!uE(2/U$r3.w9$Y1.w9._3$xe1.v9._3#0\
(3$_6$d2.R(2(4(2/W5$r3.tI!uK(2/l1$r3._I$Y1._I.zI$cJ.wI.zI!mK(3#0(4(2/G$tp4#3(1/W4$r3.~N!nP(2/m4$r\
3.aV$~b2$0$v4.s1#5#0(5(2/b2$Wy1#2#0#3(3/
ENNReal.rpow_eq_top_iff_of_pos 2 X4$~b2$0$v4.E#1#0(5/a1$i3.f1.i1!_4(3/
ENNReal.rpow_eq_top_of_nonneg 1 g5$p4.h1!Y5(2/
ENNReal.rpow_eq_zero_iff 11 _5$r3.t3!s5(2/z1$r3.W4$Y1.W4._3$xe1.z1._3#0(3$_6$d2.v1(2(4(2/Y3$q6.p8\
$~w1$d2$wU$rX3!zA.n8!iA(6(2/l5$r3.tF$~b2$0$v4.n1#3#0(5(2/_5$r3.ZJ!zK(2/P$tp4#3(1/W1$r3.zN$~b2$0$v\
4#4.n1#0(5(2/l2$q6.vO$~w1$d2$wU$rX3!zA.tO!qQ(6(2/w3$r3.vO!lU(2/K$r3.~O$Y1.~O._O$cJ.yO._O!kQ(3#0(4\
(2/x2$Wy1#2#0#3(3/
ENNReal.rpow_eq_zero_iff_of_pos 1 e5$i3.h1.k1!W5(3/
ENNReal.rpow_lt_top_of_nonneg 1 k2$cd3$d2$WW1$Xy1.o1!j2(5/
ENNReal.rpow_mul 20 z8&ag7#3#4#0#1(4/i3&v8#5#4!aC(3/Y2&ak2#4#5#0#2(4/s1&pA#5#4#1(3/5&oA#5#4!aG(3/\
_4;hHF/G&bg7#4#5#0#1(4/V&v8#6#5!tM(3/a2&b5#5#6#0#2(4/k4&ag7#5#6#0#1(4/x2&v8#7#6!dW1(3/_1&ak2#6#7#\
0#2(4/l1&pA#7#6#1(3/2&oA#7#6!vZ1(3/X5;va1F/8&bg7#6#7#0#1(4/Z1&v8#8#7!eg1(3/Y2&b5#7#8#0#2(4/l4#1/k\
1#0/
ENNReal.rpow_ne_top_of_nonneg' 1 e5$q6.x1$vX3#3#4!d4#1(4(2/
ENNReal.rpow_neg 12 o9&uJ#2#0(2/O$k2$F$d2.X3.h1(3$F$d2.W3.z9(3$vp4.W3(1!dA(4/v2&_W1#3#0(2/Y2&vT#3\
#0(2/D$k2$F$d2.WB.z9(3$F$d2.~A.h1(3$wp4.~A(1!oF(4/y3&uJ#4#0(2/M$k2$F$d2.WI.z9(3$F$d2.~H.h1(3$wp4.\
~H(1!dK(4/_1&_W1#5#0(2/z1&vT#5#0(2/I$k2$F$d2._K.h1(3$F$d2.zK.z9(3$vp4.zK(1!tO(4/t3$Wy1#3#1.yH(3/H\
$Wy1#3#1#4(3/
ENNReal.rpow_one 2 j3&8/y6&il1/
ENNReal.rpow_pos 3 d5&cy1#4(1/b3$oZ7.f4#3#2#1(4/0$Y1.o5.f6!u6!j8(4/
ENNReal.rpow_pos_of_nonneg 2 v5#0/k1$lg6$d2.a6.~5.9$wU$~a6$d2$pO$d2$~J$d2.~3(2(2$YK$d2.9(2$qr2(4!\
d7(7/
ENNReal.rpow_zero 1 m9!g9/
ENNReal.smul_iSup 2 g8$x6$d2.y4.e2$xg6#4$d2.o3#3#2#0.d2(7(4/n1$x6$d2.Z4.o2$xg6#5$d2.o3#4#3#1.b2(7\
(4/
ENNReal.smul_top 4 aB$rB$d2.y7.c9.Z8.k9.W5._3!vA(8/j2$nn3.yC#1$g_2#4#2#3#0(4(3/L$rB$d2.c9.q4.k9.t\
4.W5._3!YE(8/8!eE/
ENNReal.strictMono_rpow_of_pos 2 w6$x6$d2.k5$a1$d2$0$d2.r1.d4#9(6$cX2#4#9;q6E(3(4/l3$x6$d2.l9$a1$\
d2$0$d2.r1.x3#C(6$cX2#3#C;XAE(3(4/
ENNReal.sub_lt_self 2 W3$pg1$d2#4$WW1.W2!z2#1(6/C$pg1$d2#3$WW1.W2!z2#0(6/
ENNReal.tendsto_mul 2 s5$pg1$d2#2$WW1$wU!p5#1(6/q8$q6.zD$qF.yD$_6$d2.M(2(2(2/
ENNReal.tendsto_nat_nhds_top 1 f3$WD$1$t9$1$YD(2(2/
ENNReal.tendsto_nhds_top_iff_nnreal 1 _5$i3.O.m1!s5(3/
ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one 2 WD$c6$V$d2.9.YA.dC(4.rA$mx5#4.qA(2#0(4/2!YD/
ENNReal.tendsto_rpow_at_top 4 ~2!_2/iA$Y1$F$d2.dC.i1(3$F$d2#2.i1(3$nZ7#2#A#9(3#0(4/y5$k2.nF.qG!yG\
!eJ(4/0$nt1$d2.dF.mF.hF.x1!fJ!fG(7/
ENNReal.tendsto_toNNReal 2 o4$pjB$g3$d2$g3$qZ7$uX3.o2.h2(7/0!o4/
ENNReal.toNNReal_le_toNNReal 1 w3$Y1.j2.b3!r3#0(4/
ENNReal.toNNReal_sum 2 X7!w6/2$x1.Y2.x1!w2!Z7(4/
ENNReal.toReal_add_le 1 q5&sm4.w1.U!g5(3/
ENNReal.toReal_eq_one_iff 1 u3!n3/
ENNReal.toReal_pos 2 s2$kd9$d2$WW1$ed2#2#1(5/H$cd3$d2$WW1$Xy1#2#0(5/
ENNReal.toReal_pos_iff_ne_top 1 b5&x4.p3!a5(2/
ENNReal.top_mul' 1 ZX1$ft1#Y1,dSF,YUA$rB#Y1#V#V#S#A#Q#N#B(8(4/
ENNReal.top_rpow_of_neg 1 s3$~b2$0$v4#1.F#0(5/
ENNReal.top_sub 1 g2$x6$d2.8.u1$oY7.8.8#1#0$_Y7#1(1(5(4/
ENNReal.tsum_const_eq_top_of_ne_zero 4 b4$p4.t3$ir3(2/l7#2/r1$WD$1$t9$1$YD(2(2/9$y_B$d2$WW1$Xy1.h\
A.Y5!qD!sB(7/
ENNReal.tsum_mul_left 3 o5$qM$d2.i3#3.e2!h5(5/f1$Y1.YC._B.rC#0(4/3$qM$d2.i3#2.n2!y6(5/
ENNReal.tsum_set_one 3 m3$lfA#2#1#0(3/n9$dgA#2#1#0(3/y2$x6$d2.rE.fD$Xa7(4/
ENNReal.young_inequality 3 fC$Y1$i7$d2.tB.dB(3$i7$d2.z6.v2(3$fr3.z6(1$hr3#4(1(4/l3$Y1$i7$d2.gF.dB\
(3$i7$d2.c4.v2(3$fr3.c4(1$hr3#3(1(4/xG$Y1.WV.yV!gW1!qW1(4/
ENNReal.zero_rpow_of_pos 4 w6$~b2$0$v4.D#1#0(5/f1!_7/A!d8/2!n8/
ENat.card_eq_coe_fintype_card 1 f4$Y1$F$_I.Z3.J(3$lr3$rk1.Y3.f3(3$vv6.Y3.I(2!r3(4/
ENat.card_eq_coe_natCard 1 s3$k2$F$_I.b2.I(3$oa7$il4.a2.u2(3$wv6.a2.H(2$sb7$il4.u2.a2!q3(4(4/
ENat.card_eq_top_of_infinite 1 o2$k2.x1.d2!i2$qu6#1#0(2(4/
ENat.card_eq_zero_iff_empty 1 f3$i5.J.d1.M!e3!b2(5/
ENat.card_sum 1 k9$rE$_I$np2.n5.Z2.r5.f3!f9!j9(8/
ENat.instSuccAddOrder._proof_1 2 u6$~d4#1(1/7!v6/
ENat.natCast_toNat_eq_self 2 c2$ZR.V.Y1$cq4.S(1$qF.n1$_6$_I.M(2(2(4/x1$p4.p3$cq4#0(1(2/
ENat.toNat_eq_iff 1 s3$wJ.a3.W3$_Z7#0#2(2(3/
Encodable.decodeList.eq_2 1 m5!h5/
Encodable.decodeList.eq_def 1 kE!bE/
Encodable.decode₂_encode 1 l1$k2.N.X1!f1$_6$1.H(2(4/
Encodable.decode₂_ne_none_iff 1 h7$Y1.d4$r1$R.b2(1.a4(2$Wg4.a4.b2(2$dpC#2.a2(2(4/
Encodable.encode_injective 1 h4!a4/
Encodable.iSup_decode₂ 1 i7!Z7/
Encodable.iUnion_decode₂_cases 4 g5!f5/q6!_B/N!kC/0$cO.h2.h2$S^#4.n6.q6!tC(6/
Encodable.iUnion_decode₂_disjoint_on 3 XB$mmC#F$1.qA#7#3#1(6/c6!dH/w3!YL/
Encodable.mem_decode₂' 4 XF#3/b3#4/h1!oJ/8$_b1$S$S.W1(3/
Encodable.ofLeftInjection._proof_1 1 z3!q3/
Equiv.Perm.IsCycleOn.exists_pow_eq 4 lF$nQ.v7!kF(2/a5$jm1.v7!lF(2/Y2&sk6.fH#4._D#1#0(5/k5$lr1.z7#\
C.X8.e8.vO.eR!ZS#A(8/
Equiv.Perm.IsCycleOn.pow_card_apply 3 hT$fvA#E.pS.uS._S!gT!wS(6/yY1&o2.ez1.wV.ny1!WW2!n~1(5/l2!tY\
2/
Equiv.Perm.SameCycle.exists_pow_eq' 1 fH!eH/
Equiv.Perm.SameCycle.symm 1 y7!p7/
Equiv.Perm.SameCycle.trans 1 uA#0/
Equiv.Perm.decomposeFin_symm_apply_zero 1 aG!xF/
Equiv.Perm.decomposeOption._proof_3 1 c6!z5/
Equiv.Perm.decomposeOption._proof_5 3 b6$WR.L.U.n3.n1.t1.t1!Y6$xA.L.t1(2(8/w1!t7/k5!dD/
Equiv.Perm.extendDomain_apply_not_subtype 1 j4#0/
Equiv.Perm.fixed_point_card_lt_of_ne_one 1 p7$x1.e4.g3!v4!o7(4/
Equiv.Perm.isConj_swap 2 uF!nF/h7!_M/
Equiv.Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl 2 ZL!YL/fZ1$Y1.uF.rH!kI!iu1(4/
Equiv.Perm.mem_support 1 c6$jx2#4.k2.v2#2#0(5/
Equiv.Perm.ne_and_ne_of_swap_mul_apply_ne_self 2 _7$ypB,a6E#6#6,m6E$xe7,a6E#6#6.X5(4#4#2#3(8/M$uU\
#6.l5.o5.v5.y5#3.j5!_7(8/
Equiv.Perm.one_lt_card_support_of_ne_one 2 YD!XD/p1$x1$Z2$K#6$b4.lD#6.f3$Z7.lD#6#6.n3(4#3.v3(6$b4\
.lD#6.f3$Z7.lD#6#6.n3(4#3#0(6(3.rC(2.aD$hi1$K#6$b4.lD#6.f3$Z7.lD#6#6.n3(4#3.v3(6$b4.lD#6.f3$Z7.lD\
#6#6.n3(4#3#0(6(3.p6.rC!mE(4!rE(4/
Equiv.Perm.perm_mapsTo_inl_iff_mapsTo_inr 2 fB!eB/d5!mG/
Equiv.Perm.pow_apply_eq_self_of_apply_eq_self._f 1 ZA!y9/
Equiv.Perm.sameCycle_apply_left 2 qA$wxC.E.i1#3(3/X1$i3.c3.x3!kB(3/
Equiv.Perm.sameCycle_apply_right 3 q3!j3/0$i5.b1.h2.X1!x2!q3(5/0$i5.V.b1.X1!a2!r3(5/
Equiv.Perm.sameCycle_pow_right 1 k5!d5/
Equiv.Perm.sameCycle_zpow_left 1 rB$i3.X3.t3!jB(3/
Equiv.Perm.sameCycle_zpow_right 3 j4!c4/0$i5.z1.Z3.v1!q3!j4(5/0$i5.t1.z1.v1!y2!k4(5/
Equiv.Perm.signAux3._proof_1 1 YB$ft1.Y2.o7.y6!wA(4/
Equiv.Perm.signAux3_mul_and_swap 3 XO!wN/_5!~T/7!ZU/
Equiv.Perm.signAux_eq_signAux2._f 15 zJ$x6._1.nE.mI!sJ(4/1!_J/2!XK/iB$q6._U$qF.zU,dv1F(2(2/~Q$oo1\
#H.eu1.hu1.ou1.ru1#9.hp1!av1(8/o3$rB.qZ1.by1.hu1.jy1.ru1.dl1.Zy1!fz1(8/r2&2.Z~1.c~1.u_1!oW2!cW2(5\
/q3&2.wY2.zY2.pY2!ea2!yZ2(5/e1&2.wY2.ma2.pY2!nb2!cb2(5/2&r3.Z~1._W2.u_1.yW2!WY2!qX2!ub2(7/2&ey1.j\
n1.ds1.Xr1.os1!pw1!b_1!xb2(7/9&Y1.~b1.Xc1!Yc2(3/R$lc7#G.eM#5#8.ia1(5/2$Y1.jc2$ih1#G#8.ia1(3$nW8.e\
M#G.mb1.ob1#8.ia1!Yd2(7#2(4/w7$x1$F._1.lj2.~h2(3$F._1.dd2$w2._1.jj2.~h2(3(3$wf4._1.ij2.dd2.~h2(4$\
hnC._1.kk2.hj2.dd2(4(4/
Equiv.Perm.signAux_inv 3 nL$k2.iK.lK!pK$Zq2.y8.xI.hC.fC#0(5(4/gA$ml3.sH.gO#0.tF._O.YP(6/0!yV/
Equiv.Perm.signAux_mul 6 pX1$df6.F.lX1.bR.xQ(4/t2!ga1/5$k2.dY1.sX1!jY1$Zq2.cF.ff1#2#3!ja1(5(4/x4$\
rd2#7.lL.bM!ja1(4/k4$q6$V.qI$l2.qI.ig1(2.yM.wM(4#1(2/v3$Y1$F.F.ph1.Z6(3$F.F.oh1.vW1(3$wf4.F.cR.oh\
1.Z6(4!ln1(4/
Equiv.Perm.signAux_one 2 z9!y9/3!z9/
Equiv.Perm.signAux_swap 3 nH$c6$F.I$u5.I.x3$qL.c3#1#0(3.W2,o3F(5.W2(3.y3.q3|$qeC.I.x3$qL.c3#1#0(3\
.W2,o3F(5$ik1.I.x3$qL.c3#1#0(3.W2,o3F!yA(6(4/v2!gK/~4$ns4.~I.sL.hM$gy3(4/
Equiv.Perm.signBijAux_injOn 12 g8!f8/P#1/j8$xy2,sFE.tA.tA,YGE$dY3,sFE.tA.tA.aE(4#C#A#6(8/D$xy2,sF\
E.tA.tA,YGE$dY3,sFE.tA.tA.aE(4#C#9#5(8/_2!sK/W2$xy2,sFE.tA.tA,YGE$dY3,sFE.tA.tA.aE(4#C#A#5(8/8$xy\
2,sFE.tA.tA,YGE$dY3,sFE.tA.tA.aE(4#C#9#6(8/a4!jR/O#8/3$Zq2.tA$W4.tA$pX2#D(1(2#6#5!gS(5/v2$Zq2.tA$\
W4.tA$pX2#D(1(2#6#5!aV(5/t1!tW1/
Equiv.Perm.signBijAux_surj 2 yG$da1.aE.iB;cG8.v3.k4.xG(6/o8$uQ.wN.zL;xO8.v3.xG.k4(6/
Equiv.Perm.sign_eq_sign_of_equiv 7 kE$cc7#A#9#7(3/s2$dc7#8#6#5(3/6$x6._4.gG.yC!bH(4/cC$Yx7#G#E#F#\
C.qR!kT#4#3.zS(9/j2$ac7#F#E#C.dL#4(5/p1$bc7#D#B#A.tN.xN(5/i3$x6._4.fW1.cZ1$xK._4.ZU.cW1.aZ1.eW1.e\
W1!za1$_6._4.eW1(2(8(4/
Equiv.Perm.sign_extendDomain 1 cB$xK.a1.j6.z7.X4.k9.dA!~A!bB(8/
Equiv.Perm.sign_inv 1 w5!p5/
Equiv.Perm.sign_mul 1 n2$cw8.E.K.c1.j1.k2#1#0(7/
Equiv.Perm.sign_one 1 i2$cY5.A.G.Y1.f1.h2(5/
Equiv.Perm.sign_refl 1 i2$cY5.A.G.Y1.f1.h2(5/
Equiv.Perm.sign_sumCongr 4 zX1$aaC#C#A#3#2#1(5/7$xK.P.tO.pS.aU.WQ.WQ!_X1$_6.P.WQ(2(8/jE$caC#C#A#3\
#2#1(5/5$xK.P.tO.oj1.aU.ih1.ih1!qm1$_6.P.ih1(2(8/
Equiv.Perm.sign_swap' 2 Z7$veB#5#4#2#1#0(5/b1$p4.v4#0(2/
Equiv.Perm.sign_trans 2 W6!v5/0!W6/
Equiv.Perm.subtypeCongr.apply 1 rC#0/
Equiv.Perm.subtypeCongr.left_apply 1 x6!o6/
Equiv.Perm.subtypeCongr.right_apply 1 _6!r6/
Equiv.Perm.subtypePerm._proof_2 2 q6!d6/8!q6/
Equiv.Perm.subtypePerm._proof_3 2 j6!W6/8!j6/
Equiv.Perm.sumCongr_refl_swap 4 w9$q6.x7$la6#7#6#0#3(4(2/C$q6.X8$la6#7#6#0#2(4(2/W4$kc6.f9.bD.fD.\
mD.pD.r9.ZD!uD(8/W6$ptB#7.f9.q9.fD.pD#4#1(7/
Equiv.Perm.sumCongr_swap_refl 4 pB$kc6.XA.lA.pA.xA._A.rA.jA!ZB(8/Y6$otB#8.XA.aA.pA._A#4#1(7/d3$q6\
.dJ$ma6#7#6#0#3(4(2/B$q6.jJ$ma6#7#6#0#2(4(2/
Equiv.Perm.swapFactorsAux._f 1 fU$ee7#A#9#6.wB#3(5/
Equiv.Perm.swapFactorsAux._proof_5 1 e2$qI.L.L,s1H^$k~4.A#0(2(3/
Equiv.Perm.swap_induction_on 1 ~C$kl8.d9#4#3(3/
Equiv.Perm.zpow_apply_eq_self_of_apply_eq_self 2 q7$h7#5.c7#3!j7(4/0$Y1.c6.t5!o6!q7(4/
Equiv.Set.imageOfInjOn._proof_5 2 x3$hc7#4#3#2#1#0(5/H$gc7#4#3#2#1.y3(5/
Equiv.Set.insert._proof_1 1 x1$h7.8.W1.H!q1(4/
Equiv.Set.rangeInl.match_3 1 b9!u8/
Equiv.Set.rangeInr.match_3 1 b9!u8/
Equiv.Set.singleton._proof_2 1 _1;y1F/
Equiv.Set.singleton._proof_5 1 s4$hY4#3.e3.u3.v3$dd1#3.d4#1$h7#3#2#1!r4(4(4(1(1$dd1#3.d4#1$h7#3#2\
#1!r4(4(4!r4(5/
Equiv.Set.union'._proof_5 3 zF!qF/J#1!mG(1/g1!rH/
Equiv.Set.union'._proof_6 4 aL#1/W1!yL/b3#1/E!pP/
Equiv.Set.union'._proof_7 2 r6$ic7#A#9#8#7#4#1#0(7/I$jc7#A#9#8#7#5#1#0(7/
Equiv.Set.unionSumInter._proof_4 1 x4!q4/
Equiv.Set.union_apply_left 1 e5#0/
Equiv.Set.union_apply_right 2 x6#0/N#1/
Equiv.Set.univ._proof_1 1 _2$xi3#1,W2F,d1F$xB#1,o1F#0(3(1#0$xA#1$xB#1,o1F#0(3(2(5/
Equiv.addGroupWithOne._proof_1 1 b3!y2/
Equiv.addMonoidWithOne._proof_1 1 l5$tq3.G#3#2.S#1.o1.c2!_4(8/
Equiv.addMonoidWithOne._proof_2 2 Y7$nn1#3#1#0(3/i1$bM#3.k4.t7.q2.w7.Z4!h8!k8(8/
Equiv.asEmbedding_range 1 dB!_A/
Equiv.boolProdNatEquivNat._proof_3 1 t2!k2/
Equiv.comp_swap_eq_update 3 i7#0/Z3#0/9$tb7#7.h8.o8!pA(4/
Equiv.equivOfIsEmpty._proof_1 1 d1$vc7#3#4#1#2#0(5/
Equiv.exists_congr 1 y5$i3.f2.i2!q5(3/
Equiv.hasSum_iff 1 k7$lg1.r4(1/
Equiv.iSup_congr 1 W2$j1$Zc1$co3$ab2#2(1#2#4|#2#5|$wr3#4#3(2#5$K#7#2$j_6$wr3#6#5(2#6#6#6^$Xf7$wr3\
#6#5(2#6#5$bd7#6#5(2(4#1#0(6(1#3#0(1(3|$~c7$vA#7(1#6#5$yZ2#7#4(2#3#2#1#0(8^^^^^^^^/
Equiv.mul_swap_eq_iff 1 u4!n4/
Equiv.mul_swap_mul_self 1 p5!i5/
Equiv.optionCongr_sign 1 fM$ec7#8#7#6#3#2#1(6/
Equiv.optionCongr_swap 4 W8$mz1.h1.p2.f4$me1#5#3(2(4/K$mz1.h1.r2.f4$me1#5#2(2(4/lF#1/F#0/
Equiv.optionSubtype._proof_1 1 k9!j9/
Equiv.optionSubtype._proof_2 1 nE!eE/
Equiv.optionSubtype._proof_3 2 p9!g9/v6$tq3.h5.h3#8.r5.v5.sE.jF$WvA#7.g3.sE.jF!gG(5(8/
Equiv.optionSubtype._proof_4 2 h9$p4.h8#0(2/u3!zC/
Equiv.optionSubtype._proof_5 4 wl1!kl1/O!mm1/M$vq3.q2.o2.t2._2.aX1.qm1!dn1.X3(8/xG$vq3.o7.m7.r7.y\
7.qO.oX2!ZY2.Xo1(8/
Equiv.piCongrLeft'_symm 2 rD$dd7.yB.a8$fr4.yB.a8.fD.q8.ZC.y9(6$fr4.yB.a8.h7.m6$yX3.yB,a8H|.fD.yB,\
a8H|$dv4,yBH,a8H,m6H#0(4^$_X3.a8,yBH|.q8.a8,yBH|$dv4,yBH,a8H#0,fDH(4^.ZC.m6!nB(6.h7!lD(6$yX3.yB,a\
8H|.fD.yB,a8H|$gv4,yBH,a8H,m6H#0(4^$_X3.a8,yBH|.q8.a8,yBH|$gv4,yBH,a8H#0,fDH(4^.y9.m6!nB(6.h7!lD(\
6(6!lD!nB(6/o7$fd7._E.oG$hr4._E.oG.dF.XH.~H.kK(6$hr4._E.oG.hE.xE$_X3.oJ.dF.oJ$fv4,_EH,oGH,xEH#0(4\
^$yX3.oG,_EH|.XH.oG,_EH|$fv4,_EH,oGH#0,dFH(4^.~H.xE!gJ(6.hE!wJ(6$_X3.oJ.dF.oJ$iv4,_EH,oGH,xEH#0(4\
^$yX3.oG,_EH|.XH.oG,_EH|$iv4,_EH,oGH#0,dFH(4^.kK.xE!gJ(6.hE!wJ(6(6!wJ!gJ(6/
Equiv.piCongrLeft'_symm_apply_apply 2 s6!r6/i2$Y1.Z8._6!n8!Y9(4/
Equiv.piCongrLeft_preimage_pi 2 ~8!_8/~8$dkB#5#6.m3#2.zH(5/
Equiv.piCongrLeft_preimage_univ_pi 1 l6$uiA#4#3.~2!j6(4/
Equiv.piEquivSubtypeSigma._proof_6 1 YE$pnA#5.v1.eA.hA!mA!~D(6/
Equiv.prodAssoc.match_1 1 e2#0$_4#5#4#1<0bY1(3$W8#5#4#1<0bY1(3$l_9.f1#3#1(3(3/
Equiv.prodAssoc.match_3 1 g2#0$tz9#5.g1#1(3$_k5#4#3#1<1bY1(3$bl5#4#3#1<1bY1(3(3/
Equiv.prod_comp 1 W2$j1$q4$YA$wi1#2(1$oZ3#2(1$sk1#2(1$tM#5#4(2#5#5|$Ze7#7#6$dN#5(1#4#3$qk1#5#2(2#\
1#0(8^^^^^^^^/
Equiv.propEquivBool._proof_1 1 r1!i1/
Equiv.propEquivBool._proof_2 1 q1!h1/
Equiv.removeNoneAux._proof_1 2 g3!f3/a3$x1.X6.p4!h6#1(4/
Equiv.removeNoneAux_inv 2 sF$q6.mE$me1#8#5(2(2/mB$Y1$K._C$g_6.cG.lC.hG$~e7.cG.lC._C.nG(4.bD.XN(6.\
kD(3$i1.lC.XN$f_6.ZH._C.dH$_e7.ZH._C.lC.jH(4#7.kD(6(3$xeB._C.lC#7.XN.kD(5!aQ(4/
Equiv.removeNoneAux_none 3 Y5$q6.u3!x4(2/0!x4/b2!W7/
Equiv.removeNoneAux_some 3 x4$p4.z2!p4(2/0!p4/q1!e6/
Equiv.sigmaFiberEquiv.match_1 1 X7!q6/
Equiv.subLeft._proof_1 1 z6!q6/
Equiv.subLeft._proof_2 2 k6$h7#3#0.b4$sh2#3#2#0#1.a4$gc4#3#2#0#1(4(6(4/8!k6/
Equiv.subRight._proof_1 2 d4$ig4#3#2#0#1(4/8!d4/
Equiv.subRight._proof_2 2 Y4$fW6#3#2#0#1(4/8!Y4/
Equiv.subtypeEquiv._proof_1 1 n6!e6/
Equiv.subtypeEquiv._proof_2 1 m6!d6/
Equiv.subtypeEquiv._proof_7 1 r4!c4/
Equiv.subtypeSubtypeEquivSubtypeExists._proof_4 1 z3!Y2/
Equiv.subtypeSubtypeEquivSubtypeExists._proof_5 1 w2#0/
Equiv.subtypeSubtypeEquivSubtypeExists._proof_7 1 u7$_uA.L#1,d3F,f4F#0(1(1#0$_a7.L$ovA.L.L#2#0(1^\
#0(3(2(5/
Equiv.subtypeSubtypeEquivSubtypeExists._proof_8 1 n4!l2/
Equiv.subtypeSubtypeEquivSubtypeExists._proof_9 1 e8$kZ4#3.f1,n3F,t4F#0(1(1#0$or1#3$ed1#3.f1#0(3(\
2(5/
Equiv.subtypeSubtypeEquivSubtypeExists.match_1 1 x2#0$ed1#5#4#1<0vg2(3$fu5#5#4#1<0vg2(3$hvA.n1#3#\
1(3(3/
Equiv.sumCompl._proof_1 2 X8!w7/l1!i9/
Equiv.swapCore_comm 2 h6$gu1#6.t4#2!a6(4/z2$x8.p6$nc6#5.w1.y1.y1#2#3(6(2/
Equiv.swapCore_self 3 w3$te4.f1.i1#0#4#1.l1(6/r1$xeC.f1.i1#0#4#1.l1(6/G!u5/
Equiv.swapCore_swapCore 2 hP$gc6#7.fH.d7!~O.oH.f7#4#4!u6.i7#5!yO(C/F!oP/
Equiv.swap_apply_apply 1 n5$ud1.C.W5.a1!g5(4/
Equiv.swap_apply_self 1 ~4!u4/
Equiv.swap_mul_eq_iff 1 u4!n4/
Equiv.swap_mul_eq_mul_swap 6 yG$x1$hO#8$XX3.bE#8.xB.dI.nE#4(6.oC(3$hO#8#4$XX3.bE#8.xB.dI#6.oC(6(3\
$yeB#8#8#6#4.oC(5!jG(4/W2$r3.qE$Y1$hO#8#3$XX3.bE#8.xB.dI.nE#5(6(3.iI$ly5#8#8#6#5#3(5#2(4(2/l4#2!Z\
N(1/d6$r3.dS$Y1$hO#9#4$XX3.vR#9.kO.xS.aS#5(6(3.WT$ly5#9#9#7#5#4(5#2(4(2/q3#2!WX1(1/F$Y1.tV$hO#9#4\
.dP(3$ne7.gO#9#9.qO#7#4.dP(7$ud1#9.dP#4!fR(4(4/
Equiv.swap_mul_self_mul 1 l4!c4/
Equiv.swap_mul_swap_mul_swap 1 W8!v7/
Equiv.symm_trans_swap_trans 5 cD$_k3#9#8.Y5.r8.u8#4.nA(7/v1$_k3#A#9.s6.wE.zE#6#2(7/Z2$m~5.s4#9#8.\
W5$mr4.s4#9#8.~4(4#3#1#5(8/v1$m~5.g6#A#9.q6$mr4.g6#A#9.p6(4#4#2#5(8/A$ic6#9.gH.wE.oH.zE.t6.eH!_I(\
8/
EuclideanDomain.gcd._unary.eq_def 2 pG$yxB.d5.W6.c6.c6.h6.h6!xE.b8.s8!oG(A/uG&Wl8#3#2$rt9#3.P.fN#\
0.~P.iV(6(3/
EuclideanDomain.gcd.eq_1 1 m3!h3/
EuclideanDomain.gcd_mul_lcm 2 iA&aX4#5#4.g3#2.x4#1#0!o9(8/fF&bX4#C#B.pM#4#8.xL!mP(7/
EuclideanDomain.instIsDomain 1 gA#0/
EuclideanDomain.instIsPrincipalIdealRing 5 uO$x1.XN.aN!jN!tO(4/H$x1.eI.vI!dJ!fP(4/0$Y1.jE.tG!gH!g\
P(4/0!hP/v9!bZ1/
EuclideanDomain.mod_eq_sub_mul_div 1 l7&Xl8#3#2#0.f3.X1#1!d7(7/
EuclideanDomain.mod_eq_zero 4 mO&nw8#8#7#5.rL.uN#0(6/9&mw8#8#7#5#3.rL.uN!iN!mO(8/~2&ow8#8#7.rL#3#\
5!pR(6/5&lw8#6#5#3.wE.qC#1!mI!_R(8/
EuclideanDomain.mod_zero 1 X5&um9#2#1.c2.r2#0!W5(6/
EuclideanDomain.toMulDivCancelClass 2 nB&id5#6#5#3.v8.i9#4!lB(7/Y5&hd5#4#3#2.~2!oG(5/
EuclideanSpace.inner_single_left 4 eK$mtB#8#8.tG.zE.WF#3.pF(7/z2$ebA#9#9.fL.fL.wL(5/k2&tt7#9#8.gO\
(3/h1&st7#6#5$sp7#7#6.c8.g8#7$geC#7$K#8#0#3(3#5#0#3(2$yj2#7#7#7,t4H$aw5,W2H,j6H#1#0(4,q5H(6,nAH(5\
^(5.oA.g7.q5.u3!cQ!pQ!yP(A/
EuclideanSpace.norm_eq 1 aD$Zv9#2.j1#1.k7#0(5/
EuclideanSpace.volume_preserving_symm_measurableEquiv_toLp 1 sj1$uc4.ig1.ig1$S^,_e1F#5#4#3(6/
Even.mul_left 1 x4!q4/
Even.neg_pow 1 yA!pA/
Even.pow_abs 1 Z7$mqB#6.W2.d2.k2$ma3#6$u8#6.q1(2.p4!l6(4!Y7(6/
Even.pow_pos 1 x4$oe4#8.h4$Zv3#8#7#6#5#2(5(3/
Even.pow_pos_iff 3 iC$mu2#B#A._6!gC(4/q2$oe4#B.oD$Zv3#B#A#9#8#5(5(3/g1!bG/
FaithfulSMul.of_injective 1 X6!u5/
FermatLastTheorem.of_odd_primes 1 d3$kf1$1$ZM$iz1(3/
Field.powerBasisOfFiniteOfSeparable._proof_4 1 e2$xx4#4#3#2#1#0(5/
Field.primitive_element_inf_aux 18 fL$Wl4#B#A(2/rI$jf1#M#J#L#I#F(5/_S$wj5.Zi1#K.el1.ur1.ku1.Zm1.n\
m1#H(8/i7$vj5.Zi1#K.ym1.jm1.nm1.gu1.ju1#H(8/yG!Xz2/A&_t2#K#J.co1.Xv1.ay1!mw1!cz1!nz2(8/ui1$ad2#U#\
L.tf4.eg4.kf4(5/E$pY1#U#T(2/hK$vj5.jw3#L.ox3.wx3.vy3.Zt4._o4#5(8/g3$wj5.jw3#L.o_6.hv4.ay4.nv3.vy3\
#5(8/xA$Wh3#R#L.bf5.xc5.rf5#P.lg5(7/X4$jW6#R#L.uw3.zm4.uy3.hk5#O(7/~C!l_5/l1!~~5/Q!wW6/i4!db6/yH&\
Z2.rs6.es6.Xo6!Zt6!~s6!vr6(6/_4$_y1#O#N(2/
Field.toEuclideanDomain._proof_5 1 xG&jd5#3#2.q3#1#0$cG#3$jO#3$rO#3$lP#3$ff1#3,Z9F(2(2(2(2#0(3.b2\
$cQ#3.W2.o3#0(4$cQ#3.W2#1#0(4(9/
Field.toEuclideanDomain._proof_6 3 Y8#0/7&oW6#4#3.j3#2!Z8(5/Q$Y1.W4.~3$cJ.x3.~3!g8(3#0(4/
Field.toGrindField._proof_1 1 w5&X1#2#1.s1#0!h5(5/
Field.toGrindField._proof_2 2 jD&_Q#4#3.h6.tC.mA#2.t5!hA.aD!mB(A/v1;kDF/
Field.toGrindField._proof_3 1 m4&qp5#3#2.q1.h2!d4(5/
Filter.Eventually.choice 2 y3#0/O#0/
Filter.EventuallyEq.congr_continuousWithinAt 1 X6$Y1.n4$r1.o1.l4(2$pH.l4.o1(2$i3.o1.l4!x5(3(4/
Filter.EventuallyEq.deriv_eq 1 pB$kr2.W5#8.Z5.o5.W6.s6!iB.o6(8/
Filter.EventuallyEq.fderivWithin_eq 2 nF#0/b6$Zg7#4#3#I#H#2#F#E#D#1#B#9#A#0#8#7#6#5(H/
Filter.EventuallyEq.fderiv_eq 1 w9!p9/
Filter.EventuallyEq.hasDerivAtFilter_iff 1 rC$kr2.o7#C.r7.a8.w8.qB!oC#0(8/
Filter.EventuallyEq.mul 1 Y2$ZC$kG$Xy8#0(1#2#2|#3#3|#4#4|#5#5|$vf7#6(1$tr4#7#6#0#4#2(5$tr4#8#7#1#\
4#2(5$Yg7#9$nq6#8(1$rq6#8#7(2#6#5#4#3#2#1#0(A^^^^^^^^^^/
Filter.EventuallyEq.prodMk 1 j5$sz9#B#A.o3.t3#0#1(6/
Filter.Germ.coeMulHom._proof_1 1 m1$j1$q4$dj1#0(1$eU#2(1$cg7#3$jH#2(1$li1#2#1(2#0(4^^^^/
Filter.Germ.coeMulHom._proof_2 1 v1$j1$q4$dj1#0(1$eU#2(1#3#3|#4#4|$dg7#5$jH#4(1$li1#4#3(2#2#1#0(6\
^^^^^^/
Filter.Germ.instCommSemigroup._proof_1 1 p4$j1$eU#0(1$q4$Xr2#0(1$hg3#3#2|$mY3#3#2#1(3(2$hg3#4#3|$\
mY3#4#3#2(3(2$eg7#5#4$jH#3(1$xq2#3#2(2#1#0(6^^^^^^/
Filter.Germ.instDistrib._proof_1 1 a6$hu9#9.g5._5#2#1#0(6/
Filter.Germ.instDistrib._proof_2 1 e6$iu9#9.k5.Y6#2#1#0(6/
Filter.Germ.instMonoid._proof_1 1 v1$q4$pd2#0(1$j1$cj1#0(1#3#2|#4#3|$fg7#5#4$uC#3(1$ki1#3#2(2#1#0\
(6^^^^^^/
Filter.Germ.instMonoid._proof_2 1 t1$q4$pd2#0(1$j1$cj1#0(1#3#2|$1$gg7#5#4$uC#3(1$ki1#3#2(2#1#0(6^\
^^^^^/
Filter.Germ.instMonoid._proof_3 1 K$q4$pd2#0(1$j1$hg7#2#1#0(3^^^/
Filter.Germ.instMonoid._proof_4 1 n1$j1$eU#0(1$q4$dj1#0(1$ig7#3#2$jH#1(1$li1#1#0(2(4^^^^/
Filter.Germ.instMonoid._proof_6 1 i3$j1$eU#0(1$q4$dj1#0(1$qd2#3#2#1(3$jg7#4#3$jH#2(1$li1#2#1(2#0(\
5^^^^^/
Filter.Germ.instMonoid._proof_7 1 i3$j1$eU#0(1$q4$dj1#0(1$qd2#3#2#1(3$kg7#4#3$jH#2(1$li1#2#1(2#0(\
5^^^^^/
Filter.Germ.instMonoid._proof_8 1 i3$j1$eU#0(1$q4$dj1#0(1$qd2#3#2#1(3$lg7#4#3$jH#2(1$li1#2#1(2#0(\
5^^^^^/
Filter.Germ.instMonoid._proof_9 1 i3$j1$eU#0(1$q4$dj1#0(1$1$qd2#4#3#2(3$mg7#5#4$jH#3(1$li1#3#2(2#\
1#0(6^^^^^^/
Filter.Germ.instMulOneClass._proof_1 1 o4$j1$eU#0(1$q4$mY2#0(1$hg3#3#2|$mY3#3#2#1(3(2$og7#4#3$jH#\
2(1$qW2#2#1(2#0(5^^^^^/
Filter.Germ.instMulOneClass._proof_2 1 o4$j1$eU#0(1$q4$mY2#0(1$hg3#3#2|$mY3#3#2#1(3(2$pg7#4#3$jH#\
2(1$qW2#2#1(2#0(5^^^^^/
Filter.Germ.instSemigroup._proof_1 1 u4$j1$eU#0(1$q4$ko5#0(1$qd2#3#2#1(3$qd2#4#3#2(3$qd2#5#4#3(3$\
ng7#6#5$jH#4(1$Yk4#4#3(2#2#1#0(7^^^^^^^/
Filter.Germ.map₂._proof_1 1 Z3!w2/
Filter.HasAntitoneBasis.mem_iff 1 y3$i3.q1.t1!q3(3/
Filter.HasBasis.cauchySeq_iff 2 lP$bZB.uM#B.kP(3/G$i5.p1.j4.l3!w6!~P(5/
Filter.HasBasis.clusterPt_iff_frequently 1 v9$fq5#A.n1#1(3/
Filter.HasBasis.comap 1 mA$Y1.t8.W9!n9!lA(4/
Filter.HasBasis.eq_generate 1 t3$h7.N._1#3!m3(4/
Filter.HasBasis.eq_of_same_basis 2 q4$k2.d2$r1.n1.b2(2$jb2.b2.n1(2!j4(4/0$i5.k1.b2.n1!f3!q4(5/
Filter.HasBasis.eq_top_iff 1 ~6$i3.W1.i1!t6(3/
Filter.HasBasis.exists_antitone_subbasis 1 ye1$~g7#E$1.Yd1.~d1.Xe1.pC#0!ge1$ox2!zA(A/
Filter.HasBasis.ext 1 y5$wr4#C#B#9#8#7#6#3$ah7#C#A#B#8#5#4#7#6#2#0#1(B(8/
Filter.HasBasis.filter_eq 1 W5$h7,j1F#3.Z1$wr4#5#4#3.Z1#2#1#0$ch7#5#4#2#1!Y1(5(8(4/
Filter.HasBasis.frequently_iff 2 j4$xr4#7#6#5#4#3#2#0(7/c4$i3.j2.s1!i8(3/
Filter.HasBasis.inf_basis_neBot_iff 2 y8$aZB#9#8.x8(3/X1$ZZB.w2#9.z9(3/
Filter.HasBasis.isLittleOTVS_iff 1 e_1$Xf1$d2.Yz1.az1.~D.uy1!mz1!d_1.au1(8/
Filter.HasBasis.le_basis_iff 1 w6$i3.p1.h2!o6(3/
Filter.HasBasis.le_iff 2 a5!Z5/7$i3.c1.c2!a5(3/
Filter.HasBasis.lift' 1 mA$i3.y4._7!eA(3/
Filter.HasBasis.lift'_closure_eq_self 1 t4$zi7#9.k2.W3.m2!j4$ra8#9#8.m2!r4(4(6/
Filter.HasBasis.liminf_eq_ite 7 wE$yg7#D#C#B.lC#3#9#8#7#4,q8F;iEA#0(C/8!wE/zA$zb2.mK.oK#1#D.qK.wL\
(6/w1$wg7#D.lC#C#B#3#9#8#7#4(9/o1$diA#D.nJ.wQ.dS#0(5/U!dU/b5!oZ1/
Filter.HasBasis.liminf_eq_sSup_iUnion_iInter 4 r7$tg7#8#7#5#4#3#2#0(7/j8!zE/~5!YM/A$Y1.aB$r1.ZB.e\
5(2$pH.e5.ZB(2$x1$F$S.ZB.e5(3$r1.ZB.e5(2$eV.ZB.e5(2!eM(4(4/
Filter.HasBasis.liminf_eq_sSup_univ_of_empty 1 b7!y6/
Filter.HasBasis.mem_lift_iff 1 bD$_g7#F.YC._B,aCF.z4.W4#0(7/
Filter.HasBasis.mem_uniformity_iff 1 l6$i3.a2.j3!d6(3/
Filter.HasBasis.restrict 1 bD$Wh7#C#B#A#9#8#4#2#7!XD#0(A/
Filter.HasBasis.tendsto_iff 3 i5$Yh7#2#E#C#1#8#7#6#0#3(9/r2$xr4#E#C#A#9#8#3#0(7/E$i3.l1.t2!f8(3/
Filter.HasBasis.to_hasBasis 1 s5$Y1,j3F.a3;~4D!n3(4/
Filter.HasBasis.uniformContinuousOn_iff 2 XI$cjA.~3.jD.r4(3/nD$x1$F$S.zP.kJ(3.~P$eV.zP.kJ(2!hV(4/
Filter.HasBasis.uniformContinuous_iff 1 yA$x1$F$S.j4.t5(3.h6$eV.j4.t5(2!qA(4/
Filter.Iio_mem_atBot 1 _6$q4$ba2#0(1$~d9#1$vM#1#0(2(2#2$bh7$cW1#3(1$wi5#3#2(2$Yt9#3$vM#3#2(2#1(3#\
0(4^^^^/
Filter.IsBasis.hasBasis 1 f4$i3.m1.Z2!X4(3/
Filter.OrderBot.atBot_eq 1 q4!j4/
Filter.OrderTop.atTop_eq 1 v4$Zx1$vt9#0(1$ft9#1$YW4#1$ej5#1#0(2(2(2$jh7$ns9#2(1$xs9#2#1(2$ws9#2$Y\
W4#2$ej5#2#1(2(2#0(3(3^^^/
Filter.Subsingleton.atTop_eq 1 s2!r2/
Filter.Tendsto.atTop_add 2 u6!t6/4!u6/
Filter.Tendsto.atTop_mul_atTop₀ 2 h5$Ws3#8#9.n1#3#4#1.Z5(7/n3$Ws3#8#9.n1#2#4#0.u8(7/
Filter.Tendsto.atTop_mul_const' 2 tT$cf9#F.aE.wD#5(4/s1$soB#F.eU.dE.pE#C(5/
Filter.Tendsto.atTop_mul_neg 2 YA&pw8#D#B#A#9#3#2(6/n6&qw8#F#D#C#B.lC.x4(6/
Filter.Tendsto.atTop_of_add_isBoundedUnder_le 1 Z9$WW6#C.e8#3.~5.p2!s8#0.b8(8/
Filter.Tendsto.atTop_of_const_mul₀ 1 ~7$Ws3#9#A.a6.t5#5#1._7(7/
Filter.Tendsto.atTop_of_isBoundedUnder_le_add 1 c9$_~5#C.e8#3.W6.p2!~8#0.h8(8/
Filter.Tendsto.const_mul 1 x2$j1$bb2#0(1$eh1#1(1$dp5#2#1#0(3$q4#0#5|$pd2#1(1#6#7$jY3#4#8#3#2$hn3#\
8#7#1(3(5$oh7$uC#9(1$ie4#9#8(2$qg1#9#7(2$qb6#9#8#7#6(4#5#4#3#2#1#0(A^^^^^^^^^^/
Filter.Tendsto.eventually_const_le 1 o3$ZC$tm1$yg2#1(1$Wt2#2(1$aq3#3#1$_R#3$dw1#3$dY2#3$_x1#3$x~1\
#3#0(2(2(2(2(2(3$rr4#3(1#4#6|#6#7$pe2#8$cg2#8$_R#8$dw1#8$dY2#8$_x1#8$x~1#8#5(2(2(2(2(2(2#1#0(4$~r\
4#8#9#3#4$xf6#9#7#1(3(5$sh7$tS#A(1#9$vm2#A#8(2$vv2#A#7(2$_d4#A#8$_R#A$Yt2#A#7(2(2#6(4#5#4#3#2#1#0\
(B^^^^^^^^^^^/
Filter.Tendsto.eventually_const_lt 1 m3$ZC$tm1$yg2#1(1$Wt2#2(1$aq3#3#1$_R#3$dw1#3$dY2#3$_x1#3$x~1\
#3#0(2(2(2(2(2(3$rr4#3(1#4#6|#6#7$pe2#8$cg2#8$_R#8$dw1#8$dY2#8$_x1#8$x~1#8#5(2(2(2(2(2(2#1#0(4$~r\
4#8#9#3#4$xf6#9#7#1(3(5$uh7$tS#A(1#9$vm2#A#8(2$vv2#A#7(2$_d4#A#8$_R#A$Yt2#A#7(2(2#6(4#5#4#3#2#1#0\
(B^^^^^^^^^^^/
Filter.Tendsto.eventually_gt_atTop 1 y1$YA$WF$bz9#0(1$We9#1$tk5#1#0(2(2#3#3|$xf7#4(1$lh7#5#4#1#0$\
Xi7#4#3(2(5#5$th7#7$ms9#6(1$zs9#6#5(2$Xt9#6$tk5#6#5(2#4(3#3#2#1#0(8^^^^^^^^/
Filter.Tendsto.finset_sup'_nhds 1 qG!pG/
Filter.Tendsto.finset_sup_nhds 2 iE$kb7#3.qD.xD$ns7#3#E#2#1#C#4#0(7(4/W2$h7#C.cC.~3$ms7#C#A#4#3#8\
#0#5(7(4/
Filter.Tendsto.if 1 pK$Y1.fH.wH!kI!oK(4/
Filter.Tendsto.inseparable_iff_uniformity 1 W6$Y1.a4.g4!X5!~5(4/
Filter.Tendsto.mul 1 u4$j1$bb2#0(1$eh1#1(1$lz6#2#1#0(3$q4#0#5|#1#6|$pd2#2(1#7#8$jY3#5#9#4#2$hn3#9\
#8#1(3(5$jY3#6#A#4#3$hn3#A#9#1(3(5$mh7$uC#B(1$ie4#B#A(2$qg1#B#9(2$zZC#B#A#9#8(4#7#6#5#4#3#2#1#0(C\
^^^^^^^^^^^^/
Filter.Tendsto.mul_const 1 x2$j1$bb2#0(1$eh1#1(1$dp5#2#1#0(3$q4#0#5|$pd2#1(1#6#7$jY3#4#8#3#2$hn3#\
8#7#1(3(5$nh7$uC#9(1$ie4#9#8(2$qg1#9#7(2$qb6#9#8#7#6(4#5#4#3#2#1#0(A^^^^^^^^^^/
Filter.Tendsto.op_zero_isBoundedUnder_le 1 ~7&fm3,n6E.a6,u6E!c3(4/
Filter.Tendsto.op_zero_isBoundedUnder_le' 8 WC!~B/w6$yaB#N$0#E.wH.jH(5/0!xI/_3!wM/W8&tm4#D.WT#0.x\
U(4/f2&s7#D.WT#7#0#2(5/G&lL#7#D#5#0(4/B&um4#D#B#7#9.WT.eT#4!uX1(8/
Filter.Tendsto.prodMap 1 v8$k2.v3.e3!a4!u8(4/
Filter.Tendsto.uniformity_add 1 Z8$wz5.r1.r1.p1.X5.h5.n3.l3(7/
Filter.atBot_eq_generate_of_forall_exists_le 2 m4!l4/w5!gA/
Filter.atBot_eq_pure_of_isBot 1 a1$ZC$~f2#0(1#1$ia8#2$WS#2$_R#2#1(2(2#0(3$Yi7$tS#3(1$yf2#3#2(2#1#\
0(4^^^^/
Filter.atBot_neBot 1 _1$YA$an2#0(1$xa8#1$dW1#1#0(2(2$Xf9#2(1$Zi7$qf3#3(1$ys9#3#2(2$Wt9#3$dW1#3#2(\
2#1(3$us9#3#0(2(4^^^^/
Filter.atTop_Ici_eq 1 y4$jL.Z1._1.h1$Ws4.Y1#3.h1.o1!q4(5(4/
Filter.atTop_Ioi_eq 1 kA$jL.w5.n6.W6$Ws4.v5#7.W6.b6!cA(5(4/
Filter.atTop_eq_generate_of_forall_exists_le 2 m4!l4/w5!gA/
Filter.atTop_finset_eq_iInf 2 fD!eD/S!XE/
Filter.atTop_neBot_iff 1 t2$zf7#4.o1,X2F.d2!q2!s2(6/
Filter.biInf_sets_eq 2 r7!q7/s2!hA/
Filter.biInter_mem 1 d8$bgB#3,yFB(2/
Filter.blimsup_sup_not 1 d5!_4/
Filter.comap_inf_principal_neBot_of_image_mem 2 y5$x1.v4.h3!g5!x5(4/1$Y1.r1.b2!z2!z5(4/
Filter.comap_inf_principal_range 1 W6!t5/
Filter.comap_le_iff_le_kernMap 2 k5!j5/e4!s9/
Filter.comap_neBot_iff_frequently 1 m8$~_5.~5.b6(2/
Filter.compl_mem_comap 1 t4$i5.Z1.W2.w1!j3!s4(5/
Filter.disjoint_comap 1 _6$Y1$wk1.c1$d5.c1$z4.c1$Xu1.c1$vW2.c1.l1(2(2(2(2.Y2.f2.h2(5$K.c1$oN.c1$f\
P.c1$z4.c1$Xu1.c1$vW2.c1.l1(2(2(2(2.f2.h2(4$YH.c1$z_3.c1$_3.c1$r2.c1$d5.c1$z4.c1$Xu1.c1$vW2.c1.l1\
(2(2(2(2(2(2.Y2(3(2(3$pxB.c1$z4.c1$Xu1.c1$vW2.c1.l1(2(2(2.Y2.f2.h2(5!q6(4/
Filter.disjoint_iff 1 a9$wzB.r1.t3.n3(3/
Filter.disjoint_principal_left 2 y3!r3/0$i5.a1.u1.q1!X3!y3(5/
Filter.disjoint_principal_right 1 W7!v6/
Filter.eq_biInf_of_mem_iff_exists_mem 1 c9!b9/
Filter.eq_top_of_neBot 1 i4$k2$sk2.o1.~2.X3$Wj3.~2$ni7#5(1(2#1(5$uG.o1#1.r1(3$ugB#5#1(2!f4(4/
Filter.eventuallyEqSet_univ 1 m4$i3.G.R!e4(3/
Filter.eventuallySubset_iff_inf_principal_le 1 x4$wJ.q1.a1$i3.q1.a1!r4(3(3/
Filter.eventually_imp_distrib_left 1 m3$ci7#3#1$kaC#1(1#2#1#1^(5/
Filter.eventually_smallSets_eventually 1 f7$i3.n3.~2!X7(3/
Filter.exists_antitone_seq 1 y7$r3.o4$qg7#5$1$WP#4#2#1#0(7(2/
Filter.exists_seq_comp_tendsto 1 w5$x1.W4.a4!r4!v5(4/
Filter.exists_seq_forall_of_frequently 1 w2$x1.b2.m1!s2#0(4/
Filter.extraction_of_frequently_atTop 1 i2!h2/
Filter.forall_mem_nonempty_iff_neBot 1 x2$Y1$sk2.j1.q1,d2E#2.n1(5$uG.q1#2.u1(3$ai7#3#2(2#0(4/
Filter.frequently_atTop' 1 o7$_b1$S$S.f2(3/
Filter.frequently_exists 1 _5$x1.i1.c1!a2!z5(4/
Filter.frequently_iff 1 b5$lb2.z1.C(2/
Filter.frequently_iff_neBot 1 k4!j4/
Filter.giGenerate._proof_1 1 y2$fw1.f1.v1#1#0!x2(5/
Filter.giGenerate._proof_3 1 ~2$ji7#2#1#0(3/
Filter.gt_mem_sets_of_limsInf_gt 1 i8$j1$xW2#0(1$eU#1(1#2$dh7#3#3#4$b3#5$_3#5$r2#5$yW2#5$ri2#5$zB\
#5$oF#5#4(2(2(2(2(2(2#0#1(4^^#1(3$e5#4$l8#4$r2#4$yW2#4$ri2#4$zB#4$oF#4#3(2(2(2(2(2(2#1$ti7#4$oF#4\
#3(2#2(3(4$ui7$vA#5(1$__3#5#4(2#3#2#1#0(6^^^^^^/
Filter.hasBasis_biInf_principal 4 _5!z5/w2$wW7#5.n7#3#2(4/0$Y1.u7.p7!c8!v8(4/2$Y1.j3.X4!t4!y8(4/
Filter.iInf_principal 1 ~8$sZ6.b3.q8.~5.b6$x8.~5$hqB.m4#2#0(3(2(5/
Filter.iInf_principal_finset 2 e8$tXC.H.W6.c3.i3$do7#3#0(2(5/mD!pL/
Filter.iInf_sets_eq_finite 1 o7!h7/
Filter.inf_eq_bot_iff 1 Z8$i3.P.h2!x7(3/
Filter.inf_principal_eq_bot 4 Y3$Wz5#2.M(2/s3!r6/B$i3._3.t4!z6(3/0$i5.s1._3.j1!j4!b7(5/
Filter.instBot._proof_1 1 u4$lg1.d4(1/
Filter.instCoframe._proof_11 1 eD!oC/
Filter.instInf._proof_1 1 g1$h7.5.G.8!Z1(4/
Filter.instInf._proof_2 1 fI$h7.~8.sG#A!YI(4/
Filter.instInvolutiveInv._proof_1 1 X3!w2/
Filter.instSDiff._proof_2 1 Z5$h7.k2.p3#2$dY4#9.n3#2#0(4(4/
Filter.isBoundedUnder_le_mul_tendsto_zero 1 c6&eQ.m4.g5.e5!o5(4/
Filter.isBounded_ge_of_bot 1 d2$j1$pp1#0(1$mi5#1#0(2$eU#2(1$pi7$vA#3(1$um2#3#2(2$vi5#3#2#1(3#0(4^\
^^^/
Filter.isCobounded_ge_of_top 1 c2$j1$pp1#0(1$iq1#1#0(2$eU#2(1$qi7$vA#3(1$um2#3#2(2$hq1#3#2#1(3#0(\
4^^^^/
Filter.isCompl_principal 2 s5!l5/h3!z8/
Filter.isCountablyGenerated_seq 1 j5$h7.E.x4.i4!c5(4/
Filter.kernMap._proof_1 1 z3!q3/
Filter.kernMap._proof_2 2 dA$dY4#A.q8#6#0(4/6!dA/
Filter.le_cofinite_iff_compl_singleton_mem 1 i8!h8/
Filter.le_pure_iff 1 c4!~3/
Filter.lift'_bot 1 g5!Z5/
Filter.lift'_closure_eq_bot 1 s6!l6/
Filter.lift_lift'_assoc 1 j8!a8/
Filter.lift_lift_same_eq_lift 1 X8$pd6.h5.m5._5.t5#7#4#0(2^.r6(1.h7!W8!t7(7/
Filter.lift_neBot_iff 1 l7$as4#6#5#1#3#2#0(6/
Filter.lift_principal2 1 n3$k2.u2.a3!h3#0(4/
Filter.limsInf_bot 1 r5$k2.d3$sr4#1#1$b3#2,RH,x2H#0(4^.h1(3$wo2#1.x2.o2(3$ei7#1$b3#1.R.x2(3(2(4/
Filter.limsup_congr 1 hA$i3.w8._8!ZA(3/
Filter.limsup_const_bot 1 g6!f6/
Filter.limsup_piecewise 3 e9!~8/a2#0/7!kB/
Filter.limsup_sup_filter 2 pM$Xf4#B.ZL#5#3.fM#0(6/I$ygC#B.ZL#5#3.fM#0(6/
Filter.map_add_atTop_eq_nat 1 b4&Yl8.b3#2#1!z3(4/
Filter.map_add_left_nhdsNE 3 x9$cO#9#9$S^.j5#5#4#3(6/j6$dt1._B._B._B^,YCF#5#4#3(6/g6$dt1.vJ.vJ,_B\
H^,lIF#5#4#3(6/
Filter.map_atTop_eq_of_gc_preorder 1 yC!xC/
Filter.map_comap_of_mem 2 x4$ea6.Q.a3#2.r1!w4(5/6!x4/
Filter.map_eq_bot_iff 3 a3$rgB#2.I(2/_1$qgB#3#1(2/_1!v6/
Filter.map_equiv_symm 1 v7$sB.r2.Y7#0!o7(4/
Filter.map_fst_prod 1 mB$i3.h2.k2!eB(3/
Filter.map_lift'_eq 1 f8!W8/
Filter.map_lift_eq 2 s9$as4#A#9#1#6#4#0(6/_2$yi7#A#8#1.cB#3#0(6/
Filter.map_mapsTo_Iic_iff_mapsTo 2 z5$i5.X2.z3.v1!k4!y5(5/0$i5.p1.X2.v1!Z3!z5(5/
Filter.map_surjOn_Iic_iff_surjOn 3 o6$wJ.v1.z4$i3.v1.z4!i6(3(3/0$i5.o3.z4.v1!i5!o6(5/1$i5.p1.a2.v\
1!c3!q6(5/
Filter.map_val_atTop_of_Ici_subset 3 t8!s8/a1$xW7#8.X9#4#0(4/1!z9/
Filter.map₂_left_identity 1 b4!_3/
Filter.map₂_right_identity 1 Z4!y3/
Filter.mem_atTop_sets._simp_2 1 X2$tb4#4#3#2#1#0(5/
Filter.mem_biInf_of_directed 2 yB!qA/a1$i3.o9.k3!vC(3/
Filter.mem_comap._simp_1 1 c2$YhB#4#3#2#1#0(5/
Filter.mem_comap_iff_compl 1 s3$i3.T.w1!k3(3/
Filter.mem_comap_prodMk 2 sB$_YB#4.i9.rB(3/h3$wJ.i2.aC$i3.i2.aC!yE(3(3/
Filter.mem_iInf 2 cg1!bg1/w7!Wo1/
Filter.mem_iInf_of_directed 2 Y5!X5/Q$i3.t1.c2!Y5(3/
Filter.mem_iSup 2 X4!W4/I$i3.S.e1!X4(3/
Filter.mem_lift_sets 1 u6$i3.n3.z3!m6(3/
Filter.mem_map._simp_1 1 r1$yq1#4#3#2#1#0(5/
Filter.mem_of_eq_bot 1 u3$Y1.v1.X3$Zs4#3#2#1(3#0(4/
Filter.mem_of_pi_mem_pi 2 aK#0/G$p4._I#3#2(1(2/
Filter.mem_prod_principal 2 tJ$i5.k1.j7.j4!i9!sJ(5/0$i5.k1.j4.x2!tJ!~5(5/
Filter.mem_prod_top 3 s8$wV.l5.l5,h2H^$qq5#4#0(2(3/D$i3.t5.l2!y8(3/0$i5.v2.t5.l2!l6!a9(5/
Filter.mem_sdiff_iff_union 1 q4$br5#7#4#2#0(4/
Filter.mem_top 2 h3$wJ.T.f1!a3(3/0$i5.M.f1.T!c2!h3(5/
Filter.ofCountableInter._proof_2 1 w4$ay5.q1.b2#5#3#1!u4(6/
Filter.ofCountableUnion._proof_1 3 u6$Y_5.y4.y4.b6#4#1(5/0!u6/k2$k2.t2.w2!j3!d9(4/
Filter.ofCountableUnion._proof_2 2 u4$Y1.a4.X4!p4#0(4/1$k2.w2.X3!q3!v4(4/
Filter.pi_inf_principal_pi_eq_bot 3 cC$aZ1.i9.o9#0(3/e2#0/o2$q6.p9$kk1.i9.o9#0(3(2/
Filter.principal_mono 1 t2$i3.R.Z1!l2(3/
Filter.principal_univ 1 s2$ygB#0.b2(2/
Filter.prod_comm 1 n4$pb7.x3.r1.~1!f4(4/
Filter.prod_def 1 fG!eE/
Filter.prod_eq_bot 3 lQ!vP/s1!aR/f3$i3.wS.l3!eV(3/
Filter.prod_iInf_left 1 f6$r3.n2!X6(2/
Filter.prod_iInf_right 1 y5$r3.m2!q5(2/
Filter.prod_inf_prod 1 d6$_YC.J$tz4.J$Yn4.J$sm4.J.f2(2(2(2.r2.W3.Y3(5/
Filter.prod_lift'_lift' 1 lD$p4.hB!dD(2/
Filter.prod_lift_lift 1 YA$si7#9#7.b3#5#3.x8#1(7/
Filter.prod_map_map_eq 1 jH$Y1.xG.jG!eH#0(4/
Filter.pure_le_principal 1 y2$i3.V.f1!q2(3/
Filter.pure_prod 1 g5!Z5/
Filter.push_pull 2 nL$sB.oH.WK.vI!gL(4/i2$ww2#H.vI.~I#D!tN!zN(6/
Filter.push_pull' 1 h4!Y4/
Filter.sInter_mem 1 n4!g4/
Filter.seq.match_1 1 uL#5/
Filter.tendsto_Ici_atTop 1 g6$e_5#5.Z1#6#1.W3#0.r2(7/
Filter.tendsto_Ioi_atTop 1 g6$e_5#5.Z1#6#1.W3#0.r2(7/
Filter.tendsto_add_atTop_iff_nat 1 x2$rjB$1$1#3#2.T.Z1#1(7/
Filter.tendsto_atTop' 1 k8$i3.W1.f2!c8(3/
Filter.tendsto_atTop_add_left_of_le' 1 qA$sf6#A.r3.W7!gA.z3#3!oA(7/
Filter.tendsto_atTop_add_right_of_le' 1 qA$sf6#A.w2.W7!gA.a3#3!oA(7/
Filter.tendsto_atTop_principal 1 m9$i3.f6.z1!e9(3/
Filter.tendsto_const_mul_atBot_of_neg 1 rC&pw8#8#6#5#4#1#0(6/
Filter.tendsto_div_const_atBot_of_pos 1 zA$i3.y3.W4!rA(3/
Filter.tendsto_iff_seq_tendsto 2 sG$x1.ZG.aF!oG#0(4/0$x1.aF.cF$WU.ZF.qE.qD!vF(4!sG(4/
Filter.tendsto_inv₀_cobounded 1 _3$zh7#1#1.V.l1._2.Z3!d3$in3#1.u1.j2.z2(4(8/
Filter.tendsto_map'_iff._simp_1 1 o1$lk3#6#5#4#3#2#1#0(7/
Filter.tendsto_principal._simp_1 1 j1$zy5#4#3#2#1#0(5/
Filter.tendsto_principal_principal 1 h3$i3.P.m1!Z3(3/
Filter.tendsto_prod_iff' 1 e5$i3.f1.a2!W5(3/
Filter.tendsto_sup._simp_1 1 j1$tz5#5#4#3#2#1#0(6/
Filter.top_prod 2 o6$fwC.D$tz4.D$Yn4.D$sm4.D.c5(2(2(2.~5._1(4/1!p6/
Filter.top_smul_nhds_zero 1 tA!sA/
Filter.totallyBounded_iff_filter 3 xJ$ZZC.b7.tH.gI.lI#8!wJ(6/k8$aZC.f5.xQ#7.wN(4/ZH$qXC.ea1.pb1.j\
h1.oi1.Yc1._b1!jj1(7/
FilterBasis.generate 1 k6!j6/
Fin.addCases_right 3 b2$zx3#5.m1!a2(3/wA$oj7#5#6#1(3/P!nD/
Fin.addCommGroup._proof_3 3 n5$bu2.m3#5!z4(3/b1&~f2$k1$1$1$1.z2$M$1$1$1.a3#3.X6(6#5(6.o3#5!s6!m6(\
5/E&q3.q1.o3.l2!x5!~6(5/
Fin.addCommSemigroup._proof_2 1 ~3$bu2.a1#2!f3(3/
Fin.add_zero 1 ~3&Y1.k1.m1!s3(3/
Fin.attachFin_Iic 1 n6!h6/
Fin.card_Iic 2 x4&t2.j3.N!q4(3/1&cc1.z1.a1.N!W3!y4(5/
Fin.castPred_eq_iff_eq_castSucc 2 ~3$x6.y1.c2#3!u3(4/J$gs4#4#1(2/
Fin.castPred_succAbove 2 c4!~3/0$Y1.X2.g2!W3!c4(4/
Fin.castSucc_castLE._proof_2 1 j1$ef2#2#1#0(3/
Fin.castSucc_castPred 1 c5#0/
Fin.coeSucc_eq_succ 2 w7&sg1.b6#2.t7(3/t1$Yc1$1.d6(2/
Fin.consEquiv._proof_2 1 r4!i4/
Fin.cons_injective_iff 1 w8!s8/
Fin.cons_injective_of_injective 3 nC$nw7._B#D#B#9#1#0(6/j6$bi1.pG$c6.jD.u8.bE#7#3(5(2/b3!zL/
Fin.cons_self_tail 1 W6!t5/
Fin.cycleRange_of_eq 1 y4!r4/
Fin.cycleRange_of_gt 3 mB$Xt1.g9.r2(2/5!mB/P!fC/
Fin.cycleRange_of_le 8 o6$Xt1.c4.e4(2/5!o6/nO&u1.iD(1/A$gj2.kD.aR.hV!qV(4/XC$Xt1.eh1.wH(2/M$pw5.c\
h1.wH(2/5!ki1/o3$bpB.gW1(1/
Fin.cycleRange_of_lt 2 a5$rd2#4#3#2#0(4/A!e5/
Fin.cycleRange_symm_succ 1 v3$Y1$F.S.W2.b2(3$F.S.~1.j2(3$Zb4.S.S.X1.~1.b2(5$x6.S$q2$ZY3.S(1.S.j1$\
mX2$ZY3.S(1.S.S.r1(4.X1.b2(6.~1!n3(4(4/
Fin.cycleRange_symm_zero 1 i3$Y1$F.F.t1#0(3$F.F.s1.W2(3$Zb4.F.F.K.s1#0(5$x6.F$q2$ZY3.F(1.F.U$mX2$\
ZY3.F(1.F.F.c1(4.K#0(6.s1!a3(4(4/
Fin.divNat._proof_1 1 x1&jz1.M#2#1.q1(4/
Fin.ext_iff 1 _3$cB.C.K.C&Y1,HH,JH$w5,9H$1#2#1,GH#0(6(3^.K$ly1#3#2#1&Y1,HH,JH#0(3(4^(4/
Fin.forall_fin_zero 1 q1$tb8.9$ls4#0(3/
Fin.forall_iff 1 p1#1$y6#3#0(2$jZ1#3#0(2(2/
Fin.image_addNat_Ici 1 r8!k8/
Fin.image_addNat_Ioi 1 y7!r7/
Fin.insertNthEquiv._proof_1 2 o4!f4/X3;e7F/
Fin.insertNthEquiv._proof_2 1 Y5!v4/
Fin.insertNth_apply_succAbove 4 ~5!_5/vC$hp2.e8.j8.o8.fC.wE$wj7#5#3#0(3(6/m8$x6.fL._P#3$ij7#8#3#6\
#2#1(5(4/gB$x6.iL.Zb1#4$rj7#9#4#7!yb1#1(5(4/
Fin.insertNth_eq_iff 1 n5$is4#6#0#4(3/
Fin.insertNth_removeNth 2 m4$p4.j2$gu1.f2.i2#1!g4(4(2/L$p4.w2$gu1.s2.v2.s1!X5(4(2/
Fin.instCommSemigroup._proof_1 2 k6$hc3#9.n5.y5.r5!d6!j6(6/E$hc3#9.n5.r5.v5!k6!y6(6/
Fin.instLocallyFiniteOrder._proof_1 2 t6!Y6/7$r3.y3$x1$F$S.h3.x3(3.y3$eV.h3.x3(2!u6(4(2/
Fin.instLocallyFiniteOrder._proof_2 2 c7!l6/7$r3.c4$x1$F$S.n3.b4(3.c4$eV.n3.b4(2!d7(4(2/
Fin.instLocallyFiniteOrder._proof_3 2 c7!l6/7$r3.c4$x1$F$S.n3.b4(3.c4$eV.n3.b4(2!d7(4(2/
Fin.instLocallyFiniteOrder._proof_4 2 t6!Y6/7$r3.y3$x1$F$S.h3.x3(3.y3$eV.h3.x3(2!u6(4(2/
Fin.instNeZeroHAddNatOfNat_mathlib 1 o2&sZ3#3#2!n2(3/
Fin.instNeZeroHAddNatOfNat_mathlib_1 1 s3!l3/
Fin.le_refl 2 q1$qx3.O(1/0!q1/
Fin.lt_or_lt_of_ne 1 Z1$qs4#3#2#1#0(4/
Fin.lt_succAbove_iff_le_castSucc 5 r3$Zq2.r1$W4.r1$pX2.q1(1(2.d2#2#0(5/o1$aq2.r1$W4.r1$pX2.q1(1(2\
.d2#2!d5(5/1$ZR._1.e2!f5!r3(4/Y2$Y1.e2.l5!e7#0(4/0$nT.l5.e2#0!j7(4/
Fin.map_valEmbedding_Iic 1 e5!X5/
Fin.map_valEmbedding_univ 2 WA.y9/e4!eE/
Fin.mk.injEq 1 c2$ly1#5,W2F$fj2#5#2#1(3#0(4/
Fin.mk_le_mk._simp_1 1 g1$yl3.F.I.R.N(4/
Fin.mul_zero 1 w2&WQ#2!j2(2/
Fin.natAdd_subNat_cast 1 Y4&ei1#3#2(2/
Fin.natCast_eq_last 1 r2$bk7.K!b1#0$bZ6#0(1(4/
Fin.ne_of_val_ne 1 c1#1!a1(1/
Fin.one_mul 1 _2!t2/
Fin.orderIsoSubtype._proof_1 2 l6!b6/5!l6/
Fin.orderIsoSubtype._proof_2 2 u6!m6/7!u6/
Fin.pos 1 P$fl2.G#1!O(3/
Fin.pos_iff_ne_zero 2 k5$mW8$1.J.m1._2#0.V$ck7#2#1#0(3(7/2!m5/
Fin.pred_succAbove 2 i4$ps4#4#3(2/N!x4/
Fin.prod_univ_castSucc 1 d7$q4$bX1#0(1$1$v6$M$1$1$1,DJ#0,MJ(6(1#3|$_j7$jH#3(1$jY1#3#2(2#1#0(4^^^^/
Fin.prod_univ_four 1 r7$q4$bX1#0(1,DI#2|$~j7$jH#2(1$jY1#2#1(2#0(3^^^/
Fin.prod_univ_succ 1 w1$q4$bX1#0(1$1$v6$M$1$1$1,DJ#0,MJ(6(1#3|$Wk7$jH#3(1$jY1#3#2(2#1#0(4^^^^/
Fin.prod_univ_succAbove 1 q9$q4$bX1#0(1$1$v6$M$1$1$1,DJ#0,MJ(6(1#3|$v6$M$1$1$1,DK#1,MK(6(1$Xk7$jH\
#4(1$jY1#4#3(2#2#1#0(5^^^^^/
Fin.prod_univ_three 1 X7$q4$bX1#0(1,DI#2|$Yk7$jH#2(1$jY1#2#1(2#0(3^^^/
Fin.prod_univ_two 1 a8$q4$bX1#0(1,DI#2|$ak7$jH#2(1$jY1#2#1(2#0(3^^^/
Fin.range_succ 1 u4!n4/
Fin.removeNth_insertNth 1 t3!k3/
Fin.removeNth_update 1 l4$vj7#5#3#0(3/
Fin.rev_rev 1 p5$el2.i3.o1.K!x4(4/
Fin.reverseInduction._proof_1 1 n3!e3/
Fin.reverseInduction._proof_11 1 m1$px3.W1#1$eN.U#0(2(3/
Fin.reverseInduction._proof_5 1 r1&~Q#1#3#0(3/
Fin.reverseInduction._proof_9 1 p1&rp1#1#3#0(3/
Fin.reverseInduction.go.eq_1 1 d8!Y8/
Fin.reverseInduction.go.eq_def 6 Xu1!qt1/O!vu1/C!cv1/eE!bd2/M!ce2/C!pe2/
Fin.sigma_eq_of_eq_comp_cast 1 uB$nnA$1.n7.s7.u7!rA$od4.dA.gA.nA!tB(4(6/
Fin.sign_cycleRange 1 eB$rY2.s3(1/
Fin.subsingleton_iff_le_one 3 t2$nT.Y1.b1!s2$_p1.K(1(4/d1$qx3.K(1/u2&a1#0(1/
Fin.subsingleton_one 1 j1&WR/
Fin.subsingleton_zero 1 n1&g3/
Fin.succAbove_last 1 k3!Z3/
Fin.succAbove_lt_iff_castSucc_lt 4 b4$i3._1.Z2!Y4(3/_1$Zq2.r1$W4.r1$pX2.q1(1(2#2.k4#0(5/d1$aq2.r1\
$W4.r1$pX2.q1(1(2#2.k4!h7(5/1$ZR._1.m4!j7!a6(4/
Fin.succAbove_pred_of_lt 2 o4$nt1.g1#2#1.w2,W4E#0!n4(7/K!m4/
Fin.succAbove_right_injective 1 bE$zp2._2.m4.e3#5.c3!XE#0(7/
Fin.succ_eq_last_succ 1 X4$ae2.f1.T.W1$os4.J(1#0.i1.c1!z2(8/
Fin.succ_inj 1 l4$xX2.a1.R.U$os4#2(1#1#0(6/
Fin.succ_pred 1 v4$x1$F.f2.e3.w3(3$s5$_a1$F.f2.e3.w3(3#0(2$ms4#4(1(4/
Fin.succ_succAbove_zero 2 q3$ps4#2#0(2/9!r3/
Fin.sum_cons 1 i8$te1#4.w1.s3#1.z3.e2!w5!X8(8/
Fin.sum_univ_castSucc 1 q6$xj7#3._5#1$kj7#3#1(2(4/
Fin.sum_univ_eq_sum_range 1 uD$bq7$1#3.a2#2#1(5/
Fin.sum_univ_two 1 X8!u7/
Fin.univ_succAbove 1 Y6!y5/
Fin.univ_succAbove._proof_1 1 _6$kA.t1!v6(2/
Fin.val_add_one 1 wC&fy1.l2._2.X3!vC!oC(5/
Fin.val_add_one_of_lt' 1 Y4$bu2.h2#2!w3(3/
Fin.val_eq_zero_iff 1 b3$ae2.U$1.L$dk7#2(1#0.d1.R!_2(8/
Fin.zero_add 2 e4$~x3#2#1(2/B&Y1.k1.m1!h4(3/
Fin.zero_eq_last_iff 2 g3&vm4#1!Y3(2/e1$x6.s3.X4.~3$nj7(4/
Fin.zero_mul 2 ~2$~x3#2#1(2/L&WQ#2!~2(2/
Finite.card_eq 1 k3$i3.U.a1!c3(3/
Finite.card_le_one_iff_subsingleton 1 x2$i3.S.V!p2(3/
Finite.card_option 1 j3&_n3.T.l1.h2.I!Z3!q2!m2(7/
Finite.exists_max 1 i6$wV.e3.e3,v1H^$x8.e3$wk3#9#3#0(3(2(3/
Finite.exists_min 1 w6$Wi1.e3.e3,h4H^$x8.e3$wk3#9#3#0(3(2(3/
Finite.injective_iff_surjective 1 Z2$kx7#3#3.h1#1!X2(5/
Finite.injective_iff_surjective_of_equiv 2 l6$sx7#5#6#6.o3#3!j6!g6(7/i2$ex7#5#6#6.o3#3!w8(6/
Finite.one_lt_card_iff_nontrivial 1 p2$i3.S.V!h2(3/
Finite.surjective_of_injective 1 d4&b1.v3.y2!b4(3/
Finite.wellFounded_of_trans_of_irrefl 2 fB$jpC.nA.uA!eB(3/4!jB/
FiniteDimensional.complete 1 hI$~p2#A.i5(2/
FiniteDimensional.exists_is_basis_integral 3 f7$Y1$bd8#C#7,WAF,gAF.a6(5$vu8#C#7,WAF,gAF.a6(5$cd8#\
C#7.j5.q5.a6(5#2(4/fd1$je2#D#C(2/F$XjC.ta1#J#D$mh3#J.na1(2$bp5#D.kL(2.Wb1$ka3#J.na1#7(3$ox8.ta1#J\
#D$fe9#J.oa1(2$ge9#D.sa1(2.Wb1$ybA.ta1#J#D.oa1.sa1.Wb1!ng1(7(7.db1!~k1#3$ff4#J$mh3#J.na1(2#3$zu3#\
J.na1#7(3#1(5(C/
FiniteDimensional.proper 1 vI$if4#7.r3(2/
FiniteDimensional.proper_rclike 1 v7$ee8$0#6#5$A#6$_o5#6.f4(2(2$aU#5.q2(2$v2$0$b2$0$g8$0$z6(2(2(2\
.s6.q4(8/
FiniteDimensional.rclike_to_real 1 YA!v9/
FiniteField.card 3 Y2$pY1#4#3(2/j3$rm1#4#2(2/W9$kxC#B.fD.uD.lE#0(5/
FiniteField.pow_card 2 hC!aC/1!iC/
FiniteField.pow_card_sub_one_eq_one 2 _6!z6/j4$k2$K#4.p7$Y3#4%1$xL#4$nf1#4$dA#4$XB#4.W2(2(2(2(2(3\
(3$K.Y3.o7$Y3.Y3%1$xL.Y3$m_A#4.W2(2(2(3(3$W~A#4.W2.o7(3!dB(4/
FiniteGaloisIntermediateField.adjoin._proof_1 1 j7$bc8#9#7#8#6#5#4#1(7/
FiniteMultiplicity.emultiplicity_self 1 o4!f4/
FiniteMultiplicity.multiplicity_le_multiplicity_iff 1 m9!f9/
FiniteMultiplicity.not_pow_dvd_of_multiplicity_lt 2 X3$k2.v1.t2!_2#0(4/0$zp2$_I.g1.t1.m1$em3!n2!X\
3(7/
FiniteMultiplicity.of_not_isUnit 1 YI$Y1.qF.uG$XH.pF.tG!zH(3#2(4/
FiniteMultiplicity.or_of_add 4 bB$Wt1$1.~A(2/P$Wt1$1.wB(2/9;aCF#1(1/A;lCF#1(1/
Finset.HasAntidiagonal.antidiagonal_zero 1 W9$vqB#7.Z5!m8!y8#1#0(6/
Finset.HasAntidiagonal.filter_fst_eq_antidiagonal 4 nF$sg6#J.oE.dD#G#6#5(6/w7$ba1.eJ.tJ.wJ.~J.bK(\
5/Z5$aeB#F#F#2#6#1.h9(6/u3$jhB.X9.vR.i9(3/
Finset.HasAntidiagonal.filter_snd_eq_antidiagonal 2 tF$ktB.a3.a3.x5.h4#0.sB.f5(7/b1!qG/
Finset.HasAntidiagonal.map_prodComm_antidiagonal 1 d6$ecB.t2.t2.j3.b3.q3(5/
Finset.Icc_eq_cons_Ico 1 d4$sB.S.h2.b1!W4(4/
Finset.Icc_eq_empty_iff 1 Z5!y4/
Finset.Ico_eq_cons_Ioo 1 d4$sB.S.h2.b1!W4(4/
Finset.Ico_eq_empty_iff 1 Z5!y4/
Finset.Ico_insert_right 2 f9$ZgA#6#5#3#2#0(5/3$ks3#6.n1.u1!i9(4/
Finset.Ico_union_Ico_eq_Ico 2 z9!s9/4$ks3#7.c3.e3!XA(4/
Finset.Iic_eq_cons_Iio 1 r3$sB.G.y1.O!k3(4/
Finset.Iic_subset_Iic 1 e4$i3.X1.e1!W4(3/
Finset.Iio_insert 1 Y7$k2.X5$r1.Z4.~4(2$jb2.~4.Z4(2$Yd6#5#4#0#1(4(4/
Finset.Ioo_insert_left 2 b9!_8/5$ks3#6.n1.u1!g9(4/
Finset.Nat.antidiagonal_succ._proof_1 2 wB$fy2#1(1/a1$kA.g2!wC(2/
Finset.Nat.instHasAntidiagonal._proof_1 2 _3!t3/0$i5.T.Y2.r1!Y3!_3(5/
Finset.Nonempty.csSup_eq_max' 1 p6$dc8#3.O.e1.o1$jm7#3.l1#1#0(4(5/
Finset.Nonempty.norm_sum_le_sup'_norm 1 lH$tnB#B#4#5#0#3(5/
Finset.Nonempty.product 1 f6$xn7#9#8#7#6#3#1#2#0(8/
Finset.Nontrivial.erase_nonempty 1 q5$p4.h2$gt4#6#5#4#1#3!Z5!j5(7(2/
Finset.add_sum_erase 1 l5$j1$WF$ci2#0(1$uE#2(1$9#3(1#4#4|#5$H#6$9#6(1$b1$9#6(1#6$T#6(1(3#2#0(5$zn\
7#7$gv1#6(1$zk2#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.aemeasurable_fun_sum 1 n5$vq4.u3.o4.n2$bu4#8.b4#9.i4#1#2(6(4/
Finset.aestronglyMeasurable_fun_sum 1 o5$gb7.v3.p4.p2$fr7#A.c4#3.j4#1#2(6(4/
Finset.apply_prod_le_sum_apply 1 t9!m9/
Finset.apply_sup'_eq_sup'_comp 5 c5$_s3#8#9#6.X3.X3!h4!b3.h3.d4$ot3#9#A#8#2#3(5(A/Z3#1/e3$_s3#C#D\
#A#3#3!f8#1.g7.k8$ot3#D#E#C#6#7(5(A/J!y6/E$_s3#C#D#A.s6.s6!cC!y6.g7.k8$ot3#D#E#C#6#7(5(A/
Finset.attach_image_val 1 f6!Y6/
Finset.attach_insert 1 oI!nI/
Finset.biUnion_singleton_eq_self 1 X5$i3.n1.q1!v4(3/
Finset.biUnion_subset 1 l6!k6/
Finset.canLift 1 cH$k2$Z_8#F.lG(2$pj8#F.wA(2$ZdB#F.wA(2#2(4/
Finset.card_biUnion_le 2 d2&Wu2/f5&Xu2.t4.x4.c5.h4!m7!b7(6/
Finset.card_bij 3 sC$cu5#E._A#5#2!rC#4(6/cG$Y1.sR.rR$cJ.kR.rR$vm7#E#C.YR(3(3$vP#D.WQ(2(4/I&tZ3.y5\
.q4.t5.v5!b6!WD!lT(7/
Finset.card_bij' 1 WB!tA/
Finset.card_eq_one_iff_existsUnique 1 X3$i3.L.e1!v2(3/
Finset.card_eq_sum_card_fiberwise 1 k6&je5.i1.w2.y3.c2!m3!c6!f5(7/
Finset.card_filter 1 e6&cZ8$kZ1#3$1$e8.d3#3,W4H^(5.q1.y2.P!t5!s3!m5(7/
Finset.card_filter_add_card_filter_not 1 m4&Zl8.e2.d1.l1.o1!i3!l4(6/
Finset.card_image_of_injective 1 d2$el7#5#4#1#3#2$XjA#5#4#3#0,c1F(5(6/
Finset.card_insert_eq_ite 3 d5#0/G&fy1.g1._1.o2!e5!p3(5/l1&q3.g1._1.o2!W7!d6(5/
Finset.card_le_card_of_injOn 1 Y5&v3.t2.a2.v2!b3!X5(5/
Finset.card_le_one 1 qB$Y1.bB.eB!iB#2(4/
Finset.card_le_one_iff_subset_singleton 1 rA$k2.i7$K#8#1#3(3$zdB#8#3#1(3!p9(4/
Finset.card_lt_univ_of_notMem 1 r3$Yg6#4.x2!q3(3/
Finset.card_mul_expect 1 ~5!u5/
Finset.card_ne_zero_of_mem 1 W2$yk7#3#2$lt4#3#2!~1(3(3/
Finset.card_pair_eq_two_iff 3 y5&vm9.m5!b5(2/j1!c7/8$i3.f1.m1!h7(3/
Finset.card_sdiff_of_subset 1 l4$x6$1.z1.d1$el2.w1.y1.d1!s3(4(4/
Finset.card_smul_expect 3 o6$nxC#5.v1.f4(3/f9$Y1$i7$gA.x8.zE(3$i7$1.Y2.x5(3$eT$gA.u8$gc3.Y2(4!xF(\
4/8!_F/
Finset.centerMass_insert 8 vF$lr7#A#C#5#6.d7#4#2#1(8/P$cu4#A#B#5#6.Y4.ZC#2#1(8/f3$zg6#C#B.q5.r8.g\
A.p6.m7(7/H$YV#B.~7.yD.y9.bC.bC!iK$id2#B.bC(2(8/9$zg6#C#B.q5.r8.q7.qC.aC(7/aB&eZ8#C#9.dT.gA$cQ#C.\
l6.bT.j7(4(5/1&dZ8#C#9.q7.qC.bQ.gA!dS!~V(8/5$YV#B.~7.y9.n7.bC.tC!gN!bW1(8/
Finset.coe_attachFin 2 d4!c4/N!u4/
Finset.coe_cons 2 f4!e4/L!s4/
Finset.coe_empty 1 k1$k2.Q.Y1!e1$xA.9.J(2(4/
Finset.coe_image 2 b5!a5/x1!W6/
Finset.coe_inf' 1 X5$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2#3#5|$ll7$cW1#5(1#4$ne1#5#3(2#2#1#0(6^^^^^^/
Finset.coe_powerset 1 a4!Z4/
Finset.coe_sup' 1 w4!p4/
Finset.coe_univ 1 ~2!_2/
Finset.compl_filter 2 t5$Xk3#6#5#3#2#0(5/L$Xk3#6#5.s2#1#0(5/
Finset.cons_nonempty 1 p2$ym7#3#1#2#0(4/
Finset.cons_subset_cons 2 v7!o7/0$i5.o5.l6.z1!W7!v7(5/
Finset.decidableExistsAndFinset._proof_1 1 u2$i3.W1.d1!m2(3/
Finset.decidableNonempty._proof_2 1 i3$i3.X1.a1!a3(3/
Finset.disjUnion._proof_1 1 z2$Y1.e1.t1$a_8#3.a1.c1!b2!f2(5!w2(4/
Finset.disjoint_filter 1 gE$i3.a1.w1!k6(3/
Finset.disjoint_right 2 y3!r3/0$i5.J.r1.n1!X3!y3(5/
Finset.disjoint_singleton_left 1 t4$i3.P.e1!l4(3/
Finset.empty_union 1 y3$Y1$K.B.N#0(3$b3.B$_3.B$r2.B$ZW1#2(1(2(2.L#0(4$at7#2#1.L#0(4$_s4#2#0(2(4/
Finset.emultiplicity_prod 1 cB#1/
Finset.eq_univ_iff_forall 1 m3$i3.H.X1!e3(3/
Finset.erase_cons 2 o4#0/A!q4/
Finset.erase_insert 2 o3#0/A!q3/
Finset.erase_insert_of_ne 1 t6$d_2#7#1#5#4#0#2(6/
Finset.erase_singleton 1 j4$ZR.r1.x1$kA.r1!Y4(2$_d2#3#0(2(4/
Finset.exists_le_of_expect_le_expect 1 h9&~S.k4(1/
Finset.exists_maximalFor 3 ZE$zj3#E#6#7#5.~D(5/x5$zj3#E#6#7#5.yJ(5/W1$lg1.nK(1/
Finset.exists_mem_eq_inf' 4 _J$ms3#F#A#9#8(4/K$oe6#G#E.lF.XJ#1(5/S$ls3#F#5#A#9#8#3(6/B$qe6#G#E.lF\
.XJ#1(5/
Finset.exists_mem_eq_sup' 4 _J$ms3#F#A#9#8(4/K$mh6#G.iF.lF.XJ#1(5/S$ls3#F#5#A#9#8#3(6/B$oh6#G.iF.\
lF.XJ#1(5/
Finset.exists_mem_insert 1 m4$i3.i1.t1!e4(3/
Finset.exists_of_one_lt_card_pi 1 ~W1$Y1.ZQ.XT!nT!_W1(4/
Finset.exists_subset_addSpan_card_le_of_forall_addDissociated 6 hD$Xc4.p2.tB.wB.zB#0(5/bS$h7#K.rd\
1#B!gf1(4/ZC$x1.cr1.eq1!nr1#6(4/0$x1.eq1.gq1!uq1!rr1(4/oF$x1.ya2.Zi1!bb2#3(4/0$x1.Zi1.bi1!ua2!fb2\
(4/
Finset.expect_add_distrib 2 l8!k8/v1$xW4#5.Z2.d2.a5.g2.d5$Wt4#6#5#4#3#2.c2(6$Wt4#6#5#4#3#2.f2(6(8/
Finset.expect_comm 1 aE$xh8$gA$ha6#5#4#3.Z6.h4.fB(8/
Finset.expect_const 2 ~C$Y1$i7$gA.i3.WC(3$i7$1.h3.eA(3$eT$gA.c3$gc3.h3(4!_C(4/8!XD/
Finset.expect_const_zero 1 W7!~6/
Finset.expect_div 1 c9!z8/
Finset.expect_le_expect 1 t7$ao3$gA.d7.a3$Xs1$gA$va3$gA$yb2(2(2.~4(5/
Finset.expect_mul_expect 1 ~9!s9/
Finset.expect_mul_sq_le_sq_mul_sq 3 oG$fy8$gA#9.sC.~D.gF(5/y4$jn2#9.y7.l8.fJ.q8.hJ$~s4#A#9.o6#4#2\
.k8(6$~s4#A#9.o6#4#2.p8(6(8/g3$ao3$gA.gO.~4$Xs1$gA$va3$gA$yb2(2(2.xB(5/
Finset.expect_nbij 3 Z9$ye2$gA#B.p5.j6.X8(5/c1$ye2$gA#B.p5.x6.g9(5/d3!fD/
Finset.expect_nbij' 3 j9$ye2$gA#D._5.u6.i8(5/d1$ye2$gA#D._5.c7.r9(5/i3!vD/
Finset.expect_product 2 pG!oG/g9!zP/
Finset.expect_product' 1 aR$ul7#7#6#5#4#3#2#1.Y2(8/
Finset.expect_sub_distrib 3 p9!o9/d1$ye2$gA#5.x5.y4.mA(5/G$ye2$gA#5.x5.y4.XB(5/
Finset.expect_sum_comm 2 ZA!YA/r2!uC/
Finset.filter_eq_empty_iff 1 v4$i3.S.m1!n4(3/
Finset.filter_eq_self 1 z3$i3.N.f1!r3(3/
Finset.filter_nonempty_iff 1 X6$i3.L.i1!v5(3/
Finset.filter_singleton 1 l5$p4.e3$kA.d3!h5(2(2/
Finset.filter_ssubset 4 k4$aZ1.Z2.e2!i4(3/o3$db4.o1.r1(2/B$i3.i5.v1!b8(3/1!k8/
Finset.filter_true 1 w2$i3.f1.i1!o2(3/
Finset.fold.congr_simp 2 g4#C/3#B/
Finset.fold_cons 1 e6!X6/
Finset.fold_insert 2 g7!Z7/2!i7/
Finset.fold_insert_idem 5 p6#8/7#7/i4$q6.l8$es2#B#2#3#4(4(2/6$al1#B#2#3.h3(4/R$kA.l8!eB(2/
Finset.fold_union_inter 1 bD!_C/
Finset.forall_mem_cons 1 f4$i3.j1.s1!X4(3/
Finset.forall_mem_image₂ 2 gB$x1$F$S.g8.Z4(3.i8$eV.g8.Z4(2!YB(4/1!hB/
Finset.forall_mem_insert 1 Z4$i3.d1.m1!x3(3/
Finset.gcd_eq_zero_iff 1 y6$qI.Z4.Z4,g6H^$ts3#5#0(2(3/
Finset.hasSum 1 YD!XD/
Finset.iInf_insert 2 ~4!z4/s2!q7/
Finset.image_erase 1 cK$Y1.aJ.ZJ$cJ.XJ.ZJ$sf4#G#F#C#4#9#0(6(3#2(4/
Finset.image_id 1 p3$i3.f1.i1!h3(3/
Finset.image_insert 1 g9$ql3#6#0.q2(3/
Finset.image_orderEmbOfFin_univ 1 c6!z5/
Finset.image_preimage 1 i7$gm7#5.b2.u2!h7(4/
Finset.image_subset_iff 1 b5$i5.j1.g2.v2!z4!a5(5/
Finset.image_subset_iff_subset_preimage 1 h6!g6/
Finset.image_val_attachFin 1 b5!a5/
Finset.image₂_subset 1 s7$x1._2.j2!u3!r7(4/
Finset.inf'._proof_1 1 b9$j1$q4$cw1#1(1$j2#1(1$xk7#2#0(2#3#5|$hs7$vA#5(1#4$yv1#5#3(2#2#1#0(6^^^^^\
^/
Finset.inf'_congr 1 gC$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2$iE#3(1#4#6|#5#7|$f9$iE#6(1#4#2(3#7$yQ#8$iE#\
8(1$yT$iE#8(1#8$fU#8(1(3#6#0(5$i1#A#4#1(1#3#1(1(3||$ks7$cW1#9(1#8$ne1#9#7(2#6#5#4#3#2#1#0(A^^^^^^\
^^^^/
Finset.inf'_cons 1 z6$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2#3#5|#4$R$yQ#5$iE#5(1$yT$iE#5(1#5$fU#5(1(3#3#\
0(5(1$ls7$cW1#7(1#6$ne1#7#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.inf'_eq_csInf_image 1 ~I$dh2#6#5#1.g3.m2(5/
Finset.inf'_induction 1 xA$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2#3#5|#5$S|#6#1#0(1#8#3#0(1#4$lt2#A$rw2#A\
#8(2#3#1(4(1||||#6$yQ#7$iE#7(1$yT$iE#7(1#7$fU#7(1(3#5#0(5#3#4#1(1(1||$os7$cW1#8(1#7$ne1#8#6(2#5#4\
#3#2#1#0(9^^^^^^^^^/
Finset.inf'_le 1 z3$q4$YA$ue1#1(1$iE#1(1#2#4|#3$yQ#4$iE#4(1$yT$iE#4(1#4$fU#4(1(3#2#0(5$mm7$cW1#6(\
1#5$ne1#6#4(2#3#2#1#0(7^^^^^^^/
Finset.inf'_univ_eq_ciInf 1 v4!m4/
Finset.inf_cons 1 x2$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|#4$R$yQ#5$iE#5(1$yT$\
iE#5(1#5$fU#5(1(3#2#0(5(1$ss7$cW1#7(1#6$ne1#7#5(2$_Z2#7$vM#7$~R#7$jN#7#5(2(2(2#4(3#3#2#1#0(8^^^^^\
^^^/
Finset.inf_empty 1 X2$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2#2#4|$ts7$cW1#4(1#3$ne1#4#2(2$_\
Z2#4$vM#4$~R#4$jN#4#2(2(2(2#1(3#0(5^^^^^/
Finset.inf_eq_top_iff 1 XI$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2#2#4|$iE#3(1$us7$cW1#5(1#4\
$ne1#5#3(2$_Z2#5$vM#5$~R#5$jN#5#3(2(2(2#2(3#1#0(6^^^^^^/
Finset.inf_induction 1 o9$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|#5$S|#0$_u5#6$g\
t9#6$vM#6$~R#6$jN#6#4(2(2(2#3(3(2(1#7#2#0(1#9#4#0(1#5$lt2#B$rw2#B#9(2#3#1(4(1||||#7$yQ#8$iE#8(1$y\
T$iE#8(1#8$fU#8(1(3#5#0(5#4#5#1(1(1||$ws7$cW1#9(1#8$ne1#9#7(2$_Z2#9$vM#9$~R#9$jN#9#7(2(2(2#6(3#5#\
4#3#2#1#0(A^^^^^^^^^^/
Finset.inf_insert 1 o2$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|$rW7#4(1#5$xs7$cW1\
#7(1#6$ne1#7#5(2$_Z2#7$vM#7$~R#7$jN#7#5(2(2(2#4(3#3#2#1#0(8^^^^^^^^/
Finset.inf_le 1 p3$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|#4$yQ#5$iE#5(1$yT$iE#5\
(1#5$fU#5(1(3#2#0(5$lm7$cW1#7(1#6$ne1#7#5(2$_Z2#7$vM#7$~R#7$jN#7#5(2(2(2#4(3#3#2#1#0(8^^^^^^^^/
Finset.insertNone._proof_1 1 X6$kA.U!y5(2/
Finset.insertNone._proof_2 2 X4!w3/0$i5.j1.y1.u1!a3!X4(5/
Finset.insert_Ico_right_eq_Ico_succ 1 o7$YgA#7.h3#3#2#0(5/
Finset.insert_compl_self 1 n4!g4/
Finset.insert_inter 3 a5!x4/u1#0/7!_6/
Finset.insert_subset_iff 2 f5!e5/E$i3.Z1.r1!f5(3/
Finset.insert_val_of_notMem 2 n3!g3/0!n3/
Finset.instDistribLattice._proof_5 2 nE$r3.c8$k2.c8.s4$sW6.s4(1#1(4(2/P!gF/
Finset.inter_empty 1 w3$Y1$K.B.N.M(3$b3.B$_3.B$r2.B$ZW1#2(1(2(2.M#0(4$td2#2#1.M#0(4$_s4#2#0(2(4/
Finset.inter_insert_of_notMem 1 Y4!x3/
Finset.inter_singleton_of_mem 1 f3$Y1.h1$b3.P$_3.P$r2.P$ZW1#4(1(2(2.e1#1(4$td2#4#3.e1#1(4$Y1$b3.P\
$_3.P$r2.P$ZW1#4(1(2(2.e1#1(4$H#4.P$b1.P#4$T#4(1(3#1#2(5$wt4#4#1#2(3#0(4(4/
Finset.isGLB_iff_isLeast 2 W9$c6.y7.W7!d8!~8(4/0$x1.W7.a5$ek1._6.m3.Z5!q7(4!W9(4/
Finset.isGLB_mem 1 m4!l4/
Finset.le_expect_nonempty_of_subadditive_on_pred 4 gE$ye2$gA#H.p7.iB.gD(5/Q#2.gB.pB;WFE(3/S$gy8$g\
A#G.i9.iB.kF(5/p1$ao3$gA.cH.e3$Xs1$gA$va3$gA$yb2(2(2.iB(5/
Finset.le_expect_of_subadditive 2 tF$_h6.ZF(1/k1$vjB$Y5$Y5$Y5^(2/
Finset.le_inf 1 v2$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|#5#5$yQ#6$iE#6(1$yT$iE\
#6(1#6$fU#6(1(3#3#0(5$xO#8$vM#8$~R#8$jN#8#6(2(2(2#2#3#1(1(4||$zs7$cW1#7(1#6$ne1#7#5(2$_Z2#7$vM#7$\
~R#7$jN#7#5(2(2(2#4(3#3#2#1#0(8^^^^^^^^/
Finset.le_inf' 1 p2$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2#3#5|#5#5$yQ#6$iE#6(1$yT$iE#6(1#6$fU#6(1(3#4#0(\
5$xO#8$vM#8$~R#8$jN#8#6(2(2(2#2#3#1(1(4||$ps7$cW1#7(1#6$ne1#7#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.le_inf'_iff 1 fC$q4$YA$ue1#1(1$iE#1(1$jj2#2#0(2#3#5|#5$qs7$cW1#6(1#5$ne1#6#4(2#3#2#1#0(7^^\
^^^^^/
Finset.le_inf_iff 1 cB$q4$YA$ue1#1(1$Wa2#2$vM#2$~R#2$jN#2#0(2(2(2(2$iE#2(1#3#5|#5$_s7$cW1#6(1#5$n\
e1#6#4(2$_Z2#6$vM#6$~R#6$jN#6#4(2(2(2#3(3#2#1#0(7^^^^^^^/
Finset.le_sup'_iff._simp_2 1 Z3$Yx5#6#5#4#3#2#1#0(7/
Finset.le_sup_iff 3 XF$ggC#B#9.jB.mB#5(5/d2$ms3#C#5#4#3(4/u4$ls3#F#2#8#7#6#1(6/
Finset.map_orderEmbOfFin_univ 1 X5!u4/
Finset.map_subset_iff_subset_preimage 1 f7!Y7/
Finset.map_subtype_subset 2 q3#0/1!r3/
Finset.map_univ_equiv 1 S$ct7#3#4#1#2#0(5/
Finset.map_valEmbedding_attachFin 1 f4!W4/
Finset.max'_mem 1 k3#0/
Finset.measurable_fun_sum 1 k6$qm7#9#8#7#6#5#4#3#2#1#0(A/
Finset.measurable_sum 1 _4$vq4.g3.~3.i2$bu4#7.o3#8.v3#1#2(6(4/
Finset.mem_Iic._simp_1 1 l1$vy2#4#3#2#1#0(5/
Finset.mem_addSpan 4 n7$kZB.d1#5#3.j4.h5#0(6/c2$zu7#6#4#3.y5._5#0(6/L$ux5$2$gl1.e5.k1.x1(5/G$ux5$\
2$gl1.d5.k1.X2(5/
Finset.mem_compl 1 x3$i3.b1.g1!p3(3/
Finset.mem_disjiUnion._simp_1 1 z2$vcB#5#4#3#2#1#0(6/
Finset.mem_filter_univ 1 p3$r3.d1$jx2#4#2#1#3#0(5(2/
Finset.mem_insertNone 1 mG!lG/
Finset.mem_of_max 2 cO#4#3;lNF(2/8$ui1#A.nD#6#3#7!dO(6/
Finset.mem_of_min 2 sO#4#3;vNF(2/8$ui1#A.nD#6#3#7!tO(6/
Finset.mem_pi._simp_1 1 ~2$wx5#5#4#3#2#1#0(6/
Finset.mem_powersetCard 1 lD$ZcB#2#1#0(3/
Finset.mem_union_of_disjoint 4 c3$sn7#5#4#3#2#0(5/g5$mn3.Y7.l7(2/p2;ZBF/g1$Y1.cC.d9$nn3._7.d9#0(3\
#1(4/
Finset.min'_mem 1 k3#0/
Finset.min_empty 1 M$j1$XA#0(1$om7#1#0(2^^/
Finset.min_singleton 1 h3$j1$XA#0(1#1$pm7#2#1#0(3^^^/
Finset.mk.injEq 1 g2$sl7#5,a2F$wn7#5#2#1(3#0(4/
Finset.mul₀_sup' 3 d7$pt1#9.p3#6!_6.p4(5/O#1/r2$pt1#B.k9#8!kA.p9(5/
Finset.natCast_card_filter 1 fA$ud1#4.x9.d1!YA(4/
Finset.nodup_map_iff_injOn 1 Z5$d~8#5#1#0.j3;_4E(5/
Finset.notMem_empty 1 a2$kA.N!~1(2/
Finset.notMem_range_self 1 y1$kA.J!t1(2/
Finset.not_nonempty_iff_eq_empty 1 d1$Xa3.9.R!Y1(3/
Finset.one_lt_card_iff 1 c5$i5.N.g2.u1!x3!b5(5/
Finset.one_lt_card_iff_nontrivial 3 ~8!o7/2!X9/1$x1.Y1.S!x1!Z9(4/
Finset.orderEmbOfFin_apply._proof_1 1 i4&nq7.z2#2.Q.v2#1!g4!u3(7/
Finset.orderEmbOfFin_unique 3 yM&~b9.yJ#4.tL.tK._J#3!mM!YM!mL(9/1$Y1.aB.xB!eC!zM(4/4$x1$K.p3.u3.g\
7(3$kr3.c2#2.l3(3$foA.a2#7.c5.y2!f6#2.l3#0!p6(9!YN(4/
Finset.orderIsoOfFin._proof_4 2 b2$io7#4#3(2/3$ko7#4#3(2/
Finset.pairwiseDisjoint_map_sigmaMk 2 pO$Y1.m3.X6!l6!oO(4/0!pO/
Finset.pi_insert 1 fI#0/
Finset.piecewise_insert 1 sF!jF/
Finset.powerset._proof_2 1 o2$lo7#3#2#1#0(4/
Finset.powersetCard._proof_2 1 c3$mo7#4#3#2#1#0(5/
Finset.powersetCard_map 1 tL$Y1.lJ.kJ$cJ.hF.kJ$_l7#7.vE.bF#3(4(3!qK(4/
Finset.preimage_map 2 d5$plA#3#2.h1.o2!m1(5/A!f5/
Finset.prod_Ico_id_eq_factorial._f 2 s8&c_6$nE$1$1$vY2$sk7$1$WP$cf2.b2.n1(5.b1(5.s1#1!n6(4/1&b_6.\
t2#1.s1.r2.q1!v5!z4!s8(8/
Finset.prod_Ico_succ_top 1 v8$YA$sk1#0(1$1$1$~1$1$l6#1#0(4$1#5|$yp7$dN#5(1$qk1#5#4(2#3#2#1#0(6^^^\
^^^/
Finset.prod_add 7 vC$q6._B$nwC(2/5$kA.jB!wC(2/P$efC#7.jA.p7.r7(4/O$YfC#7._D.p7.r7(4/wU$Yt4#7.ah1.\
ph1$xA.ft1.ph1(2.ih1.yh1#1#1$xA.Y2#1(2(9/gd1$upC.rc1.ul2#0(3/S$zW4#7.er1.es1.lq1.ys1.vq1!li2!qr2(\
8/
Finset.prod_add_one 1 ZA!w9/
Finset.prod_add_prod_le' 11 m9$bZ3#D#C.Y5.r6#5#4#3#7(8/2$bZ3#D#C.Y5.r6#5#4#3#6(8/0$te1#C.w4.d5.Z7\
.h5.e7!m9!p9(8/2$bZ3#D#C.Y5.r6#5#4#3#8(8/l1$hlC#C.WA.h7.a6.l4!ZB#2.j7(8/x2$uw2#C.u4.d6.b7.j7(5/r9\
!pN/1$a5,oKD#3#1!bN!vN(5/3$pf4#C.Y7.j7.a6.l4!zA!_N.d6(8/j1$a5,~OD#2#1!bN!vN(5/3$pf4#C.d7.j7.a6.l4\
!zA!mP.b7(8/
Finset.prod_apply_dite 1 rH$j1$q4$YA$9#2(1$bX1#2(1#4$S|$rd1#5#0(2$rd1#6#6$R#2#0(1(1^(2#7#3#0(1#7|\
|#8$R#4#0(1(1#8||#7#9|$~p7#A$jH#9(1#8#7$jY1#9#6(2#5#4#3#2#1#0(B^^^^^^^^^^^/
Finset.prod_apply_dite._proof_1 1 v2$j1$9#0(1#1$S|$rd1#2#0(2$aN#3#3$H#4$9#4(1$b1$9#4(1#4$T#4(1(3$\
Z9#4#4#3#0(1^#1#3(4#0(5^(2$Wq7#4#3#2#1#0(5^^^^^/
Finset.prod_apply_dite._proof_2 1 x2$ws3#4#3#2#1#0(5/
Finset.prod_apply_ite 1 t7$j1$q4$YA$bX1#1(1$9#3(1#4$S|$rd1#5#0(2#6#5|#7#6|#6#8|$Xq7#9$jH#8(1#7$jY\
1#8#6(2#5#4#3#2#1#0(A^^^^^^^^^^/
Finset.prod_attach 1 x5$j1$WF$eS#0(1$9#2(1#3#3|$Yq7#4$fQ#3(1$dS#3#2(2#1#0(5^^^^^/
Finset.prod_attach_univ 1 s6!x5/
Finset.prod_bij 1 r6$j1$q4$YA$sk1#0(1$9#3(1$j2#3(1#5#4|#5#5|#7$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#4#0(5\
#8||#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3#5#0(5$n3#9$j2#9(1$X7$j2#9(1#9$s6#9(1(3#5#2#1#0(2(5||#9$H#A$9#\
A(1$b1$9#A(1#A$T#A(1(3#6#0(5#B$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#0(5$i1#C#5#3#2(2#5#1#0(2(3$K#E#4#2(\
3|||||#9$n3#A$j2#A(1$X7$j2#A(1#A$s6#A(1(3#6#0(5$l7#C#C$sR$H#D$9#D(1$b1$9#D(1#D$T#D(1(3#9#0(5$H#D$\
9#D(1$b1$9#D(1#D$T#D(1(3#9#0(5$i1#D#6#1#0(2#3(3^(2^(2||#B$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#0(5$f9#B\
#7#1(1#6#5#1#0(2(1(3||$Zq7#C#B$dN#A(1$qk1#A#9(2#8#7#6#5#4#3#2#1#0(D^^^^^^^^^^^^^/
Finset.prod_bij' 1 gE$j1$q4$YA$sk1#0(1$9#3(1$j2#3(1#5#4|#5#5|#7$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#4#0(\
5#8||#7$n3#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3#4#0(5#A||#9$H#A$9#A(1$b1$9#A(1#A$T#A(1(3#6#0(5$n3#A$j2#A\
(1$X7$j2#A(1#A$s6#A(1(3#6#3#1#0(2(5||#9$n3#A$j2#A(1$X7$j2#A(1#A$s6#A(1(3#6#0(5$H#C$9#C(1$b1$9#C(1\
#C$T#C(1(3#8#3#1#0(2(5||#B$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#0(5$K#D#4#5#1#0(2#3#1#0(2(2#1(3||#B$n3#\
C$j2#C(1$X7$j2#C(1#C$s6#C(1(3#8#0(5$i1#D#6#5#1#0(2#3#1#0(2(2#1(3||#D$H#E$9#E(1$b1$9#E(1#E$T#E(1(3\
#A#0(5$f9#D#9#1(1#8#7#1#0(2(1(3||$aq7#E#D$dN#C(1$qk1#C#B(2#A#9#8#7#6#5#4#3#2#1#0(F^^^^^^^^^^^^^^^/
Finset.prod_comm 1 e2$YA$WF$pT$eS#1(1$ia1#1(1$iE#4(1#3#6#6||$dq7#6$fQ#5(1#4$dS#5#3(2#2#1#0(7^^^^^\
^^/
Finset.prod_comm' 1 hQ$YA$WF$pT$eS#1(1$ia1#1(1#2$iE#5(1|$iE#5(1#6$ia1#5(1|#5#8$r1$Q$tk2#7$ia1#7(1\
$ao2$ia1#7(1#7$oj2#7(1(3#5#1(5$yQ#9$iE#9(1$yT$iE#9(1#9$fU#9(1(3#4#1(1#0(5(2$Q$tk2#7$ia1#7(1$ao2$i\
a1#7(1#7$oj2#7(1(3#2#0(1#1(5$yQ#9$iE#9(1$yT$iE#9(1#9$fU#9(1(3#3#0(5(2(2||#6#9#9||$eq7#9$fQ#8(1#7$\
dS#8#6(2#5#4#3#2#1#0(A^^^^^^^^^^/
Finset.prod_congr 1 y5$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|#5#5|$K$9#6(1#4#3(3#7$H#8$9#8(1$b1$9#8(1#8$T#\
8(1(3#5#0(5$hO#8#4#1(1#3#1(1(3||$gq7#8$fQ#7(1#6#5$dS#7#4(2#3#2#1#0(9^^^^^^^^^/
Finset.prod_cons 1 l3$j1$WF$9#1(1#2$eS#2(1#4#4|$R$H#5$9#5(1$b1$9#5(1#5$T#5(1(3#3#2(5(1$hq7#6$fQ#5\
(1#4#3$dS#5#2(2#1#0(7^^^^^^^/
Finset.prod_cons' 1 q4!j4/
Finset.prod_const_one 1 W5$j1$YA$9#1(1$sk1#1(1$kq7#3$dN#2(1#1$qk1#2#0(2(4^^^^/
Finset.prod_disjSum 1 oB$j1$q4$WF$eS#0(1$9#3(1$j2#3(1$uvA#5#4(2#4|$lq7#6#5$fQ#4(1$dS#4#3(2#2#1#0(\
7^^^^^^^/
Finset.prod_disjUnion 1 u7$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|$wk1$9#5(1$ZW1#5(1$wY3#5(1#3#2(5$mq7#6$fQ\
#5(1#4#3$dS#5#2(2#1#0(7^^^^^^^/
Finset.prod_disjiUnion 1 _C$j1$q4$WF$eS#0(1#3#2|$j2#3(1#4$9#6(1|$tgA$9#6(1#5$ZW1#6(1$wY3#6(1$f~1$\
j2#5(1#5$s6#5(1#1(4#0(6$nq7#7#6$fQ#5(1$dS#5#4(2#3#2#1#0(8^^^^^^^^/
Finset.prod_dite_eq 1 sG$j1$q4$bX1#0(1$uE#2(1$9#3(1#4#5$K#6#1#0(3#6||$oq7#6$jH#5(1$jY1#5#4(2#3#2#\
1#0(7^^^^^^^/
Finset.prod_dite_eq' 1 sG$j1$q4$bX1#0(1$uE#2(1$9#3(1#4#5$K#6#0#1(3#6||$pq7#6$jH#5(1$jY1#5#4(2#3#2\
#1#0(7^^^^^^^/
Finset.prod_dvd_of_coprime 3 hJ$c6$kt2#E.qF.bI.dG#7(5.gG$py5#E#7.dG(3$dn7#E.ZG#7#6(4(4/j1$c6$kt2#\
E.qF.bI.dG#1(5.kJ$py5#E#1.dG(3.rN(4/m2$kl7#C#4.WC$lp7#C.yB#5#4(4(4/
Finset.prod_empty 1 U$j1$YA#1#1|$sk1#1(1$rq7#3$dN#2(1#1$qk1#2#0(2(4^^^^/
Finset.prod_eq_mul_prod_sdiff_singleton 4 ~E$wj1#7.h4.k4.g5.z4.z4!yE$vP#7.z4(2(8/0$ko1#7#7$S^.~3.\
_4.i5!~E(6/W4#1#0(1/c7$h7.m4$jF.m4$ez7.m4$vv4.m4$bt4#8#5(2(2(2#4.w4(4#4$XX7.m4$vv4.m4$bt4#8#5(2(2\
.w4#4$k2$wk1.m4$ZW1#8(1$wY3#8(1.w4#4(5.YH$ol7#8#4#3(3#0(4(5(4/
Finset.prod_eq_mul_prod_sdiff_singleton_of_mem 1 g4$qI.o1.o1,g3H^$qF.n1#1(2(3/
Finset.prod_eq_one 1 r3$j1$WF$9#1(1$eS#1(1#3#3|#4$H#5$9#5(1$b1$9#5(1#5$T#5(1(3#3#0(5$hO#5#2#1(1$q\
N#5%1$wf2#5$xk2#5$fv1#5$ev1#5$oi2#5#3(2(2(2(2(2(3(3||$vq7#5$fQ#4(1#3$dS#4#2(2#1#0(6^^^^^^/
Finset.prod_eq_single 1 hA$j1$WF$eS#0(1$9#2(1#3#3|#4#5$H#6$9#6(1$b1$9#6(1#6$T#6(1(3#3#0(5$o8#7#1#\
2(3$hO#7#4#2(1$qN#7%1$wf2#7$xk2#7$fv1#7$ev1#7$oi2#7#6(2(2(2(2(2(3(3|||$R$H#6$9#6(1$b1$9#6(1#6$T#6\
(1(3#3#1(5(1$hO#6#3#2(1$qN#6%1$wf2#6$xk2#6$fv1#6$ev1#6$oi2#6#5(2(2(2(2(2(3(3|$tq7#7$fQ#6(1$dS#6#5\
(2#4#3#2#1#0(8^^^^^^^^/
Finset.prod_eq_single_of_mem 1 v9$j1$WF$eS#0(1$9#2(1#3#3|#4$H#5$9#5(1$b1$9#5(1#5$T#5(1(3#2#0(5#6$\
H#7$9#7(1$b1$9#7(1#7$T#7(1(3#4#0(5$o8#8#1#3(3$hO#8#5#2(1$qN#8%1$wf2#8$xk2#8$fv1#8$ev1#8$oi2#8#7(2\
(2(2(2(2(3(3|||$uq7#7$fQ#6(1$dS#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.prod_eq_zero 1 z7$_e6#6.i2.s3.u3#0(5/
Finset.prod_eq_zero_iff 3 f9$vo7#A#9#8#7.Y8#2#1#0(8/cA$rt1.xF.xF._F.gH$x1$F$S.xF.xF(3$r1.xF.xF(2$\
eV.xF.xF(2$_6$S.xF(2(4#0(6/1$i5.eD.~F.kC!~G!nJ(5/
Finset.prod_equiv 1 mF$j1$q4$YA$sk1#0(1$9#3(1$j2#3(1#5#4|#5#5|$tM#7#6(2#8$r1$H#9$9#9(1$b1$9#9(1#9\
$T#9(1(3#5#0(5$n3#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3#4$j6$tM#9#8(2#9#9#9^$ga1$tM#9#8(2#9#8$fa1#9#8(2(4\
#1#0(6(5(2|#9$H#A$9#A(1$b1$9#A(1#A$T#A(1(3#6#0(5$f9#9#5#1(1#4$j6$tM#B#A(2#B#B#B^$ga1$tM#B#A(2#B#A\
$fa1#B#A(2(4#3#1(6(1(3||$yq7#A#9$dN#8(1$qk1#8#7(2#6#5#4#3#2#1#0(B^^^^^^^^^^^/
Finset.prod_erase_mul 1 u4!n4/
Finset.prod_fiberwise 1 X2$j1$q4$WF$eS#0(1$vk1#2(1$oZ3#3(1$9#5(1#6#6|#7#6|$zq7#8#7$fQ#6(1$dS#6#5(\
2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_fiberwise_of_maps_to 1 dI$j1$q4$WF$eS#0(1$9#3(1$j2#3(1$vk1#4(1#6#6|#7$H#8$9#8(1$b1$9#\
8(1#8$T#8(1(3#4#0(5$n3#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3#4#2#1(1(5||#8#7|$_q7#9#8$fQ#7(1$dS#7#6(2#5#4\
#3#2#1#0(A^^^^^^^^^^/
Finset.prod_filter 1 gA$j1$WF$9#1(1$eS#1(1#3$S|$rd1#4#0(2#5#5|$Wr7#6$fQ#5(1#4$dS#5#3(2#2#1#0(7^^^\
^^^^/
Finset.prod_filter_mul_prod_filter_not 1 b6$j1$WF$eS#0(1$9#2(1#3$S|$rd1#4#0(2#5$bI$R#2#0(1(1(1|#6\
#6|$Xr7#7$fQ#6(1$dS#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.prod_finset_product 1 dH$YA$WF$pT$eS#1(1$hj2$ph1#1#3(2(1$ia1#2(1#3$iE#6(1|$ph1#4#6(2$r1$mb\
3$ph1#5#7(2$hj2$ph1#5#7(2(1$xh3$hj2$ph1#5#7(2(1$ph1#5#7(2$xY3$ph1#5#7(2(1(3#3#0(5$Q$tk2#5$ia1#5(1\
$ao2$ia1#5(1#5$oj2#5(1(3#2$fg3#5#7#0(3(5$yQ#7$iE#7(1$yT$iE#7(1#7$fU#7(1(3#1$fg3#5#7#0(3(1$dl5#5#7\
#0(3(5(2(2|$ph1#5#7(2#7|$Yr7#8$fQ#7(1#6$dS#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_finset_product' 1 p3$YA$WF$pT$eS#1(1$hj2$ph1#1#3(2(1$ia1#2(1#3$iE#6(1|$ph1#4#6(2$r1$m\
b3$ph1#5#7(2$hj2$ph1#5#7(2(1$xh3$hj2$ph1#5#7(2(1$ph1#5#7(2$xY3$ph1#5#7(2(1(3#3#0(5$Q$tk2#5$ia1#5(\
1$ao2$ia1#5(1#5$oj2#5(1(3#2$fg3#5#7#0(3(5$yQ#7$iE#7(1$yT$iE#7(1#7$fU#7(1(3#1$fg3#5#7#0(3(1$dl5#5#\
7#0(3(5(2(2|#5#8#8||$Zr7#8$fQ#7(1#6$dS#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_finset_product_right 1 oI$YA$WF$pT$eS#1(1$ij2$sj1#3#1(2(1$ia1#2(1#3$iE#6(1|$sj1#6#4(2\
$r1$mb3$sj1#7#5(2$ij2$sj1#7#5(2(1$xh3$ij2$sj1#7#5(2(1$sj1#7#5(2$xY3$sj1#7#5(2(1(3#3#0(5$Q$tk2#5$i\
a1#5(1$ao2$ia1#5(1#5$oj2#5(1(3#2$gg3#7#5#0(3(5$yQ#7$iE#7(1$yT$iE#7(1#7$fU#7(1(3#1$gg3#7#5#0(3(1$~\
k5#7#5#0(3(5(2(2|$sj1#7#5(2#7|$ar7#8$fQ#7(1#6$dS#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_finset_product_right' 1 p3$YA$WF$pT$eS#1(1$ij2$sj1#3#1(2(1$ia1#2(1#3$iE#6(1|$sj1#6#4(\
2$r1$mb3$sj1#7#5(2$ij2$sj1#7#5(2(1$xh3$ij2$sj1#7#5(2(1$sj1#7#5(2$xY3$sj1#7#5(2(1(3#3#0(5$Q$tk2#5$\
ia1#5(1$ao2$ia1#5(1#5$oj2#5(1(3#2$gg3#7#5#0(3(5$yQ#7$iE#7(1$yT$iE#7(1#7$fU#7(1(3#1$gg3#7#5#0(3(1$\
~k5#7#5#0(3(5(2(2|#7#6#8||$br7#8$fQ#7(1#6$dS#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_insert 1 Y3$j1$WF$9#1(1#2$eS#2(1#4#4|$uE#5(1$R$H#6$9#6(1$b1$9#6(1#6$T#6(1(3#4#3(5(1$i\
r7#7$fQ#6(1#5#4$dS#6#3(2#2#1#0(8^^^^^^^^/
Finset.prod_inter_mul_prod_sdiff 1 yE$ko1#5#5$S^.b2.d2.y2!xE(6/
Finset.prod_ite 1 e5$j1$q4$bX1#0(1$9#2(1#3$S|$rd1#4#0(2#5#5|#6#6|$nr7#7$jH#6(1$jY1#6#5(2#4#3#2#1#\
0(8^^^^^^^^/
Finset.prod_ite_eq 1 c1$j1$q4$bX1#0(1$uE#2(1$9#3(1#4#5#5|$or7#6$jH#5(1$jY1#5#4(2#3#2#1#0(7^^^^^^^/
Finset.prod_ite_eq' 1 c1$j1$q4$bX1#0(1$uE#2(1$9#3(1#4#5#5|$pr7#6$jH#5(1$jY1#5#4(2#3#2#1#0(7^^^^^^\
^/
Finset.prod_ite_mem 1 W6$j1$q4$bX1#0(1$uE#2(1$9#3(1$9#4(1#5#5|$qr7#6$jH#5(1$jY1#5#4(2#3#2#1#0(7^^\
^^^^^/
Finset.prod_ite_zero 2 m8!d8/c7!lF/
Finset.prod_le_one 1 x4!q4/
Finset.prod_le_pow_card 1 ZB$j1$pT$bq3#0(1$sk5#1(1$py8#2$ry8#2$uy8#2$vv8#2$ww6#2#1(2(2(2(2$dg3#2#\
0(2(3$9#4(1#5#5|#5#7$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#3#0(5$iz4#8$dg3#8#6(2#3#1(1#2(4||$rr7#8$hp3#7(1\
$lp3#7#6(2$Zr6#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.prod_le_prod₀ 1 q8$jd6#B#9.e8(3/
Finset.prod_list_map_count 1 aX1$zW4#8.uN.yN.mP.WL.sM$YbB#8.pA.iG.yK(4!YX1(8/
Finset.prod_lt_prod₀ 1 xK$cf4#F.u9.aC.w9.j8!sD!wK(7/
Finset.prod_map 1 Y7$j1$q4$YA$sk1#0(1$9#3(1$Zw7#4#3(2#4#4|$sr7#6#5$dN#4(1$qk1#4#3(2#2#1#0(7^^^^^^\
^/
Finset.prod_map_toList 1 ~6$j1$YA$sk1#0(1$9#2(1#3#3|$tr7#4$dN#3(1$qk1#3#2(2#1#0(5^^^^^/
Finset.prod_mul_distrib 1 i7$j1$WF$9#1(1$eS#1(1#3#3|#4#4|$zp7#5$fQ#4(1#3$dS#4#2(2#1#0(6^^^^^^/
Finset.prod_mul_prod_compl 1 n1$j1$WF$eS#0(1$wi1#2(1$uE#3(1$9#4(1#5#5|$_p7#6$fQ#5(1$dS#5#4(2#3#2#\
1#0(7^^^^^^^/
Finset.prod_natCast 1 Z2$mt5$1#3$mx3.W1(4/
Finset.prod_nbij 1 e8$j1$q4$YA$sk1#0(1$9#3(1$j2#3(1#5#4|#5#5|#7#7|#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3\
#5#0(5$n3#9$j2#9(1$X7$j2#9(1#9$s6#9(1(3#5#2#1(1(5||$egA#9#8#1$oB$9#9(1#9$T#9(1#5(4(4$~gA#A#9#2$oB\
$9#A(1#A$T#A(1#6(4$f~1$j2#9(1#9$s6#9(1#5(4(5#B$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#0(5$f9#B#7#1(1#6#5#\
1(1(1(3||$ur7#C#B$dN#A(1$qk1#A#9(2#8#7#6#5#4#3#2#1#0(D^^^^^^^^^^^^^/
Finset.prod_nbij' 1 h5$j1$q4$YA$sk1#0(1$9#3(1$j2#3(1#5#4|#5#5|#7#7|#7#9|#9$H#A$9#A(1$b1$9#A(1#A$T\
#A(1(3#6#0(5$n3#A$j2#A(1$X7$j2#A(1#A$s6#A(1(3#6#3#1(1(5||#9$n3#A$j2#A(1$X7$j2#A(1#A$s6#A(1(3#6#0(\
5$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#3#1(1(5||#B$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#0(5$K#D#4#5#1(1(1#1(3\
||#B$n3#C$j2#C(1$X7$j2#C(1#C$s6#C(1(3#8#0(5$i1#D#6#5#1(1(1#1(3||#D$H#E$9#E(1$b1$9#E(1#E$T#E(1(3#A\
#0(5$f9#D#9#1(1#8#7#1(1(1(3||$vr7#E#D$dN#C(1$qk1#C#B(2#A#9#8#7#6#5#4#3#2#1#0(F^^^^^^^^^^^^^^^/
Finset.prod_ne_zero_iff 2 _8$i3._5.b3!s8(3/1!~8/
Finset.prod_of_isEmpty 1 a4!z3/
Finset.prod_product 1 z1$YA$WF$pT$eS#1(1$ia1#1(1$iE#4(1$ph1#3#5(2#5|$yr7#6$fQ#5(1#4$dS#5#3(2#2#1#\
0(7^^^^^^^/
Finset.prod_sdiff 1 q5$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|$uE#5(1$b3$9#6(1$_3$9#6(1$r2$9#6(1$ZW1#6(1(2(\
2#4#3(4$Zs7#7$fQ#6(1#5#4$dS#6#3(2#2#1#0(8^^^^^^^^/
Finset.prod_sigma 1 gB$YA$WF$eS#0(1#2$Zx1|$iE#3(1#4$ok7#2#0(1(1|$lnA#5#2(2#5|$fu4#6$fQ#5(1$dS#5#4\
(2#3#2#1#0(7^^^^^^^/
Finset.prod_subset 1 d7$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|$b3$9#5(1$_3$9#5(1$r2$9#5(1$ZW1#5(1(2(2#3#2(\
4#6$H#7$9#7(1$b1$9#7(1#7$T#7(1(3#4#0(5$R$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#6#1(5(1$hO#8#4#2(1$qN#8%1$w\
f2#8$xk2#8$fv1#8$ev1#8$oi2#8#5(2(2(2(2(2(3(3|||$gu4#7$fQ#6(1#5#4$dS#6#3(2#2#1#0(8^^^^^^^^/
Finset.prod_subset_one_on_sdiff 1 f8$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|#5#5|$uE#6(1$b3$9#7(1$_3$9#7(1$\
r2$9#7(1$ZW1#7(1(2(2#5#4(4#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3$jF$9#9(1$lS#9#2(2#6#7(4#0(5$hO#9#4#1(1$\
qN#9%1$wf2#9$xk2#9$fv1#9$ev1#9$oi2#9#6(2(2(2(2(2(3(3||#9$H#A$9#A(1$b1$9#A(1#A$T#A(1(3#8#0(5$hO#A#\
6#1(1#5#1(1(3||$cs7#A$fQ#9(1#8#7$dS#9#6(2#5#4#3#2#1#0(B^^^^^^^^^^^/
Finset.prod_subtype 1 xD$j1$WF$eS#0(1#2$S|$wi1$aN#3#0(2(1$9#4(1#5$r1$H#6$9#6(1$b1$9#6(1#6$T#6(1(3\
#1#0(5#3#0(1(2|#6#6|$ds7#7$fQ#6(1$dS#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.prod_sum 9 kD$as7.y5#6.Y6.f9.v8(5/fo2!t~2/E$dX1._v2.Xw2!ZW3#7(4/_5!mW3/d2!yu2/Z2!yf3/_5!km\
3/Y3!zo3/m1#0/
Finset.prod_union 1 e7$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|$uE#5(1$wk1$9#6(1$ZW1#6(1$wY3#6(1#4#3(5$es7#7\
$fQ#6(1#5#4$dS#6#3(2#2#1#0(8^^^^^^^^/
Finset.prod_union_inter 1 a3$j1$WF$9#1(1$9#2(1$eS#2(1#4#4|$uE#5(1$gs7#6$fQ#5(1#4#3$dS#5#2(2#1#0(7\
^^^^^^^/
Finset.prod_univ_sum 3 cC!tA/~1!qC/9!dE/
Finset.prod_update_of_mem 1 bC!yB/
Finset.prod_update_of_notMem 2 q5#0/B!t5/
Finset.range_add_one 3 x6!q6/0$i5.q3.i5.p4!X6!x6(5/1$i5.u1.q3.f2!i4!z6(5/
Finset.range_subset_range 1 X3&xm2#2#3#0(3/
Finset.sdiff_subset 1 m2$qsC.C.T#1#0(4/
Finset.sigma_preimage_mk 1 ~8!o8/
Finset.singleton_iff_unique_mem 1 j3$i3.N.w1!b3(3/
Finset.singleton_product 1 YK$WZ6#5.d5#0(3/
Finset.singleton_subset_set_iff 1 f3$i3.V.e1!X3(3/
Finset.ssubset_iff 1 _5$rh3$S.Z2.j3$xa2$S.Z2(2$xa2$S.j3(2(5/
Finset.subset_addSpan 8 lC$za4/D$r3.o8!aA(2/X2#0/i1$r3.e7!XF(2/E$wx4/x9$Zg4#9.iM#2(3/R$Wh4#9.iM#2\
(3/b1!mS/
Finset.subset_set_image_iff 4 eI#0/d6#0/x1!hQ/o3!_T/
Finset.subtype_eq_univ 1 b6$i3.a1.t1!z5(3/
Finset.subtype_map 2 v8$lb2.m6.b6(2/p2!iB/
Finset.sum_Ico_reflect 10 a5&mj1#1#4#3#0#2(5/_8$sy5$1$WP$cf2#6#5#0(6/0!ZE/U$sy5$1$WP$cf2#7#6#0(6/\
0!ZF/p3$cy3#C#8!tI(3/d1$cy3#C#4!~J(3/5&Y1.~I#4!WK(3/1&eo1.oH#8#4!uI!dK(5/d2$vc9#4#5#0.l1(4/
Finset.sum_Ico_succ_top 1 n8!g8/
Finset.sum_apply_dite 2 j9$ws3#B#8#6#4#0(5/i7$ws3#C#9#7#5#1(5/
Finset.sum_biUnion 1 f5!Y5/
Finset.sum_bij' 1 YC!vB/
Finset.sum_bij_ne_zero 4 pC$ud1#A.cB.u9!iC(4/gF#5#3#1#0(3/lB#4/4#2/
Finset.sum_comm' 4 tG$wcB#D.d8.Z9.b9.gC(5/p2$Wy2.kF.wG._G(3/l1$Wy2.yB.uD.zD(3/h1$i3.l9.dA!~L(3/
Finset.sum_congr_of_eq_on_inter 17 eC$it4#A.r8#8#7#0(5/b1$ta4#B.h9#1#9#8(5/b1$r3.o9$kA.n9!mE(2(2/\
c2!sG/0#5#2!XG!xG(3/7$r3.ZA!yG(2/N!xH/4!yH/x4$it4#A.r8#7#8#0(5/N$ta4#B.h9#1#8#9(5/N$r3.tL$kA.sL!g\
O(2(2/a1!sG/0#4#2!XG!oP(3/4$r3.vL!pP(2/F!dQ/F!rQ/q1$ta4#A.r8#0#8#7(5/
Finset.sum_cons' 1 q4!j4/
Finset.sum_disjiUnion 2 h8#8/k2.mA/
Finset.sum_dite_eq 4 uA!nA/r3$c6$i1#6$XU#6.a5.f5.y5.a7(5.y5(3.iB$ue4#6.a5.f5.y5.a7(5$mm3.a5.f5#0#\
6.y5.a7(6(4/Q!ZF/q1!vG/
Finset.sum_dite_eq' 4 tA!mA/s3$c6$i1#6$XU#6.a5.f5.y5.c7(5.y5(3.iB$ue4#6.a5.f5.y5.c7(5$mm3.a5.f5#0\
#6.y5.c7(6(4/Q!ZF/q1!vG/
Finset.sum_eq_add_sum_sdiff_singleton 1 jR$j1$q4$mk1#0(1$uE#2(1$9#3(1#4#5#5|$R$H#6$9#6(1$b1$9#6(1\
#6$T#6(1(3#2#1(5(1$i1#6#1#2(1$e2#6%0$f2#6$j4#6$f4#6$x5#6$b6#6#5(2(2(2(2(2(3(3|$to7#7$of1#6(1$yk2#\
6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.sum_eq_add_sum_sdiff_singleton_of_mem 1 j5$j1$q4$mk1#0(1$uE#2(1$9#3(1#4$H#5$9#5(1$b1$9#5(1\
#5$T#5(1(3#1#0(5#6#6|$bZ3#7$of1#6(1$yk2#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.sum_eq_single_of_mem 1 i9$ud1#6.b3.x2$gu4#7#6.Z3#4#5#3$Y1$b3.S$_3.S$r2.S$ZW1#7(1(2(2.Z3#4(\
4,m4E$wt4#7#4#2(3#1(4!g9(8(4/
Finset.sum_eq_sum_iff_of_le 2 jI$ma8#C.WB.wJ(3/t1$pa8#C.WB!wJ(3/
Finset.sum_eq_zero_iff 3 h7$lg1.j6(1/m6$wqB#8.z9!tD#4.hB.XC(6/t2$zj3#9#2#3#1.dG(5/
Finset.sum_eq_zero_iff_of_nonneg 1 aM$kg1.rH.rH.uH.wJ$va7#B.yE.yE.p9$xr2#B.yE(2(5!zL(6/
Finset.sum_equiv 2 aD$r3.ZC!yC(2/x1$r3.aE!yA(2/
Finset.sum_erase 1 c6$j1$WF$ci2#0(1$uE#2(1$9#3(1#4#4|#5$hO#5#1#0(1$qN#5%0$YR#5$fp3#5$oW2#5$br1#5$\
ax1#5#4(2(2(2(2(2(3(3$wo7#7$gv1#6(1$zk2#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.sum_erase_add 1 X5$j1$WF$ci2#0(1$uE#2(1$9#3(1#4#4|#5$H#6$9#6(1$b1$9#6(1#6$T#6(1(3#2#0(5$xo\
7#7$gv1#6(1$zk2#6#5(2#4#3#2#1#0(8^^^^^^^^/
Finset.sum_erase_eq_sub 2 o5!h5/0$th2#6.z1.l1.Z2.c2!o5(6/
Finset.sum_erase_lt_of_pos 1 n7$ZiC#9.v2.r5.y2#6!l7$_k7#A#9#7#8#4#1#3#2(8(7/
Finset.sum_fiberwise_of_maps_to 4 bA$ba1#F.q5.t5#B#0(5/F$ba1#F.j9.m9#B#0(5/m5$ka6.rC.xC#1#0(4/E$Y\
1.Y7.Y8!d8!qG(4/
Finset.sum_filter 3 o6$ud1#7.g4.r3!h6(4/y1!k8/R$x1.v8.x7$XH.u8.w7!d9(3#0(4/
Finset.sum_finset_product 2 YH$rz9#7#9.dF.XG!uG!XH(6/5!YH/
Finset.sum_finset_product_right 2 jI$qz9#9#7.oG.iH!ZI!iI(6/5!jI/
Finset.sum_flip 2 g4$Ws7#3#2#0.a2(4/u7$fy3#3#1(2/
Finset.sum_induction 1 v4$j1$9#0(1$Yr1$_j6#0(1#3#2|#2$S|#3#4#2#1(1#3#1(1#4$oz7#7#7#7$oaC#7$dq6#7$\
_j4#7$mi4#7$z_2#7#6(2(2(2(2(2#3#2(6(1||||#1$qm2#4%0$oo2#4$gq6#4$_j4#4$mi4#4$z_2#4#3(2(2(2(2(2(3(1\
#7$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#7#0(5#4#5#1(1(1||$yo7#8#7$mz8#6(1$pz8#6#5(2#4#3#2#1#0(9^^^^^^^^^/
Finset.sum_induction_nonempty 1 o5$cs3#8#7#1(3/
Finset.sum_insert' 1 X5!w4/
Finset.sum_insertNone 1 i8$j1$q4$mk1#0(1$~8#2(1#2|$9#3(1$Yp7#4$of1#3(1$yk2#3#2(2#1#0(5^^^^^/
Finset.sum_inter_add_sum_sdiff 1 oF$j1$q4$mk1#0(1$uE#2(1$9#3(1$9#4(1#5#5|$Zp7#6$of1#5(1$yk2#5#4(2\
#3#2#1#0(7^^^^^^^/
Finset.sum_involution 11 yV$r3.bV.j4(2/~6$yd2#L.~X1#B.mY1#3(5/e2$r3.lc1$al1#L.~X1#3.lY1(4(2/D$r3.\
jb1$kA.ib1!lf1(2(2/_4$r3.ah1,oZ1F(2/z2$yd2#M.wY1#C.hZ1#0(5/Q$ua4#M.wY1.gZ1#0#4(5/o4$r3.Zs1!vs1(2/\
o7$Y1.X_1.b_1!h_1$xA#N#5(2(4/v2$q6.dW2$qF$K#N.nl1#5(3#1(2(2/7!iX2/
Finset.sum_ite 1 W5!t4/
Finset.sum_le_card_nsmul 1 _7$bdB#9#8#3#0.~3(5/
Finset.sum_le_sum_of_injOn 1 b8!_7/
Finset.sum_list_map_count 1 tb1$j1$WF$ci2#0(1$uE#2(1$z8#3(1#4#4|$bp7#5$gv1#4(1$zk2#4#3(2#2#1#0(6^\
^^^^^/
Finset.sum_lt_sum_of_nonempty 1 m7$cs3#A#3#1(3/
Finset.sum_mul_sq_le_sq_mul_sq 2 b5$ty3#9#8#7#6(4/F$sy3#9#8#7#6(4/
Finset.sum_multiset_map_count 1 u6$j1$uE#0(1$X2#1(1$pT$fh4#0(1#4#2|$cp7#5#4#3$_Y5#2(1$WZ5#2#1(2#0\
(6^^^^^^/
Finset.sum_nonpos 1 a5$j1$pT$fh4#0(1$sk5#1(1#3#3|$9#4(1$ul6#4$cq6#4$yj4#4$to3#4$hc2#4#3(2(2(2(2$d\
g3#4#2(2(3#6$H#7$9#7(1$b1$9#7(1#7$T#7(1(3#2#0(5$iz4#7$dg3#7#5(2#4#1(1$kr9#7%0$XYB#7$fq6#7$yj4#7$t\
o3#7$hc2#7#6(2(2(2(2(2(3(4||$ap7#7$_Y5#6(1$WZ5#6#5(2$~z8#6#4(2#3#2#1#0(8^^^^^^^^/
Finset.sum_of_injOn 3 xE$xj3#D#C.Y6#5#9#0(6/w3$tx5#D#C#5.gH#0(5/d1!sI/
Finset.sum_of_isEmpty 1 h4$j1$YA#1#1|$zj6#1(1$rb8#3(1$9#4(1$ep7#5$bz1#4(1#3$oz8#4#2(2#1#0(6^^^^^^/
Finset.sum_piecewise 1 aA$j1$q4$mk1#0(1$uE#2(1$9#3(1$9#4(1#5#5|#6#6|$fp7#7$of1#6(1$yk2#6#5(2#4#3#\
2#1#0(8^^^^^^^^/
Finset.sum_powerset_insert 2 lJ$q6.cI$kk1.YI.bI#7(3(2/W3$fo7#9#7#1#6#0#3(6/
Finset.sum_preimage 1 i7!b7/
Finset.sum_preimage' 6 xA$hb4#9#8#5.l9#0(5/B!yA/W2$hb4#A#9#6.XC#0(5/A!fD/q1!xA/C!eD/
Finset.sum_range_add 3 v5$dzA#4$S.v2(3/w7!lD/3!tD/
Finset.sum_range_diag_flip 6 uI$Xl2.X7.Z7!tI(3/Y7$r3.gP$k2.gP.jP$XZ3#3.gL(2!tI(4(2/f3$r3.eR$oa9.Z\
7.X7(2(2/t2$r3.XU!rV(2/n2$jc3.Z7.X7(2/5$r3.kW1!mY1(2/
Finset.sum_range_one 1 h3!a3/
Finset.sum_range_reflect 2 m8$Ys7#4#3.x2(3/z4&Y1$d1$1$1$1.V.iC$M$1$1$1.Y9.z1.f1(6(6#3!bD(3/
Finset.sum_range_sub 1 p4!g4/
Finset.sum_range_sub' 1 p4!g4/
Finset.sum_range_sub_sum_range 2 eA$~m7$1.e3.g3.o1#0(5/t2$bp2.y7.b8(2/
Finset.sum_range_succ'._f 1 s9!l9/
Finset.sum_range_succ_comm 1 e5!X5/
Finset.sum_sdiff_eq_sub 2 v5!o5/0$th2#6.a2.s1.g2.j2!v5(6/
Finset.sum_sigma 1 WB!tA/
Finset.sum_sigma' 1 t2$fu4#6#5#4#3#2#1.S#1$snA#7#4#0(3$xnA#7#4#0(3(2^(7/
Finset.sum_singleton' 1 q2!h2/
Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul 16 cA$sy3#B#A#9#8(4/i6$b_2#E.WD.qC.g6!iG(5/B$ty3#E#D#C#\
B(4/f7$bS/D$uYB#D#D#E$xO#F,YII#1#0(4^^$sf8#D#B(2(3/Z3$rd8#C.u8.o5!tQ(4/bD!Wf1/W2!Xh1/v3!xk1/s2!cm\
1/rH!XZ2/e6$sB#F$YY1#F#F#F.eb2._Z2.lz1(6.qd2$wj1#F.db2._Z2._Z2.lz1.pd2$vP#F._Z2(2!if2(8(4/m6$te1#\
C.hj2.lj2._k2.oj2.Yl2!_l2!Ym2(8/W2!Zo2/g1!kp2/V!rp2/
Finset.sum_sub_sum_mem_addSpan 21 wI#1/N#0/8&Yu2.vG$Y3.~C%1.yD#2(4.xG!yI!qJ(5/d1$za4/P$r3.eE!xJ(2\
/E$wx4/r1#0/p1$r3.gE!hO(2/w1#1/Y2$tv2.cE.hE!yR(3/A&Zu2.vG.xG!pR!aO(4/B$r3.eE!~T(2/n8$sx5#A#1#5(3/\
9$rB$2.cc1.zY1.pc1.~Y1.fc1.hF!zc1(8/K$sx5#A#1#4(3/4$rB$2.hd1.sC.rd1.xC.fc1.hF!yd1(8/Z3$Zg4#B.ib1#\
2(3/R$Wh4#B.ib1#2(3/f5$Y1$K.l1.fl1#3(3$b3.l1$_3.l1$r2.l1$ZW1#8(1(2(2#3#4(4$td2#8#6#3#4(4#1(4/R$Y1\
$K.l1.vn1#2(3$b3.l1$_3.l1$r2.l1$ZW1#8(1(2(2#2#4(4$td2#8#6#2#4(4#0(4/F!ko1/
Finset.sum_subset 1 i6$yd2#8.b3#5#6#0(5/
Finset.sum_subtype 2 YB$xs4.e4.b5.j4$~d2.e4#1.b5(3$~d2.e4.a5.j4(3(5/j2!eD/
Finset.sum_union_eq_right 1 d5!W5/
Finset.sum_univ_pi 7 h6!d3/Y2$xx5#8#3#5.s1#2#0(6/v2$wV.z2.n9!h6(3/G$xu4#8#5#4#3#2.f3(6/h2$xu4#8#5\
#4#3#2#0(6/I$xx5#8#3#5.s1#2.W3(6/S$wV.z2.z2,sDH^!d3(3/
Finset.sup'._proof_1 1 q6!m6/
Finset.sup'.congr_simp 1 _2#5/
Finset.sup'_congr 2 a5#1/w4#3#1#0(2/
Finset.sup'_cons 1 f3!e3/
Finset.sup'_image 1 e3!d3/
Finset.sup'_induction 1 u9#1/
Finset.sup'_insert 1 X3!W3/
Finset.sup_biUnion 2 fD$XZB.bA#9.eD(3/N$YZB#7#8.WE(3/
Finset.sup_eq_bot_iff 2 p6$r3.x3!h6(2/e1$~h1.f4.f4,g7H^$ts3#5#0(2(3/
Finset.sup_id_eq_sSup 1 z6!a6/
Finset.sup_image₂_le 2 v6$Wt7#8#9#3#2._1#1#0(7/g1!z7/
Finset.sup_inf_distrib_left 1 i6!Z6/
Finset.sup_le_of_le_directed 4 X9$~h1.u4.u4,g8H^$ao7#7#0(2(3/z2$fb4.wB(1/f5$Y1.bG.mG!~G!eH(4/vL$h\
vC#Q#P#J.~Z1#5!xc1!Xd1(7/
Finset.sup_sigma 1 WK$nm7#9#B#5#4#8.d5.l4#3#1!~J(A/
Finset.sup_univ_eq_ciSup 1 ~5!s5/
Finset.surjOn_iff_subset_image 1 i4$i3.g2.w1!a4(3/
Finset.surjOn_of_injOn_of_card_le 1 f6!e6/
Finset.surj_on_of_inj_on_of_card_le 1 tD&fG.rC.yC.uC#5!pD(5/
Finset.tsum_subtype' 2 s4$Zt7#5#4#3#2#1#0(6/8!s4/
Finset.union_empty 1 r3$i3.v1.r1!j3(3/
Finset.union_inter_cancel_left 1 u5$Y1$K.D.S#1(3$b3.D$_3.D$r2.D$ZW1#3(1(2(2#1.Q(4$td2#3#2#1.Q(4$n\
p7#3#2#1#0(4(4/
Finset.union_inter_cancel_right 1 q5$Y1$K.D.S#0(3$b3.D$_3.D$r2.D$ZW1#3(1(2(2#0.Q(4$td2#3#2#0.Q(4$\
pp7#3#2#1#0(4(4/
Finset.union_right_comm 1 f5$rb4.g2.d2(2/
Finset.univ_filter_card_eq 2 q4$Xb4.k1.d2.~1.Z2#0(5/g1$aZ1.a5.K$~d2#3#2#0(3(3/
Finset.univ_inter 1 x3$Y1$K.E.O#0(3$b3.E$_3.E$r2.E$ZW1#3(1(2(2#0.M(4$td2#3#1#0.M(4$~d2#3#2#0(3(4/
Finset.univ_map_equiv_to_embedding 1 w6$_u7#5#4#3$x_6$~q4#5#4(2#5.a5$Zf7$~q4#5#4(2#5#4$ad7#5#4(2(\
4#1(5$uc7#5#4#1(3#0(6/
Finset.univ_nonempty_iff 1 t3$wJ.F.b2!m3(3/
Finset.univ_sum_single 1 Y7!v6/
Finset.univ_unique 1 r2$~u7#3.t1!n2#0(4/
Finsupp.addCommute_iff_inter 2 hD$x1.nC.aC$ru4#9#8.h5#4#2(5#0(4/~3$x1.sG.nG$ru4#8#7.k4#4#1(5#0(4/
Finsupp.antidiagonal_single 2 XZ1$uQ.iY1#3#4#2#1#0(6/v2$jx3.ja1.la1!wb1(3/
Finsupp.card_le_of_apply_le 1 _C&~n3.q9.i8.gA.eB.x8!_A!mB!oC!yC(9/
Finsupp.coe_eq_zero 2 w4!p4/0!w4/
Finsupp.comapDomain._proof_1 1 i5$i5.Z2.k3.W3!X5!h5(5/
Finsupp.count_toMultiset 3 XH&bo1.bD.eD!qG(3/z2&vZ3.q3.h3!pI(3/0&uZ3.h5.l4.h3.q3.r2!jB!~J!s9!vH(9/
Finsupp.degree._proof_1 2 a6!Z6/8!a6/
Finsupp.degree_eq_sum 2 lB$~a4#5#4.w2#1#0(5/R!aC/
Finsupp.disjoint_supported_supported 2 ~A$zq3#8#2#1#0(4/X1!wB/
Finsupp.distribSMul._proof_1 1 ~2$ntC#3.U.g2.s1#0(5/
Finsupp.embDomain.match_1.congr_eq_1 1 y2$vt3.u1.m2(2/
Finsupp.embDomain.match_1.congr_eq_2 1 s2$vt3.q1.g2(2/
Finsupp.embDomain_eq_mapDomain 2 jD!cD/n3!vG/
Finsupp.embDomain_injective 1 p5$bW7.p1#7.s1.x1.Z2.q2#1.n2(8/
Finsupp.equivFunOnFinite_symm_single 1 z6!s6/
Finsupp.equivMapDomain._proof_3 1 j5$i3.m1.a3!b5(3/
Finsupp.equivMapDomain_eq_mapDomain 1 W6$tq4#4.X5.z3!v5(4/
Finsupp.equivMapDomain_single 1 c8$km3#5.s6.k5.u6.m5#1.~4!s7(8/
Finsupp.erase_add_single 1 k4!d4/
Finsupp.erase_apply 1 n6!m6/
Finsupp.ext_iff 1 z5$kW7.K#4,Y1F,d1F#1#0(6/
Finsupp.ext_iff' 1 kC$x1.yA.iA!kB!jC(4/
Finsupp.induction 3 yD$es2#D.wA#5.yA(4/y1$x1.gC.cE!xE!uF(4/b2!uH/
Finsupp.induction₂ 2 cG!WG/e3$r3.aE#2(2/
Finsupp.inner_sum 1 z7&Zb2#A#8.t4(3/
Finsupp.instHasAntidiagonal._proof_4 1 pI$dcB#7#6#0#5(4/
Finsupp.liftAddHom._proof_3 3 yH$p~2#6#5.f2.w2.eD(5/8!yH/8!dI/
Finsupp.liftAddHom._proof_4 1 qM$Wn6#6.f5#5.c3.p6.s4#2.bE(8/
Finsupp.liftAddHom._proof_5 6 YP$p~2#7#6.X3.e3.~I(5/2$p~2#7#6.X3.e3.ZJ(5/6$xm6#7#6#5#4.~I.ZJ(6/8!\
iP/W2!YP/L!bP/
Finsupp.linearCombination_linearCombination 9 pg1$r3.sd1!hg1(2/~8$r3.ln1!ip1(2/bA$r3.Yv1!oz1(2/y3\
$r3.v~1!lX2(2/p2$r3.vZ2!ba2(2/e5$r3.le2!jf2(2/c8!on2/l2$r3.to2!Zq2(2/s6!vw2/
Finsupp.linearCombination_linear_comp 2 lJ!cJ/y6!ZQ/
Finsupp.linearCombination_single 1 ~8!s8/
Finsupp.lmapDomain_supported 1 yr1!xr1/
Finsupp.lsum._proof_1 2 zJ$ti8#C#B#E#D#A#9#8#6#7#5#4.x5(C/7$r3.cG!zJ(2/
Finsupp.lsum._proof_2 4 hi1$iv3#C#B#E#D#A#9#8#6#7#5#4(B/L!ui1/c1!ki1/L!ni1/
Finsupp.lsum._proof_3 3 gv1$iv3#G#F#I#H#D#C#A#8#9#7#6(B/K!sv1/W1!jv1/
Finsupp.lsum._proof_4 2 hY1$iv3#B#A#D#C#9#8#7#5#6#4#3(B/B!kY1/
Finsupp.lsum._proof_5 1 pf1$ih8#B#A.x8#C#9#8.jC#5.sC#4#3(B/
Finsupp.mapDomain_apply_of_injective 2 sE$Yu7#7#6.i3.m4.b9(5/R!iF/
Finsupp.mapDomain_congr 1 k7$r3.x5!c7(2/
Finsupp.mapDomain_equiv_apply 1 k7!f7/
Finsupp.mapDomain_fun_comp 3 c9$r3.s7!_8(2/x3$r3.YB!xC(2/b3!WG/
Finsupp.mapDomain_injective 1 r5$ko4.X3#8.a3.f3.n3.s3#1.p3(8/
Finsupp.mapDomain_of_not_mem_image_support 1 uE!nE/
Finsupp.mapRange._proof_1 1 u6!t6/
Finsupp.mapRange.congr_simp 1 y4#5/
Finsupp.mapRange.equiv._proof_1 1 X5!u4/
Finsupp.mapRange.equiv._proof_2 2 o9$wZ6#7,c9F(2/f1;kAF/
Finsupp.mapRange.equiv._proof_3 2 n9$wZ6#6,b9F(2/f1;jAF/
Finsupp.mapRange.linearEquiv 2 vG$hd7.d8.p8$ph4.d8.p8$ju4#H#G.a8(3$ku4#H#F.m8(3$pu4#H#G#F#A#8$f_4\
#E#D#C#B#6#5#4#3#G#F#A#8#9#7#2(F(6(5(3/H$ud7.d8.p8$ph4.d8.p8$ju4#H#G.a8(3$ku4#H#F.m8(3$pu4#H#G#F#\
A#8$f_4#E#D#C#B#6#5#4#3#G#F#A#8#9#7#2(F(6(5(3/
Finsupp.mapRange_eq_zero 1 u7$tw7#A#9#5#4#1#0(6/
Finsupp.mem_span_image_iff_linearCombination 1 qF$i3.X8.f6!iF(3/
Finsupp.mem_support_single 1 v4$i3.a1.w1!n4(3/
Finsupp.mem_supported' 2 Y9!X9/N$i3.x2.k4!o9(3/
Finsupp.mem_supported_support 1 g5$Y1.b3.l3!g4!f5(4/
Finsupp.mem_toMultiset 1 c8$Y1.v5$r1.x2.t5(2$pH.t5.x2(2!~7(4/
Finsupp.mulHom_ext 2 jJ#0/3!lJ/
Finsupp.notMem_support_iff 1 u2$Xa3.~1.g1!s2(3/
Finsupp.orderBot._proof_2 1 j6!i6/
Finsupp.prod_add_index 1 gG$j1$Zr1$dc2$uE#2(1$xj4#2(1$wc2#2(1$wu1#5#4$ut1#4$wo1#4#1(2(2(3$wu1#6#5\
$ut1#5$wo1#5#2(2(2(3#7#7#7||#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3$yC$9#9(1$uJ#9#6(2$ls2#9#8$ut1#8$wo1#8\
#5(2(2#3(4$ls2#9#8$ut1#8$wo1#8#5(2(2#2(4(4#0(5$Zy1#8#2#1$xZ2#9%0$ib2#9$ut1#9$wo1#9#6(2(2(2(3(2$uf\
2#8%1$vf2#8$ze2#8$az1#8$Zz1#8$hx1#8#5(2(2(2(2(2(3(3||#9$H#A$9#A(1$b1$9#A(1#A$T#A(1(3$yC$9#A(1$uJ#\
A#7(2$ls2#A#9$ut1#9$wo1#9#6(2(2#4(4$ls2#A#9$ut1#9$wo1#9#6(2(2#3(4(4#0(5#A#B$Zy1#B#5#3$st3#C#C#C$s\
a6#C$uj4#C$wo1#C#9(2(2(2#1#0(6(2$bw4#B#B#B$va6#B$wY5#B$az1#B$Zz1#B$hx1#B#8(2(2(2(2(2#5#3#1(2#5#3#\
0(2(6(3||||$au7#A#9$pc2#8(1#7#6$qc2#8#5(2#4#3#2#1#0(B^^^^^^^^^^^/
Finsupp.prod_add_index' 1 Z6$j1$Zr1$dc2$xj4#1(1$wc2#1(1$wu1#4#3$ut1#3$wo1#3#1(2(2(3$wu1#5#4$ut1#4\
$wo1#4#2(2(2(3#6#6#6||#7$Zy1#6#1#0$xZ2#7%0$ib2#7$ut1#7$wo1#7#5(2(2(2(3(2$uf2#6%1$vf2#6$ze2#6$az1#\
6$Zz1#6$hx1#6#4(2(2(2(2(2(3(3|#8#8#9$Zy1#9#4#2$st3#A#A#A$sa6#A$uj4#A$wo1#A#8(2(2(2#1#0(6(2$bw4#9#\
9#9$va6#9$wY5#9$az1#9$Zz1#9$hx1#9#7(2(2(2(2(2#4#2#1(2#4#2#0(2(6(3|||$du7#9#8$pc2#7(1#6$qc2#7#5(2#\
4#3#2#1#0(A^^^^^^^^^^/
Finsupp.prod_eq_single 1 s9$j1$Zr1$dc2$zx2#1(1$wc2#1(1$wu1#4#3#1(3#5#6#6#6||#7$jd9#7$rq3$wu1#8#7#\
5(3#8#8#8^$Wt3#8#7#5(3#3#0(6$xZ2#7%0$ib2#7#5(2(3(3$o8#9#1#3(3$Zy1#8#3#2$rq3$wu1#A#9#7(3#A#A#A^$Wt\
3#A#9#7(3#5#2(6(2$uf2#8%1$vf2#8$ze2#8$az1#8$Zz1#8$hx1#8#6(2(2(2(2(2(3(3|||$or3#7$rq3$wu1#8#7#5(3#\
8#8#8^$Wt3#8#7#5(3#3#2(6$xZ2#7%0$ib2#7#5(2(3(3$Zy1#7#2#3$xZ2#8%0$ib2#8#6(2(3(2$uf2#7%1$vf2#7$ze2#\
7$az1#7$Zz1#7$hx1#7#5(2(2(2(2(2(3(3|$eu7#9#8$pc2#7(1#6$qc2#7#5(2#4#3#2#1#0(A^^^^^^^^^^/
Finsupp.prod_fintype 1 k3$j1$Zr1$dc2$zx2#1(1$wc2#1(1$wi1#4(1$wu1#5#4#2(3#6#6#6||#7$Zy1#6#1#0$xZ2#\
7%0$ib2#7#5(2(3(2$uf2#6%1$vf2#6$ze2#6$az1#6$Zz1#6$hx1#6#4(2(2(2(2(2(3(3|$fu7#8#7$pc2#6(1#5$qc2#6#\
4(2#3#2#1#0(9^^^^^^^^^/
Finsupp.prod_of_support_subset 1 q8$j1$Zr1$dc2$zx2#1(1$wc2#1(1$wu1#4#3#1(3$9#5(1$b3$9#6(1$_3$9#6(\
1$r2$9#6(1$ZW1#6(1(2(2$ls2#6#5#3#1(4#0(4#7#7#7||#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3#3#0(5$Zy1#8#2#1$x\
Z2#9%0$ib2#9#7(2(3(2$uf2#8%1$vf2#8$ze2#8$az1#8$Zz1#8$hx1#8#6(2(2(2(2(2(3(3||$gu7#9#8$pc2#7(1#6$qc\
2#7#5(2#4#3#2#1#0(A^^^^^^^^^^/
Finsupp.prod_single_index 1 x9$j1$Zr1$dc2$zx2#1(1$wc2#1(1#4#4#6#6#6||$Zy1#5#0#2$xZ2#6%0$ib2#6#4(2\
(3(2$uf2#5%1$vf2#5$ze2#5$az1#5$Zz1#5$hx1#5#3(2(2(2(2(2(3(3$hu7#8#7$pc2#6(1#5$qc2#6#4(2#3#2#1#0(9^\
^^^^^^^^/
Finsupp.prod_toMultiset 1 eA$h7#2.d9.h8!XA(4/
Finsupp.prod_zero_index 1 l1$j1$Zr1$dc2$zx2#1(1$wc2#1(1#4#4#4||$iu7#5#4$pc2#3(1#2$qc2#3#1(2#0(6^^\
^^^^/
Finsupp.range_linearCombination 4 yB!xB/zK!vW1/w5!ic1/2!tc1/
Finsupp.single_add_erase 1 k4!d4/
Finsupp.single_apply 2 s3$vz2#5.l1.~1#0.Y2#1.w1!c3(8/h3!v6/
Finsupp.single_eq_pi_single 1 t5$vz2#5.e4.u2.h4.x2#1.b3!d5(8/
Finsupp.single_eq_single_iff 3 r4!q4/v2$zi2.n3#8.~5.a6.u4.v3#1#5(8/o1$zi2.b5#9.l6.p6.s6.k5#2#5(8/
Finsupp.single_eq_zero 2 u3$gy5#4#3#2.M.Z1(5/_2$i3.a1.m1!l6(3/
Finsupp.single_injective 1 c3$zi2.V#6.Y1.d1.j1.n1#0#3(8/
Finsupp.single_le_iff 1 XA$i3.n4.W5!v9(3/
Finsupp.smul_single' 1 h4!Y4/
Finsupp.smul_single_one 1 y6!x6/
Finsupp.some._proof_1 2 l6!k6/t2!c9/
Finsupp.some_single_none 1 _4$me1#4#0(2/
Finsupp.some_single_some 1 c6$tp2#4.i4.t2.w4.w2#1.a3!s5(8/
Finsupp.span_image_eq_map_linearCombination 5 v7$tx5#9#8#3#2#1(5/0!v7/xC!jK/XM!tg1/W6$r3.bm1#1#0(\
1(2/
Finsupp.subtypeDomain._proof_1 1 n5$qn7#5#2.e1.k1#0(5/
Finsupp.subtypeDomain_eq_iff_forall 2 z3$feB.O#4#3.Y1.a1(5/x1$YvA#5#2.m5(3/
Finsupp.sumElim._proof_1 2 v7$r3.i5$i3.s3.h5!o7(3(2/f2$r3.c8$i3.Z4.b8!z9(3(2/
Finsupp.sumFinsuppEquivProdFinsupp._proof_2 1 qB;eAE/
Finsupp.sumFinsuppEquivProdFinsupp._proof_3 2 iA;_9F/b2;cCF/
Finsupp.sum_antidiagonal_swap 2 s6$ax5.x1.Y3.b3#2#0(5/J$ax5.x1.Y3.b3#2.y6(5/
Finsupp.sum_embDomain 1 eD!~C/
Finsupp.sum_finsetSum_index 1 tG$lb7#B.WG.rC!mG(4/
Finsupp.sum_fun_zero 1 Z6!Y6/
Finsupp.sum_ite_eq 1 p7!i7/
Finsupp.sum_ite_eq' 1 p7!i7/
Finsupp.sum_mapRange_index 1 bA!_9/
Finsupp.sum_option_index 13 jW1$cu7.oE#B#A#9#8#3#2#6#5#4(A/f7$zd2#D.tb1.zb1.~b1#0(5/U$ey5#D#C.gI.\
fY1#0(5/A$ey5#D#C.gI.rZ1#0(5/G$p4.ad1!jf1(2/g2#7.tg1#1#0(3/5$p4.~g1!zh1(2/p1#4._F.pW1.sX1(3/w1!hl\
1/m4!xp1/_5!wv1/a2$mz1.oE._s1._F$me1#C#1(2(4/n1$YV#A.xF.wt1.fv1._t1.au1!iy1!uz1(8/
Finsupp.sum_single_index 1 m9!d9/
Finsupp.sum_subtypeDomain_index 9 f8$_a4.z6#9#7.j7#1(5/9$k2.w4$fu2#9$lu7#A#9#7#4.e4(5.s5(3$fcB#A#\
9#7#4.e4(5!i8(4/ZC$xi3#D#9#4#2#0(5/b5$_a4.u8#A#8.e9#0(5/e5$Y~B.vL.lT.sS(3/0!cV/c2$_a4#A#9#7#4#1(5\
/6$r3.jS!nX1(2/b2$r3.lS#2#1#0(2(2/
Finsupp.support_monotone 2 v8$XrC#8.n7#6.b4!b7!u8(6/3$zmC#8.a5.x4.e6.b4!b7!y8(7/
Finsupp.support_sum 1 cN!bN/
Finsupp.supported._proof_4 1 t7!s7/
Finsupp.supported_comap_lmapDomain 1 oA!nA/
Finsupp.supported_empty 1 rG$js2#7#6.j5#1.e7;cGE(6/
Finsupp.toMultiset_single 1 l6!e6/
Finsupp.uniqueEquiv._proof_2 1 k2!b2/
Finsupp.unique_ext_iff 1 x5$zi2.v1#6,v4D,z4D#2#1#0,Z5D(8/
Finsupp.update_eq_erase_add_single 1 WD#0/
Finsupp.update_eq_single_add_erase 1 WD#0/
Fintype.card_congr 1 _5&eo1.W1.J.N!z1!z5(5/
Fintype.card_eq_one_iff 2 u7!t7/E$i5.f1$~c5.r2(1.X1!i3!c8(5/
Fintype.card_eq_zero_iff 2 u3!n3/0$i5.Y1.g2.O!_2!u3(5/
Fintype.card_le_one_iff 3 x3&ut7.Y1#1(2/k3&vt7.Y1#1(2/pA$j8._1&wt7.n2#2#0#1(4(2/
Fintype.card_lt_of_injective_of_notMem 1 _8!z8/
Fintype.card_ne_zero 1 T$nQ.F!S(2/
Fintype.card_of_finset' 1 x6&o2.x1.p1.l1!w2!w6(5/
Fintype.card_of_subtype 1 w6&o2.v1.n1.j1!v2!v6(5/
Fintype.card_option 1 ~6$am7#1.P(2/
Fintype.card_subtype 1 d4$r3.x1$jx2#5.o1#1#4#0(5(2/
Fintype.card_subtype_compl 2 l7$i3.n5.U!d7(3/a4$i3.uA.T!jB(3/
Fintype.decidableEqEquivFintype._proof_1 1 g1$g~6.D#3,NF,W1F#1#0(6/
Fintype.decidableExistsFintype._proof_1 1 f3$i3.Z1.c1!X3(3/
Fintype.decidableForallFintype._proof_1 2 u2$wV.R.R,W1H^$ss3#3#1#0(3(3/9$i3.U.X1!w2(3/
Fintype.decidablePiFintype._proof_2 1 n3$wV.X1.X1,x1H^$ss3#5#3#0(3(3/
Fintype.linearIndependent_iff 2 cB$wV.r9.r9,z9H^$x8.r9$eqB#A#3#0(3(2(3/wI!wT/
Fintype.mem_piFinset 2 _3$x8.n3!s3(2/hA$wV.n3.zD!_3(3/
Fintype.nodup_map_univ_iff_injective 1 c4!~3/
Fintype.piFinset._proof_2 2 i6$x8.c6!g6(2/Y1$r3.m6!d7(2/
Fintype.prod_bijective 1 j9$j1$q4$YA$wi1#2(1$oZ3#2(1$sk1#2(1#5#5|$Xw7#6#5#0(3#7#6|#7#7|#9$f9#8#2#\
0(1#1#4#0(1(1(3|$Yv7#A#9$dN#8(1#7#6$qk1#8#5(2#4#3#2#1#0(B^^^^^^^^^^^/
Fintype.prod_bool 1 q5$j1$mi1#0(1$y1#2|$Zv7$uC#2(1$pW2#2#1(2#0(3^^^/
Fintype.prod_boole 3 _6$Wi1.u4.W5$x8.u4$zy2#6#4#0(3(2(3/C$vz2#4.x4.k2.c5.q2.a3.j3!W7(8/9!i7/
Fintype.prod_eq_mul_prod_subtype_ne 1 q8$ud1#5.f4.T$sd7.Z3#6#5.g3#4#3.g9#1(8(4/
Fintype.prod_equiv 1 r2$j1$q4$YA$wi1#2(1$oZ3#2(1$sk1#2(1$tM#5#4(2#6#5|#6#6|#8$f9#7#2#0(1#1$j6$tM#\
9#8(2#9#9#9^$ga1$tM#9#8(2#9#8$fa1#9#8(2(4#3#0(6(1(3|$bv7#9#8$dN#7(1#6#5$qk1#7#4(2#3#2#1#0(A^^^^^^\
^^^^/
Fintype.prod_ite_eq' 1 Z5!y4/
Fintype.prod_ite_zero 3 h6$wV.a4.i4$x8.a4$zy2#7#5#0(3(2(3/K$vz2#5.d4.Y2.o4.e2.h2.v2!j6(8/9!X7/
Fintype.prod_sigma 1 j1$do3#0$Yr1|$Zr1$pu7#2(1#3$vu4#3#0(1(1|$vw6#2(1$mnA#5#4(2#4|$ev7#6#5$ip3#4(\
1#3#2$wq6#4#1(2#0(7^^^^^^^/
Fintype.prod_subtype_mul_prod_subtype 2 hB$p4.m7$i3.k7.k2!aB(3(2/z4$p4.wD$x1$F$S.uD.d3(3.wD$eV.uD\
.d3(2!ZG(4(2/
Fintype.prod_sum_type 1 e1$WF$pT$Zx1$nu7#2(1$ou7#2(1$uw6#2(1$vvA#5#4(2#4|$fv7#6#5$lq6#4(1#3#2$vq6\
#4#1(2#0(7^^^^^^^/
Fintype.prod_unique 1 z3$WF$Yr1$vu4#0(1$eS#2(1$W_A#2(1#3#5|$hv7$fQ#5(1#4#3$dS#5#2(2#1#0(6^^^^^^/
Fintype.subtype._proof_3 3 w3$Xv7#5#4#3#2(4/X4#1/I#0/
Fintype.subtypeEq._proof_1 1 i2$r3.W1$tu1#2#1#0(3(2/
Fintype.sum_bijective 1 v5$hpB#A#7.n3(3/
Fintype.sum_bool 1 _4$kA.w3!v4(2/
Fintype.sum_eq_add_sum_subtype_ne 1 XB$j1$WF$wi1#1(1$ci2#1(1$uE#3(1#4#4|#5$Wv7#6$gv1#5(1#4$zk2#5#\
3(2#2#1#0(7^^^^^^^/
Fintype.sum_fiberwise 1 dC$r3.o9$Xu5#8.Y2.g9#7#0(5(2/
Fintype.sum_fiberwise' 1 wB$p4.b9$Xu5#8.w8.z8#7#0(5(2/
Fintype.sum_of_injective 2 cD$gpC#A.rA(2/I$uh2.a8$Y5!tD(3/
Fintype.sum_single_smul 2 iB!cB/b1!fC/
Fintype.sum_unique 1 s3!l3/
Fintype.truncEquivFin._proof_1 1 ~2$lj5.R.p1.R$lj5.V.V.n1^.V$vyA.m1(1^(3^(3/
Fintype.truncRecEmptyOption._proof_2 1 a4&Wc9.a3#0$mc1$v6.t1(1$kS.t1(1(2.k2$xi1$zyA$v6.t1(1(1$~yA\
$v6.t1(1$kS.t1(1(2(2.L!i3!y3!f3!w3!r2(B/
FloorRing.archimedean 1 b4!a4/
FloorRing.ofFloor._proof_1 2 xA!qA/2$i5.b3.Z5.W4!Z7!zA(5/
FloorRing.toFloorSemiring._proof_1 2 w8$i5.u3.~6.h3!n7!v8(5/0$i5.e2.u3.h3!k6!w8(5/
FloorRing.toFloorSemiring._proof_2 2 c7$i5.Y3.j5.m2!~5!b7(5/0$i5.b1.Y3.m2!z4!c7(5/
FractionRing.instFaithfulSMul 3 zB$sdB#5#4#3#2#1(5/m2$wb8#3#2.k1.cE.l6!iE(6/A$Y1.a5.q4!n5!uE(4/
FractionalIdeal.coeIdealHom._proof_1 1 Y8!X8/
FractionalIdeal.coeIdeal_mul 1 q6$vX2#7#6#5#4#3#2.y3._3(8/
FractionalIdeal.coeIdeal_ne_zero' 1 l5$XH.~3.w4!k5(3/
FractionalIdeal.coe_ideal_mul_inv 12 uJ$mg8#D#D.dE.uE.xE#2#0.XH(8/k8$oa2#E#D.dM.hM.yM(5/w3!XW1/ff\
1&ld5#Q#O.We2.ke2#0(5/Xx1$yk3#j1#i1.Xs3.jt3#f1#K#5(7/j3$yk3#j1#i1.Xs3.jt3#f1#S#1(7/y1&od5#i1#g1.j\
d4._w3!of4(5/5&nd5#i1#g1#F.u_3.oW4._w3.lu3#E!aX4!zf4#2(B/1&md5#i1#g1._w3#F.lu3#E!~f4(7/bg3$yk3#Z1\
#Y1._v2._w2#V#I#1(7/w2&qd5#Y1#W1.ro7#5.ho7.to7!xs7#0(8/0&pd5#Y1#W1.jo7.nf5.oq7.ho7!dq7!Yt7(8/
FractionalIdeal.coe_mul 1 Z6$vX2#7#6#5#4#3#2#1#0(8/
FractionalIdeal.coe_natCast 2 YF$te1.W9.kD.oD.wB.yD.eC#0!XF(8/a1$fx3.W9._A#1(3/
FractionalIdeal.coe_one 1 w6!p6/
FractionalIdeal.eq_one_div_of_mul_eq_one_right 2 xJ$qv7#A#9#8#7#6#5#4#3(8/g7$ilC.e6#2.ZK.p6.h8!nM\
!bR#3(8/
FractionalIdeal.exists_eq_spanSingleton_mul 1 wY2&wZ3#F#E.gr1$a_7#H#F#F$uaC#H#F$rs6#H#F.Xh1.al1#D\
(5(3#9#3(6.mk1.tl1#3#0$nf4#F.t~1.mk1#4(4!jy1(A/
FractionalIdeal.instMulLeftMono 2 x8$vX2#9#8#7#6#5#4#3#2(8/8$vX2#9#8#7#6#5#4#3#1(8/
FractionalIdeal.instMulRightMono 3 f9$vX2#B#A#9#8#7#6#1#0(8/a3$_u4#9#8#7#6#5#4#2#3(8/2$_u4#9#8#7#\
6#5#4#1#3(8/
FractionalIdeal.instNontrivialNonZeroDivisors 1 mC$rZ8#4#3(2/
FractionalIdeal.isFractional_span_iff 2 xN$zc8#C.oC#9.sC#7#4.jL!wN(8/bC$m_4#G.fQ#D.qX1.jY1#3#8#2(\
8/
FractionalIdeal.le_div_iff_mul_le 1 uH!tH/
FractionalIdeal.mem_add 2 zD!yD/1!_D/
FractionalIdeal.mem_singleton_mul 2 jJ&al8#D#C#9.tE.oH.~F#3#5!fI!aJ#0(B/fI&bl8#J#I#F#8#3(5/
FractionalIdeal.mem_zero_iff 1 ZF$s~1#B#8.~A.x9#6(5/
FractionalIdeal.mul_def 1 h7!Y7/
FractionalIdeal.mul_induction_on 1 cA$vX2#C#B#A#9#8#7#6#5(8/
FractionalIdeal.mul_le 1 w8$vX2#8#7#6#5#4#3#2#1(8/
FractionalIdeal.mul_mem_mul 1 n7$vX2#B#A#9#8#7#6#5#4(8/
FractionalIdeal.mul_one_div_le_one 1 bN!aN/
FractionalIdeal.ne_zero_of_mul_eq_one 1 eD$ud1.g5$wz7.g5.g5.g5$qaC.g5$bz8.g5.dB(2(2#3#2(6.gB$bn3.\
g5.dB#3#0#2(5(4/
FractionalIdeal.one_le 2 oC!mB/1!pC/
FractionalIdeal.one_mem_inv_coe_ideal 1 hB!gB/
FractionalIdeal.one_mem_one 1 k8$na2#5#2.f6.m6.j8(5/
FractionalIdeal.semifield._proof_1 1 bD$sB.n4$YY1.n4.n4.n4.nC#2.s9(6.eC$b_2.n4.bC#2.s9!xB(5(4/
FractionalIdeal.semifield._proof_7 1 n3$pv7#6#4#5#3#1(5/
FractionalIdeal.semifield._proof_9 2 no1$oy4#F#D#E.~P#A#9$ka3#F.vP.ZW1(3#6$ff4#F.wP#6$zu3#F.vP.ZW\
1(3#2(5(9/d1!op1/
FractionalIdeal.spanSingleton_one 1 oC$ta7#5.a6.Z8#1$sB#5$j6$kZA#8#5.i7$qX4#5$v_1#5._5(2(2(4#8.q7\
$sZA#8#5.i7$qX4#5$v_1#5._5(2(2(4$gs6#8#5.i5$v_1#5._5(2#3(5#0(6$~z7#8#5#5$raC#8#5$qs6#8#5.i5$v_1#5\
._5(2#3(5(3#0$e2#5%1$c_1#5$mo6#5$nq2#5$ku2#5$qX4#5$v_1#5._5(2(2(2(2(2(2(3(6$hs6#8#5.i5$v_1#5._5(2\
#3#0(6(4(5/
FractionalIdeal.zero_le 2 z9&cX4#5#4#1!t9(4/0$ko1#5#5$S^.h3#1.y3!z9(6/
FrameHom.instFunLike._proof_1 1 uQ$sW8#C#B.zE.vF.aF.gG#5#2#0(9/
FrechetUrysohnSpace.of_seq_tendsto_imp_tendsto 2 f9$p4.s7#1(2/l3!rC/
FreeAddMonoid.hom_eq 2 WC$_o3._7#8.f8.k8#6.c9#1(7/O$_o3._7#8.f8.k8#5.c9#1(7/
FreeAddMonoid.instAddCancelMonoid._proof_1 1 a4$j1$~u4#0(1$sv7$vL#1(1#0(2^^/
FreeAddMonoid.instAddCancelMonoid._proof_2 1 n4$j1$1$~u4#1(1$tv7$vL#2(1#1#0(3^^^/
FreeAddMonoid.lift._proof_1 1 b8$q4$j1$af1#0(1#2#2|$Wv4#3(1$Wv4#4(1$uv7$of1#5(1$vL#4(1$pf1#4#3(2#\
2#1#0(6^^^^^^/
FreeAddMonoid.lift._proof_2 1 b6$j1$q4$e~2#0(1$vv7#2$of1#1(1$Yc3#1#0(2(3^^^/
FreeAddMonoid.lift._proof_4 1 i2$q4$j1$af1#0(1#2#2|$wv7#3$vL#2(1$pf1#2#1(2#0(4^^^^/
FreeAddMonoid.sumAux_eq 1 w5$WF$ro3#0(1$nv3#1(1$xv7$gv1#2(1$vw3#2#1(2#0(3^^^/
FreeMonoid.closure_range_of 2 y5$ZtA.r3.z4.x5(3/q2$YtA.y6.a7.W8.Y8#1!l8#0(7/
FreeMonoid.hom_eq 2 WC$ZY5._7#8.f8.k8#6.c9#1(7/O$ZY5._7#8.f8.k8#5.c9#1(7/
FreeMonoid.lift._proof_1 1 u7$WR#4._2.Z3.s3.d3.u3!q7!t7(8/
FunLike.addCommGroup._proof_5 1 X2$Xv4#8#7#6#5#4.x1#2#1#0(9/
FunLike.addCommMonoid._proof_1 1 q1$zv7#6#5#4#3#2.l1#0(7/
FunLike.addCommMonoid._proof_3 1 t1$Xv4#8#7#6#5#4.n1#2#1#0(9/
FunLike.coe_add 1 l4!c4/
FunLike.coe_neg 1 p3!g3/
FunLike.coe_smul 1 t4!k4/
FunLike.coe_sub 1 l4!c4/
FunLike.coe_zero 1 w3!n3/
Function.Antiperiodic.periodic 2 c6$Y1$i1#6.u3.h2(3$i1#6.t3.t5(3$fnC#6#2.t3.h2(4!~5(4/8$r3.i2!d6(\
2/
Function.Antiperiodic.sub_eq 1 s4$k2.W2.e2!m2!i4(4/
Function.Commute.minimalPeriod_of_comp_dvd_lcm 1 x2$jx7#4.P#2.Z1!w2(5/
Function.Embedding.min_injective 1 kJ!jJ/
Function.Embedding.schroeder_bernstein_of_rel 4 yJ!rJ/m5!dP/2$x1.YL.tK!uL!lP(4/vG$WjB#N#M#L#K#A#2\
#1(7/
Function.Embedding.toEquivRange._proof_1 1 q3!h3/
Function.Embedding.toEquivRange._proof_2 2 j6!w5/8!j6/
Function.FactorsThrough.extend_apply 1 p5$WyB#5.n1.X3.k3.p3!v1(6/
Function.Injective.addCommGroupWithOne 1 WF$YZ9#N.oC(2/
Function.Injective.addCommMagma._proof_1 1 b5!_4/
Function.Injective.addGroupWithOne._proof_1 1 kA!dA/
Function.Injective.addGroupWithOne._proof_2 1 YM!xL/
Function.Injective.addMonoid._proof_1 1 j9!c9/
Function.Injective.addSemigroup._proof_1 1 ~6!u6/
Function.Injective.addZeroClass._proof_1 1 l5!e5/
Function.Injective.addZeroClass._proof_2 1 k5!d5/
Function.Injective.commMagma._proof_1 1 b5!_4/
Function.Injective.distribSMul._proof_1 2 XA$tt1#A#B.~3.Y4#5#1#0(7/N$tt1#A#B.~3.Y4#5.c6.e6(7/
Function.Injective.divInvMonoid._proof_1 1 wC!pC/
Function.Injective.divisionRing._proof_1 1 mS!fS/
Function.Injective.divisionRing._proof_2 1 kN$h7#V.eK.lL$WR#V.ZK.cK.jL.lH.lH!dN$xA#V.lH(2(8(4/
Function.Injective.exists_leftInverse 1 v6!m6/
Function.Injective.groupWithZero._proof_1 1 zD!sD/
Function.Injective.groupWithZero._proof_2 1 tI!mI/
Function.Injective.hasSum_comap_iff 3 p5!c5/y5$sjB.j3.g7#A.W8.b8._5.Z6(7/n2!yD/
Function.Injective.hasSum_iff 1 ~5$i5.q2.i3.~2!_5!_4(5/
Function.Injective.isOrderedRing 5 zE!yE/h5!eK/6$xp2#I.ZE.kF.bE.XE!pG!lK(7/d1!tL/_1$xp2#I.bL.zL.d\
L.XE!jM!sN(7/
Function.Injective.isStrictOrderedRing 6 wD!vD/h5!bJ/3$_m3#L.sH.ZI.eE.wC!pI!fJ(7/2$_m3#L.yC.hE._C\
.wC!mF!iJ(7/d1!qK/_1$_m3#L.YK.wK.aK.wC!gL!pM(7/
Function.Injective.linearOrder._proof_4 3 W6$Yv4#F#E#8#7#1#0(6/_3$~k3#D#C#6.o6.u6#1#0(7/z1!qB/
Function.Injective.linearOrder._proof_6 3 W6$Yv4#F#E#8#7#1#0(6/_3$~k3#D#C#6.o6.u6#0#1(7/z1!qB/
Function.Injective.linearOrder._proof_7 1 YE$x6$os1.~8.j8$re4$os1.o8.y7!lA.m4.x6$_v2$_v2!pA._8.i8\
$x6$os1.i8._8$re4$os1.a8.v8;kDF.d8.x8$zv2$zv2!mD$xm2$xm2!qD(C(4(C(4/
Function.Injective.map_swap 4 y4$_k3#8#7#4.s2.v2#1.W4(7/h1$_k3#9#8#5.Y6.b6#3#1(7/h1$pw7#A#9#6#5#1\
#0(6/v1$ic6#8.W8.Y6.f8.b6.Z8._7!Z9(8/
Function.Injective.module._proof_1 1 vD$tt1#B#C.o5.v5#5.v8.y8(7/
Function.Injective.monoid._proof_1 1 o9!h9/
Function.Injective.mulOneClass._proof_1 1 l5!e5/
Function.Injective.mulOneClass._proof_2 1 k5!d5/
Function.Injective.mulZeroClass._proof_1 1 u4$rP#8#6.o2#2.Z2(5/
Function.Injective.noZeroDivisors 1 m6#5/
Function.Injective.preorder._proof_1 1 z6!s6/
Function.Injective.semigroup._proof_1 1 ~6!u6/
Function.Injective.semilatticeInf._proof_1 1 d7$j1$q4$mw3#1(1$pp1#2(1$~y1#3(1$ue1#3(1#5#5|$ht3#6#\
5#0(3#7#8$r1$xO#8$vM#8$~R#8$jN#8#4(2(2(2#3#0(1#3#1(1(4$b3#9#6#0#1(4(2||#8#9$r1$WJ#9$gE#9$~R#9$jN#\
9#5(2(2(2#4#0(1#4#1(1(4$e5#A#6#0#1(4(2||#9#A$i1#A#5$oN#B#9#1#0(4(1$lt2#A$rw2#A#6(2#5#1(1#5#0(1(4(\
3||#A#B$fx7$vA#C(1$cW1#B(1$~_3#C#A(2$um2#C#9(2$rf3#C#8(2$ne1#B#7(2#6#5#4#3#2#1#0(D^^^^^^^^^^^^^/
Function.Injective.semilatticeInf._proof_2 1 d7$j1$q4$mw3#1(1$pp1#2(1$~y1#3(1$ue1#3(1#5#5|$ht3#6#\
5#0(3#7#8$r1$xO#8$vM#8$~R#8$jN#8#4(2(2(2#3#0(1#3#1(1(4$b3#9#6#0#1(4(2||#8#9$r1$WJ#9$gE#9$~R#9$jN#\
9#5(2(2(2#4#0(1#4#1(1(4$e5#A#6#0#1(4(2||#9#A$i1#A#5$oN#B#9#1#0(4(1$lt2#A$rw2#A#6(2#5#1(1#5#0(1(4(\
3||#A#B$gx7$vA#C(1$cW1#B(1$~_3#C#A(2$um2#C#9(2$rf3#C#8(2$ne1#B#7(2#6#5#4#3#2#1#0(D^^^^^^^^^^^^^/
Function.Injective.semilatticeInf._proof_3 1 gA$j1$q4$mw3#1(1$pp1#2(1$~y1#3(1$ue1#3(1#5#5|$ht3#6#\
5#0(3#7#8$r1$xO#8$vM#8$~R#8$jN#8#4(2(2(2#3#0(1#3#1(1(4$b3#9#6#0#1(4(2||#8#9$r1$WJ#9$gE#9$~R#9$jN#\
9#5(2(2(2#4#0(1#4#1(1(4$e5#A#6#0#1(4(2||#9#A$i1#A#5$oN#B#9#1#0(4(1$lt2#A$rw2#A#6(2#5#1(1#5#0(1(4(\
3||#A#B#C$b3#D$_3#D$r2#D$cv4#D#C$jN#C#8(2#A#9#7#6#D#E#7#0#1(2^^#D#E#6#0#1(2^^(9(2(2#0#2(4$b3#E$_3\
#E$r2#E$cv4#E#D$jN#D#9(2#B#A#8#7#E#F#8#0#1(2^^#E#F#7#0#1(2^^(9(2(2#1#2(4$hx7$vA#F(1$cW1#E(1$~_3#F\
#D(2$um2#F#C(2$rf3#F#B(2$ne1#E#A(2#9#8#7#6#5#4#3#2#1#0(G^^^^^^^^^^^^^^^^/
Function.Injective.semilatticeSup._proof_1 1 i5!h5/
Function.Injective.semilatticeSup._proof_2 1 j5!i5/
Function.Injective.semilatticeSup._proof_3 3 a7!Z7/W2!a9/K!v9/
Function.Injective.sigma_map 1 h7$qnA#H#F.g4$nY4#H#F#6#1(4$vP#H$kr5#H#F$nY4#H#F#6#1(4(3(2$lXC#F$k\
r5#H#F.g4(3(1$mr5#H#F.g4(3$mr5#H#F$nY4#H#F#6#1(4(3!f7(4(6/
Function.Injective.subNegMonoid._proof_1 1 wC!pC/
Function.Injective.tsum_eq 24 s5$sB.p1.y2.Y2$riA#6#7#3.Y2#0(5(4/kH$wwC#H#G#E#D#A.kJ!aN._J;wMC(9/h\
4$xwC#H#F#E#D.YJ.aJ!mR.oN;cRC(9/u6$nfA#F#G.mN.XJ#0(5/W4$x1.Yb1.wa1$XH.Xb1.g9!sb1(3!gc1(4/zL$uU#C.\
qk1.vv1.vk1._v1.zk1.Zw1!zx1(8/e1$uU#C.ul1.gw1.zl1.lw1.Xm1.qw1!cz1(8/H!ow1/~1$uU#C.gw1.xz1.lw1.X_1\
.Xm1.c_1!w~1(8/E!Xw1/x1$uU#C.vv1.iW2._v1.mW2.zk1.rW2!bY2(8/C!pW2/A!a_1/h1$uU#C.iW2.uv1.mW2.zv1.zk\
1._Y2!fa2(8/S$uU#C.xz1.fw1.X_1.kw1.Xm1.fZ2!cb2(8/7!dZ2/_1$jk1.kc2.kw1#2#C.Xm1.wb2(6/7!yY2/x1$jk1.\
uv1.zv1#1#C.zk1.Xe2(6/l4!gk2/0!hk2/0!ik2/0!jk2/2#0/
Function.IsPeriodicPt.comp 1 k3$k2.Z1.i1!W2!j3(4/
Function.IsPeriodicPt.iterate 1 j5$k2.M.T!n1!i5(4/
Function.IsPeriodicPt.iterate_mod_apply 2 m5!l5/T!f6/
Function.IsPeriodicPt.minimalPeriod_dvd 1 e4$wp1.j2#2!d4(3/
Function.LeftInverse.comp 1 r2!k2/
Function.LeftInverse.eq_rightInverse 2 u3$rb7.M.w1#3!n3(4/Y3!s6/
Function.LeftInverse.filter_map 1 X4!w3/
Function.LeftInverse.image_image 1 c4!~3/
Function.LeftInverse.mem_preimage_iff 1 o3$i5.Z1.n1.j1!r2!n3(5/
Function.LeftInverse.preimage_preimage 1 c4!~3/
Function.Periodic.comp 1 j3$a5,d3F#2#0(3/
Function.Periodic.nsmul 5 d5$r3.m2!~4(2/o4$rg4#9#5#6#2(4/b1$a5,wAF#4.y7(3/N$a5,oBF#1#0(3/7$r3.y6!\
vB(2/
Function.Surjective.addGroup._proof_1 1 fE#6/
Function.Surjective.addGroupWithOne._proof_1 1 XB!wA/
Function.Surjective.addMonoid._proof_1 1 h9#3/
Function.Surjective.addMonoid._proof_2 1 vB!nB/
Function.Surjective.addMonoidWithOne._proof_1 1 WB#3/
Function.Surjective.iInf_congr 1 Z9$vb7.v5.l1.Y1$wWC#7.v8.l1.Y1#0(5(4/
Function.Surjective.iSup_comp 1 q4$j1$Zc1$co3$ab2#2(1#2#2|$jv4#3#2#0(3#3#6|$ox7$vA#6(1#5#4$yZ2#6#\
3(2#2#1#0(7^^^^^^^/
Function.Surjective.iSup_congr 1 x9$j1$Zc1$co3$ab2#2(1#2#4|#2#5|#4#4|$jv4#5#4#0(3#6$K#8#3#2#0(1(1\
#4#0(1(3|$qx7$vA#8(1#7#6$yZ2#8#5(2#4#3#2#1#0(9^^^^^^^^^/
Function.Surjective.module._proof_1 1 dN$h7#D.aH$d3#D#D#D,rME.eL.gL(6$in6#E#D.r9.y9#7.sG.vG(7(4/
Function.Surjective.monoid._proof_1 1 k9#3/
Function.Surjective.monoid._proof_2 1 YC!wB/
Function.Surjective.mulAction._proof_1 1 _4$kv4#A#9#5#4#0(5/
Function.Surjective.mulAction._proof_2 2 w3$kv4#8#7#3#2#0(5/e3$r3.a3!x6(2/
Function.Surjective.subNegMonoid._proof_2 1 _A#4/
Function.Surjective.subNegMonoid._proof_3 1 bH!zG/
Function.Surjective.subNegMonoid._proof_4 1 qB!jB/
Function.extend_add 1 Y9!i8/
Function.extend_apply' 1 z3!q3/
Function.extend_injective 2 a4$bv4#A#9#8#7#6#4#5#1(8/4$bv4#A#9#8#7#6#3#5#1(8/
Function.extend_smul 2 s8!W8/f4$xb7#6$d_7#8#6#6.n5#4$xxB#6.z3.W4.z3#3$~l4#A,y3H$hS,z3H,z3H;i8H#0(\
4(3(1^.u5(5(6.g5$htB#6#6.p5.z3.W4.z3#3$~l4#A,y3H$hS,z3H,z3H;i8H#0(4(3(1^.u5(7(4/
Function.forall_update_iff 2 p7#0/G$i3.t3.f5!y7(3/
Function.invFunOn_injOn_image 1 wB!pB/
Function.invFun_eq 2 j5$_c4.h2.x4#0#5.c5.i5(6/F!q5/
Function.isPeriodicPt_of_mem_periodicPts_of_isPeriodicPt_iterate 1 X7&rd5#6.~3#3!_6(4/
Function.iterate_add._f 1 W7!~6/
Function.iterate_fixed 1 q3#0/
Function.iterate_id 1 y3!r3/
Function.iterate_invariant._f 1 m4!f4/
Function.iterate_mul._f 1 _5$ay7#6.l1#1(3/
Function.le_of_lt_minimalPeriod_of_iterate_eq 3 q3&xZ3#3#4.b2#0$dI#4#3(2(5/_1$fl2#4.q1#2(3/u3&Zh1\
#3#4#0(3/
Function.mem_mulSupport 1 V$j1$YA$_l1#0(1#2#2|#3$by7#4$dN#3(1$pm1#3#2(2#1#0(5^^^^^/
Function.minimalPeriod_eq_minimalPeriod_iff 1 X4$Y1.x1$r1.w1.O(2$pH.O.w1(2$rZ9.G.N(2(4/
Function.minimalPeriod_iterate_eq_div_gcd' 1 ~1$cy7#4#3#2#0(4/
Function.minimalPeriod_pos_iff_mem_periodicPts 2 n5$ml3.~3#3#4#2#1#0(6/g2$kA.k1!t7(2/
Function.minimalPeriod_pos_of_mem_periodicPts 2 _5$mo1.i4#3#4#2#1#0(6/x1!v7/
Function.mulSupport_comp_eq_preimage 1 Y1$j1$q4$YA$_l1#0(1#2#2|#4#4|$ly7#5#4$dN#3(1$pm1#3#2(2#1#0\
(6^^^^^^/
Function.mulSupport_comp_subset 1 n4$j1$YA$WF$_l1#1(1$qr9#1(1#3#3|$hO#3#0$cD#4%1$ei5#4#2(2(3(1$qN\
#3%1$wf2#3#1(2(3(3#6#6|$my7#7$dN#6(1$fQ#5(1$pm1#6#4(2$_bC#5#3(2#2#1#0(8^^^^^^^^/
Function.mulSupport_eq_empty_iff 1 d9$j1$YA$_l1#0(1#2#2|$ny7#3$dN#2(1$pm1#2#1(2#0(4^^^^/
Function.mulSupport_one 1 v1$j1$YA$_l1#0(1$qy7#2$dN#1(1$pm1#1#0(2(3^^^/
Function.mulSupport_subset_iff 1 V$j1$YA$_l1#0(1#2#2|$I#3(1$oy7#4$dN#3(1$pm1#3#2(2#1#0(5^^^^^/
Function.mulSupport_subset_iff' 1 k2$j1$YA$_l1#0(1#2#2|$I#3(1$py7#4$dN#3(1$pm1#3#2(2#1#0(5^^^^^/
Function.support_binop_subset 1 b6!y5/
Function.support_const 1 j4$nT.o1.s1$k2.o1.u2$afB#5#4#3.l1#0(5#1(4!c4(4/
Function.support_eq_empty_iff 3 y8$wV.t3.t3,q6H^$XY4#4#0(2(3/9$i3.b4.r6!_8(3/1$i5.t1.b4.k1!r4!d9(\
5/
Function.support_mul_subset_left 2 p4$bn3#6#5.u3#0.w3(5/8!p4/
Function.support_mul_subset_right 2 g4$_e6#6#5.u3.w3#0(5/8!g4/
Function.support_prodMk 1 k8$j_9#7#6#5#4.n2.X1(6/
Function.surjective_comp_right_iff_injective 2 nC$zeC.YB.aB#4#D#9#8(6/b3$om3#D.yD._D#9#8!XF(6/
Function.update_apply 1 b6#0/
Function.update_comm 3 Y6#1/~4#3/r2#0/
GaloisCoinsertion.liftOrderBot._proof_1 1 Y4$rZ3#7#8.c1#3#5#6#1.w1!Y2(9/
GaloisCoinsertion.liftSemilatticeSup._proof_2 1 zA$rZ3#7#8.c1.o1#5#6#2.W2!Z5(9/
GaloisCoinsertion.liftSemilatticeSup._proof_3 1 zA$rZ3#7#8.c1.o1#5#6#2.W2!Z5(9/
GaloisCoinsertion.liftSemilatticeSup._proof_4 1 cF$rZ3#8#9.d1.YB#6#7#3.kB!_D(9/
GaloisConnection.compl 2 u9!n9/1$i5._4.w5.Z5!v9$mfC#7.i5.X5#1(4(5/
GaloisConnection.l_ciSup 1 v7!o7/
GaloisConnection.l_csSup' 1 y6$sB#8.a3.W4!r6(4/
GaloisConnection.l_limsup_le 2 zB$zaB#D#B#8.eB.aB(5/0!zB/
GaloisConnection.l_sSup 3 l5$Xz7#7#6#7#5#4#3#2#1.e4(9/Z1$Wz7#8#7.l2#6#5#4#3#2.z3(9/C!t6/
GaloisConnection.l_sup 1 q5$bq5#8#7#2#6#5(5/
GaloisConnection.lowerBounds_u_image 1 j8$YkA#A#9#6#3#0(5/
GaloisConnection.u_inf 1 q5$bq5#8#7#2#6#5(5/
GaloisConnection.u_sInf 3 l5$bz7#7#6#7#5#4#3#2#1.e4(9/Z1$az7#8#7.l2#6#5#4#3#2.z3(9/C!t6/
GaloisInsertion.liftOrderTop._proof_1 1 u3$sZ3#8#7#3.c1#6#5#1.x1!Z2(9/
GaloisInsertion.liftSemilatticeInf._proof_2 1 Z6$sZ3#8#7.m1.c1#6#5#2.~1!s3(9/
GaloisInsertion.liftSemilatticeInf._proof_3 1 Z6$sZ3#8#7.m1.c1#6#5#2.~1!s3(9/
GaloisInsertion.liftSemilatticeInf._proof_4 1 kB$sZ3#9#8.h8.d1#7#6#3.u8!fA(9/
GeneralizedBooleanAlgebra.toGeneralizedCoheytingAlgebra._proof_6 1 a5$ug4#3.Z1#1.i1.i1$xz2#3.Z1#0\
#1(4!X5(7/
GeneralizedBooleanAlgebra.toOrderBot._proof_1 1 v4$aa6#2.X2.b2.k2#0$nZ1#2.M#0#0(4(6/
GeneralizedHeytingAlgebra.toDistribLattice._proof_5 2 z7$k2.d6.i7!s7!y7(4/1$k2.d4.x4!b5!_7(4/
Group.covariant_iff_contravariant 1 q7$q4#0#1$S||$tZ3#1(1$~k6$jH#2(1#1$cW3#2#0(2(3^^^/
Group.toCancelMonoid._proof_1 1 b5$j1$nc1#0(1#1#2#3$K#4#4$n5#5#5#5$a7#5$nt2#5$cR#5$oc1#5#4(2(2(2(\
2#3#0(6^#1(1#4$n5#5#5#5$a7#5$nt2#5$cR#5$oc1#5#4(2(2(2(2#3#0(6^#0(1(3$Xl6$uC#5(1$cc1#5#4(2#3#2#1#0\
(6^^^^^^/
Group.toCancelMonoid._proof_2 1 e5$j1$nc1#0(1#1#2#3$K#4#4$n5#5#5#5$a7#5$nt2#5$cR#5$oc1#5#4(2(2(2(\
2#0#3(6^#1(1#4$n5#5#5#5$a7#5$nt2#5$cR#5$oc1#5#4(2(2(2(2#0#3(6^#0(1(3$Yl6$uC#5(1$cc1#5#4(2#3#2#1#0\
(6^^^^^^/
Group.toDivisionMonoid._proof_1 1 S$j1$nc1#0(1#1$hl6$uC#2(1$cc1#2#1(2#0(3^^^/
Group.toDivisionMonoid._proof_2 1 c6$j1$nc1#0(1#1#2$il6$uC#3(1$cc1#3#2(2#1#0(4^^^^/
GroupWithZero.toMulDivCancelClass 1 z7$blC#4#3#1#0#2(5/
HasDerivAt.const_mul 2 g9$Y1.w8.r8!b9#0(4/1$x1.x6.j7!X8!h9(4/
HasDerivAt.fun_div 3 _F$yt3#C#B#9.oC.u7#6#4#A.hD#2(A/O$yt3#C#B#9.oC.u7#5#3#A.hD#1(A/2$x1.jD.~D!pE\
!vG(4/
HasDerivAt.inv 2 oD$yt3#9#8#6.fA.t5#3#2#7.YB#1(A/2$x1.aB.sB!gC!qD(4/
HasDerivAt.log 2 i6!h6/V$l_7$0.7$0$W7$Wh1$0$0$~9.g4$Wm1$0$~9(2(5#4#2#3.X5#1(A/
HasDerivAt.mul 3 wB$fw4#B#A#8.l8.k5#5#3#9.e9#1(A/O$fw4#B#A#8.l8.k5#4#2#9.e9#0(A/1$x1.g9.y9!mA!qC(\
4/
HasDerivAt.mul_const 2 f9$Y1.v8.q8!a9#1(4/2$x1.x6.j7!X8!h9(4/
HasDerivAt.smul_const 2 qJ$m_7#F#E#9.dH.tH#3#2#A.cF#1(A/2$x1.eF.vE!dG!sJ(4/
HasDerivAt.sqrt 1 vB&he5$G$0$P.w4(3#3(2/
HasDerivAtFilter.add 1 XG!WG/
HasDerivAtFilter.comp_hasFDerivAtFilter 1 Zk1$Wh8#C.ei1#H#C.tM.sj1.qi1.sj1!yU(9/
HasDerivAtFilter.congr_of_eventuallyEq 1 u5$Y1.j4.n4!p5#1(4/
HasDerivAtFilter.const_smul 1 xI!wI/
HasDerivAtFilter.fun_sum 1 g4$zt3#A#9#8#7#6(5/
HasDerivAtFilter.neg 1 pD!oD/
HasDerivAtFilter.scomp 1 pM$Xh8#G.hE#I#C.vI.wL.kJ.zK#8(9/
HasDerivWithinAt.const_mul 2 yM$jL#6$yi1#6#6#6$bm3#6$so3#6.YM(2(2$cD#6%0$iD#6$vo3#6.YM(2(2(3.u5(6\
.u5$dm6#6.YM.u5(3(4/4$iw4#A#9#6.e3.z3.a4!n4.f5.k6!pJ.u5.y7!zM#7#7$_X1,vBE#7(2#8#8$_X1#A#8(2(J/
HasDerivWithinAt.fun_div 17 lV!cV/t8&e1#9#8.cC(3/x1&f1#9#8#4.YB(4/a6!dm1/V&f1#9#8.bB#3(4/v3!Xr1/i\
1$bS/s3!bw1/t1&f1#9#8#4.ZX1(4/f3&g1#9#8.bB.sH#3(5/d2&h1#9#8.fb1.rm1(4/M!_X2/e2!la2/I$ol2#9.Y7(2/r\
4!eb2/WF&d1#9#8#4.YB.bB#3(6/4$hw4#D#C#9.c7.~7.c8!p8.j9.dF!nV.cC.xH!xu2#A#A$_X1$xn2#D(1#A(2#B#B$_X\
1#D#B(2(J/
HasDerivWithinAt.inv 2 eM$ft1$S,oGC,uGC$hw4#E#D#C#B#A#9#8#7#6#5#4#3#2#1#1$_X1$xn2#E(1#1(2#0#0$_X1\
#E#0(2(J(4/aR&ox4#6#5.x9#2.eB$cQ#6.W8.s8.w9(4(6/
HasDerivWithinAt.liminf_right_slope_norm_le 2 l6$vF/s8&kD#7#2#1(3/
HasDerivWithinAt.limsup_norm_slope_le 3 fD$xw4$0.w7$4!bD#3.WC#1(7/dO$x1.jW1.mW1!zW1!mb1(4/W7$poC$\
0#E$z6.cR#C.mR.zR(7/
HasDerivWithinAt.limsup_slope_le' 1 t7$xw4$0.y3$4!o7#3#6#0(7/
HasDerivWithinAt.mul 3 cQ!bQ/y1!YS/8!hS/
HasDerivWithinAt.mul_const 2 yM$jL#6$yi1#6#6#6$bm3#6$so3#6.YM(2(2.u5$cD#6%0$iD#6$vo3#6.YM(2(2(3(6\
.u5$fi4#6.YM.u5(3(4/4$iw4#A#9#6.e3.z3.a4!n4.f5.k6!pJ.u5.y7!zM#7#7$_X1,vBE#7(2#8#8$_X1#A#8(2(J/
HasDerivWithinAt.scomp_hasDerivAt 1 ~G$_vC#C#I.xD.zD.hC#7#6$az6#I#C.fC.xD#6#D!tG(7!zG(9/
HasDerivWithinAt.smul 2 eX1!dX1/j2!rZ1/
HasFDerivAt.const_mul 2 qB$~eA#6.q8(2/v3$WfA#C#6.w6.q8.~6(5/
HasFDerivAt.hasFDerivAt_norm_smul 11 tC$jb3#7#6#5(3/mF$jb3#9#8#7(3/al1$iY1$0#A$z6.of2#8.xf2#0(7/o\
7&tD.Wm2.qJ!wn2(3/4&rp5.qJ.fk2.Yg2.pk2.zN!Xp2!jh2!bl2(8/pE$_b1$0$S.rx2(3/k7$qx2.rY3.rY3.dc3(3/K$Z\
n1.cw2#C.fw2.uw2.c~2.wZ3!wf3#0(8/I&P.e~2.iY3!zf3(3/l5&sp5#7.mx2.cy2.YW3.o~2!vl3$_5$0.WP#7#6(4(7/d\
7$h7#9$m3$0#9#9$t3$0#9$ta2$0#9$dh1$0$wN$0.vl2(2(2$lY2$0#9$wN$0.vl2(2$Xp1$0#9$wN$0.vl2(2.kO.yM(5(4\
(4(3,YW3D$m3$0#9#9$t3$0#9$ta2$0#9$dh1$0$wN$0.vl2(2(2$lY2$0#9$wN$0.vl2(2$Xp1$0#9$wN$0.vl2(2.kO.yM(\
5(4(4(3#4#5(6(6#5$uz2$0#9.WP$Xp1$0#9$wN$0.vl2(2.kO.yM(5#4#3#5(7(4/
HasFDerivAt.hasLineDerivAt 1 ZB$x1.x8.g8!_9!YB(4/
HasFDerivAt.le_of_lip' 6 x9$vF/y1$jn1$0$x2$e1$wT(4/w4&jn7#1#4#0#3(4/sA$_aB#E#E.dQ.vP.aP(5/0!gR/oc\
1&wm9.t_1#4.yz1.t~1#7.tz1#1!cX2!Y~1(9/
HasFDerivAt.le_of_lipschitz 1 h8$ij8#B#8.l7.s7#1#5.p6#0(8/
HasFDerivAt.mul' 1 WM$~s2#F#9.bF#E.zF(5/
HasFDerivAt.mul_const' 1 YF$~s2#C#6.Y8#B.~6(5/
HasFDerivAt.norm_sq 3 XC$tA$0$W7(2/Y3$tA$0$W7(2/i1$kw3$0$W7.y5(3/
HasFDerivAt.pow'._f 3 ui1&i1$d1$1$1$1.jK.qg1#0(6.jY1!ti1!li1(4/w9&i1$d1$1$1$1.jK.qg1#0(6.pl1!ti1!\
ns1(4/yG$bg4.xz1.nb2#8.ay1(4/
HasFDerivAt.unique 2 rH$c6.xG.rE!oH#1(4/O$c6.aI.vH!hI#0(4/
HasFDerivAtFilter.fun_sum 1 ss1$o_7#D#C#B.q6#9#8.d7#6.z7.z9#5!rs1(C/
HasFDerivAtFilter.tendsto_nhds 2 tX1$Y1.bQ.jP!tQ!sX1(4/p9!gh1/
HasFDerivWithinAt.hasFDerivAt 2 m8$x1.l6.v4!d7!l8(4/0$x1.v4.e5!Y6!m8(4/
HasFDerivWithinAt.hasLineDerivWithinAt 1 mR$r_7#F#E#A#9#8(5/
HasFDerivWithinAt.lim 2 WJ$~vC#O#7#L#A#6#9.qE!zI#1(9/Wn1!Wa2/
HasFDerivWithinAt.mono_of_mem_nhdsWithin 1 y6$boC#E#B#4#2#3#0(6/
HasFDerivWithinAt.mul' 1 cM$~s2#G#9.hF#F.ZG(5/
HasFDerivWithinAt.pow'._f 3 hj1&i1$d1$1$1$1.nK.dh1#0(6.qY1!gj1!Yj1(4/XA&i1$d1$1$1$1.nK.dh1#0(6.fm\
1!gj1!ht1(4/eH$bg4.v_1.mc2#9.Wz1(4/
HasSolidNorm.continuousInf 4 bR&gy1$W9#6.pC$Y3#6%0$u3#6$iM#6$kJ#6$lJ#6$rL#6$~_1#6.oC(2(2(2(2(2(2(\
3(3.tC.xC!cQ!YQ!nQ(6/0$_J$0$0,qKH^.u6.X7.yC!bR(6/1$_J.qK.qK$S^.YC.Y7.zC!dR(6/Y1$gt2$0$W7(2/
HasStrictDerivAt.fun_div 17 fU!WU/t8&e1#9#8.WC(3/x1&f1#9#8#4.yA(4/a6!Xl1/V&f1#9#8.~A#3(4/v3!xp1/i\
1$bS/s3!~u1/t1&f1#9#8#4.zV(4/f3&g1#9#8.~A.tG#3(5/d2&h1#9#8.Za1.ll1(4/M!uW2/e2!fZ2/I$ol2#9.y6(2/r4\
!Ya2/WF&d1#9#8#4.yA.~A#3(6/3$v_7#C#B#9.W7.v7.W8!j8.d9.wE!hU.WC.yG!rt2#A#A$_X1#C#A(2(G/
HasStrictDerivAt.mul 3 ~P!_P/y1!xR/8!aS/
HasStrictDerivAt.mul_const 2 lM$jL#6$yi1#6#6#6$bm3#6$so3#6.rL(2(2.q5$cD#6%0$iD#6$vo3#6.rL(2(2(3(6\
.q5$fi4#6.rL.q5(3(4/3$w_7#9#8#6.a3.v3.W4!j4.b5.f6!cJ.q5.t7!mM#7#7$_X1#9#7(2(G/
HasStrictFDerivAt.inner 1 nH$s~B#F#E#D#C#B#A(6/
HasStrictFDerivAt.mul' 1 WM$~s2#F#A.bF#E.zF(5/
HasStrictFDerivAt.pow'._f 3 ui1&i1$d1$1$1$1.jK.qg1#0(6.jY1!ti1!li1(4/w9&i1$d1$1$1$1.jK.qg1#0(6.pl\
1!ti1!ns1(4/sG$bg4#2#1#0,Zd2D(4/
HasSum.hasSum_compl_iff 3 bF$eW6#A#8#4#3(4/o1$x1.eG.iG!qG#1(4/3$Y1.y5.q6!k7!xG(4/
HasSum.mul_eq 1 s6$cz4#E#D#B#A(4/
HasSum.of_nat_of_neg_add_one 5 h6!g6/e6!pC/w4$_Y6$1$2.d1#0(4/m1$id4$1(1/v3$_Y6$1$2$gX1#0(4/
HasSum.sigma 1 kb1$cjB.jY1#N.ra1#B#0(5/
HasSum.tsum_fiberwise 1 j2$hm1#B#7(2/
Homeomorph.image_interior 1 u6!n6/
Homeomorph.isClosed_image 1 t5!m5/
Homeomorph.isOpen_image 1 t5!m5/
Homeomorph.neg._proof_1 1 U$pn4#3#2.M#0(4/
Homeomorph.neg._proof_2 1 U$pn4#3#2.M#0(4/
Homeomorph.piUnique._proof_2 1 u4$qd7#4#3#2#0(4/
Homeomorph.smul._proof_1 1 f2$bz6#5#6#4.~1#1#0(6/
Homeomorph.subRight._proof_2 1 q1$jwB#4#2.V!g1#0(5/
Homeomorph.sumPiEquivProdPi._proof_2 2 r4$pwB.Y1.f1.t1.~1(4/k1$XxB.Y1.f1.t1.~1(4/
Icc_subset_segment 6 mT&rt2#A#9#8#7#6#5#0(7/1&dX4#A#9#8#7.hV#5#4$cG#A$fZ1#A.cH(2.aI(3$cQ#A.cH.YI.\
aI(4#1$Y1$e5#A.vQ$Y3#A%0$u3#A$a6#A.cg1(2(2(3$cG#A$jO#A.sX1(2.aI(3(4$e5#A.vQ$Y3#A%0$u3#A$a6#A.cg1(\
2(2(3.aI(4$gk1#A.xN.h6.mO.aI(5&rt2#A#9#8#7#6#5#0(7(4(B/P&dX4#A#9#8#7.kV#4#6$cG#A$fZ1#A.cH(2.aI(3$\
cQ#A.cH.jL.aI(4#2$Y1$e5#A.vQ$Y3#A%0$u3#A$a6#A.cg1(2(2(3$cG#A$jO#A.sX1(2.aI(3(4$e5#A.vQ$Y3#A%0$u3#\
A$a6#A.cg1(2(2(3.aI(4$gk1#A.xN.h6.mO.aI(5&rt2#A#9#8#7#6#5#0(7(4(B/f4&eX4#A#9#8#7.bI#5#4$cG#A$fZ1#\
A.cH(2.aI(3.lL#6$cQ#A.cH.YI.aI(4$cQ#A.cH.jL.aI(4$Xr1#A.xN.aI!iY1(4(D/oG&gX4#A#9#8#7#5#4#6(7/5&fX4\
#A#9#8#7.Xc1.bI#6.dd1.lL#5.gN.jN.Xf1#4!_c1!ue1!zZ1!ya1!tf1!gp1(K/
Ici_mem_nhds 1 W3$ZC$yg2#0(1$Wt2#1(1$aq3#2#1$_R#2$dw1#2$dY2#2$_x1#2$x~1#2#0(2(2(2(2(2(3#3#4$pe2#5\
$cg2#5$_R#5$dw1#5$dY2#5$_x1#5$x~1#5#3(2(2(2(2(2(2#1#0(4$pW8$tS#6(1$vm2#6#5(2$vv2#6#4(2$_d4#6#5$_R\
#6$Yt2#6#4(2(2#3(4#2#1#0(7^^^^^^^/
Ideal.IsMaximal.isPrime 4 eO$_~7#C.gC.iN.yN#8(5/wE$mg2#I.yW1#D.ya1#3(5/y6$Xu3#I.yW1#G.sg1.kc1!zh1\
!~j1(7/1!Xk1/
Ideal.IsMaximal.ne_top 1 y3$a~7#3#2#1#0(4/
Ideal.IsPrime.mul_le 2 oD$c~7#9.p6#5;gDE#4#1#0(7/w6!iK/
Ideal.IsPrime.multiset_prod_le 2 dA$l~B.U(1/W8$b~7#9#8#1#0#6#5(6/
Ideal.IsTwoSided.instHMul 2 hG$vn2#B#A#3#2#5(5/V$Xu3#B#A.Y8.qF.tF#1#0(7/
Ideal.Quotient.algebra._proof_3 1 hA$za1#8.o2.w5._4.X6.a8#0(7/
Ideal.Quotient.algebraQuotientOfLEComap._proof_1 2 YJ$ex2#D#F.fB.iB(4/e2$x1.kK.nK!dL#0(4/
Ideal.Quotient.eq_zero_iff_dvd 2 s6$ZiB#3.I.c1#0!w1(5/v1!f8/
Ideal.Quotient.exists_inv 2 vb1$fd4#D.wL#3.aW1.hW1#0(6/4$Y1$yQ#D.uK.fV#B$vy1#D#D#D$nz2#D$ax2#D$Zi\
4#D$po3#D.tS(2(2(2(2.hW1.aW1(6(5$yQ#D.uK.fV#B$vy1#D#D#D$nz2#D$ax2#D$Zi4#D$po3#D.tS(2(2(2(2.aW1.hW\
1(6(5$juC#D$po3#D.tS(2.uK#B.oT!jZ1.hW1.aW1(8!yb1(4/
Ideal.Quotient.factor_comp 1 WB$iV.v6.o9.b8$ln2#A.v6.W7.f7.m9.Z8!sA#0(8(4/
Ideal.Quotient.factor_comp_apply 3 lC$ln2.g5.p3.o5.g4.s7.f7!iC#0(8/8!lC/0!uC/
Ideal.Quotient.factor_comp_mk 2 jA!cA/0!jA/
Ideal.Quotient.factor_eq 1 d7$iV,c4F.d3.a3$dcA#3.Y1.Y1.R.j1.j1.Z3.k2.a3;w6F(A(4/
Ideal.Quotient.field._proof_12 1 ~2$k~7#5#4#3#2#1#0(6/
Ideal.Quotient.field._proof_5 1 q1$l~7#3.W1#1#0(4/
Ideal.Quotient.lift._proof_2 1 W7$Wu3#B#A#9(3/
Ideal.Quotient.lift._proof_3 1 y4.d6/
Ideal.Quotient.lift._proof_4 1 w4.y5/
Ideal.Quotient.ringCon._proof_1 4 o5$Wu3#9#8#7(3/a3!s8/R!o9/I!bA/
Ideal.Quotient.ringCon._proof_2 1 k1$vs1#2.I.j1(3/
Ideal.absNorm_dvd_norm_of_mem 2 rC$oa5$2$dB.t4.Z8!qC(5/1$x1.s6.n6!l7!sC(4/
Ideal.absNorm_eq_one_iff 1 x6!q6/
Ideal.absNorm_eq_zero_iff 7 Y7!X7/f7!hE/y7$Y1.pL.sL!aM#0(4/2$al2.yG!hM(2/0&pW6.yG.nE!qH!iM(4/0$x1\
.pE._E!dF!jM(4/1$Y1.rA.aA!_A!lM(4/
Ideal.absNorm_mem 2 gA!fA/z3!XE/
Ideal.absNorm_span_singleton 4 dL$Y1$K.bC.lD.rJ(3$K#6#1._K(3$gW8#6.aC#1(3#0(4/p3$zoA$2#6.sA.w4.jA\
.qA.bG.ZH(8/M$gt3#6#5!nP(3/_p1$kr1.eX1.pW1$2.mX1.qX1.ni1.uV!kj2(8/
Ideal.absNorm_top 1 l7$Y1.t2$K.Q.j2.j2(3$n~7#3#2#1#0.j2(5$xA.Q.j2(2(4/
Ideal.add_eq_one_iff 2 tE!mE/0!tE/
Ideal.basisSpanSingleton._proof_2 1 r2$krA#5#3(2/
Ideal.basisSpanSingleton._proof_5 1 O$xs5#1#0(2/
Ideal.basisSpanSingleton._proof_8 1 ZC$pqA#5#4#4.i4.j4.z4.p5.Z5.qA!f5(A/
Ideal.bot_isMaximal 3 W6$qrA#2#2.X2.h2.k2.j5(6/w4$kA.d6!sA(2/1$k2.a6.e6.a8.xA!W6(5/
Ideal.comap._proof_3 5 y9$riC#C#B#A,o8E.j6#7;p9E#6#3#2(A/8!z9/e1!hB/E!wB/2$q~7#B#8#4.m6.o6!mB!~B(\
7/
Ideal.comap._proof_5 1 h6!Z6/
Ideal.comap._proof_6 2 f9!X9/L!y9/
Ideal.comap_lt_comap_of_root_mem_sdiff 1 tL$xd6.nF.zF.~G.zG!kK$umC#G.nF.gL.~G.zG.aL#1#0(8(6/
Ideal.comap_map_of_surjective 1 bR!_Q/
Ideal.comap_ne_bot_of_root_mem 1 kH#1!iH(1/
Ideal.count_associates_factors_eq 7 h8$xp3._5.w6#4!g8(4/dC!oK/A$c6.WF.gF$ik3.s8.jE.pC#6(4!zK(4/0$\
bu3#9.q8.pC#6!_K(5/x3$Y1.~N.ZO$XH._N.YO!mO(3!wO(4/2$x1.pM.wL$XH.oM.vL!YN(3!zO(4/0$x1.wL.sL$XH.vL.\
rL!fM(3!_O(4/
Ideal.dvdNotUnit_iff_lt 1 WH$sB.y8$YY1.y8.y8.y8$lz2.y8$uv8.y8,jHF(2(2#7$e2.y8%1$c_1.y8$yv8.y8,jHF\
(2(2(3(6#7$sv8.y8,jHF#7(3(4/
Ideal.dvd_iff_le 3 e8$nc4.~4.s5.Z6#2!d8(5/WH$pf4.vG.pI.mI.pH.bH!mO!eP.nI(8/aI$sB.sX1$YY1.sX1.sX1.\
sX1.ze1.wY1$YY1.sX1.sX1.sX1.ze1.bf1._X1(6(6._X1$alC.sX1.ge1.wY1#3._X1(5(4/
Ideal.dvd_span_singleton 1 l4$hW8#4.Q#1#0(4/
Ideal.eq_bot_or_top 3 X7!W7/p9#0/a1$Y1.m1.d2!y2!vH(4/
Ideal.eq_top_iff_one 1 q6!h6/
Ideal.eq_top_of_unit_mem 2 s7$tw4#8#7#6#1.s6$tw4#8#7#6#4#5#3(6(6/Z3!pA/
Ideal.exists_coeff_mem_comap_sdiff_comap_of_root_mem_sdiff 2 vf1&d_6#G#F#D.ne1.uY1!uf1!ef1(7/cs1$\
x1$r1.qt2.zd2(2._d2$rYC.qt2.zd2!~~2(3$i3.qt2.zd2!u_2(3(4/
Ideal.exists_coeff_ne_zero_mem_comap_of_non_zero_divisor_root_mem 4 sU&cg7#G#F.wS._S#5.kR#4!~T!dT\
(9/Q$p4.~U#3(2/lB&dg7#C#B.gg1.tF.ue1#8#0!zg1!zf1(9/l8$p4.cp1#1(2/
Ideal.exists_coeff_ne_zero_mem_comap_of_root_mem 1 h6$my3#A$fX7#A$na6#A.Z5(2(2.b5!c6#1#5#0(7/
Ideal.finite_factors 1 cH$x1.j3.d3!c4!bH(4/
Ideal.finprod_count 3 eI!dI/h6!pO/s3&k_2.zF.iD!gS(3/
Ideal.finprod_heightOneSpectrum_factorization 4 o4!n4/oF$x1.~I.WI!gJ!aK(4/0$Zy4.sC.zC!oI#1!bK(5/K\
$x1.W5.g3!m5!wK(4/
Ideal.finprod_not_dvd 3 wM$ly4#8#7#6#5(4/cB$ly4#D#C#B#3(4/o7$h7._a1.ad1.Yd1$Z~7#F.za1.ad1.Yd1$hb8\
#F#E#D#5(4$e~7#F.za1.Yd1$av1#F#E#C(3(4$bu3#F.ya1.Yd1.ad1#0(5(7(4/
Ideal.finrank_eq_finrank 1 pP$iz9#H.fH#E(3/
Ideal.hasFiniteMulSupport 1 cG!~F/
Ideal.instIsTwoSidedBot 1 g7$kW8#4#3.p2(3/
Ideal.instIsTwoSidedComap 2 d6$y~7#C#B#A#9#8#7#6#5#4.c4(A/0!d6/
Ideal.instNontrivial 1 Z7$hqA#2#2#1,y1E,W2E#0(6/
Ideal.instStrongNormalizedGCDMonoid._proof_6 1 t4!k4/
Ideal.instStrongNormalizedGCDMonoid._proof_7 1 t4!k4/
Ideal.isCancelMulZero 2 m7$un5.I.w1.s3.Y4.t5(5/S$vi6.w1.I.r3.X4(4/
Ideal.isCompactElement_top 1 W3$x1$upA#1#1#0.H.L.W1(6$Zb8$spA#1#1#0.H.L(5.M.W1(3$ZqA#1#1#0.H.L.W1\
(6$wu8#1#1#0.H.L$Wv8#1#0(2(6(4/
Ideal.isCoprime_biInf 1 qA$Y1.x3$uG.Y2$eo8.Y2$idA.Y2$lW8.Y2$bqA#6#4#6.X2.g2(5(2(2#3.w3(4.u4(3$w~7\
#6#4#3.w3(4!pA(4/
Ideal.isCoprime_iff_codisjoint 7 XL$wgC.rE.XF#6#5.oK!wK(6/E$xgC.rE.XF#6#5.aL!fL(6/i4$Z_4#8#8.qE.q\
F.tF.nM!mP.uG(8/2$Y1.bH.vG!lH!~P(4/j5$ns5#4#3#4.e2.sR#2(6/9$ns5#4#3#4.e2.sR#1(6/0$aw1.f2.xR.dS#2.\
fS#1!kV!uV(8/
Ideal.isCoprime_iff_exists 1 q8!j8/
Ideal.isCoprime_iff_sup_eq 1 j6!c6/
Ideal.isMaximal_of_isIntegral_of_isMaximal_under 1 _B$f~7#6.j2#2#1(4/
Ideal.isPrime_bot 4 i5$XiB#4#4#3.X3.a3.X4(6/0!i5/a1$Z_4#4#4#3.X3.a3.p5#0.X4(8/l4$Xe9#6.bA.r8#3#2#\
1!XB(7/
Ideal.isPrime_of_maximally_disjoint 9 wG$c6$yW7.tB,sW1E,YX1E$vmA#9(1.XD(5.eG!uG#2(4/pN!je1/qS!Yb2\
/fU!iZ3/a1!na3/Q!ib3/X4!kf3/q3!Zj3/Q!_j3/
Ideal.isUnit_iff 1 e6$hwC.~2.e5.n5#1!d6(5/
Ideal.map_le_comap_of_inv_on 2 ZJ$Y1.iF.aH!uH!YJ(4/0!ZJ/
Ideal.map_pi 2 ZI$xqA#A#A.x4.z4.~3.~3.d5.j5.q5.x5.u4(B/Y8!aP/
Ideal.map_span 3 yH$x1.~G.vF!oH!xH(4/1$Y1.uC.tE!bF!zH(4/0$Y1.kD.uC!WE!_H(4/
Ideal.mem_jacobson_bot 2 eP&Xc9#6#5#1#4#2!ZP(6/cW1&Yc9#6#5#4#2#1#0(6/
Ideal.mem_jacobson_iff 1 go2$u_B#F.yl2.jm2.sY2#4#2(6/
Ideal.mem_quotient_iff_mem 2 h7$z~7#6#5#4#3#2#0(6/j1$lh6.z1.s5#3#4#1(5/
Ideal.mem_quotient_iff_mem_sup 1 v7$sw4#5.d1.m2.W1.m1.u2._2.W3!j5#0(A/
Ideal.mem_sInf 1 y6$sZ6.y5.b6.j6.j6.v6^#0(5/
Ideal.mem_span_singleton_sup 1 w9$seB#4#4#3.R.V#2.a2#0(8/
Ideal.mk_ker 3 Y9$sw4#4.k3.z3.q2.x3.a4.k4.k5!f4#0(A/z1$XaB.k3.k3.x3.f5.i5.Z8(6/e1!YC/
Ideal.mul_eq_inf_of_coprime 1 wQ$mg2#D.qI#8#4#2(5/
Ideal.mul_mem_mul_rev 1 t5$rrA#7#6#7#6,t4E#5#4#3#2#1#0(B/
Ideal.natAbs_det_equiv 1 gT$gt3#C#B!fT(3/
Ideal.one_eq_top 2 o5!h5/0!o5/
Ideal.piQuotEquiv._proof_7 1 dF$XW8#9#8#7#6#5#2#1#0(8/
Ideal.prod_eq_iInf_of_pairwise_isCoprime 4 YO#2/y5!YS/4#1!ZU(1/hA!ge1/
Ideal.quotientEquiv._proof_2 4 lA$eu3#9#8#B#A(4/z1$du3#B#A#9#8(4/fC$uw4#B#A#9#8#7#6#3#2(8/Z7!oV/
Ideal.quotientEquiv._proof_3 4 qA$du3#B#A#9#8(4/d7$uw4#B#A#9#8#7#6#3#2(8/j2$eu3#9#8#B#A(4/sB!uV/
Ideal.quotientEquiv._proof_4 1 u6$du3#7#6#5#4(4/
Ideal.quotientEquiv._proof_5 1 a2$eu3#1#0#3#2(4/
Ideal.quotientEquiv._proof_7 2 m6$ZW8#5#4#7#6(4/w5$aW8#9#8#7#6(4/
Ideal.quotientEquivAlg._proof_2 1 eP!~O/
Ideal.quotientEquivAlgOfEq._proof_2 1 p4$dW8#9#8#7#6#5(5/
Ideal.relIsoOfSurjective._proof_4 2 cD$o_2._1.u9.~8.m3!_C(5/K$x1$K._1$xB._1.W8.n8(3.~8(3$K.X8.n8#\
0(3$xg2._1.W8.n8#0(4!wD(4/
Ideal.relIsoOfSurjective._proof_5 2 Z8$eW8#B#A#9#8#7#6#5#4#0(9/W9$fW8#B#A#9#8#7#6#5#4#3#0(A/
Ideal.smul_top_eq_map 2 bk1$osA#7#6.YL.rK.xh1.ak1(6/_I$_pA#F#E.xq1.Wr1.cr1.Xt1.t~1.v~1#1#0(A/
Ideal.span_eq 2 b4$~rA#2#2#1.Q.U#0(6/8!b4/
Ideal.span_one 2 l4!e4/0!l4/
Ideal.span_singleton_abs 2 j4!a4/b1!j5/
Ideal.span_singleton_eq_bot 1 X7$i3.g1.y1!v6(3/
Ideal.span_singleton_eq_span_singleton 2 X9!w8/Q!s9/
Ideal.span_singleton_eq_top 1 k9!d9/
Ideal.span_singleton_generator 1 ~2$wpA#3#3#2.i1.l1#1#0(7/
Ideal.span_singleton_le_iff_mem 1 s3$i3.n1.Y2!k3(3/
Ideal.span_singleton_lt_span_singleton 2 Y9!x8/2!a9/
Ideal.span_singleton_ne_top 1 XA$x1$vE#4,o6E#2(3$s5$_a1$vE#4,o6E#2(3#1(2$Y1$vE#4,o6E#2(3$l7#4#4$K\
#5$n5#5#5#5$a7#5$eL#5,Y9D(2(2#0#3(6,b9D(3^(2$YeC#4,o6E$Wb6#4$jm4#4#3(2(2#2(4!f6(4(4/
Ideal.span_singleton_pow 3 mG!lG/R!hH/x6$srA#7#6#7#6.~8!e9.q9#2#0(9/
Ideal.span_singleton_prime 1 pD$p4._C#0(2/
Ideal.span_zero 1 ~2!s2/
Ideal.sup_iInf_eq_top 2 mC!dC/WD$iW8#D#C#B.wJ.XJ!mP;wOC(7/
Ideal.sup_mul_eq_of_coprime_right 6 zG!yG/X1$x1.fH.nH!xH#2(4/YJ!Xb1/gK$Xu3#O#N#M#7.et1#5!iv1(7/l4\
$mg2#O#N#3#F#B(5/h2$aw1#O.ix1#7#7.g_1#3$_X1#O#7(2!YW2(8/
Ideal.sup_mul_inf 13 tC$gvC.Z2.b3#2#1.q2$~Z3#5.X2.q2#2!iC(5$~Z3#5.X2.q2#1!pC(5(7/0$Y1.h7.l6!u7!tC\
(4/b4$Y1.uD.tE$WU.~C.sE.sD!nF(4!zG(4/0$Y1.WD.uD$ek1.zC.sD.~C!mE(4!_G(4/0$Y1.xC.WD!mD!~G(4/k1!eI/_\
6$Y1.tL.YN$WU.zK.XN.rL!~N(4!jP(4/0$Y1._K.tL$ek1.wK.rL.zK!xM(4!kP(4/0$Y1.tK._K!kL!lP(4/j5$bgC.k4.~\
O.sI#3#2$~Z3#6.i4#3.sI!pU(5$~Z3#6.i4#2.sI!wU(5(7/0$Y1.yP.sP!ZQ!_U(4/d1!XW1/v6!xc1/
Ideal.under_lt_under_of_integral_mem_sdiff 1 WK$jqA#D#D.gB.YF.bF#B.mF$Y1$n3#D.vE.dF$Wr2.vE$fqA#D#\
D.gB.YF.bF(5(2.mF(5$i1#D.mF.xF(3$x~7#D.gB.mF(3#0(4(8/
Ideal.uniqueUnits._proof_1 1 i5$h7.Z1.b2.p2!b5(4/
InfTopHom.instFunLike._proof_1 1 d4$qW8#8#7#6#4.Z4.b4#0(7/
Infinite.exists_subset_card_eq 1 r2&o2.e1#0.Y1!j2!~1(5/
InnerProductSpace.Core.cauchy_schwarz_aux' 7 cJ$wX1#8$0.j4.r4.Z5.bB.c7(7/G$wX1#8$0.j4.r4.Z5.ZB.mA\
(7/7$wX1#8$0.j4.r4.Z5.fA.iA(7/ZC&zm4.rT#0._6.b3.o5.d7!fV(7/2&ym4.uP#0.o5.b3.g8.d7._6!YS!aW1(9/o2&\
xm4.o5._6#0.b3.v5!qY1(6/yL&wm4.v5.d7.gA.b3#0.WC.nJ.jA.gI.nA.eB.o5._6.b8.g8!dX1!wM!gC!~J!tJ!cJ!vY1\
!kH!~O!dW1(P/
InnerProductSpace.Core.inner_add_add_self 1 XJ&sd5#7#5.y4.n3.u3.w4.l3.r3.o2!a6!X6!f5(C/
InnerProductSpace.Core.inner_add_right 1 iB$ma2#8#8.x3.x3.l4.~6.Y7(7/
InnerProductSpace.Core.inner_mul_inner_self_le 8 kK&hd6.kH#3#1(3/5&eg7.u9#1.~8._9!YF!pK(6/nm2&jg7\
.lm2.bN.rZ2#2!tn2(5/7&ig7.gG.rZ2.oP.Zd2.bN$G$0$P.bN(3#2!zc2!ue2$_5$0$z9$0$pA$0.o5(2(2.bN#0(4!hb3(\
B/YK&hg7.ds3.bN#2!Yt3(4/4&gg7.bN#2.uR$G$0$P.bN(3!rv3$_5$0$z9$0$pA$0.o5(2(2.bN#0(4(6/I&fg7.oP#2$G$\
0$P.bN(3.uR.mG.bN.gG!ew3!sv3!kb3(A/bc1&kg7,m_4F.j7.q6.p7.tx3.wx3.ow3#0;W~4F;h_4F;sz4F!W_3(C/
InnerProductSpace.Core.inner_neg_left 4 aI$io1#7#7.i9.i9(4/n1$x_1#7#7.i9.i9.~9(5/4&k1#7#5.XA.lE.q\
3!dI!sJ(7/V&j1#7#5.c6.XA.q3!hB!xJ(7/
InnerProductSpace.Core.inner_neg_right 2 YE$io1#7#7.Z4.Z4(4/J&XR#7#5.jA.p3.f7!hE!bE(7/
InnerProductSpace.Core.inner_re_symm 1 r8&P.Z5.z3!k8(3/
InnerProductSpace.Core.inner_self_eq_norm_mul_norm 1 _8&xt7.h7.u3.j4!r8!b8(5/
InnerProductSpace.Core.inner_self_im 1 hH$x1$K#6.g8.t3(3.Z4$c~9#6#4.t3(3!tD(4/
InnerProductSpace.Core.inner_smul_ofReal_right 1 q8&gi1#8#6.d4.a4.t4!Y7(6/
InnerProductSpace.Core.inner_smul_right 1 sB$za1#8#8.z4.z4.n5.~7.Y8(7/
InnerProductSpace.Core.inner_zero_left 2 xC$qn2#6#6.o7.o7.b8(5/I&Xg2#6#4.u4.d8.p2!mA!_C(7/
InnerProductSpace.Core.normSq_eq_zero 1 hB$dg2#6#4(2/
InnerProductSpace.Core.norm_inner_le_norm 2 k9&qx4.x2.h7!d9(3/qG&px4.x2.h7.z5.Y6.m3.o3!u9!k9!gB(9/
InnerProductSpace.Core.norm_inner_symm 1 e6&P.r3.j2!X6(3/
InnerProductSpace.Core.ofReal_normSq_eq_inner_self 2 l5!k5/p2&se1.r4.p4!_7!q7(4/
InnerProductSpace.Core.re_inner_smul_ofReal_smul_self 3 aE&vk6.X8#0.g8.~7.e6.xB!tC!eD!YC(9/e2&uk6\
.g8.e8.xB#0!eD(5/G&tk6.n8.~7.X8.e8.g8.x5.xB#0.e6!kA!eA!jG!aE(D/
InnerProductSpace.Core.toNormedAddCommGroup._proof_1 1 _7$x1.w4$F$0.l4.v4(3$rYA.l4$Yz9#5#4#3#2#1.\
Z7.i4(7(2$uW8#5#4#3#2#1.Z7(6(4/
InnerProductSpace.Core.toNormedAddCommGroup._proof_2 6 vG&fm1,cW1E.cB.eB.WD#0!rG(6/e6$wX1#B$0.gE.\
c5.tE.mL.vI(7/J$wX1#B$0.gE.c5.tE.kL.rI(7/7$wX1#B$0.gE.c5.tE.jI.mI(7/tl1&hy1,jUF.fF.hF,jW1F,cW1F.w\
I.kI.mH.iK.mN.nL.uL#3#0#2!jR!dQ!sK!_N!sN!YN!fM(M/g2$vW8#C#B#A#9#8$tW8#C#B#A#9#8#7(6#6#5(8/
InnerProductSpace.Core.toNormedAddCommGroup._proof_3 1 s9$wW8#6#5#4#3#2.b5#0(7/
InnerProductSpace.Core.toNormedSpace._proof_1 3 wP&Zd1.g4(1/Z5&Zc9.gM.i4.g4.mL!iU!yP(6/6&nU.v3.g4\
.i4!aV(4/
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_1 1 s7$dg2#5#3(2/
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_3 6 fF&fm1.oE.iA.kA.uB#0!bF(6/e6$wX1#B$0.W\
D.u4.jD.WK.fH(7/J$wX1#B$0.WD.u4.jD._J.bH(7/7$wX1#B$0.WD.u4.jD.zG.WH(7/jk1&hy1,zSF.vD.xD.cH.XH.gH.\
_G.WG.yI.WM.XK.eK#3#0#2!zP!tO!cJ!kM!cM!oL!vK(M/a2&xQ.gc2.ic2._c2.Wd2(4/
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_4 2 W9&Yg2#6#4$WY2#6#5.r3.W6#0(5.m4.X6!~7!\
g7(7/A&P.j4.o4!Y9(3/
InnerProductSpace.gramSchmidt._proof_3 1 _7$xW8#6#5#4#3#2#0(6/
InnerProductSpace.gramSchmidt.eq_1 1 yA!tA/
InnerProductSpace.gramSchmidt.eq_def 1 kX1.ZA/
InnerProductSpace.gramSchmidt_def 1 lP!eP/
InnerProductSpace.gramSchmidt_def' 1 eK$x1$i1#9.~B.c3(3$i1#9._1$gf1#9#9#9.pJ.c3.fB(6(3$ztC#9.vB._\
1.fB.c3(5$sB#9.c3.~B!zI(4(4/
InnerProductSpace.gramSchmidt_def'' 1 vS$kg3#C#A.vJ.X9(4/
InnerProductSpace.gramSchmidt_orthogonal 9 ~5#7/~c1$Y1.qh1.Yi1!si1!_i1(4/n1&uY5#M#K.mb1.ib1!lk1(5\
/Y7&hZ8#K#I.~l1.zX1$cG#K$fZ1#K.dE(2._l1(3$WY2#K#J.s8$e2#J%0$f2#J$oV#J$wS#J$xS#J$hW1#J$_V#J$oQ#J.q\
8(2(2(2(2(2(2(2(3.jE(5.Xm1$cQ#K.dE.zX1._l1(4!ho1!po1(A/X1&gZ8#K#I$WY2#K#J.s8$e2#J%0$f2#J$oV#J$wS#\
J$xS#J$hW1#J$_V#J$oQ#J.q8(2(2(2(2(2(2(2(3.jE(5.zX1.~l1.Xm1!po1!ho1!qr1(9/Z6$Y1.fy1.ay1!ry1#0(4/d1\
&iZ8#K#I.sv1.Xm1.zX1!xy1(6/5&fZ8#J#H.hT.lT$WY2#J#I.xA.dB$pc1#I#I#I$yw1#I$lw1#I$eQ#I$Yf1#I.cT(2(2(\
2(2.zC.gJ(6(5._C.zF.gB.zW1.~W1!xT!zS!qV!pS!rk1!c_1(G/q3$Y1.oW2.bX2!rX2!yX2(4/
InnerProductSpace.induced._proof_1 1 sD&rw8#E#C.s9.w8._8!lD(6/
InnerProductSpace.induced._proof_2 1 iG&ac9#E#C.tB.XA.bA!bG(6/
InnerProductSpace.rclikeToReal._proof_2 1 o8$gn6#7$0.Z4.h4.v4.c5.g5(7/
InnerProductSpace.volume_ball_of_dim_even 23 dC$yU$0.jB.~B$ca1(4/H$_jC#B$0#7$WA(4/o3$vjC#B$0#7$WA\
(4/Y6&Zd1.pH(1/2$x6.dJ.WK.rJ$djA$0.rJ.~J!mM(4(4/XB!jX1/o3$rB$d2.Wa1.cW1.Za1.bZ1.vT.iZ1!_a1(8/t2$w\
l3#H.td1.~b1.xT#0(5/gK$a~3.rs1.nt1(2/y9$zjC#F.~P#E,dg1E(4/x2$a~3.rs1.nt1(2/o2$a~3.rs1.nt1(2/l3$x6\
$d2.vd2.ef2$pr8.pc2.Ze2.yw1.de2.zc2.bf2.rf2!vf2.df2!al2(A(4/wJ!uY3/q2$x6$d2.na3.hs1$jt2#F.~P.YQ.m\
a3.gs1#2(6(4/a4$dv1$0$WA.~G.jB$tU$Ym1(6/g5$w~4$0$wB$WA!eC(4/b4$pE$0$g1$e1$v5$fB.yc3(6/v4$Y1$i7$d2\
.zc3.nt3(3$i7$1.yc3.ed2(3$eT$d2.bt1$ar3.yc3(4$~a5#9(1(4/J$Wq4.yc3(1/6$x1$F$d2.ae3$E$d2$d2$d2.tQ.z\
c3.jq3(6(3.kq3$~p4.zc3.Ze3.jq3!cu3!wu3(5$x6$d2$E$d2$d2$d2.tQ.zc3.jq3(6.ae3$yp4.zc3.ae3!cu3!wu3(4(\
4(4/_A$bN.qX4!~Z4(2/c1$x6$d2$E$d2$d2$d2.qa4.lx3.sx3(6.ga4$cN$d2.da4.lx3$k2$F$d2$a1$d2$1$d2.lX4.zw\
3.kx3(6.XX4(3$F$d2.zw3.XX4(3$h_2$d2.yW4.zw3.kx3$di1$d2.yW4$br3(3!Wa4(6!mW4(4.sx3(5(4/
InnerProductSpace.volume_closedBall_of_dim_even 1 YB!xA/
Inseparable.norm_eq_norm 1 o1$pW4/
Int.ModEq.mul_left' 8 _A&ul1#6#4(2/8$ca3.y7#4#5;_AC(4/F$ca3.y7#3#5;_AC(4/6&jZ8#2.v8.~7.e7.b7!oB!t\
B!dB(8/3$x1.p3.l2!Y4!XC(4/0$x1.l2.z1!f3!YC(4/s3$ca3#3#5#6#0(4/D$ca3#3#4#6#0(4/
Int.Nonneg.mod 1 f3&au2#3.j2.h1#1!u2!r2(6/
Int.absNorm_under_mem 1 ~6$Y1.g4.Y6!r6!_6(4/
Int.abs_eq_normalize 1 u5&m1.h2#2.u1!p5!k5(5/
Int.abs_sub_lt_one_of_floor_eq_floor 3 hA!gA/s2$rq2#C.f6(2/_4!wH/
Int.add_ediv_of_dvd_left 1 x3&~Z3.m1.f1.c1!a3(4/
Int.add_ediv_of_dvd_right 2 _4&kZ8.W4.h4.Y3.Z2.b2.W2!c4!n4!i3!a4!l4!f3(C/p7&lZ8.mA.q9#1.j6!xB!aB(\
6/
Int.add_emod 1 y2&ns2.g1.S.b1!q2!a2(5/
Int.add_emod_eq_add_emod_right 1 q4&mY1.m1.Z1.w2.e1!l2!n3!o4(7/
Int.add_le_of_le_sub_left 1 n3&hi1#4#3#2#0(4/
Int.add_lt_add_left 1 z2&Zg2#3#2#0#1(4/
Int.add_lt_add_right 1 a2&bu2#3#2#0#1(4/
Int.add_mul_ediv_right 4 dD&Y1$t2$1$1$1.p3$d1$1$1$1.k7$E$1$1$1.Y4$M$1$1$1.w3#4.X6(6#3(6.WC(6$M$1$\
1$1.w3#4.X6(6(6$d1$1$1$1.k7#3$M$1$1$1.w3$t2$1$1$1.p3#1$M$1$1$1.w3#4.X6(6(6.X6(6(6!WD(3/j6&Wo3.sE.\
X2.u2.mE!YG!gF(6/vA&Xo3$ku3$M$2$2$2.T$d1$2$2$2.n5#6$E$2$2$2.e1.gE.YF(6(6$E$2$2$2.e1.gE.YF(6(6.b2(\
2$ku3$d1$2$2$2.n5#6$E$2$2$2.e1.gE.YF(6(6.b2(2.X2$ku3#6.b2(2!nT!jU(6/c6&Yo3.pY1.qV.zW1.nV#4!bZ1!oX\
1!oa1(8/
Int.add_mul_emod_self_left 1 e3&o1.n1.g1!X3(3/
Int.add_mul_emod_self_right 2 aC&~m4.s5.j6#2#1#3!Z8(6/1&_m4.b2#3#1.j6.Y2#2.s5!Z7!c6!aC(A/
Int.add_neg_cancel_right 1 e3&rx4#1#0(2/
Int.add_right_comm 1 h3&lg7#2#1#0(3/
Int.add_sub_assoc 1 q3&n1#2#1#0(3/
Int.associated_iff_natAbs 2 m4$ib4#1#0(2/W1$ib4#0#1(2/
Int.beq'_eq 1 o5$nd1/
Int.beq'_eq_beq 4 c5$nd1/E$c6$F$y1$u5$y1.~3$Xe4.n3.n3$Zm3.n3.n3$ZX1$aD$f7(2$ZX1$aD$f7(2(4(3$aD$aD\
(5$aD(3.X4$~eC$y1.~3$Xe4.n3.n3$Zm3.n3.n3$ZX1$aD$f7(2$ZX1$aD$f7(2(4(3$aD$aD(5$wc6$y1.~3$Xe4.n3.n3$\
Zm3.n3.n3$ZX1$aD$f7(2$ZX1$aD$f7(2(4(3$aD(4(4/W4$zh6$s5(1/8$q6.h8$xo1$f7$_6$y1$f7(2(2(2/
Int.beq'_ne 1 Z3!Y3/
Int.bit_decomp 1 r2&ii1.q1.9#0.A!p2!w1(6/
Int.bit_val 1 k3&ag2._2(1/
Int.ble'_eq_true 1 q6$nd1/
Int.blt'_eq_true 1 l6$q6.Y6$fO$aD$_6$y1$aD(2(2(2/
Int.cast_commute 1 j7$lY9#5.d3.c4#0(4/
Int.cast_eq_zero 5 v7#0/2$Zx4#2%0!x7(3/Y2!_9/e1$x1.fA.hA!rA!dB(4/i3!kE/
Int.cast_le 2 c7$bh6#7.p4.l3!Y7.y3.w3(6/p5$i5.u7.s9.a4!sA!vC(5/
Int.cast_mono 2 _6&xp1#2#1#0(3/W7$x1.v8.p7!aA!_D(4/
Int.cast_multiset_prod 1 k2$nt5$2#2.F.Q(4/
Int.cast_nonneg_iff 4 r7$ru3#0(1/X2$k2.e9.i9!q9$xY9#7.h6#5#4#3#0(6(4/c7$nn1#8.lB#1(3/k2$ja4#1(1/
Int.cast_pos 1 _7!t7/
Int.cast_prod 1 o2$nt5$2#3.S.c1(4/
Int.cast_smul_eq_zsmul 3 dJ$wW4#8#6#1(3/g2$wnC#8#7#6#5#4#2(6/w2$fh6#7.v1#2#1(4/
Int.ceil_le_floor_add_one 1 a8$Y1.p1.r2!k3!Z8(4/
Int.divExact_eq_tdiv 2 j4$r3.s2$mM.o2.r2#0(3(2/6&xm9.t1.K.d3!j3!k4(5/
Int.dvd_add 1 b3&ji1#2#1#0(3/
Int.dvd_iff_dvd_of_dvd_add 2 ~3!u3/0$i5.P.Z1.R!b3!~3(5/
Int.dvd_neg 2 o3&wk6#3#4#1#0(4/i1&xk6#3#4#1#0(4/
Int.dvd_sub 1 b3&tp5#2#1#0(3/
Int.dvd_trans 1 v2&YE#2#1#0(3/
Int.ediv_eq_neg_one_of_neg_of_le 5 lB&db1#3#2;hBF(3/0$~t2#3.f4!lB(3/0&ki1$t2$1$1$1.b4#3.x2(6!mB(2\
/1$Y1.l5.~5!l6!oB(4/2!rB/
Int.ediv_eq_one_of_neg_of_le 5 sB&db1#3#2;oBF(3/0$~t2#3.l4!sB(3/1&ki1$t2$1$1$1.i4#3$M$1$1$1.p6#2.\
~5(6(6!tB(2/1!wB/1!yB/
Int.ediv_eq_tdiv 1 b4&bg2.T.G.d2!s3(4/
Int.ediv_le_iff_le_mul 3 q5$cB.l3.y1.l3&du2#3#2#4#0(4^.y1&eu2#3#2#4#0(4^(4/0$i5.c2.l3.y1!~3!q5(5/\
0$i5.Z1.c2.y1!d3!r5(5/
Int.ediv_mul_cancel_of_emod_eq_zero 1 a3&sx4#1.k1#2!y2(4/
Int.ediv_mul_le 1 ~3&td5.Z3#2#1.a1!q3!y3(6/
Int.ediv_mul_self 1 Z4&qW6.n1#1#0.P!f3(5/
Int.ediv_nonneg_iff_of_pos 1 n6!m6/
Int.ediv_zero 1 s2!j2/
Int.emod_add_ediv_mul 1 u2&ym9.P#0.k1#1!t2(5/
Int.emod_add_mul_ediv 1 t7&li1.n6.p3.r6!m7(4/
Int.emod_def 1 ~3&iy1.G#0.m1#1!t3(5/
Int.emod_emod 1 Y2&o1.I.G!v1(3/
Int.emod_emod_of_dvd 2 p7&fH.~5.j5!k7(3/3&l1.S.X2.Q!f4!s7(5/
Int.emod_eq_emod_iff_emod_sub_eq_zero 1 q3$i3.f1.o1!i3(3/
Int.emod_lt_abs 1 a4&hX4.f1.U.c1!a2!Z4(5/
Int.emod_lt_of_neg 1 X4&fa3.a2$aJ#1(1(2/
Int.emod_lt_of_pos 1 l4&tx4.w2.r2$aJ.v2(1(3/
Int.emod_neg 2 b5&vd5.u1.u2#0#1!f4(5/1&ud5.N#1#0.u2.L.u1!j3!o2!b5(9/
Int.emod_pos_of_not_dvd 3 c4$WQ.r1.v1&X2#3#0(2(3/_1$x1.m5.q5$XH.l5.p5!X6(3#1(4/2$zz2$2$hl1.N.u1!d\
5!c6(6/
Int.emultiplicity_natAbs 4 u3!q3/R$x6$_I.r1.a1!l4(4/H!Z5/w1$x6$_I.r1.a1!l4(4/
Int.eq_mul_div_of_mul_eq_mul_of_dvd_left 3 l5&tw8#8#9#2#6#0(5/0$XY2#8#9.j3#5!l5(5/0&sw8#9#2#6.d3!\
m5!Y4(6/
Int.eq_natAbs_of_nonneg 1 s2$x6$2,Z1F#1$qx4#1#0(2(4/
Int.eq_negSucc_of_lt_zero 1 Z2&zm9$X1$2$u1#1(3!Y2(2/
Int.eq_neg_natAbs_of_nonpos 1 n2&mi1.U#1!v1(3/
Int.eq_neg_of_eq_neg 1 x1&mi1#2#1#0(3/
Int.eq_of_mul_eq_mul_left 1 i3&fu2#5#4#3#0(4/
Int.eq_of_mul_eq_mul_right 2 f3&yZ3#3#4#2#0(4/Y1&jG#4#3!h4(3/
Int.eq_of_sub_eq_zero 3 Z2&Zo3#1(1/Q&ao3#3#2#1(3/m1&bo3#4#3#0(3/
Int.eq_pow_of_mul_eq_pow_odd_left 2 Z8$x1.r7.y6!~7#0(4/0$x1.y6.Y7!l7!Z8(4/
Int.eq_zero_of_dvd_of_natAbs_lt_natAbs 2 y5&ux4.f5.z2.f3#1!u5!Z5(6/W2&nX1#8#4!m7(3/
Int.euclideanDomain._proof_1 1 b4&yk6.d3._1.v1.x1!x3!Z4!y2(7/
Int.euclideanDomain._proof_2 2 h6$Y1.t5.i5!c6#0(4/2&e_6.X2.k1.b4!z4!i6(5/
Int.even_iff 2 v3&mZ8#3#1#0(3/G&vD.c3.~1!W4!y3(4/
Int.even_mul 2 Z7$p4.f2$k2.f2.n6!q6#1(4(2/M$p4.w1$k2.w1.e7!h7#0(4(2/
Int.even_pow 2 p4$qh2.b4$qF.a4$_6$1.g1(2(2(2/X7$fy2#1(1/
Int.finiteMultiplicity_iff 1 v5$WU.y2.a1.Q$uY8#0(1(4/
Int.finiteMultiplicity_iff_finiteMultiplicity_natAbs 3 l6!f6/0!l6/7$i3.A.K!m6(3/
Int.floor_eq_iff 1 nD!gD/
Int.floor_intCast 3 W6$cv9#6.t5.a3#2(4/A$~d8#6.t5.a3#2(4/M!x6/
Int.floor_nonneg 1 b6$i5.Z1.v2.h2!o4!a6(5/
Int.fract_lt_one 1 W5$rj6#5.Y2(2/
Int.gcd_dvd_iff 1 gG$x1.bE.zD!uE!fG(4/
Int.gcd_dvd_left 1 g1$k2.H.U!a1$WY8#1#0(2(4/
Int.gcd_dvd_right 1 g1$k2.H.U!a1$XY8#1#0(2(4/
Int.gcd_ediv_gcd_ediv_gcd_of_ne_zero_left 2 p4&tc1.W3!i4(2/1&ZF.e1.y1!x2!q4(4/
Int.gcd_ediv_gcd_ediv_gcd_of_ne_zero_right 2 p4&tc1.W3!i4(2/1&ZF.f1.z1!x2!q4(4/
Int.gcd_eq_gcd_ab 1 m8&iX4.j6.s1.l6.v1.q6!l8(6/
Int.gcd_pos_iff 1 j3$i3.L.d1!b3(3/
Int.greatestOfBdd._proof_1 1 Y2&up5#1#3!X2(3/
Int.greatestOfBdd._proof_5 1 p2&uw8#4#1!o2(3/
Int.ideal_span_absNorm_eq_self 2 k9$qX5$2.p1(2/p3!vC/
Int.instAddLeftMono 1 e1$Xj1$2$XC$ie2$mu3(4/
Int.instGCDMonoid._proof_1 1 p6$et6$2.D.o1.c4$WX8.o1(1(5/
Int.instLawfulBEq 2 q2$iP.z1.W2$_6$2#0(2(3/6$r3.N!q2(2/
Int.instLocallyFiniteOrder._proof_1 1 K$ic2$2$wO(2/
Int.instLocallyFiniteOrder._proof_12 1 w1$ic2$2$wO(2/
Int.instLocallyFiniteOrder._proof_15 1 w1$ic2$2$wO(2/
Int.instLocallyFiniteOrder._proof_6 1 w1$ic2$2$wO(2/
Int.instLocallyFiniteOrder._proof_9 1 w1$ic2$2$wO(2/
Int.instNormedCommRing._proof_2 1 x5&vw8$Y6$0.t2._2$E$0$0$0.l2.n3.q3(6(4.x1._1.d1!l5!c5(6/
Int.isCoprime_iff_gcd_eq_one 2 b9&cg2#3#6#1#5#0(5/3$nc3.~3!e9(2/
Int.isUniformEmbedding_coe_real 1 q1&8/
Int.isUnit_iff 1 d4&jQ/
Int.isUnit_mul_self 2 Z2&Wn4#2#0(2/F&Xn4#2#0(2/
Int.isUnit_sq 1 o3&vx4#1!g3(2/
Int.le_iff_eq_or_lt 1 m7$YgC$2$hl1#1#0(4/
Int.le_iff_lt_or_eq 1 s2$Zd6$2$hl1#1#0(4/
Int.le_max_left 1 o3&Y2#1.E$mN$2$WB#1#0(4(3/
Int.le_max_right 1 b1$eM$2$WB#1#0(4/
Int.le_min 1 i5$dd6$2$WB#1#0#2(5/
Int.le_of_dvd 2 Z4$tx4#3.~2!Y4(3/Q&bc9.k4.n4!v4$aJ#2(1(4/
Int.le_of_mul_le_mul_left 2 g3&yy9#5#3#4#0(4/Y1&zy9.w3#4#5#0!f4(5/
Int.le_of_mul_le_mul_right 1 v2&ni1#3#4#2#1(4/
Int.le_of_neg_le_neg 1 v1&jy1#3#2#0(3/
Int.le_of_sub_nonpos 1 _2&eg2#3#2#0(3/
Int.le_sub_right_of_add_le 1 d2&co3#4#3#2#0(4/
Int.leastOfBdd._proof_5 2 f5$zW8.z3.n3!e5#7(4/3!f5/
Int.leastOfBdd.match_1 1 p6!c6/
Int.lt_add_of_sub_left_lt 1 y2&p1#4#3#2#0(4/
Int.lt_ediv_add_one_mul_self 1 y5&vp5.u4#2#1.l1!t5!d5(6/
Int.lt_ediv_mul 1 w3&yt7.n1#1#2.W2!v2!u3(6/
Int.lt_of_add_lt_add_left 1 l2&_m9#4#3#2#0(4/
Int.lt_of_add_lt_add_right 1 p2&_y9#3#2#1#0(4/
Int.lt_of_le_of_lt 1 o1&oi1#4#3#2#1#0(5/
Int.lt_of_lt_of_le 1 p1&ky1#3#2#4#0#1(5/
Int.lt_of_mul_lt_mul_left 1 j8$_d6$2$ts2$u2$2$zD$2$dB(2(2$ie2#4#3#2$oU$2$zD$2$dB(2$hl1$pU$2$aY1$2\
$zD$2$dB(2(2$u2$2$zD$2$dB(2(2$WB$qW1$2$dB$hl1$he2(4(5(4#1#0(A/
Int.lt_of_mul_lt_mul_right 1 v2&gu2#3#4#2#1(4/
Int.lt_of_neg_lt_neg 1 v1&_Z3#1#2#0(3/
Int.lt_of_sub_pos 1 _2&jX4#2#3#0(3/
Int.lt_trichotomy 1 p3$be6$2$WB#1#0(4/
Int.max_eq_left 1 w1&q1.N.I#2!n1!v1(5/
Int.max_le 1 ~5$ojC$2$WB#2#1#0(5/
Int.mem_zmultiples_iff 1 g5!W4/
Int.min_le_left 1 c1$Wf1$2$WB#1#0(4/
Int.min_le_right 1 Y4&Y2.D#0$ot1$2$WB#1#0(4(3/
Int.modEq_iff_dvd 1 q4$i5.k1.l2.R!~2!p4(5/
Int.modEq_zero_iff_dvd 1 u3$bx4#1#0(2/
Int.mul_add_ediv_left 1 e4&~Z3.z1.s1#3!n3(4/
Int.mul_add_emod_self_left 1 a3&o1.m1.g1!z2(3/
Int.mul_ediv_add_emod 1 p2&kX4.m1#0.Z1#1!o2(5/
Int.mul_ediv_assoc 2 w4$cN$2$zD$2$dB(2#2#0#1(5/4$qM$2$zD$2$dB(2#6.k2!w4(5/
Int.mul_ediv_assoc' 1 t3&wx4.k1#3.c1!W3(4/
Int.mul_ediv_cancel 1 a4&wd5.y2.Y2#3!g3!Y4(5/
Int.mul_ediv_cancel' 1 r2&sx4.X1#2#1!j2(4/
Int.mul_ediv_cancel_of_emod_eq_zero 1 s3&iu2.W3#2.d2#3#1#0(6/
Int.mul_ediv_mul_of_pos 7 m3$Zx4.Y3.b3!l3(3/o3&r1.j4$t2$2$2$2.P$E$2$2$2.Y1.lF.w3(6.B(6!x6!i6(4/1&\
o1$t2$2$2$2.P$E$2$2$2.Y1.lF.w3(6$E$2$2$2.Y1.lF.B(6(6.j4!a7(3/w2&s1$t2$1$1$1.r2$E$1$1$1.y2$M$1$1$1\
.X8#4.lA(6#1(6$E$1$1$1.y2$M$1$1$1.X8#4.lA(6$M$1$1$1.X8#0.lA(6(6(6$t2$1$1$1.r2#1$M$1$1$1.X8#0.lA(6\
(6#4#0#1!u9!~9(7/a2&t1#4#1$t2$1$1$1.r2#1$M$1$1$1.X8#0.lA(6(6#0!ZC(5/2$mX8.p7.s7!dC(3/f5&v1.ZG.tG.\
~E.aF!lE!eH!oG(7/
Int.mul_ediv_self_le 1 i3&YR#1.r1.i2#2!h3!b3(6/
Int.mul_emod_mul_of_pos 2 y6&pZ8.j1#2#1.h3.c2#3!a4!a5(8/0&oZ8.g1#3#2#1.c2.j1!Z3!y6(8/
Int.mul_emod_right 1 x2&X2.f1!q2(2/
Int.mul_eq_zero 5 X3$WQ._1.T&qE(3/M$mM.T._1.n7(3/y8&mZ1#3#2#0(3/9&lZ1#3#2!rC(3/J&nX1#3#2!fD(3/
Int.mul_le_mul_of_nonneg_left 1 y6&pi1#2#4#3#0#1(5/
Int.mul_le_mul_of_nonneg_right 1 z2&my1#2#4#3!x2(4/
Int.mul_le_mul_of_nonpos_left 1 z2&ni1#3#4#2!x2(4/
Int.mul_le_mul_of_nonpos_right 1 t3&hu2#5#4#6#0(4/
Int.mul_left_comm 1 s3&vv1#2#1#0(3/
Int.mul_lt_mul_of_pos_left 1 s2&lX4#3#4#5#0(4/
Int.mul_lt_mul_of_pos_right 1 y2&Zn4#5#6#4#0(4/
Int.mul_lt_mul_right 1 w1$mt1$2$2$WB$WB.V.R#1#2$mY8#3#1#2#0(4(9/
Int.mul_ne_zero_iff 2 y4!x3/1!z4/
Int.mul_neg_of_neg_of_pos 1 a2&ng7#4#3#0(3/
Int.mul_neg_of_pos_of_neg 1 Z2&w1#4#3#0(3/
Int.mul_neg_one 1 n2&ZR#0(1/
Int.mul_nonneg 1 e5&wp5#2#3#0#1(4/
Int.mul_nonneg_of_nonpos_of_nonpos 1 Z2&ww8#3#4#0(3/
Int.mul_nonpos_of_nonneg_of_nonpos 1 Z2&cc9#4#3#0(3/
Int.mul_right_comm 1 h3&~y9#2#1#0(3/
Int.mul_sub 1 d3&ny1#2#1#0(3/
Int.mul_tdiv_cancel 1 W3&gE.j1#2.V!u2!d2(5/
Int.mul_tdiv_cancel_of_tmod_eq_zero 1 c3&iu2.m2#2.t1#3#1#0(6/
Int.mul_tmod_left 1 X7&Wa3.b4#2#1!p5(4/
Int.mul_tmod_right 1 p2&X2.X1!i2(2/
Int.natAbs_add_le 3 q4&xd5#1#3.i2#2#0!h4(6/n2&yd5#1#2#3#0(4/h8&zd5.l8#0.iB#1.oC!aE!kD!lF(8/
Int.natAbs_dvd_natAbs 4 z6&pe5.k1._2#1$aW1$X1$2$u1#1(3(1#0!v6(6/0&oa3$aW1$E$2$2$2.w1#4$X1$2$u1#1(\
3(6(1._2$aW1$X1$2$u1#1(3(1.k1!f6!z6(6/0$x1.k5.m2!t5!_6(4/q2$Y1.u8$mW1$2$aa3#7.s8(4$rX8#7.s8(2.y7(\
4/
Int.natAbs_ediv 6 h9$r3.y3$WQ.u3.x3#0(3(2/z8$ae1.WD.YE$x6$S.YE.WD!ZI(4(3/X4$r3.zJ$mx4.t1(1(2/YV&o\
g7.cj1.Wj1.lj1.ni1!rk1!jk1!jr1(7/f2&pg7.cj1.Wj1.or1.ni1!os1!hs1!tt1(7/8&ij1.wT.hW1.vS.YT!vY1!Wu1(\
6/
Int.natAbs_ediv_of_dvd 1 z5&x1.Q.c1.g3!a4!b5(5/
Int.natAbs_eq_natAbs_iff 4 ~6$WQ.g4.j4!k6(3/s4$mM.v9.x9!aB(3/d1$WQ.x9.zB!aB(3/u2&Y1.XF.j1!pF(3/
Int.natAbs_le_of_dvd_ne_zero 1 f2&iJ.f1.c1!e2(3/
Int.natAbs_pos 3 r3$XH.d2.y2!k3(3/0!r3/0$i5.J.Z1.U!_1!s3(5/
Int.natAbs_pow._f 2 j8&xx4.q4.x1.m1.v1!b8!l7(6/0&vf3.Y5.v1.m1.q4!w6!j8(6/
Int.natAbs_tdiv 2 v4&c1.h2.x1.d2!x3!u4(5/z1&c1.h2.x1.Z5!x3!s6(5/
Int.natCast_dvd_natCast 1 sB$ZZ8#1#0(2/
Int.natCast_emultiplicity 5 XF!uE/0$_J$S$S$S^$R.c5.k5!XF(6/3$_J.oK.oK$S^.Y5.e5.m5!bF(6/fO$wZ9.~2.\
m4!gH.b3.r4!kH(6/1$k2$F$_I.mH.u4(3$F$1.lH.t4(3$~x2.lH.t4(2!md1(4/
Int.natCast_eq_zero 1 p1$sx4#0(1/
Int.natCast_ne_zero 1 f2$i3.K.W1!X2(3/
Int.ne_iff_lt_or_gt 1 z5$qg2.O.V$R.O(1$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#3#2(4$V$2$l2$2$W4$2$Z6$2$WB\
(2(2(2#2#3(4,VH$jI$2$WB#3#2#1(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#3#2(4&aR#4#3#0#1(4^$V$2$l2$2$W4$2$Z6$\
2$WB(2(2(2#2#3(4&bR#3#4#0#1(4^(6^(3/
Int.negSucc_emod_negSucc_eq_zero_iff 1 i7$i5.z4.i6.X2!W7!h7(5/
Int.negSucc_emod_ofNat_succ_eq_zero_iff 2 _9$i5.m7._8.n2!o9!z9(5/5!ZA/
Int.negSucc_lt_zero 1 b2$ax4#3#1#0(3/
Int.negSucc_not_nonneg 1 u1$ZR.J$s5$XZ8.E.I!t1(3$~f4(4/
Int.neg_dvd 2 n3&fg2#3#4#1#0(4/Y2&gg2#3#4#1#0(4/
Int.neg_ediv 9 a7&Xa3.s4.r3.f5.j2.g2.u2!y4!~3!t6!w4!y3!n6(C/pB&ju2.pG#0(2/k1&ba3.YG.wF.zF!aH!tJ(5\
/m4&ca3.xK.sG.vG!yL!eO(5/3&aa3.iB.hB.eE.XB!aF!xO(6/y2&ea3.sP.XB!iR(3/1&da3.iB.eE.XB!kP!wR(5/3&Za3\
.yB.j2.yC.u2!jD!zR(6/2&Ya3.g2.k8.j2.u2!bA!XS(6/
Int.neg_ediv_of_dvd 2 w5&do3.o3.q2.n2!z4!m5!w4(6/n2&eo3.q2#1.a6!a8!o7(5/
Int.neg_emod 3 iB&nX4#1.l7.p3.m7.z5#2.v5!rA!q9!v9(A/f3&oX4#1.v5#2.m7.z5!zD!fC!kC(8/4&mX4#1#0.b4.e\
5.f4.u2!uE!Z6(8/
Int.neg_eq_comm 1 W3$cB.D.H.D&an4#2#1#0(3^.H&an4#1#2#0(3^(4/
Int.neg_eq_neg_one_mul 1 j4&yx4#0(1/
Int.neg_inj 1 e3$cB.D.G.D&ur4#2#1#0(3^.G&vY3#2#1#0(3^(4/
Int.neg_le_iff 1 k3$cB.F.J.F&up5#2#1#0(3^.J&up5#1#2#0(3^(4/
Int.neg_le_neg 2 W2&y1#2#1#0(3/s1&z1#3#4#0(3/
Int.neg_le_neg_iff 1 _1$cB.F.I.F&cR#2#1#0(3^.I&dR#1#2#0(3^(4/
Int.neg_le_zero_iff 1 l3$cB.L.O.L&zt7#1#0(2^.O&Zf2#1#0(2^(4/
Int.neg_lt_neg 2 W2&cl8#2#1#0(3/s1&dl8#3#4#0(3/
Int.neg_lt_zero_iff 1 l3$cB.L.O.L&dc9#1#0(2^.O&ju2#1#0(2^(4/
Int.neg_mul_comm 1 Z2&qi1#1#0(2/
Int.neg_mul_eq_mul_neg 1 x3&oy1#1#0(2/
Int.neg_mul_neg 1 r2&ra1#1#0(2/
Int.neg_nonpos_iff 1 j1$zY8#0(1/
Int.neg_ofNat_eq_negSucc_add_one_iff 3 m4$sx4#2(1/u6$pl3$1.g5#3(3/4$i5.w5.X6.y5!t6!jB(5/
Int.neg_ofNat_eq_negSucc_iff 2 X5$pl3$1.g1#1(3/2$i5.L.m1.h1!j2!Z5(5/
Int.neg_ofNat_le_natCast 1 j1$~Y8#1#0(2/
Int.neg_ofNat_le_ofNat 1 p1$k2.Y1.f1!k1$oZ8#1(1(4/
Int.neg_one_mul 1 o2&_1#0(1/
Int.neg_sub 1 Y3&xp5#1#0(2/
Int.neg_tdiv_neg 1 j2&qZ8.h1.H.E!_1!n1(5/
Int.nonpos_of_neg_nonneg 1 t1&ec9#1#0(2/
Int.normalize_of_nonpos 3 W5&hg2.s2!q4(2/q9&jg2.j9.wC#2!WC!bD(5/2&ig2.u1#2.c6!z6!sE(5/
Int.not_even_one 1 m2$kA.E!h2(2/
Int.ofNat_dvd 2 q3&~1.q2.v2#2#1!i3(5/b6&W2.q2.C(2/
Int.ofNat_dvd_right 1 W3$qX8#0#1(2/
Int.ofNat_le._simp_2 1 X1$yy2#1#0(2/
Int.ofNat_max_zero 1 x1&o1.N.E!q1(3/
Int.ofNat_natAbs_of_nonpos 1 ~2&bn4.Z1#1!u2(3/
Int.ofNat_sub 1 h5$ex3$2$u9$2$~r1(2#2#1#0(5/
Int.ofNat_toNat 1 z2$mZ8#0(1/
Int.one_ne_zero 1 h1$su3.A.F$zy1(3/
Int.pairwise_one_le_dist 4 d8!W7/h1$sG/J!v9/y5$Y1.rF.bF!~F#0(4/
Int.pow_dvd_pow_iff 1 s4$hc9#1#0#3#2(4/
Int.pow_ne_zero 1 f4.h1$F$2,Z2H,DH(3$hC,DI&rZ8#3#0(2(2^^/
Int.pow_nonneg 1 f3.d1&el8#2(1^/
Int.quotientZMultiplesEquivZMod._proof_1 1 I$il5$2$lu3.H(3/
Int.quotientZMultiplesEquivZMod._proof_2 1 P$gZ8.M(1/
Int.quotientZMultiplesNatEquivZMod._proof_1 1 O$il5$2$lu3.N(3/
Int.rel_of_forall_rel_succ_of_lt 1 s4!r4/
Int.sign_natCast_of_ne_zero 1 z1$hZ8,Z1F$lcB#1#0(2(2/
Int.span_natAbs 1 w2$Y1._1.j1!i2!v2(4/
Int.strongNormalizationMonoid._proof_2 5 pA$p4.v6$rY8#5#4!~9!eA(4(2/m2$Y1$F.y1.dB.b3(3$F.y1.cB.WG\
(3$wf4.y1.YB.cB.b3(4!zC(4/Y2$nw5.c2.u6$oY8#5#4#1#0(4(3/Y2$nw5.c2.u6$pY8#5#4#1#0(4(3/d2$p4.v6$qY8#\
5#4!kG!gE(4(2/
Int.strongNormalizationMonoid._proof_3 1 i1&pX4/
Int.strongNormalizationMonoid._proof_4 1 c6!h4/
Int.strongNormalizationMonoid._proof_5 1 i7$iZ8#0(1/
Int.strongNormalizationMonoid._proof_6 1 v5&_d5/
Int.sub_ediv_of_dvd 1 z7&rW6.w3.f1._1.c1!w7!w4(6/
Int.sub_eq_zero 1 b1$euC$2$wO#1#0(4/
Int.sub_eq_zero_of_eq 1 j2&cu2#2#1#0(3/
Int.sub_left_le_of_le_add 1 x2&rg7#4#3#2#0(4/
Int.sub_lt_self 1 i3&fR#1#2#0(3/
Int.sub_mul 1 h3&sZ8#2#1#0(3/
Int.sub_neg 1 f2&iq3#1#0(2/
Int.sub_one_lt_floor 1 y6$rq2#5.Z2(2/
Int.sub_pos_of_lt 1 d2&~m9#2#3#0(3/
Int.sub_sub_self 1 h4&py1#1#0(2/
Int.tdiv_eq_ediv_of_dvd 2 f4$r3.o2$mM.k2.n2#0(3(2/F&~d5.F.R.Z3!f3!g4(5/
Int.tdiv_eq_ediv_of_nonneg 2 t2&r1.n1.k1!m2!i2(4/U&r1.W3.z2!o3!k3(4/
Int.tdiv_mul_cancel_of_tmod_eq_zero 1 q2&sx4#1.U#2!i2(4/
Int.tdiv_neg 1 Y7$Y1$F$2.h5.d5(3$F$2.g5.c5(3$xY8.g5.c5(2$lZ8.~2(1(4/
Int.tdiv_zero 1 q2!h2/
Int.testBit_bit_succ 4 a8$jc5#4.Y6#1(3/9!b8/y1$jc5#4.y8#1(3/6!iA/
Int.tmod_add_mul_tdiv 1 m9&fc9.o7.W7(2/
Int.tmod_def 1 l3&iy1.8#0.W1#1!d3(5/
Int.toNat_of_nonneg 1 m2&WE.P.Y1#1!t1!e2(5/
Int.toNat_of_nonpos 1 p1$c6$~1$1$l6.L.R(4.S$fb5.L(1$Y1$~1$1$l6.L.R(4$~1$2$qA#1$X1$2$u1.R(3(4$vx4#\
1.R(2#0(4(4/
Int.toNat_sub_of_le 1 l1$nZ8.S$kZ8#2#1#0(3(2/
Int.two_mul 1 z3&zk6#0(1/
Int.units_inv_eq_self 2 f4!Y4/0$qZB.4.b1#0#0!f4(5/
Int.units_mul_self 1 y3!r3/
Int.units_natAbs 2 z4&gR.j2.L.V!h3!y4(5/k1&gR.c5.V.L!r5!h6(5/
Int.units_sq 1 y5$k_A$2$ba3.a1.l1!x5(5/
Int.wlog_sign 1 X4!W4/
Int.zero_dvd 1 u2&tZ8#3#1#0(3/
Int.zero_ediv 1 s2!j2/
Int.zero_le_neg_iff 1 k3$cB.L.O.L&ec9#1#0(2^.O&pl7#1#0(2^(4/
Int.zero_lt_neg_iff 1 k3$cB.L.O.L&lu2#1#0(2^.O&ul1#1#0(2^(4/
Int.zero_sub 1 _1&fo3#0(1/
Int.zero_tdiv 1 q2!h2/
IntermediateField.AdjoinPair.algebraMap_gen₁ 1 W5$jf1#6#5#4#3#2(5/
IntermediateField.AdjoinPair.algebraMap_gen₂ 1 W5$jf1#6#5#4#3#2(5/
IntermediateField.AdjoinSimple.algebraMap_gen 1 n4$jf1#5#3#4#2#1(5/
IntermediateField.add_mem 1 u3$ea3#7#6#5#4#3(5/
IntermediateField.adjoin.finrank 2 e5$yx4#6#4#5#3#2(5/~5$if4#6#5(2/
IntermediateField.adjoin_adjoin_left 4 t7!s7/xO$Y1.YB.yA!oB!oW1(4/j8$Y1.XY1.xX1!nY1!Wf1(4/0$xw2#4\
._8.y6!pW1!Xf1(5/
IntermediateField.adjoin_eq_bot_iff 1 f7!Y7/
IntermediateField.adjoin_induction 2 de1$vt5.vc1#B.jH.~c1!~d1.ce1(6/h1$qZ8#D#B#C#A#9.YD.ve1(7/
IntermediateField.adjoin_simple_eq_bot_iff 2 o5!g5/8$i3._2.l3!p5(3/
IntermediateField.adjoin_simple_le_iff 2 Y5!w4/8$i3.k2.~2!Z5(3/
IntermediateField.aeval_gen_minpoly 3 d5$jf1#5#3#4#2#1(5/cD$ko1#9#9$S^.WE#5#4#3(6/m4!wM/
IntermediateField.algHomAdjoinIntegralEquiv_symm_apply_gen 1 eO$zX7#A#4.hN.aO.YN(5/
IntermediateField.biSup_adjoin_simple 1 h6$lYC.f1#3.x1,w4F.~4(5/
IntermediateField.botEquiv._proof_1 1 K$iY3#1#0(2/
IntermediateField.charZero 2 g4$Xg6#6#5#4#3#2(5/j3$_y3#6#4.n2$zZ8#6#5#4#3#2#1(6.t7(5/
IntermediateField.coe_iSup_of_directed 1 mK$XkA#C#8.kI.~I#1!kK(6/
IntermediateField.eq_bot_of_isAlgClosed_of_isAlgebraic 1 yN$Xg6#B#A#9#8#6(5/
IntermediateField.exists_algHom_adjoin_of_splits 29 XD$jf1#G#F#D#C#A(5/fk1$qr4.xd1.ae1(2/x2$ea3#H\
#G#E#D#B(5/j5!qZ2/b8$mtA#H.tD.uG.~D!cH(5/n3$aX4.~F.oJ.Xb2.zJ.kj2(5/s1$lr1$yg8.~F.~F.hf2.hf2.lf2.~\
F.~F.Wg2.Wg2.ag2.ag2(B.~F,ae3E$nh8.~F.~F.~F.~F.hf2.hf2.Wg2.Wg2.ag2.ag2.lf2(B.xm2.Xn2#1.di2(8/rB$r\
pA.nF#I$uX7#I.lj1(2.vF$lpA#I.lj1.nF.vF!sj1(5(5/d7$uf7#I#F(2/x5$XrA.qk1.qk1.nW3#I.ha3.ha3.ya3.h~2.\
cb3.ZW3.na3(B/bi3$iY3#Q#N(2/lR$vn5.yz3#D.d_3.Yo6#7(5/8$k2.vw6.Yz6!oz6!yn7(4/zH$jf1#W1#V#T#S#Q(5/0\
$ea3#W1#V#T#S#Q(5/vI$in5#W1#K.oe8.xe8#G#3#1(7/o4$gn5._f8#K.bh8.xe8#E.ys8.au8(7/YI$nn5#W1#K.oe8.xe\
8#G#3#1(7/a3$mn5._f8#K.bh8.xe8#E.ys8.au8(7/x3$tf7#B#9(2/W4$paA.cu3#B.jv3.im6#5(5/k1$saA#N#B.es4.i\
m6#7(5/k4$mn5.yz3#D.d_3.Yo6#7#1#0(7/u2$nn5#P#D.wv3.Yo6#9.ux9.iq7(7/~1$Xq6.yh3#O.YZA.ai3,yZ89(5/p1\
$vn5.cu3#B.jv3.im6#5(5/S$dbA#N#B.es4.im6#7(5/q3$gn5.yz3#D.d_3.Yo6#7#1#0(7/l1$in5#P#D.wv3.Yo6#9.ux\
9.iq7(7/
IntermediateField.exists_algHom_adjoin_of_splits_of_aeval 5 lJ$jf1#F#E#C#B#9(5/_H!jb1/O$ha8#G.ZR#\
D.da1.ka1.YO#1(7/m5$op4#G#E.xg1.qh1.og1(5/M$_x4#G#D#F#C#A.ZO!ec1(7/
IntermediateField.exists_algHom_of_adjoin_splits_of_aeval 1 jS$jf1#F#E#C#B#9(5/
IntermediateField.exists_finset_of_mem_supr' 3 vC$x8$r1.a8.a8(2$WH.a8(1(2/i7$jd6.t5.YK.nD(3/A$c6$\
xO.t5$vM.t5.YK(2.nD.lF(4$n3#9.t5.W6.lF#1(5$by5#B#A#9#8#7#1.lF(7!dK(4/
IntermediateField.finiteDimensional_adjoin 1 eH$uZ6.W9#5.h9,~FF.aG(5/
IntermediateField.finiteDimensional_left 1 c8$_X7.a3#5.i7.k6.q6(5/
IntermediateField.finiteDimensional_sup 3 ~K$hs5#9#8.YA.hA.nA.ZE#2(7/f1$hs5#9#8.YA.hA.nA.cE#1(7/W\
6$es6#B.gQ.kQ.uR.mR#0(6/
IntermediateField.gi._proof_1 2 W5$~x4#6#5#4#3#2#1(6/1$fw1#4#1.s3!W5#0(5/
IntermediateField.gi._proof_2 1 d4$yZ8#5#4#3#2#1.h2(6/
IntermediateField.gi._proof_3 2 e5$~x4#6#5#4#3#2#1(6/1$fw1#4#1._3!e5#0(5/
IntermediateField.instIsAlgClosureAlgebraicClosureSubtypeMemOfIsAlgebraic 2 XA$ad2#6.x5.c9.z9.z8(\
5/b2$jf1#6#5#4#3#2(5/
IntermediateField.isAlgebraic_adjoin 1 mG$uZ6.o8#4.z8,fFF.kF(5/
IntermediateField.isAlgebraic_adjoin_simple 1 Z8$vs2#7#6(2/
IntermediateField.isAlgebraic_iSup 5 lZ1!kZ1/XE$vs2#D#C(2/e1!vo1/0!wo1/0$Y1.fQ.sQ!mR!xo1(4/
IntermediateField.isAlgebraic_iff 1 x9$jf1#6#5#4#3#2(5/
IntermediateField.isAlgebraic_tower_bot 1 W8$jf1#6#5#4#3#2(5/
IntermediateField.isIntegral_iff 1 j9$jf1#6#5#4#3#2(5/
IntermediateField.isScalarTower_mid' 1 ~3$jf1#5#4#3#2#1(5/
IntermediateField.minpoly_eq 1 ~9$jf1#6#5#4#3#2(5/
IntermediateField.minpoly_gen 2 xA$_y1#3#2(2/e1$jf1#5#3#4#2#1(5/
IntermediateField.module'._proof_3 1 Z2$di3#4#3.c1.j1#0(5/
IntermediateField.module'._proof_4 1 z6$di3#D#C.r4.z4#9(5/
IntermediateField.module'._proof_5 1 x6$di3#B#A.q4.x4#7(5/
IntermediateField.neg_mem 1 y6$vd9.z3#6.e3.c4!s6.l4#1#0(8/
IntermediateField.nonempty_algHom_of_adjoin_splits 1 j8$jf1#A#9#7#6#4(5/
IntermediateField.powerBasisAux._proof_1 1 h2$pY1#6#5(2/
IntermediateField.powerBasisAux._proof_2 1 v3$_x4#6#5#4#3#2#1#0(7/
IntermediateField.powerBasisAux.eq_1 1 x5$yx4#6#4#5#3#2(5/
IntermediateField.splits_of_splits 4 n6$vZ8#8#7#6#5#4(5/ah1$uZ8#9#7(2/n5!dt1/c6!dz1/
IntermediateField.toSubalgebra_injective 2 Y7$i3.l4.p4!w6(3/0!Y7/
IntermediateField.zero_mem 1 m3$ea3#5#4#3#2#1(5/
Invertible.copy'._proof_1 1 d5!W5/
Invertible.copy'._proof_2 1 d5!W5/
Invertible.map._proof_1 1 p7$ee6#9#8#7.g2.v1#4#3#2.n2#1!i6(B/
Invertible.map._proof_2 1 p7$ee6#9#8#7.i2.v1#4#3#2#1.p2!i6(B/
Invertible.ne_zero 1 x4$iV#5.d3.q2$~a1#5.q1.b3#3#0(5(4/
Ioo_subset_Iotop 1 u5$rp5#4.t2(2/
Iotop_subset_Ioc 1 c5$rp5#4.X3(2/
Irreducible.coprime_iff_not_dvd 1 g5!Z5/
Irreducible.dvd_symm 1 Z6$Y1.t4.z3!w5!Y6(4/
Irreducible.natDegree_pos 1 z7$Zg2#7.l4(2/
Irreducible.separable 4 g5!f5/s4$nQ.s9!WA(2/e3$x1$i7.b6.g6.m6(3.n4$x~3#4.Y2.a4(3!fD(4/0!gD/
IsAddLeftRegular.all 1 Q$tc8#3#2#1#0(4/
IsAddRightRegular.all 1 Q$Ye8#3#2#1#0(4/
IsAddRightRegular.withTop 3 f3$c6$r1$Z2.h2.h2(2.h2(2.n2$ii1.h2.h2(2$eq2.h2(1(4/d1$qI.r3.r3,c4H^$k\
XB#6.p3(2(3/W2$qI.x5.x5,e6H^$ux2#6.u5(2(3/
IsAddUnit.add_neg_cancel 1 f7!Y7/
IsAddUnit.neg_add_cancel 1 g7!Z7/
IsAdicComplete.StrictMono.factorPow_comp_eq_of_factorPow_comp_succ_eq' 5 _8$fl1#A#8.j8(3/E$fl1#A#\
8.b9(3/zE$fl1#C#A.wN(3/o1$fl1#C#A.sP(3/u7$sB.xN.mQ.pQ$vq3.lO#D.lP.pP.kQ.~I,a9F#1(8(4/
IsAdicComplete.StrictMono.liftRingHom._proof_1 11 z8$fl1#A#8.i8(3/D$fl1#A#8.Z9(3/R$fl1#A#8.w9(3/7\
$fl1#A#8.WA(3/X1$fl1#A#8.cB(3/7$fl1#A#8.gB(3/q7$fl1#B#9.WJ(3/7$fl1#B#9.ZJ(3/x3$fl1#B#9.aL(3/q3$Zn\
5#C.iD#A.cI.kI.iO!aR#0(8/4$fl1#B#9.dM(3/
IsAdicComplete.StrictMono.mk_liftRingHom 1 sQ$Zn5#B.mC#9.hO.wO.cD!pQ#0(8/
IsAdicComplete.le_jacobson_bot 17 o8!n8/jG$Zl2#1.~J#2$zY2#1#2(2$cy3#1#2#0(3(5/uI$cu3#C.Ze1.ib1.~M\
.ja1!lh1$cu3#C.We1.Ye1.~M.ja1!lh1!th1(7(7/7$fu3#A.YC.ZE.bS.XQ$c6$K$s9#A.WF$bx2#A#A.YC.cC.jC(5.ZE(\
4$eo2#A#A.YC.cC.jC.ZE.YH(7$eo2#A#A.YC.cC.jC.ZE.YH(7(3$H#A.WF.fF.ZE$y4#A#A#A.xF.YH.YH(6(5$jy5#A#A.\
YC.cC.jC.ZE.YH.YH(8$xA$s9#A.WF$bx2#A#A.YC.cC.jC(5.ZE(4$eo2#A#A.YC.cC.jC.ZE.YH(7(2(4!_h1(7/Zb1$x1.\
lm2.om2!Wn2!an2(4/0!bn2/mJ$YW8#E.pc2#C.~e2$cu3#E#A#8.pc2#C$jQ#E#D#C(3#9(7.sr2(6/2$fu3#E.Ze2.tr2.i\
~2.sv2$c6$K$s9#E._n2$bx2#E#E.Ze2.xn2.~c2(5.tr2(4$eo2#E#E.Ze2.xn2.~c2.tr2.ye2(7$eo2#E#E.Ze2.xn2.~c\
2.tr2.ye2(7(3$H#E._n2.bo2.tr2$y4#E#E#E.jo2.ye2.ye2(6(5$jy5#E#E.Ze2.xn2.~c2.tr2.ye2.ye2(8$xA$s9#E.\
_n2$bx2#E#E.Ze2.xn2.~c2(5.tr2(4$eo2#E#E.Ze2.xn2.~c2.tr2.ye2(7(2(4!ta3(7/vg1&ug7#C#B#8#6#3.jj2(6/0\
$cO#C#C$S^.nY2.XW2.ah3!ql4(6/J$fu3#B.pK.wv1.Xx1.bx1!em4$vw4#B.jG.wv1(3(7/1!gm4/0$Y1.cx1.hx1!zx1!h\
m4(4/2&tg7#A#9#6#4#1!km4(6/0&sg7#A#9#6#4#1!lm4(6/1$Y1.xn1.tp1!gq1!nm4(4/8$x1.s4.Y5!o5!wm4(4/
IsAdicComplete.liftRingHom._proof_4 1 m3$bW8#2.b1#2.Y1$W2.b1.k1(2.y1.R.x1(8/
IsAlgClosed.algebraMap_bijective_of_isIntegral 2 bb1$inC#A.vD#3.lJ!Zb1(5/d1$mW6#B#A.ZF#8#5.xF(6/
IsAlgClosed.lift 2 l7$ov7#A#9#D#C#3.v6(6/i7#A/
IsAlgClosed.of_denseRange 55 a9$bN.y8!Z9(2/m8&go3#3.WE.eC#2!iF!dG(6/W2$qc8$0.XJ$ce4$0.XJ$e1$yh4$0\
$W5$YK$0.kE(2.vF(4(4$e1.vF(5/m3$tN$0$iI$e1#4!qK$oH!bN#1(8/V&pg3.eI!bO(2/fR$pY1#R#P(2/a1&o2.hi1#E.\
bi1!lq1!zp1(5/bO&io3#T#R.f~1.Ze2.zy1!wi2(6/y5$wj1#V.gm2.jm2.yl2.lm2.Xn2!xn2!uo2(8/W7$~v9#U#T.zn1.\
Ws1#N.Xq2.Ws2#1(8/l2$uj5#U#T.zn1.Ws1#N#1#H(7/l3$obA.vs1.~n1#T.tw2.zw2.ct1.px2(7/q6$bw2#W1#V._q2.c\
_1#P.jY3.~Y3#3(8/k2$uj5#W1#V._q2.c_1#P#3.xl2(7/0$wj1#V.gm2.ZZ3.xZ3.bZ3.Xn2!~c3!_e3(8/r2&jo3#T#R#P\
$us3$1#T.sa2.Xu1$1$pc1#U#U#U,oa2H$YY1#U#U#U.ib2$hr2.ov1$1.sv1.vv1.zv1#0(6$zj2#U$1#U,Wd2H#2#0(6(6$\
YY1#U#U#U.ib2$j6.kw1#V.nw1.sw1.yw1#7#0(1(6$zj2#U$1#U,Wd2H#2#0(6(6(6^(5.uf3.zf3.tx1!qh3!ih3(9/O&ho\
3#T#R#P.vd2.nj2.Zd2.ae2.ok2.ge2.as2.uf3.zf3.nb2.sb2.Zs1.mt1.h~1.tx1.cs2.ry2!vj2!hk2!xk2!aj2!gy2!b\
i3!tY2!zi2!rh3!wv2!zo2!_~2!Zf3(X1/ZA$jd5#W1.xg2.pq3.Zr3(4/r6.wK/_3&lo3.lr3#H$G$0$P#C(3.~s3.hr3.nr\
3!bh3!iz3!zy3!aX4!ax3(B/0&wh1.br3.Zy3.qt3#H$G$0$P#C(3.hr3!os3!dX4(8/WM$ryB$0.uS$e1.wX1#F#A#E#9(8/\
F&ko3#F$G$0._rA#A(3#A.iY4$w1$1$0.eY4.zf2$1$E$0$0$0,ZY4H$E$0$0$0,bm3H#G$G$0$P#B(3(6$a1$0$1$0,gAH#D\
#0(6(6^(5.yl3!ut4!hZ4!Zb4!ft4!hX4(B/dO&mo3#D.iw4.cw4#C;xl5F(5/mQ$jd5#b1.jz5.Wd6.we6(4/f5&no3.tZ6#\
6.ei6.gh6.dh6!bj6#4;xk6F!nj6;al6F(A/0&u~1.tZ6.gj6$a1$0$1$0.gA.vf6#P(6.yf6!yl6.~h6(6/jB$zr5#X1.XY3\
#W1.~X3.ym6.bn6.~g2#Q(8/1$ao5.dn6.XY3#W1.pn6.iw6.Wq3!hx6(7/t6&oo3#W1#U#S.yn6.ar6.zv6.so6!Wu6!mx6!\
xX7(A/X6&po3#I.pY7#H.Ye7(4/mL&qo3#L.pj7.uj7._j7(4/u2&ro3#L.uj7._j7.pj7#K#1!gW8(7/sF$s~1#b1#a1.xq5\
.br5#U(5/5!em8/kJ&so3.xv9#N.ln8#0#M;tZ9F(6/pK$ZF$0$v4.m9&to3.ap8.oa9.vo8#O#0#1!bu9(7(4/~8&vo3.dv9\
.xv9#N.zu9#0(5/1&uo3.xu9.zu9.ln8#K!lv9!oXA(6/~8&bn3/1$tN$0$iI$e1.afA!qK$oH!pgA#0(8/1$tN$0$iI$e1.x\
fA!qK$oH!rgA#8(8/J&We1.zfA!tgA(2/WC&cn3/h6$pn3$0$iI$e1.afA!qK!pgA#0(7/p1&sB/G&tB/D&xo3.kyA.pyA!cW\
B(3/t1&wo3.mtA.ttA.muA.cfA!fuA!YvA!WYB(7/m4$Xs3$1$WP$WD$1$t9$1$YD(2(2.pcB(4/l1$szA#P.xaB(2/z2&sB/\
K&cn3/f2#C/9&zo3.YiB!YkB(2/
IsAlgClosed.of_exists_root 2 t8$uv9#6.e6(2/iJ&qX4#D#C.mR.iM.qP.gN#0!WS!ZR(9/
IsAlgClosure.normal 2 z5$ad2#5#4.d5.v5.X5(5/l2$ad2#7#6.t7.f8.n7(5/
IsAlgClosure.of_splits 2 iD$_y1#E#B(2/m1$nQ.lE!yE(2/
IsAlgebraic.algebraMap 2 bK$WtB#D#C.sD.qC#6(5/6!bK/
IsAlgebraic.exists_integral_multiple 2 YU$rt5#7#6.~R.YS(4/sF$btB#A.y8#9.aW1#6#9.pX1.tZ1.lY1!sj1#2\
#5(C/
IsAlgebraic.exists_nonzero_coeff_and_aeval_eq_zero 4 Yb1&_t7#F#D.cY1.hX1!ia1(5/o9$bw2#F#E.xO.WQ#B\
#3.Yh1#A(8/a2$WR.sS.mg1.ol1.Yh1#3#3!tm1$xA.sS#3(2(8/9&~t7#F#D#7.ol1#3.Yh1#1!wm1(8/
IsAlgebraic.exists_nonzero_dvd 3 xL$Ww9#B#A.iB.wB#7.gG.gI#6!wL(9/_L$s~3#C#B#A#4.ZU#9#8#7(8/5$x1.f\
Y1.hY1!yY1!~h1(4/
IsAlgebraic.extendScalars 4 yH$Y1$i7.rE.WG.WF(3$eu2.~G#2.eH(3$Zx9#F.eB#2(3#1(4/0$jW1.rE.wE.WG.WF!\
uG!yH(6/0$x1$i7.rE.wE.WF(3.zB$ax9#E.g8.nB(3!zH(4/0!_H/
IsAlgebraic.iff_exists_smul_integral 1 d9$x1$r1.i7$K#A#2$Y3#A%0$u3#A.Z7(2(3(3(2.j7$fz2$K#A#2$Y3#A\
%0$u3#A.Z7(2(3(3.i7#1(3!Y9(4/
IsAlgebraic.mul 1 iJ$sb2#F#E.YD.jA#B#5#2(7/
IsAlgebraic.neg 1 lE$cW8#9.t5.r5$hk5#9.yF(2.Y9(5/
IsAlgebraic.of_smul_isIntegral 5 kZ1$lt7$1#D.kD.xQ.fR$c6$K.qP.wQ.eR(3$1$K#E$eH,cPH$1,fPH,iPH,xQH#\
0(6$eH,cPH$1,fPH,iPH,fRH#0(6(3|$qaB#D.iD.wQ.eR(4#1(4(6/2$Yd2.cP$1.fP.iP.xQ.fR!kZ1.~Q(8/y9$~w1$1$u\
2$1$sC(2$hv1$zp1._g1(1.cg1!wh1(6/i3&rX4#D#B.ra1!wm1(4/r6$bw9#B#A.a6.YB#7.dA.hA#6(8/
IsAlgebraic.pow 2 g6&cn4#8#6#3(3/z3$pg6#A.z6#5#1(4/
IsAlgebraic.restrictScalars 5 lC$Y1.qB.gB!gC#0(4/az1$vY4#O.zi1#N.XL.be2.ke2.mO#I(8/n6$vY4#O.tk2#N\
.XL.zk2.Yl2.aL#I(8/nC$ur6#O.nO#M.XL.uO.mj1._O#H.pt2#3#A(B/o3!aW3/
IsAlgebraic.restrictScalars_of_isIntegral 3 u8$s~1#E#D.z5.p6#8(5/T$ui6#D#E._5.p6(4/dF$x1$r1.WN$K#\
O#3$Y3#O%0$u3#O.qM(2(3(3(2.XN$fz2$K#O#3$Y3#O%0$u3#O.qM(2(3(3.WN#2(3!vO(4/
IsBezout.dvd_gcd 4 wB$Y1.hB.dB!rB#1(4/K$Y1.WC.yB!gC#0(4/1$tg4.y3.X9.b9.d9.w4!wB!lC(7/2$x1.x4.m5!W\
6!pC(4/
IsBezout.gcd_dvd_left 1 i6$bkA#4#2.y2(3/
IsBezout.span_gcd_eq_span_gcd 1 Z6$Y1.p2.y2!q3!Y6(4/
IsBezout.span_pair_isPrincipal 1 j5!a5/
IsBoundedBilinearMap.continuous 4 mE!lE/sC!cR/m8$Y1$_r4.t3#B.qR.z5$zf4#B.aU$cD#B%0$iD#B$hd3#B$~a2\
#B$Yb2#B$jW2#B.dW1(2(2(2(2(2(3(3(5$_r4.t3#B.fK.z5$zf4#B.aU.yP(3(5$bwC#B.dW1.aU!XZ1.t3.z5.yP.fK(8$\
_y6.t3#B.f4.aU.fK!eQ#0(7(4/1$rt6.t3$0#B$zW1#6.qC.qR.z5!vZ1(9/
IsBoundedBilinearMap.hasStrictFDerivAt 2 _K$_dA.t3.c8(2/ed3$~s2#F#7.oP#E#5(5/
IsBoundedBilinearMap.isBigO 3 sC$aZ2$0$z6.dB.fB(4/P&_x4.ZC.dB.ZB.bC.fB#5!dD!sC!jD(9/Z1&zx4.kA#5.d\
B.fB.ZB!oE!mD(7/
IsBoundedBilinearMap.isBigO_comp 1 X6$jt6.r2#4#D$0.z2$zW1#5.a4.i4!x4.a5#0$fj7#4.r2.a5#0(4(D/
IsBoundedBilinearMap.isBoundedLinearMap_right 4 cD&_k6#2.hA#1$eM$0$4.YA.gA(4(4/c4&~k6.nF.gF#4.jF!\
cH(5/b2&Xl6#4.gF#3!gJ(4/D&Wl6#4.gF.jF.nF!pJ.xJ!yH(7/
IsBoundedBilinearMap.symm 1 zX1&rm4.fK#5.aH.zG!oK(5/
IsBoundedSMul.continuousSMul 3 q4!p4/z6$cS$0$WV(2/n1$p4$V$0$l2$0.cB(2.iA.d7(4$hn2(2/
IsBoundedSMul.of_norm_smul_le 4 tD&tj1.~8.oC.aA.Y9.eA!vC!nD!sD(8/l1&sW6.zD.YE.eA.e8.t9.~8.Y9!bF!b\
B!~E!tD(B/r2$wxB#7$vo5#7#5(2#0(3/q1&sW6.mI.kG.mG.lF.hG.nF.bG!mJ!~G!gJ!_H(B/
IsCauSeq.bounded 5 g7&oQ#9#7#6#5(4/l8$cz2#F.uD.zD.xD(4/i6$_e4#L#I.qK.rJ(4/hA&fl8#G#E#D#C.eA.dT!gU\
(7/_3&gl8#G#E#D#C.XZ1.~Y1.dT.wX1.eA!la1!ia1!kZ1!vY1(D/
IsCauSeq.bounded' 1 aC&xw8#C#A#9#8#2.q7$_e4#C#9#1.p7(4(7/
IsCauSeq.cauchy₂ 1 ~M&gc9#H#F#E#D.zF#7.gK.WA.XG!ZK!xM!lG!sM(D/
IsCauSeq.geo_series 4 gU&qy1#C#A#9#8.p5#1(6/WB&ry1#F#D#C#B$zi1#F#F#F$y~1#F$~x1#F$de2#F.zb1(2(2(2.\
XY1.ZY1(6.WY1$cG#F$fZ1#F.eY1(2.ZY1(3$cQ#F.eY1.XY1.ZY1(4$Y1$e5#F.ij1$Y3#F%0$u3#F$a6#F$rD#F$qD#F$oY\
1#F.zb1(2(2(2(2(2(3$cG#F$jO#F$rO#F$lP#F$ff1#F.zb1(2(2(2(2.ZY1(3(4$e5#F.ij1$Y3#F%0$u3#F$a6#F$rD#F$\
qD#F$oY1#F.zb1(2(2(2(2(2(3.ZY1(4$gk1#F.zb1.qV.sc1.ZY1(5&qy1#F#D#C#B._X1#4(6(4!we1(A/h6&sy1#F#D#C#\
B$zi1#F#F#F$y~1#F$~x1#F$de2#F.zb1(2(2(2.jX1.ZY1(6$cG#F$fZ1#F.eY1(2.ZY1(3$zi1#F#F#F$y~1#F$~x1#F$de\
2#F.zb1(2(2(2.XY1.ZY1(6.WY1.Wh1$cQ#F.eY1.jX1.ZY1(4$cQ#F.eY1.XY1.ZY1(4$Y1$e5#F.ij1$Y3#F%0$u3#F$a6#\
F$rD#F$qD#F$oY1#F.zb1(2(2(2(2(2(3$cG#F$jO#F$rO#F$lP#F$ff1#F.zb1(2(2(2(2.ZY1(3(4$e5#F.ij1$Y3#F%0$u\
3#F$a6#F$rD#F$qD#F$oY1#F.zb1(2(2(2(2(2(3.ZY1(4$gk1#F.zb1.qV.sc1.ZY1(5&qy1#F#D#C#B._X1#4(6(4!hi1!W\
j1(E/s7&ty1#F#D#C#B.Xm1._l1$cG#F$fZ1#F.eY1(2.ZY1(3.aY1.WY1._X1$cQ#F.eY1.~l1.ZY1(4$cQ#F.eY1.XY1.ZY\
1(4!dt1$Xr1#F.zb1.ZY1$qe2#F.rV.ZY1.bj1&qy1#F#D#C#B._X1#4(6(5(4!yr1(F/
IsCauSeq.geo_series_const 1 lB$iY3#7#6(2/
IsCauSeq.of_abv_le 7 ZG&dn3#E#C#B#A#1#0(6/u4&eC,YMF#1#3#0.wK(5/pC&sX4#L#J#I#H$q~1#L.lQ.mR$y4#L#L#\
L.wR,ka1F,da1F(6(4#8$q~1#L.lQ.mR$y4#L#L#L.wR,Za1F,da1F(6(4#1#2(9/lA$Zl2#5.wY1.ac1#4!~h1(5/z7&uX4#\
M#K#J#I#G$e2#L%0$f2#L$zY5#L$dbC#L.xi1(2(2(2(3(1.gj1.ka1.dj1!co1!fp1!zn1(B/aH&vX4#O#M#L#K.xZ2.bZ2.\
ls1.cx1.~t1.oW2.is1.Za2#I$gf1#N#N#N$op2#N$eX7#N$na6#N._d1(2(2(2.ct1.yy1(6(1.kt1.jr1#0!yx1!yY2!sx1\
!pa2!ZX2!b~1!tw1(N/h7&tX4#M#K#J#I$q~1#M.vX1.lZ1.za1(4.fa1.ma1$q~1#M.vX1.xa1$y4#M#M#M.~b2.ka1.da1(\
6(4#9#G$pc1#L#L#L.gY1$us3$1#L.yi1.gP.af1(5.bj1(6(1.Za1.ka1#1#0!gi2!fb2.lb2(H/
IsCauSeq.of_decreasing_bounded 4 eT&dn4#F#E#D#C#5#9.gP.jD.bN.zQ.zL.rC.Z8#4#2!yI!mO!bT!xN!~M!_S(L/\
n8&en4#H#G#F#E#B.hU.kX1,ca1F.lX1!cY1;za1F!vb1;ua1F(D/uJ&gn4#M#L#K#J.Zk1.wr1#0(7/zJ&fn4#M#L#K#J.id\
2.b_1#C#G.oz1.ts1.Zk1.wr1!ge2!dd2!qv1!aZ2!hj2(H/
IsCauSeq.series_ratio_test 8 la1&uW6#O#M#L#K._V.fZ1.aZ1.sU.YW1!xZ1!Xa1(B/l2&tW6#O#M#L#K.ab1.db1.Z\
U.sU._V.YW1#0!gc1!la1(D/j3$Zl2#2.rF.ud1#1!ig1(5/nC&wW6#O#M#L#K.~j1$cG#O.cq1.gl1(3.gl1.xj1!Wp1$Xr1\
#O.yY1.gl1!qs1(4(A/0&vW6#O#M#L#K.xj1.gl1.~j1!~s1(8/_3&xW6#6#4(2/nD&xW6#7#5(2/9&yW6#R#P#O#N.lW2#G.\
ha2.Zy1.Yz1.kX2.nW2!vb2#F!se2!jY2(F/
IsChain.directed 1 pC!oC/
IsChain.succ 1 x5$q6.w3#0(2/
IsChain.superChain_succChain 1 q6$Wm4.X3.p5(2/
IsClosed.Icc_subset_of_forall_mem_nhdsGT_of_Icc_subset 7 l8$k2.w7.Y8!f8#0(4/hL$jhC#J#H#7#2#5$tq5#\
J#7#E#6(4(6/_G!tk1/4;xk1F/m6#1/3;or1F/W2!qt1/
IsClosed.inter 3 X4$fy4#5#2#4#1(4/I$fy4#5#2#3#0(4/2$gy4#5#2.T!s4(4/
IsClosed.mem_of_ge_of_forall_exists_gt 1 hH$nfC#H.dC$pZ8.rC.bG#B.~C(4#D#4#5(6/
IsClosed.mono 1 W2$ua8#5#4#2!~1(4/
IsClosed.sdiff 1 y1$Xv3#5#2#3#0(4/
IsClosedMap.closure_image_eq_of_continuous 1 w2$xw2#6.X2.d2!m2!v2(5/
IsCompact.binary_compact_cover 3 Z9$Y1.W7.X8!k8!Y9(4/1$Y1.e6.Y5!p6!a9(4/tT$h7.kU.tb1#L!sc1(4/
IsCompact.closure_subset_measurableSet 1 t4!s4/
IsCompact.closure_subset_of_isOpen 1 l4!k4/
IsCompact.diff 1 z1$Xv3#5#4#2#0(4/
IsCompact.disjoint_nhdsSet_left 1 ZL!YL/
IsCompact.eventually_forall_of_forall_eventually 1 _B$yb7.j5.q5$XYC.j5#7$Ys4.r3(1#7$WYC,j5H$kt2#8\
,OH,RH#4#0(5$Ys4,r3H(1$kt2#8,OH,RH#4#0(5$vcA,d5I,g5I,j5I,n5I,g3I$~nC#9#7#1(3(6^(4^(4$Yb8#7#5#3#2#\
8.g3(6(4/
IsCompact.exists_isLeast 2 XA$x1.p9.X8!z9#0(4/0$Y1.w8.X8!j9!XA(4/
IsCompact.finite_compact_cover 4 uC$eiA#F.v9(2/Xy1$xy7#Y1.yz1.gy1#1#T#0#J#7(8/b3$p4.gh2.b2(2/g2$i\
p7#W1#b1.az1#R#Q#5#H#P(8/
IsCompact.inter_right 2 r4$nY3#8.s3#6!q4(4/y2$nY3#C.k5#9!n7(4/
IsCompact.measure_lt_top_of_nhdsWithin 2 o4$ixB#6#4#3(3/X4$pq8#A#8#7#3#1#2#0(7/
IsCompact.nhdsSet_prod_eq_biSup 1 i9$Wj7#7#3#2.r2.u8!X9(6/
IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed 1 ZC$xX4#A.c5.yA!YC(4/
IsCompact.prod_nhdsSet_eq_biSup 3 q6$cs4#1#5#0.f1(4/p1$Xb8#5#4#3#2#1#0(6/o2$cs4#3#7#2.q2(4/
IsCompact.smul 1 ~1$hy4#6#6#4#4#1.i1#0$cz6#7#6#4#5#3#2(6(8/
IsCompact.vadd 1 ~1$hy4#6#6#4#4#1.i1#0$dz6#7#6#4#5#3#2(6(8/
IsCompactElement.directed_sSup_lt_of_lt 1 tA!sA/
IsCompactElement.exists_finset_of_le_iSup 1 ~O!_O/
IsCompl.compl_eq_iff 1 W3$ww7#5#5,e2E$wuB#5#1(2#2#4#3!~2(8/
IsCompl.disjoint_left_iff 1 m4$i5.z1.u2.Z2!Z4!l4(5/
IsCompl.inf_left_le_of_le_sup_right 2 b8!_7/8$Zf4#8.n2.Y3.b3#4!d8!j8(7/
IsCompl.prod_mul_prod 1 f8$j1$WF$eS#0(1$wi1#2(1$9#3(1$9#4(1$ab8$9#5(1$ZW1#5(1$Yl7#5#2(2#1#0(5#6#6\
|$bb8#7$fQ#6(1$dS#6#5(2#4#3#2#1#0(8^^^^^^^^/
IsCompl.sum_add_sum 1 ~7!_7/
IsCoprime.mul_dvd 3 vC$mg2#B.n7#7.sA.vA(5/y2$xe6#B.eF#9.sA#8#7$lY6#B.eF#9#3(4#4(8/o2$xe6#B.eF#9#7\
#8.vA#5$lY6#B.eF#8#1(4(8/
IsCoprime.mul_left 9 ZI!YI/Q!zI/y3!wM/Q!rN/h5!XT/k2!mV/i4!zZ1/lE!jo1/v2!Zr1/
IsCoprime.mul_right 3 _2$ke2#6#5#4#3#1(5/F$ke2#6#5#4#2#0(5/1$ke2#6#5.f1#4!l3(5/
IsCoprime.neg_left 1 sE&Wn9#8#7#3#6#1#5#0(7/
IsCoprime.of_add_mul_left_left 1 iD$mg2#8.u7#5#1.aA(5/
IsCoprime.of_add_mul_left_right 2 _3$ke2#5#4#3.l3#0(5/1$ke2#5#4#2#3!~3(5/
IsCoprime.of_mul_right_left 2 d3$ke2#5#4#3.u2#0(5/1$ke2#5#4#2#3!e3(5/
IsCoprime.pow_left_iff 1 m6$vx5#2$bN#2#1(2(2/
IsCoprime.prod_left_iff 2 r4$qI.b3.b3,Z4H^$co7#5#0(2(3/p9$Y1.nC$r1.w7.lC(2$pH.lC.w7(2!YE(4/
IsCoprime.symm 1 d9#0/
IsDedekindDomain.HeightOneSpectrum.adicAbv._proof_2 1 uC$kY5.f4$g3.r4.w4.h5.x6.~6(7/
IsDedekindDomain.HeightOneSpectrum.adicAbv_of_algebraMap 1 k8$ka1/
IsDedekindDomain.HeightOneSpectrum.associates_irreducible 1 h2$xp3.O.c1.v1!g2(4/
IsDedekindDomain.HeightOneSpectrum.exists_primeCompl_mul_eq_of_integer 3 j3$ka1/mY1$e~A#B.r1.rR.k\
3.dS#6.qY1(7/a1$x1.iQ.jP!dR!Yd1(4/
IsDedekindDomain.HeightOneSpectrum.exists_primeCompl_mul_eq_or_mul_eq 15 X~1#6!W~1(1/tF!uk2/xZ2!q\
o4/wI!lb5/nT$na2#m1#j1.im5.y_5.a~5(5/r2$WX4#m1#j1.im5.y_5.a~5#9#3(7/j6&zW6#j1#i1.ed6#D#V#W1#H.cc6\
.e~5.c~5#2#A#8!ub6!YZ6(F/1$cO#m1#m1$S^.av5.qv5.ow5!di6(6/qF#W1/_5&~W6#i1#h1.oe5#V$fa3#i1$gp4#i1.j\
e5(2#U(3.rj6#C#U$gY6#i1.je5#V#U(4#1$Xf6#i1$lp4#i1$jo5#i1._d5(2(2#U!zx6(4(B/2$WQ.kj6.oj6&_W6#i1#h1\
.jj6#C#V.oe5$j6.xe5#l1._e5.Zf5.ff5$xB#l1.hg5$dd1#l1.hg5#2.Wu5$d~7#m1,wc5H,fd5H,jd5H$Y1.uu5.rv5.wv\
5$k2.rv5.pw5$h_B$S.rv5.pw5$eq4#m1.qv5#m1$K#n1,qv5H#0(3$K#o1,ow5I#1(3$YL$K#p1,qv5J,ow5J(3,di6J$K#p\
1,qv5J#2(3#1(4$_v4$S,rv5K$S,pw5K(4||^^.ow5.di6$K#m1.ow5.qv5(3$rJ#n1,qv5H#n1$K#o1,qv5I#0(3$YL$K#p1\
,qv5J#1(3#0$K#p1,qv5J,qv5J(3$xA#p1,qv5J(2(4$_v4$S,rv5K$S$H#q1,nt5L,Yv5K,fd5L#2(5(4||^$K#n1,qv5H,q\
v5H(3$YL$K#o1,qv5I,qv5I(3#0$K#o1,qv5I,qv5I(3$xA#o1,qv5I(2(4$~v4$S,rv5J(2^^,ow5H$h7#n1,ow5H,qv5H#0\
(4,di6H(7^$xA#m1.ow5(2$fn1$K#m1.qv5.ow5(3.di6(2(8(4$wl6,nt5H#m1.kw5,yt5H.xi6,fd5H#9#3#1#0(A(4(4(5\
^(4(3(6#3!yX7(9(3/v7&~W6#i1#h1.oe5#V$fa3#i1$gp4#i1.je5(2#U(3.uY7#G#U$gY6#i1.je5#V#U(4#5$Xf6#i1$lp\
4#i1$jo5#i1._d5(2(2#U!zx6(4(B/2$mM.vY7.zY7&_W6#i1#h1.rY7#G#V.oe5.uY7#7!vf7(9(3/x1!th7/1!vh7/
IsDedekindDomain.HeightOneSpectrum.intAdicAbv._proof_2 1 fB$kY5.X3$g3.j3.o3.Z4.i5.m5(7/
IsDedekindDomain.HeightOneSpectrum.intAdicAbv._proof_3 1 lD!hD/
IsDedekindDomain.HeightOneSpectrum.intAdicAbv_le_one 1 r7$le2#3#2(2/
IsDedekindDomain.HeightOneSpectrum.intAdicAbv_lt_one_iff 1 z8$le2#3#2(2/
IsDedekindDomain.HeightOneSpectrum.intValuation.map_add_le_max' 17 dB!aB/3;dBF/X5!gG/3;jGF/v5$fw5\
.J.T.YH(3/z9$da3.eK.eN(2/I$vw1.dN.dK(2/J$da3.eK.iQ(2/2$vw1.hQ.dK(2/lA!Yi1/8$x1.ae1.wc1!ue1!hi1(4/\
z5!fo1/D$x1.qk1.nj1!bl1!to1(4/q4$Y1.hr1.ns1!Wt1!it1(4/e5!ry1/5!xy1/2$Y1._R.nR!hS!_y1(4/
IsDedekindDomain.HeightOneSpectrum.intValuation.map_mul' 2 _J$x6.K.kJ.dJ!tJ(4/y8$x6.K.mS.dJ!tS(4/
IsDedekindDomain.HeightOneSpectrum.intValuation_eq_exp_neg_multiplicity 5 e8$ka1/kH$k2.fM$F$1.pB.\
dM(3$~x2.pB.dM(2!mP(4/3$c6.eH.kG$~x2.pB.iA(2!wP(4/1&vY3.qB.jA$_E.pB.iA!xP(3(3/0$Y1.uB.zD!kE!zP(4/
IsDedekindDomain.HeightOneSpectrum.intValuation_exists_uniformizer 13 v5$whB#4#3#2.a4.j4(5/1!w5/i\
5$ea8.o2.z3.a4$gb8#4#3#2#1(4(4/z3$ka1/g9!mO/ZF!qd1/p4$Y1.sh1._g1!ai1#2(4/0$Y1.hg1.dg1!ug1!fi1(4/n\
4$Y1.jm1.hQ$XH.im1.gQ!tm1(3#1(4/0$Y1.yl1.tl1$XH.xl1.sl1!cm1(3!ym1(4/2&dn1.gW1!~m1(2/3&zZ3.hW1$_E.\
gW1.ZZ1!Xn1(3(2/0$Y1.lW1.cY1!pY1!an1(4/
IsDedekindDomain.HeightOneSpectrum.intValuation_le_one 3 k3$ka1/vF&Zf2.fC.dJ(2/0$Y1.YE.zG!lH!eJ(4/
IsDedekindDomain.HeightOneSpectrum.intValuation_le_pow_iff_dvd 5 k2$ka1/kE$nT.XD.rE$fw5.K.U.s7(3$\
vw4#6.z7.d9(3(4/W7$da3.rI.q7(2/w2$vhB#6#5#4.d9#2(5/d5$Y1.dS$r1.cS.dO(2$pH.dO.cS(2!wV(4/
IsDedekindDomain.HeightOneSpectrum.intValuation_le_pow_iff_mem 2 k2$ka1/q7!y9/
IsDedekindDomain.HeightOneSpectrum.intValuation_lt_one_iff_dvd 9 j2$ka1/u9$j~A#5.K#4.k2.Z7(5/r3$Y\
1.sV.jW1.zW1#0(4/yA$nu3/5$tbB$2$wO.vN!yQ.gI(5/i3$Zh2.fI(1/s2!YX1/0!ZX1/I!sX1/
IsDedekindDomain.HeightOneSpectrum.isNonarchimedean_adicAbvDef 2 q6,c7F/l7$ka1/
IsDedekindDomain.HeightOneSpectrum.isNonarchimedean_intAdicAbvDef 2 i5,_5F/_6$ka1/
IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one 20 k3$oj1/jr1$s~1#L#I.ze1.wg1\
#G(5/9&wX4#I#H$zv4#I#I#I$paC#I$oX7#I$iz7#I._q1(2(2(2.ar1.Wt1(6.bq1.ps1!av1!_s1!~u1(8/i1$p4.br1$ft\
A#I.ep1.vp1(3(2/c1$gt3#J#I!vx1(3/oH!ij2/mG$vw1.iv2.ev2(2/gA$x1.wd3.nc3!be3#1(4/0$Zy4.vp2.Yq2$d_A.\
vp2.Yq2!us2(3#3!fe3(5/k1$ky4#T#S#R#0#F#9(6/U$ky4#T#S#R#0#I#A(6/j3&xX4$X1$2$u1$jW3.vp2.Yq2.c_2.g_2\
.rt2.a~2(6(3.jv2$X1$2$u1$jW3.vp2.Yq2.c_2.g_2.rt2.~_2(6(3.fv2.dZ3.mX3$_E$jW3.vp2.Yq2.c_2.g_2.rt2.a\
~2(6.iv2!YX3(3$_E$jW3.vp2.Yq2.c_2.g_2.rt2.~_2(6.ev2!tW3(3$_E.cZ3.W~2!ca3(3$_E.lX3.b~2!yY3(3!Zk3(B\
/1&w3.vt2.xt2!dk3(3/E$Y1.jg2.Wg2!tg2!sk3(4/2$x1._a2.ib2!vb2!vk3(4/0$c6.sX2.dY2$mZB.p_1.bX2.nW2.qW\
2(4!wk3(4/yN!tc4/t4$sb2#R#O.dn2.sZ4#M#D#5(7/3&yX4#O#N.iZ4.Wb4$j6.uZ4#R.xZ4.Wa4.ca4$ZG#R.ua4.za4(3\
(6.ea4#2!mh4(8/~1$q6.fi4$oy4#S#R#P.ut3#N#M$ka3#S.up2$kb8#S#R#Q(3(3#E#D(9(2/
IsDedekindDomain.HeightOneSpectrum.under._proof_2 1 j4$jW8#8#7#5#4#2#1.l2!a4#3!i4(A/
IsDedekindDomain.HeightOneSpectrum.valuation_def 2 Z3$ka1/qB$eX3.i3#5.l3.r3.X4.X9!nE#0(8/
IsDedekindDomain.HeightOneSpectrum.valuation_exists_uniformizer 1 b3$oj1/
IsDedekindDomain.HeightOneSpectrum.valuation_exists_uniformizer' 1 h3$oj1/
IsDedekindDomain.HeightOneSpectrum.valuation_of_algebraMap 3 a3$ka1/v6$jz5#A#9#8#3#1#0(6/j4!bE/
IsDedekindDomain.HeightOneSpectrum.valuation_of_mk' 3 h4$oj1/h7$jz5#B#A#9#4#1#0(6/u8$ffB._2.fI.qF\
.hG(4/
IsDedekindDomain.HeightOneSpectrum.valuation_surjective 4 u4$oj1/oL&ZR.gH(1/c2$WxC.q1.j2#3(3/C!sS/
IsDedekindDomain.exists_forall_sub_mem_ideal 3 kM$qI.iB.jJ$mt4#A#0(2(3/ua4&yw8#f1#e1#O.pk3#K#G!lq\
3(7/0$cO#f1#f1$S^.aX3.xk3.Yl3!dx4(6/
IsDenseInducing.continuousAt_extend 2 pd1$Zh7#2#F.sa1#1.kb1,Wd1D.xa1#0;id1D(9/l1!Yf1/
IsDenseInducing.extend.congr_simp 1 Z4#8/
IsDenseInducing.extendRingHom._proof_1 2 bD$cO#9#9$S^.x8#5#4#3(6/f6$my4#E#B#8.l4.o4.b5.b5$hd2#E#C\
|.b5(2.e5!n5.Z6.Z6$rr3#E#9|.Z6(2.u6.W8!jJ(G/
IsDenseInducing.extendRingHom._proof_2 8 qJ$dn4#H#H#D.z7.z7.iC,iEF#2(8/E$hn4#H#H#D.z7.z7.iC,iEF#2\
(8/v4$jL#J.eL$yj2#J#J#J,gOE.fK.hK(6$Yh3#M#J.a9.d9#9#1#0(7(4/m2$dk2#M#J#F.y8.~8.o9.r9#B!z9.kA;eRE.\
dL(C/E$dk2#M#J#F.y8.~8.o9.r9#B!z9.kA;eRE#1(C/2$dk2#M#J#F.y8.~8.o9.r9#B!z9.kA;eRE#0(C/0$WR#F.vB.lK\
.dP.nK.fP!zR!WS(8/y1$bo1#M#F.a9.ZA#8#1#0(7/
IsDenseInducing.extendRingHom._proof_3 4 kD$cO#9#9$S^.a9#5#4#3(6/t7$jL#B$~n4.x4#E._4.Z5#4.e8(6._6\
$ejC#E#B.x4.c8.y6.Z5!zK#4(8(4/1$my4#E#B#8.l4.o4.b5.b5$hd2#E#C|.b5(2.e5!n5.Z6.Z6$rr3#E#9|.Z6(2._6.\
f8!cL(G/~1$h7#8$t6.u5#E.x5.W6#3$e2#E%0$f2#E$zY5#E$qe9#E$ny3#E.t4(2(2(2(2(3(6$Y3#8%0$u3#8$a6#8$pe9\
#8$vc5#8.t5(2(2(2(2(3$pw2#E#8.t4.t5#3(5(4/
IsDenseInducing.extendRingHom._proof_4 10 uH$cz4#H.z7.nH#E(4/Y2$av3#D.uC.qJ#A(4/U$dn4#H#H#D.z7.z7\
.uC,uEF#2(8/E$hn4#H#H#D.z7.z7.uC,uEF#2(8/v4$jL#J.kM$yi1#J#J#J,mPE.lL.nL(6$hn5#M#J.a9.d9#9#1#0(7(4\
/m2$dk2#M#J#F.y8.~8.o9.r9#B!z9.kA;kSE.jM(C/E$dk2#M#J#F.y8.~8.o9.r9#B!z9.kA;kSE#1(C/2$dk2#M#J#F.y8\
.~8.o9.r9#B!z9.kA;kSE#0(C/0$bM#F.bC.rL.jQ.tL.lQ!ZT!cT(8/y1$on2#M#F.a9.ZA#8#1#0(7/
IsDenseInducing.extend_Z_bilin 6 zp2$Wz6.Xf2#X1.pi2.wi2.ii2#F#1.gj2#0(9/dA!a_2/yb1$~i4#d1#c1.yf3.\
Zg3.Xa4(5/eX3$Xo6#z1.kn6.Zo6.oo6#f1(5/B!kb7/wP$~i4#~1#_1.Zf7.kf7.n~7(5/
IsDenseInducing.tendsto_comap_nhds_nhds 1 lB$x1.d7.k7!W8!kB(4/
IsField.toSemifield._proof_5 1 zD$WR#4.k1#1#1.a4.w5$xA#4#1(2!xD(8/
IsFractionRing.exists_reduced_fraction 5 gR$loC#F._B#4!dR#3(5/pi1$sb2#U#Q.hm1.mY2#O#A#C(7/j5$sb2#\
U#Q.hm1.YY2#O#A#E(7/i5&wg7#Q#P.ob2.sX2.re2.mb2!oo2(7/2&vg7#Q#P.dh2.ei2.fa2#M.pe2.pm2.sX2.en2#2!Wk\
2!ij2!Xe2!vo2(F/
IsFractionRing.isAlgebraic_iff 4 fj2&yp5#K#G.xb1.qu1.gd1.it1.~j1#7!q_1!zt1!Xt1!dj2(C/xI$dw9#L#K.w\
c1.im2#C.fh1#8#A(8/d3&_p5#K#E.sy2.qy2#6(5/0&zp5#K#E.bw2.qy2.jX3!bW3!jZ3(7/
IsFractionRing.isAlgebraic_iff' 5 hH!gH/zX1$vb8#R#Q.ai1$ht9#R#Q.on1.un1(4._n1$nm8#R.in1.on1(3(6/y\
2;Ws1C/C$Y1.nF.rH!bI!os1(4/YK$YuA#G#D.tc2.Wd2(4/
IsFractionRing.isInteger_of_isUnit_den 4 ZJ$sb2#C#8.r8.xD#6._C.fD(7/u2$dx2#C#8.pD.yD(4/aB&vZ8#8#7\
.uM.XF.fG.vM!sW1!fU(8/E&uZ8#8#7.XF#4.jE.dG.kV!lX1!ZJ!ZX1(A/
IsFractionRing.mk'_num_den 1 ~9$ny4#8#7#6#5#4#3#2#1#0(9/
IsFractionRing.num_den_reduced 1 ~9$ny4#8#7#6#5#4#3#2#1#0(9/
IsFractional.div_of_nonzero 6 sL$nc5.iJ.wJ.cL#A#0(5/kQ$Y1$hO#N.yh1$qN#N%0$YR#N$ez8#N$fbC#N.rZ1(2(\
2(2(3(3$f9#P#2$cD#P%0$iD#P$dz8#P$ebC#P.nU(2(2(2(3(3$yb8#P#O#N.pZ1#L#K#2(7#0(4/1&hn4#N#M.yh1.ei1.a\
f1#6#1!ih1!bm1(9/m8$zb8#Q#P#O.mV#M#L!qu1#B#A(9/~D&in4#O#N.~b1.nZ2!oc2(5/3$uc4#O#O$S^.bb1.~b1.hy1!\
xc2(6/
IsFractional.nsmul._f 1 vK$ko1.l9.l9$S^.h8.rA.nD!uK(6/
IsGLB.bddBelow 1 Y2$j1$rN#0(1$I#1(1#2$_u3#3$_3#3#2(2#1#0(4$nc8$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
IsGLB.frequently_nhds_mem 1 v3$vr4#7.W2.q2.v2!Z3$in3#7#6#3.p2(4(6/
IsGalois.IntermediateField.AdjoinSimple.card_aut_eq_finrank 1 _N&gp3.iE.WF.pK.fD!vJ!iL!yN(7/
IsGalois.card_aut_eq_finrank 1 s~1&lY1.dr1.gs1.ll1.Wl1!ws1!wq1!q~1(7/
IsGalois.mem_range_algebraMap_iff_fixed 4 rE$kc8#8#6.eD.jD#4#2#1(7/a9$_y1#8#7(2/d3$lf9#A#8#9#7#6!\
~Q#3(7/Z1&Z2.rR.zO._L!aS!WS!ZR(6/
IsGalois.normalClosure 1 k6$je2#6#3(2/
IsGδ.iInter 1 a8$WZB#7.U.Z8(3/
IsHausdorff.eq_iff_smodEq 1 oE!nE/
IsIntegral.algebraMap 2 xK$nW6#E#D.lD.YD#7(5/6!xK/
IsIntegral.exists_multiple_integral_of_isLocalization 2 bV$etA#C.dR.zR(3/wc1;_b2F/
IsIntegral.inv_mem_adjoin 2 _M$x1$oS#7.hM.jM(3$mc5.rG.rL.aM(3$Wu5#7.qG.rL.aM(4#1(4/aG$wZB#C.bV#8.\
tX1!_b1(5/
IsIntegral.isUnit 3 _C$vY4#9.YA#8.j2.hA.pA.m2#4(8/1$YcA.rA.YA#8.XB.wB.~B!_C(7/o2$x1$oS#8.WF.YF(3$\
mc5.YA.wD.vE(3$Wu5#8.XA.wD.vE(4#1(4/
IsIntegral.map 2 n9$cpA#K#F#E.j6.z7#A.m6#8(8/z3$k2.Y6.q6!g7!kD(4/
IsIntegral.map_of_comp_eq 1 zN!sN/
IsIntegral.mem_span_pow 1 ZW1$sB#B.cJ.YG$Zw9#C#B#A#9#8#2.wA#6!xU(9(4/
IsIntegral.of_finite 11 ld1$~n5.gI.tH#F.rO.eb1.tI,lx1F(7/~J$kx9#H.wO#G.bO.jQ.ZQ.sQ#D(8/_8$nm3#F.k\
Y2.qY2.yK.yY2!~Z2(6/L!xa2/wH$zn8.ip1.~l2._n2.lo2.uo2#3#2;os2A(8/Y2$pt1#I.up2.~o2!wu2.Xp2(5/7!Yv2/\
YC$tn8.wV.wV.wV.lV.rz2.k~2.n~2.wz2#4#2#1(B/WD$Wq2#H.uv1.h_2.yn3!do3(5/G!uo3/lE!fX4/
IsIntegral.smul 1 YC$x1$yQ#C$_h1#B#C.f6.v5.t6(5$yT$_h1#B#C.f6.v5.t6(5#C$trA#B#C.f6.v5.t6(5(3$aX3$\
yi5.r4$_h1#B#C.f6.v5.t6(5$dW1.r4$qs1.r4$fi3#B#C.Y3.b3#5(5(2(2$dW1$_h1#B#C.f6.v5.t6(5$qs1$_h1#B#C.\
f6.v5.t6(5$ki3#B#C.f6.v5.t6(5(2(2(4.r4.r4$_h1#C#D,f6H,v5H,t6H(5^$pa6.r4$_h1#B#C.f6.v5.t6(5$dW1.r4\
$qs1.r4$fi3#B#C.Y3.b3#5(5(2(2$dW1$_h1#B#C.f6.v5.t6(5$qs1$_h1#B#C.f6.v5.t6(5$ki3#B#C.f6.v5.t6(5(2(\
2(4$Zs5#B#C.Y3.b3#5(5.n3(6.h4(5.Z5$hpA#B#C.Y3.b3#5.n3.h4(7$zrA#8#B#C.f6.v5.t6$aX3$yi5.r4$_h1#B#C.\
f6.v5.t6(5$dW1.r4$qs1.r4$fi3#B#C.Y3.b3#5(5(2(2$dW1$_h1#B#C.f6.v5.t6(5$qs1$_h1#B#C.f6.v5.t6(5$ki3#\
B#C.f6.v5.t6(5(2(2(4.r4.r4$_h1#C#D,f6H,v5H,t6H(5^$pa6.r4$_h1#B#C.f6.v5.t6(5$dW1.r4$qs1.r4$fi3#B#C\
.Y3.b3#5(5(2(2$dW1$_h1#B#C.f6.v5.t6(5$qs1$_h1#B#C.f6.v5.t6(5$ki3#B#C.f6.v5.t6(5(2(2(4$Zs5#B#C.Y3.\
b3#5(5.n3(6#2$ss6#8#B#7.f6#4(5.d4#3#1!~B(D(4/
IsIntegral.tower_top 1 dF#0/
IsIntegralClosure.algebraMap_lift 1 ~7$mc8#H#F#E#C#B#8#7#6#5#4#1#0(C/
IsIntegralClosure.equiv._proof_2 1 bJ$lc8#G#7#E#D#6#B#A#5#4#F#C#9#8#2#3#0#1(H/
IsIntegralClosure.isFractionRing_of_algebraic 5 wN$xb8#9#8#C#B,wBF;mND#0(7/YH$atB#D#G.WJ.gJ#A(5/6\
&hc9#G#F.~b1!ze1(4/~F&ic9#F#E.wW1.zq1#3.hg1!gt1!Xs1(8/s3&jc9#B#A#2#1.ax1!wy1(6/
IsIntegralClosure.isLocalization 8 XG$pp4#I#D.aF.zF.iE(5/qg1$YjC.lZ1#S#K.cY1$pX4#K.~X1(2.tZ1!ow1!\
hu1.zZ1!ev1#3#1(C/0!sw1/0$ZjC.jj1#K#M$pX4#K.~X1(2$bp5#M.hj1(2.rj1!bv1$px8.jj1#K#M.fq1.jq1.rj1$zbA\
.jj1#K#M.kZ1.ij1.rj1$xZA#K#M.kZ1.ij1(4(7(7.xj1!fr1.dm1$fkC#K$pX4#K.~X1(2.dm1$pb8#K.~X1#9(3!tw1(5(\
C/0$bd3#M.Xn1.em1!uw1(4/oU&lg2#K#J.nj2.oo2.lu2#4.qj2#0!Xv2!rn2(A/0&kg2#K#J#4.jj2.nj2!iv2(6/t3&mg2\
#G#F.nx2#2#1!yy2(6/
IsIntegralClosure.isNoetherian 4 oa1$Wl4#R#P(2/jY1$jn5#M#O.rl1.ry1.zy1#1#0(7/cF$vr6#U#M#O.Wh1.ql1\
.lh1#F#J.as2#1#0(B/_F$arA#S#S#K.ew2.cK.cK.gv1.zw2.nv1.bx2.tv1(B/
IsIntegralClosure.isNoetherianRing 1 aB!ZB/
IsIntegralClosure.isTorsionFree 1 mF&zX4#B#8.iA.hE.oD.YC!qE!WF!fF(9/
IsIntegralClosure.lift._proof_2 2 xB$vaA#5#C.x4.Z5.q5(5/0$idC#E#C#B.q6#8(5/
IsIntegralClosure.lift._proof_4 2 wC$ssB#7#E.x4.a5#4#1#0(7/g1&WX6#F#C.j8.q8.p9.g7!mA!xD(8/
IsIntegralClosure.lift._proof_5 2 pB$YtB#5#C.v4.Y5#2(5/0$kdC#E#C#B.w6#8(5/
IsIntegralClosure.lift._proof_7 2 lD$jn5#7#E.z4.b5.s5#1#0(7/g1&f_6#F#C.v8.W9.~9.m7!yA!mE(8/
IsIntegralClosure.lift._proof_9 1 yB$fdC#H#F#E.n8#B#0(6/
IsIntegralClosure.mk'_add 2 p9$hn5#B#A.b5.f5.w5.s4.v4(7/R&Wu7#A#7$_B.g5#B.j5.p5.w5.s4(6#3$_B.g5#B\
.j5.p5.w5.v4(6#2.y5._5!YA!cA!Z7!p9(C/
IsIntegralClosure.mk'_algebraMap 1 cD&wZ8#A#7.m6.k8.i8!zC!gB(7/
IsIntegralClosure.mk'_mul 1 x8$yk3#B#A.p2.m3#5.s4.v4(7/
IsIntegralClosure.mk'_one 1 WB$oa2#8#7.v4.X5.o5(5/
IsIntegralClosure.mk'_zero 1 x9$nW6#8#7.w2.o3#2(5/
IsIntegralClosure.module_free 1 _B$vk5#L.k9#0(3/
IsIntegralClosure.rank 4 oC$vk5#M.zA#2(3/j2$_y1#M#K(2/c9$te6#O#M(2/B&q3.kI.ZK.eJ!WM!hO(5/
IsIntegrallyClosedIn.integralClosure_eq_bot_iff 3 YF$dZB#8#7.q5.y5#4#1(6/0!YF/a1$Y1.Y7.g8!m8!dG(4/
IsLUB.ciSup_set_eq 1 c4$Y1$dY1#7.b2(2$Wf9.o1(1$vlA#7.o1.a2(3$sgA#6#3#0(3(4/
IsLUB.exists_seq_strictMono_tendsto_of_notMem 2 wA$ZwC#D$1#C#3#8.mA.t2#1(8/aC&pZ1.zJ.XK.yH!XL!_M(\
5/
IsLUB.frequently_nhds_mem 1 v3$vr4#7.W2.q2.v2!Z3$in3#7#6#3.p2(4(6/
IsLUB.insert 1 W4$YA$jX4#0(1#1#2$yn2#3(1$~u3#4$dW1#4$qs1#4$lX4#4#3(2(2(2#0#1(4$~b8$qf3#5(1$Y~3#5#\
4(2#3#2#1#0(6^^^^^^/
IsLUB.mono 1 a2$j1$rN#0(1$I#1(1$I#2(1#3#4$ZY2#5$_3#5#4(2#3#1(4$ZY2#6$_3#6#5(2#3#1(4$b3$I#7(1$gD#7\
(1#5#4(4$Xc8$vA#8(1$oX1#8#7(2#6#5#4#3#2#1#0(9^^^^^^^^^/
IsLUB.sSup_eq 1 k1$j1$Zr2#0(1$I#1(1#2$ZY2#3$_3#3$r2#3$tm4#3#2(2(2(2#1#0(4$Yc8$vA#4(1$hz2#4#3(2#2#\
1#0(5^^^^^/
IsLUB.union 1 t8$YA$jX4#0(1#1#2$yn2#3(1$yn2#4(1$~u3#5$dW1#5$qs1#5$lX4#5#4(2(2(2#1#3(4$~u3#6$dW1#6\
$qs1#6$lX4#6#5(2(2(2#1#3(4$Zc8$qf3#7(1$Y~3#7#6(2#5#4#3#2#1#0(8^^^^^^^^/
IsLUB.unique 1 r1$j1$m_1#0(1$I#1(1#2#3$ZY2#4$_3#4$r2#4#3(2(2#2#1(4$ZY2#5$_3#5$r2#5#4(2(2#3#1(4$ac\
8$vA#6(1$wv2#6#5(2#4#3#2#1#0(7^^^^^^^/
IsLUB.upperBounds_eq 1 c3$j1$rN#0(1$I#1(1#2$ZY2#3$_3#3#2(2#1#0(4$Wc8$vA#4(1$oX1#4#3(2#2#1#0(5^^^^\
^/
IsLeast.csInf_eq 1 q3$j1$er2#0(1$I#1(1#2$aY2#3$_3#3$r2#3$yW2#3#2(2(2(2#1#0(4$cc8$vA#4(1$uv2#4#3(2\
#2#1#0(5^^^^^/
IsLeast.directedOn 1 q4$j1$er2#0(1$I#1(1#2$aY2#3$_3#3$r2#3$yW2#3#2(2(2(2#1#0(4$ec8$vA#4(1$uv2#4#3\
(2#2#1#0(5^^^^^/
IsLeast.isGLB 1 w2$j1$rN#0(1$I#1(1#2$aY2#3$_3#3#2(2#1#0(4$fc8$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
IsLeast.mono 1 l2$j1$rN#0(1$I#1(1$I#2(1#3#4$aY2#5$_3#5#4(2#3#1(4$aY2#6$_3#6#5(2#3#1(4$b3$I#7(1$gD\
#7(1#5#4(4$gc8$vA#8(1$oX1#8#7(2#6#5#4#3#2#1#0(9^^^^^^^^^/
IsLeast.nonempty 1 v1$j1$rN#0(1$I#1(1#2$aY2#3$_3#3#2(2#1#0(4$hc8$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
IsLeast.unique 1 p2$j1$m_1#0(1$I#1(1#2#3$aY2#4$_3#4$r2#4#3(2(2#2#1(4$aY2#5$_3#5$r2#5#4(2(2#3#1(4$\
ic8$vA#6(1$wv2#6#5(2#4#3#2#1#0(7^^^^^^^/
IsLeftCancelMul.mulLeftStrictMono_of_mulLeftMono 1 e4$q4$tw3#0(1$uc8#1#0(2$Ww2#2(1$tb3#3#2$vM#3$~\
R#3#0(2(2(3$rc8$jH#4(1$jp3#4#3(2$yq6#4#3#2(3$Yr6#4#1(2#0(5^^^^^/
IsLindelof.compl_mem_sets_of_nhdsWithin 3 d8!c8/5$Y1.p5.i5!~5!i8(4/0$x1.s3.x2!m4!j8(4/
IsLindelof.elim_countable_subcover 1 ~W1$emA#A#D.WU#8#1$skA#A#1(2(6/
IsLindelof.elim_nhds_subcover 3 l9#0/c3#0/z1!pE/
IsLindelof.indexed_countable_subcover 2 oE$zp5#G#E!jE(3/e2$afA#A#4#0#2(4/
IsLocalHom.isField 2 kB!dB/~4$Y1$oS#B._6.kF(3$o8#C#1.XF(3$_iC#C#B#A.~E.iF#7!hG#5#3#1(A#0(4/
IsLocalMax.hasDerivAt_eq_zero 1 g5&ng2#3!f5(2/
IsLocalMaxOn.hasFDerivWithinAt_eq_zero 1 dF&_o3.c9.x7!cF!mE(4/
IsLocalMaxOn.hasFDerivWithinAt_nonpos 3 Wp1$zvC#O#D.Xm1.~m1#B#J.tl1!zo1#1(9/d7&_X4.eu1.gu1.au1#0!\
tu1(5/y5$ws2$0.R$W5$kt1(4/
IsLocalMinOn.hasFDerivWithinAt_eq_zero 2 aD$fn2$ZX3.y6#B.~6.t7$ed3.y6.hA#7(3#4(6.wB$xg3$ZX3.y6#B.\
~6.t7$ed3.y6.hA#7(3#4(6(1$xg3.wB(1(4/v1&xg7$ZX3.y6#B.~6.t7$ed3.y6.hA#7(3#4(6.zA!aD!zE(4/
IsLocalRing.isUnit_or_isUnit_of_isUnit_add 2 a7$fg1#7#6._3#4#3(5/U$u_A#7.W3#1.i5#0(5/
IsLocalRing.maximalIdeal.isMaximal 3 t6!s6/v2!m9/p1$x1._9.c9$XH.z9.b9!hA(3!aB(4/
IsLocalRing.nonunitsAddSubmonoid._proof_1 1 u4$k2.s1.X2!e2$kA.W2!o4(2(4/
IsLocalRing.residue_eq_zero_iff 1 b6$biB#3.M.o1.X1.m1.~1!Y4.a2#0(9/
IsLocalization.algHom_ext 1 p7$apA#H#F#E#D.m5#5#A#3(8/
IsLocalization.coeSubmodule_top 1 s8$sB.e1.n2.Y7!l8(4/
IsLocalization.exist_integer_multiples 1 aG$sb2#C#9#B.jC#7.pB.XC(7/
IsLocalization.exists_integer_multiple 1 Z8$skC#5.W7.c5#1(4/
IsLocalization.isAlgebraic 6 gX1&b2#D#B.fW1.bW1.oQ!fX1(6/I&a2#D#B$pq3.hT$1._O.lT$t~3#D.eT$Yn1$kn2\
#D.oT$xb1#D.eT(2$xb1.oT$Wo1#D.eT(2(2(4#D#D,oTH^$nn2#D.oT$xb1#D.eT(2$xb1.oT$Wo1#D.eT(2(2(4$zm2#D.e\
T(2#3(6(3.YR(6#3.rV$pq3.hT$1._O.lT$t~3#D.eT$Yn1$kn2#D.oT$xb1#D.eT(2$xb1.oT$Wo1#D.eT(2(2(4#D#D,oTH\
^$nn2#D.oT$xb1#D.eT(2$xb1.oT$Wo1#D.eT(2(2(4$zm2#D.eT(2.oQ(6(3.YR(6$pq3.hT$1._O.lT$t~3#D.eT$Yg3#D.\
eT(2(3.YR(6.zT.oQ!rX1!nW1!tU!gX1(D/j3!gb1/h7$r~3#C#B.XB.dI#8.eH.iH#4(8/P$WR#B.Wc1.of1.uc1.qf1#4!d\
j1!mj1(8/W3&d2#B#9#4.uk1._k1.me1.cJ.ke1$yn4.nI.dC.qI.zI.aJ.eH(6$yn4.nI.dC.qI.zI.aJ.iH(6#0!rj1!ye1\
!nj1!ti1(F/
IsLocalization.lift 2 Y9$ix8#8#5._7.h8$Yt5#B$lm4#B#A(2#9#8.y7#5.f8$sy4#B#A#9#8#7#6#3(7$zn5#B#5$f3\
#B.y3(2.k6#2(5#1(A(5/R$uj3#8#5.W8.j8$kx8#8#5._7.h8$Yt5#B$lm4#B#A(2#9#8.y7#5.f8$sy4#B#A#9#8#7#6#3(\
7$zn5#B#5$f3#B.y3(2.k6#2(5#1(A(5(5/
IsLocalization.lift._proof_4 28 aK!ZK/v4$fg1#6.v6.iI.aD.cD(5/n3!lS/X3!nV/Z7!rc1/x1$bM#6.sS.sb1.zc\
1.yb1.Yd1!ie1!ne1(8/Y6$h7#6$gS.XT#C.gG.eT#3.Zg1(6$n5#6#6#6,gj1E.qb1.pT(6$pn2#C#6.r6.w6#3.pb1.oT(7\
(4/5$h7#6$gS.XT#C.gG.eT#3.bg1(6$n5#6#6#6,gj1E$gS.XT#C.gG.eT#3.Zg1(6.ze1(6$pn2#C#6.r6.w6#3.Zg1.hI(\
7(4/F$h7#6$gS.XT#C.gG.eT#3.fg1(6$n5#6#6#6,gj1E.wb1.jT(6$pn2#C#6.r6.w6#3.vb1.iT(7(4/5$h7#6$gS.XT#C\
.gG.eT#3.hg1(6$n5#6#6#6,gj1E$gS.XT#C.gG.eT#3.fg1(6.ze1(6$pn2#C#6.r6.w6#3.fg1.hI(7(4/1$bM#6.sS._e1\
.cg1.Yf1.ig1!yk1!ol1(8/D$h7#6$gS.XT#C.gG.eT#3.lg1(6$n5#6#6#6,gj1E.wb1.pT(6$pn2#C#6.r6.w6#3.vb1.oT\
(7(4/5$h7#6$gS.XT#C.gG.eT#3.ng1(6$n5#6#6#6,gj1E$gS.XT#C.gG.eT#3.lg1(6.df1(6$pn2#C#6.r6.w6#3.lg1.t\
H(7(4/w3$zw5#C#6.XT.an1.x8.eT$Yj4.XT#C#6.Zn1.w8.eT$pbA.XT#C#6.r6.w6.eT;gk1E(7(7#3.bg1.hg1(A/q6$XX\
4#C#9.r6.t7.jr1.ev1.kv1(7/m1$Zp2#C#9#B.s7#7.cv1.rt1(7/G$Zp2#C#9#B.s7#7.av1.lt1(7/W1$Zp2#C#9#B.s7#\
7.iv1.rt1(7/C$Zp2#C#9#B.s7#7.wt1.hv1(7/C$te1#9.vr1.ov1.tt1.qv1.au1!mz1!p_1(8/G$Zp2#C#9#B.s7#7.u_1\
.w_1(7/8$Zp2#C#9#B.s7#7.wt1.lt1(7/3$wj1#9.as1.__1.du1.W~1.ju1!k~1!n~1(8/z7!ld2/Q!ge2/x3!ci2/Z2!gk\
2/c3!nn2/
IsLocalization.liftAlgHom._proof_1 2 lC$pt5#B#6.z6.l7(4/l1$YpA#H#F#6#G.u5#D.k7#4(8/
IsLocalization.mul_add_inv_left 1 ZN$Y~1#7.g4.x8#2.nK(5/
IsLocalization.ringHom_ext 2 c6$wtA#9#5.o4.r4(4/m2$dx2#B#8.t7.n3(4/
IsLocalization.scaleRoots_commonDenom_mem_lifts 7 _B!zB/ZT&Xn9#3.lR.bY1#0$dI.lR#3(2(5/1$Zl2.bY1.o\
X1.rY1!Yf1$_6$1.rY1(2(5/o8$_aA#C#9.XM.dO.tO.gR.rY1(7/q6$dtA#9.Yo1.kp1.gl1.uj1!up1!hu1(7/w1$x1.qv1\
.uv1!Zw1#0(4/w2$gtA#7.fx1.Xz1(3/
IsLocalization.sec_spec' 1 p8$sB#4.W8.q3!i8(4/
IsLocalization.to_map_eq_zero_iff 2 bF$s~1#9#6#8.p7#4(5/6!bF/
IsLocalization.to_map_ne_zero_of_mem_nonZeroDivisors 1 i7!h7/
IsMax.Ici_eq 1 _2$j1$m_1#0(1#1$Wd8#2$_3#2$r2#2#1(2(2#0(3$Zd8$vA#3(1$wv2#3#2(2#1#0(4^^^^/
IsMin.Iio_eq 1 c1$j1$rN#0(1#1$Wv3#2$_3#2#1(2#0(3$Xd8$vA#3(1$oX1#3#2(2#1#0(4^^^^/
IsMin.not_lt 1 i1$j1$rN#0(1#1#2$Wv3#3$_3#3#2(2#1(3$Yd8$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
IsModuleTopology.instProd 4 sj1$oz9#L#G$vb1#L#G.ai1.Wj1(4.gc1!lj1!rj1(6/b9$sy6#I#D#6#F#A#5,eVF!js\
1(8/l1$zy6#I#D#6#F#A#5,iW1F!Xu1(8/6$x1.bO.vO!eP!ou1(4/
IsModuleTopology.isoₛₗ 6 cH$qk6.uC#D#8.mD.xB.YC$udA.uC#N#M#J#I#H#G#F#E#D#8#C#7#B#6.mD$tz6.uC#N#M#\
J#I#H#G#F#E#D#A#C#8#5#7#B#6.mD!YH(J(H(7/t5$rk6.kI#9#E.cJ.mH.tH$vdA.kI#N#O#J#K#H#I#F#G#9#E#8#D#7#C\
.cJ$uz6.kI#N#O#J#K#H#I#F#G#9#6#8#E#B#D#7#C.cJ!wM(J(H(7/WO$ekB.ga1.Za1.tb1.ed1#0(5/jP$gk6#I#N.w_1.\
va2(4/iA$fk6#J#E.vl1.bp1(4/d3!vr2/
IsNilpotent.map 1 ~9!u9/
IsNoetherian.iff_fg 1 _2!v2/
IsNonarchimedean.add_eq_left_of_lt 2 _D$vd6#A#7.h8.Y6.Y6!zD(6/2$_z2#A.Y6.z6.Y6.g6!~D!rC(7/
IsNonarchimedean.add_eq_right_of_lt 2 WE$vd6#A#7.h8.Y6.Y6!~D(6/2$_z2#A.Y6.z6.Y6.g6!XE!rC(7/
IsNonarchimedean.add_le 3 sA!q9/d3.q9/E!~D/
IsNonarchimedean.add_pow_le 1 pD$k2.ZB.mB!rB$hj1#4(1(4/
IsNonarchimedean.apply_intCast_le_one 1 dB$p4.g9$dd8#D#C#B#A#2.a9#9#7#6#4(A(2/
IsNonarchimedean.apply_sum_eq_of_lt 2 yK$kjC#D#C.jC._C!wK(5/6!yK/
IsNonarchimedean.apply_sum_le_sup 2 i5$vYB#8#8#9$hk2#A,g3I#1#0(4^^$tf8#8#7(2(3/gB$maB#C#D#B#3#1.p\
8.n9(7/
IsNonarchimedean.finset_image_add 1 a9$qI.s7.s7,t8H^$ho7#B(1(3/
IsOfFinAddOrder.addOrderOf_pos 1 t1$j1$af1#0(1#1$fk2#2#1#0(3$gd8$vL#3(1$pf1#3#2(2#1#0(4^^^^/
IsOfFinAddOrder.mem_multiples_iff_mem_zmultiples 1 oF$j1$X~2#0(1#1#2$fk2#3$c1#3$W1#3#2(2(2#1(3$ed\
8$vL#4(1$Wc3#4#3(2#2#1#0(5^^^^^/
IsOfFinAddOrder.multiples_eq_zmultiples 1 b2$j1$X~2#0(1#1$fk2#2$c1#2$W1#2#1(2(2#0(3$hd8$vL#3(1$Wc\
3#3#2(2#1#0(4^^^^/
IsOfFinOrder.of_pow 3 ~5$x1.p5.Z4!x5#1(4/s4$wY2#6#3!qA#1(4/c1$Y1.j1._2!q3!yB(4/
IsOfFinOrder.orderOf_pow 1 X7&o2._3.s3.i3!~5!W7(5/
IsOfFinOrder.pow 2 lB$rrC#8#7#6#5#3(5/Y1!fC/
IsOfFinOrder.unit._proof_1 3 h4$rn3#3#2#1.c2(4/n2$dy3$Yy3.z1%0(2!y6(2/N!k7/
IsOfFinOrder.unit._proof_2 3 h4$csC#3#2#1.b2(4/n2$dy3$Yy3.y1%0(2!y6(2/N!k7/
IsOpen.add_closure 2 aG!ZG/zR$phA#6.k2.m2!rh1!Xi1(5/
IsOpen.closure_add 1 kB$Y1.a8$fX2.P.X8$rc5.P.j2.z1(3(3$gnC.P.i2.X8.z1(4$tr3.P$rc5.P.j2$yv4.P.P.P$\
ta6.P$hi4.P$tp5#6$tr5#6$_t5#6.g2(2(2(2(2(2#0#2(6(3$yv4.P.P.P$ta6.P$hi4.P$tp5#6$tr5#6$_t5#6.g2(2(2\
(2(2(2.xA._9(6$nmA#6.g2#0#2(4(4(4/
IsOpen.exists_iUnion_isClosed 4 kH$giA#9$1#1#7#0(5/h3$pg1$d2.u9$WW1$wU!nJ!vK(6/g2$WD$1$t9$1$YD(2(\
2/v3$k2.nP.zP!dQ!_Q(4/
IsOpen.interior_eq 1 w1$ugA#3.e1#1!k1!v1(5/
IsOpen.mem_nhdsSet 1 s2$clB#4#3#1#2(4/
IsOpen.mem_nhds_iff 1 _3$ld8#5#4#3#2#1#0(6/
IsOpenMap.of_sections 1 s8$sB.y3.f7.q4!l8(4/
IsOpenMap.preimage_closure_eq_closure_preimage 1 t2$fw1#7._1.a2!j2!s2(5/
IsOpenMap.preimage_closure_subset_closure_preimage 2 s5$p4.k3$md8#6#5#4#3#2#1.b3(7(2/2$x1.t1.j1!n\
2!u5(4/
IsOpenMap.preimage_frontier_eq_frontier_preimage 1 y4$nd8#7#6#5#4#3#2#1#0(8/
IsOpenMap.prodMap 1 r4!q4/
IsOrderedCancelMonoid._proof_1 1 Y6$j1$mi1#0(1$rN#1(1#2#3#4$b3#5$_3#5#3(2$n5#5#5#5$a7#5$eL#5$dA#5\
$XB#5$l3#5#4(2(2(2(2(2#2#1(6$n5#5#5#5$a7#5$eL#5$dA#5$XB#5$l3#5#4(2(2(2(2(2#2#0(6(4$b3#6$_3#6#4(2#\
2#1(4||||#3#4#5$b3#6$_3#6#4(2$n5#6#6#6$a7#6$eL#6$dA#6$XB#6$l3#6#5(2(2(2(2(2#1#2(6$n5#6#6#6$a7#6$e\
L#6$dA#6$XB#6$l3#6#5(2(2(2(2(2#0#2(6(4$vd8$uC#7(1$pW2#7#6(2$wt1#7#5(2#4#3#2#1#0(8^^^^^^^^/
IsOrderedMonoid._proof_1 1 ~5$j1$mi1#0(1$rN#1(1#2#3$b3#4$_3#4#2(2#1#0(4#5$b3#6$_3#6#4(2$n5#6#6#6$\
a7#6$eL#6$dA#6$XB#6$l3#6#5(2(2(2(2(2#3#0(6$n5#6#6#6$a7#6$eL#6$dA#6$XB#6$l3#6#5(2(2(2(2(2#2#0(6(4|\
|||#3#4$b3#5$_3#5#3(2#1#0(4#6$zd8$uC#7(1$pW2#7#6(2$wt1#7#5(2#4#3#2#1#0(8^^^^^^^^/
IsOrderedMonoid._proof_1._to_additive_1 1 t5$od8#7#6#5#4#3#2#1#0(8/
IsOrderedMonoid.toMulLeftMono 1 l2$j1$mi1#0(1$rN#1(1$zy4#2#1#0(3$ma3$uC#3(1$pW2#3#2(2$wt1#3#1(2$b\
k4#3#2#1#0(4(4^^^^/
IsOrderedMonoid.toMulRightMono 1 s2$j1$mi1#0(1$rN#1(1$zy4#2#1#0(3$xy4$uC#3(1$pW2#3#2(2$wt1#3#1(2$\
bk4#3#2#1#0(4(4^^^^/
IsPiSystem.pi 1 vJ!uJ/
IsPowMul.map_one_le_one 4 c7$~s1.w2$bS(2/B&hl8.g6.t1!d7!d6(4/w3&cB.r9#0(2/I&bB.r9#0(2/
IsPowMul.restriction 1 d6$voA#A#9.k5.e5#6(5/
IsPreconnected.intermediate_value₂_eventually₂ 2 y8$x1._7.b8!u8#3(4/G$x1.~8.X9!f9#2(4/
IsPrimal.mul 1 Wc1$x1.YZ1.bZ1!~Z1!~b1(4/
IsPrime.to_maximal_ideal 5 ZQ$Y1.pO.nP!_P#1(4/0$Y1._M.pO!cP!ZQ(4/~B!Zc1/s3&Zl6#I#H._a1.YX1#6#2#5#\
1(8/0&Yl6#I#H._a1.YX1#2!xf1(6/
IsPrimitiveRoot.isUnit 2 W5$rn3#5.U#2.Z2(4/z1!t6/
IsPrimitiveRoot.pow_inj 5 Y9!X9/b4$lb1#4#5#0(3/g1$h7#G.jD.tB!iE(4/M$my5#5#E#4#0$hb5#4#E#5#2(4(5/2\
&il8.z3#5#4!eD!hF(5/
IsProperMap.isClosedMap 1 w2!v2/
IsProperMap.isCompact_preimage 2 Y4!X4/l6$Y1.o7._8!l9!nA(4/
IsRegular.of_ne_zero 1 j2$We8#4.Z1#1$wc8#4.Z1,k1E;q1E#1#0(6$be8#4.Z1,k1E;b2E#1#0(6(5/
IsRegular.smul_eq_zero_iff_right 1 x6$jt3#7#7.s2$Xe8#8#7#6#5#4#3#1#0(8#2.W3.W3!q6(8/
IsRelPrime.isCoprime 3 wB$Y1.zA.sA!cB!vB(4/3$Y1.b3.e5!r5!zB(4/0$x1.b3.a2!W4!_B(4/
IsRightRegular.left_of_commute 2 a3$nx6#7#6#5#2#4#2(1(5/G#4#1(1/
IsScalarTower.Invertible.algebraTower._proof_1 1 t1$dx2#3#2.I.N(4/
IsScalarTower.algebraMap_apply 1 h9!g9/
IsScalarTower.algebraMap_eq 1 wD$tr3#8$f_7#9#8#8$waC#9#8$cdA#9#8$Xw8#9.sC(2$by8#9#8.sC.lD(4(4(3$_\
z7#A#9#9.l8#0$di5#9%1$ur9#9$xY5#9$xb3#9$wv8#9.sC(2(2(2(2(3(6.o7(6.p7$ftC#8#A#9.sC.k8.lD._6#1#0.o7\
(A(4/
IsScalarTower.algebraMap_smul 1 l9$etC#8#A#9.g2.n4#4#3#2#1#0(A/
IsScalarTower.of_algebraMap_eq 1 _E$tsB#B#A#8#7#5.~8#1(7/
IsScalarTower.of_algebraMap_smul 1 oB!hB/
IsScalarTower.of_compHom 1 v3$stA#6#5.a2.e2(4/
IsScalarTower.op_right 1 r8!k8/
IsScalarTower.right 3 qA!jA/2!sA/0!tA/
IsScalarTower.smulHomClass 2 aC!ZC/3!dC/
IsScalarTower.toAlgHom._proof_1 1 _F$h7#8.p5._8$ce8#A#9#8#7#6#5#4#3#2#1#0(B(4/
IsSemisimpleRing.ideal_eq_span_idempotent 2 se1!re1/2!ue1/
IsSepClosed.hasEnoughRootsOfUnity 4 z8$pY1#6#5(2/yG&uE.aP#5.eK!oP!cN(5/4&iR.oB.sD.tE.fA.nG#5!YE!g\
G!mC!ZK!xP(B/bE&jR$hg6.ed1$cR.ed1$oc1.ed1$qpA.pV.tV.YW1(3(2(2#3(3#A.bd1.lc1#1!Ye1!zc1(7/
IsSepClosure.isGalois 1 u2$vs2#5#4(2/
IsSepClosure.of_isAlgClosure_of_perfectField 1 f6$ksB#6#4#5#3#2(5/
IsSeparable.tower_bot 1 nE$pp4#A#9.qD.jE.hD(5/
IsSigmaCompact.isLindelof 1 b2$c6.q1.f1!Y2#0(4/
IsSimpleModule.instIsNoetherian 1 l3$odC#5#3.Y1.b1#1!k3(6/
IsSimpleOrder.booleanAlgebra._proof_1 3 kB$aa6#6.x3#1.~4.f5$k2$b3#6.g4#1.m4(4.n4$Wd6#6.e4.k4#1(4#\
0(4(6/u1$vh6#6.d4.x4.m4(4/6$k2$b3#6.g4.yB.m4(4$K#6.yB.m4(3$Wd6#6.e4.k4.yB(4!eD(4/
IsSimpleOrder.booleanAlgebra._proof_2 2 v9$k2$b3#6.i3.p4.m7(4$K#6.m7.p4(3$yg4#6.g3.n4.m7(4!j9(4/d\
2$Xf4#6.W3#1.r4.t3$k2$b3#6.i3.p4#1(4$K#6#1.p4(3$yg4#6.g3.n4#1(4#0(4(6/
IsSimpleOrder.booleanAlgebra._proof_3 3 zB$YuB#7.y2.k3.i5(4/u2$uU#7.qC.n3.xC.x3.b3.m3!hE(8/L$vh6#\
7.y2.Z3.i5(4/
IsSimpleOrder.bot_ne_top 2 o9$x1.u8$s5$_a1.u8!n9(2$vP#B.Z7(2(4/m2$x1.qB$s5$_a1.qB!YC(2$vP#B.c8(2(\
4/
IsSimpleOrder.completeLattice._proof_2 1 gF$wW6#9.z7.Z8.o8!fF(5/
IsSimpleOrder.distribLattice._proof_1 2 tA$auB#7.Y9.hA.c4(4/l3$_l3#7.s3.sB(3/
IsSimpleOrder.equivBool._proof_2 4 ~6$YX1.b6.e6$Yz4#6#4#3#2(4(3/9!W7/o1$cg6#6#5.X6(3/6!z8/
IsSimpleOrder.equivBool._proof_3 4 r5$YX1.x4._4$Yz4#6#4#3#2(4(3/8!r5/q1$cg6#6#5.j6(3/6!p7/
IsSimpleRing.injective_ringHom_or_subsingleton_codomain 5 tA$Y1.z7$i1.W6.e7$_u5.W6$wyA#6.~5(2(2(3\
$yyA#6#4.e7(3#0(4/n1!eC/h3$oa2#7#6.kC#3#2(5/l1$x1.mG.gD!XH#0(4/3$_uC#5.z4!eH(3/
IsStrictOrderedRing.isDomain 1 ~8$qd8#A.t6.g5!n7(4/
IsStrictOrderedRing.toContinuousInv₀ 1 qh1$hxC#A.bH.fg1.kA,xRC,hSC(6/
IsStrictOrderedRing.toNoMaxOrder 1 p3$la8#4.W3$sd8#4.g3#2!n3(4(3/
IsStrictOrderedRing.topologicalRing 1 pD$iY3#5#4(2/
IsSupClosedCompact.wellFoundedGT 1 o3!n3/
IsTop.atTop_eq 1 v3$q4$ba2#0(1#1$le8#2$vM#2#1(2#0(3$ja8$cW1#3(1$wi5#3#2(2#1#0(4^^^^/
IsTopologicalAddGroup.of_nhds_zero 2 oH$Y1$i1#9$gf1#9#9#9._7.nF.j8(6.sF(3$i1#9.nF$gf1#9#9#9._7.sF\
#1(6(3$orB#9#8.nF#1.sF(5$xoB#9.fF.j8#0#1(5(4/H!xH/
IsTopologicalAddGroup.of_nhds_zero' 1 vJ!mJ/
IsTopologicalAddGroup.regularSpace 3 qU$tX4#F.iP.dS.xR!dU!pU(6/i3$Y1.XW1.cX1!yX1#0(4/1$tX4#F.iP.x\
R#A!qU!YY1(6/
IsTopologicalAddGroup.rightUniformSpace._proof_3 1 rU$lhB.YS#H.kT#D.rT(5/
IsTopologicalAddGroup.t2Space_of_zero_sep 1 z8!y8/
IsTopologicalRing.of_norm 6 _Q&Wp3#M#K#J#I#A.tP#5#9!yQ(9/2&~o3#M#K#J#I#A#5#7.aP.tP#2!bE!_Q(C/tD&X\
p3#D#B#A#9(4/sB&Zp3#K#I#H#G.xo1.vo1!eq1!lq1(8/2&Yp3#K#I#H#G.jo1.vo1.xo1#8!Wp1!oq1(A/g2&ap3#D#B#A#\
9.or1.jY1.~r1!es1(8/
IsTopologicalSemiring.toIsModuleTopology 1 p1$av3#3#1.i1#0(4/
IsUltrametricDist.algNormOfAlgEquiv._proof_3 1 mI$qiC#7#7.oA.sD.sD.~A;eIE#2#1#0(A/
IsUltrametricDist.algNormOfAlgEquiv._proof_4 1 wI$cX4.WE#7#7.gG.gG.fE$yr6.WE#9#7#7.xD.~4.~4#5#5$Z\
7.WE#7#7.iI(4!tI(B(7/
IsUltrametricDist.algNormOfAlgEquiv._proof_7 1 hL$_q2.a4#9.y3#7.Y4#5.k4!cL.u9#1.jC(B/
IsUltrametricDist.ball_openAddSubgroup._proof_2 3 xA$x1.g9.j9$ef4#7#6#3#4(4#1(4/o1$x1.zA.WB$ef4#7\
#6#2#4(4#0(4/2$Y1.k4.y4$ef4#7#6.j4#4(4!mC(4/
IsUltrametricDist.dist_eq_max_of_dist_ne_dist 6 _4$aW2$0$4.~2.Y3#0(5/i2&mu2.~2.Y3.c5#0!b7(5/1&_6.\
Z3.Y3.b3!_4!i7(5/H$W_2$0$4.~2.Y3#0(5/h2&ou2.Y3.~2.c5#0!b7(5/3&nu2.~2.c5.b3.o8.Z3!b7!W9!~7!iA(9/
IsUltrametricDist.invariantExtension._proof_1 3 vE$rY3$0.i8$pY3#9#7#7.X8.e8.e8#5#5$kz2#9.X8#7#6#5\
#7.e8#5#4(9(9.u3.y6.n9#0!uE(8/5$rY3$0.i8$pY3#9#7#7.X8.e8.e8#5#5$kz2#9.X8#7#6#5#7.e8#5#4(9(9.u3.W7\
.r9#0!_E(8/1&~X4.h6.y6.W7.o9.s9!dC!vE!~E(8/
IsUltrametricDist.invariantExtension._proof_3 1 i9&P.y5.W6!Z9(3/
IsUltrametricDist.invariantExtension._proof_4 1 XD$kz2#8.oC#6#5#4#6.sC#4#3(9/
IsUltrametricDist.invariantExtension._proof_5 2 ~A$yXA.s3,w7F$ln3#8.yA#1(3.r6(4/6&x5.o6.s6._7.x5!\
~A!o9(6/
IsUltrametricDist.invariantExtension._proof_6 3 _D$rY3$0.W8$pY3#9#7#7.r7.y7.y7#5#5$kz2#9.r7#7#6#5\
#7.y7#5#4(9(9.u3.p6.b9#0!zD(8/5$rY3$0.W8$pY3#9#7#7.r7.y7.y7#5#5$kz2#9.r7#7#6#5#7.y7#5#4(9(9.u3.t6\
.f9#0!ZE(8/l2&al6.t6.p6.c9.g9!sF!_D!oG!aE(8/
IsUltrametricDist.isNonarchimedean_algNormOfAlgEquiv 1 xI$siC#7#7.fD.uC.uC.sD;pIE#2#1#0(A/
IsUltrametricDist.isNonarchimedean_invariantExtension 2 oC$ss4$0.m9$rs4#9#7#7.h9.u5.u5#5#5$oa6#9.\
h9#7#6#5#7.u5#5#4(9(9.u3.y7.hC#0!nC(8/7$ss4$0.m9$rs4#9#7#7.h9.u5.u5#5#5$oa6#9.h9#7#6#5#7.u5#5#4(9\
(9.u3._7.sC#0!vC(8/
IsUltrametricDist.isNonarchimedean_norm 5 _F$vxB#4.rE.g2(3/Z5$ff8#4#4.rE.rE.gJ$feC#4.WJ$x_9#4.fF(\
2$uf9#4.rE(2.fJ(5$ZnC#4.xK.x3(3#1(8/5&lR.X4.iJ.eI!pJ!YL(5/f1&lR.a4._L.iL!YM!iM(5/B&kR.z3.b4.gE$f8\
$0.q2.eI.iL(4!zM!_F!pM(7/
IsUltrametricDist.isUltrametricDist_of_forall_norm_add_le_max_norm 1 j8&jl8.l2.i4.d7.b5.r2!x5!h8!\
Z8!j6(9/
IsUltrametricDist.isUltrametricDist_of_forall_norm_add_one_le_max_norm_one 2 wM$sjC$0$g1$4.oE!dM.\
aG.g2;nMC(8/h1&zw8$f8$0.kE$E$0$0$0$r4$0$rA(2.mE$G$0$P.oE(3(6.g2(4.oE$f8$0.kE$E$0$0$0.kL$E$0$0$0$r\
4$0$rA(2.mE$G$0$P.oE(3(6.oE(6.vL(4.pE.cD.gD$W9#6.xB$zi1#6#6#6.rC.WE#2(6(3.XE$G$0$P.oE(3!wM!WO#0!b\
O!dI!tI!XI$_5$0.mF.oE;kNE(4$kn3#6.v6.WE(3(I/
IsUltrametricDist.isUltrametricDist_of_forall_norm_natCast_le_one 7 p6$ou2#6#5.X4#1(4/q8&aW3.u5.w\
2;bFF.d9(4/_H$xpC#7.o8.hR.dT(4/mE$c6$V$1$o4#5.~H(4.dk1$qa4#5(1$c6$t5$1.zP.fQ$fN.~H(1#5(5$V$1$o4#5\
.~H(4$bt1.~H#5(2#0(4(4/E&lc9.fj1.dj1!wl1(3/Z3!gp1/p5&kc9.fH.sM.aV.vX1.dI.pL.lV.ZJ!aN!XY1!fU!sY1!h\
X1!kT!_u1(F/
IsUltrametricDist.isUltrametricDist_of_forall_pow_norm_le_nsmul_pow_max_one_norm 12 Y8$vF/f8&fs4.\
dE.tC.nF(3/b5&ya3$f8$0.t4.z3.iC(4$G$0$P.jC(3#2$_5$0.nJ.jC$mA$0$v4.jC.mK&x4.jC$mN$0$4.z3.iC(4(2(5(\
4#1$Y1$V$0.jI$m1$0%0$i2$0$u2$0.Yb1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.nJ(2(2(2(2.jC(3(4$V$0.jI$m1$0%0$\
i2$0$u2$0.Yb1(2(2(3.jC(4$p5$0.nJ$e1.W8.jC(5&x4.jC$mN$0$4.z3.iC(4(2(4(6/Y6&b7.uM.xL.tL!qR!dQ(5/y4&\
ki1#3#0(2/b6&x4$f8$0.fM.z3.vT(4$mN$0$4.z3.vT(4(2/1$tN$0$iI$e1.pY1!_7$oH!uc1#3(8/Y1$x1.ya1.fb1!xc1\
!yd1(4/0&ew5.aa1.ua1.~Z1.pU!qa1!zd1(6/h1&ue2#5#3(2/x3&zl8.mf1.rf1.uf1!xf1!aj1(5/9&~2.n4.w4.j4!s6!\
lj1(5/
IsUltrametricDist.nnnorm_natCast_le_one 1 XA$wW4#6.Z7#1(3/
IsUltrametricDist.norm_add_eq_max_of_norm_ne_norm 3 p9.jB/M$p4.v9#0(2/W2&ga3.d5._2.Y3.h2.l7!w6!YC\
!kB!jA(9/
IsUltrametricDist.norm_add_le_max 1 g9$XY6#4#3#0(3/
IsUltrametricDist.norm_add_one_le_max_norm_one 1 z6&YW1.o2.l5.Y3!x6!k6(5/
IsUltrametricDist.of_normedAlgebra 3 w3!v3/l6$se8#6$keA#6$vf9#6$Wg9#6#4(2(2(2$yf9#6.Z9(2#1#0(5/s1\
&aB.lB.~7!~B!gA(4/
IsUltrametricDist.subtype 1 ~3&Q.p1.z1!z3(3/
IsUniformAddGroup.cauchy_iff_tendsto_swapped 1 x5$ibB.V#4.x1.e2.a3(5/
IsUniformAddGroup.cauchy_map_iff_tendsto 2 d7$hlB.e1.i4#5.p4.w5.p2.l3(7/A$i3.U.n3!g7(3/
IsUniformAddGroup.comap 1 Y4$Y1$ve8#9#8.h2#4.f2(5$K$cv5#9(1.h2.h2(3$_dC#9#8.h2#4.f2(5$xA$cv5#9(1.\
h2(2(4/
IsUniformAddGroup.isRightUniformAddGroup 4 YB$hbB.w3.w3.b9#0.d4(5/a7$ca2#5#5.gH.iH!~H!cI(6/5!dI/Y\
1$i5.e4.YC.cA!lJ!_C(5/
IsUniformAddGroup.rightUniformSpace_eq 1 i7$sB.a1.g1.v3!b7(4/
IsUniformEmbedding.isDenseEmbedding 1 l2$te8#7#6#5#4#3#2(6/
IsUniformInducing.completeSpace_congr 2 d4$wJ.W1.n2!W4(3/1$i5.S.g1.W1!f2!e4(5/
IsUniformInducing.isUniformAddGroup 1 d6$~e8#2#E#D#1#9#8#0.f5#3(9/
IsUniformInducing.uniformContinuous_iff 1 r7$i3.X3.a4!j7(3/
IsUnit.div_div_cancel 1 u3!n3/
IsUnit.div_eq_div_iff 1 zB$ex6#7.l1#5#4#3#2$dx6#7.q9#4#2(4#1#0(9/
IsUnit.div_eq_iff 1 k5!d5/
IsUnit.div_self 1 k4!d4/
IsUnit.eq_div_iff 1 i5!b5/
IsUnit.eq_one 1 p4!g4/
IsUnit.mul_div_cancel_left 1 z4!s4/
IsUnit.mul_div_cancel_right 1 a4!z3/
IsUnit.mul_div_mul_left 1 v6!o6/
IsUnit.mul_left_eq_zero 1 g4$ct6#4#3,k1F#2$rtB#4.L#2#1#0(5(5/
IsUnit.mul_mul_div 1 g4!X4/
IsUnit.mul_one_div_cancel 1 h4!Y4/
IsUnit.multisetProd_iff 2 u4$qI.k2.k2,c4H^$g~8#3#0(2(3/g6$WdB#5.d1#2#1(4/
IsUnit.one_div_mul_cancel 2 i4$Xf8#3#2#1#0.a2(5/8!i4/
IsUnit.prod_univ_iff 2 Y4$Wi1.l2.l2,b1H^$x8.l2$zy2#5#3#0(3(2(3/A$i3.V.c1!b4(3/
Isometry.completion_extension 6 x8$ry6.n2.n2#8.v4.v4.~7,o6F!i8(8/E$yy6.n2.n2#8.v4.v4.~7,o6F!i8(8/\
S$yX6.n2.p9(2/0$ne4$0.d4.l4.x4$j~1$0.l4$cd2$0.X6(2(3.~6.h7!h9!dA(9/o3$hz4#B#A#9#8#5#4#1#0(8/E&zb1\
.sA.YB.xB.pA!ZE!xD!iD(7/
Isometry.norm_map_of_map_zero 2 j8&b7.Y7.c3.t5!b8!q7(5/1&wV.X4.z2.c3!X5!k8(5/
Isometry.preimage_setOfPred_dist 1 W4$hz4#8#7#6#5#4#3#0#2(8/
LDL.diag_eq_lowerInv_conj 3 lN#0/iM&pg2#B#A.gh1.ue1.xS!di1!xj1(7/5&og2#B#A.sW1.yR.xS.oZ1!kY1!oT!d\
a1!~j1(A/
LDL.isLowerTriangular_lowerInv 1 _8.WI/
LDL.lowerInv_orthogonal 1 o4$gf8#B#A#9#5#3(5/
LE.le.ge_iff_eq 1 p1$q4$Ww2#0(1#1#2$xO#3$vM#3$~R#3#2(2(2#1#0(4$of8$cW1#4(1$uf3#4#3(2#2#1#0(5^^^^^/
LE.le.gt_or_le 1 ~1$sm2.h1.j1.Z1!u1!_1(5/
LE.le.lt_iff_ne 1 r1$q4$Ww2#0(1#1#2$xO#3$vM#3$~R#3#2(2(2#1#0(4$qf8$cW1#4(1$uf3#4#3(2#2#1#0(5^^^^^/
LSeries.convolution_congr 1 v4$WR.y1.j2.n3.p2.p3.r2!n4!u4(8/
LSeries.convolution_def 1 zE!qE/
LSeries.norm_term_eq 1 d9#0/
LSeries.term_convolution 2 qQ&j2.kD.nD$G$3$yB.sD(3$G$3$yB.jI(3._D$G$3$t4$3$l5$3$m5$3$d6$3.rA(2(2(\
2(2.oF(3.xD$G$3$t4$3$l5$3$m5$3$d6$3.rA(2(2(2(2.cE(3!lQ!hG!gF!cJ(C/6&i2$w1.i1$3.o8.o1.eB(5$G$3$yB.\
q7(3$w1.i1$3.kA.o1.i1$E$3$3$3,x1H$E$3$3$3,x8H#5$nB$1$1#0(3(1#4$a9$1$1#0(3(1(6$G$3$yB,q7H(3(6^(5.l\
2!rB!wQ(6/
LSeries.term_convolution' 2 fX1$p4.wW1#1(2/5!kX1/
LSeries.term_delta 6 f4&ta1.~2!Y4(2/o4$aX1/b4$p4.z4#0(2/5&Xu7.w4.u7.Y7$G$3$t4$3.W6(2.q7(3.Z5!W8!~\
8!ZD!~A(9/Z1#1/b1&Yu7.Z5.w4.qD$G$3$t4$3.W6(2.uD(3!XF!lE!aF(7/
LSeriesHasSum.convolution 1 pB$ku5$3.b4$pbC$3.b4$cd2$3.jB(2(3(3/
LaurentPolynomial.C_apply 3 b7#0/9!c7/f2!o9/
LaurentPolynomial.invert_C 1 vA$hc6#3.f9.h7.i9.l7#1.u7!bA(8/
LawfulMonad.mk' 21 YC#A#3#2#0.w9(4/8!YC/kA#C#5#4#3#0.nK.rK(6/R#E#5#4.WI._L(4/y4#8#3#2#1#0(4/d7#A#\
3.tP#3#1.eT.mX1(6/W1#C.YT#4.cT.dX1(4/Z7#C.fd1#3.jd1.yf1(4/~2#B.o7#2#1.kj1(4/6!Wl1/x2#5#4#3#0#1(4/\
B#6.o7#2.xl1#1(4/7!mo1/nC#D.zr1#5#4#2.et1.ez1(6/i1#E#7#6#5#4.ct1.m_1(6/P#G#7#6.X9.y~1(4/c5#C.im1.\
xp1.tp1#0.wZ2.xb2(6/F#E.pZ2.wp1.uZ2.ob2(4/x1#C.im1.tp1#3#0.nY2.ee2(6/R#D.zr1.wp1#4#2.lY2._d2(6/R#\
F.dY2#5.jY2.rf2(4/
Lean.Data.AC.Context.evalList_append 3 e3$c6.p2$s5$q6.p2#0(2$_6.6.C(2(4/x5#1#0(1/x5$r3.bE$bv1$1#3\
#2(3(2/
Lean.Data.AC.Context.evalList_mergeIdem 7 d4$q6.e2$fO.c2!r3(2(2/n7!nB/rJ$q6.vU$bv1$1#7#6(3(2/4$kA\
.vU!lV(2/k6$r3.xa1#4(2/k1!gd1/X2#0/
Lean.Data.AC.Context.evalList_removeNeutrals 1 vE#0$_6.6.m1(2(1/
Lean.Data.AC.Context.evalList_sort_congr 2 mB$q6.YB$qF.XB$_6.3.Z1(2(2(2/4$kA._9!mB(2/
Lean.Data.AC.Context.evalList_sort_cons 5 kB$kA.nA!fB(2/r3$kA.mE!WF(2/hH$q6.vV$bv1$1#4.s1(3(2/3$k\
A.vV!mW1(2/G$kA.tW1!XX1(2/
Lean.Data.AC.Context.evalList_sort_loop_swap 3 Y9$kA.b8!z8(2/d5$kA.yD!cE(2/F$kA.jE!sE(2/
Lean.Data.AC.Context.eval_norm 7 ~9$nd1/R!oA/z2#0/F!ZE/e3#2/A!tH/y1!qJ/
Lean.Data.AC.Context.mergeIdem_nonEmpty 8 x1$c6.c1$s5$q6.c1#0(2$_6.2.8(2(4/i1#0/o3$q6.e5$bv1$1#5.\
v4(3(2/3$kA.e5!x6(2/0$dX1.z4.e5!c6!~6(4/d3$r3.h9$bv1$1#4#3(3(2/M$kA.a7!xA(2/0$dX1.z4.a7!t7!~A(4/
Lean.Data.AC.Context.toList_nonEmpty 3 y1$q6.P$bv1$1#0.C(3(2/4$kA.P!y1(2/Z4$q6.w5$bv1$1#3.t5(3(2/
Lean.Data.AC.evalList._sparseCasesOn_1.else_eq 1 Z5#3/
Lean.Data.AC.evalList.eq_3 1 k4!b4/
Lean.Data.AC.insert_nonEmpty 8 _1$q6.S$bv1$1#1.E(3(2/4$kA.S!_1(2/h3$q6.x3$bv1$1#3.i3(3(2/3$kA.x3!\
l5(2/0$dX1.m3.x3!v4!p5(4/g1$q6.u5$bv1$1#5.e3(3(2/3$kA.u5!~6(2/0$dX1.m3.u5!h6!Z7(4/
Left.neg_nonpos_iff 1 r6$ae1.w2.X2!j6(3/
Left.nonneg_neg_iff 1 q6$ae1.w2.X2!i6(3/
LinearEquiv.apply_ofBijective_symm_apply 1 _A!tA/
LinearEquiv.arrowCongr 2 mM$jd7.cD.oD$qh4.cD.oD.lH.xH$xz4#c1#b1#a1#Z1#Y1#X1#W1#V#U#T.oC.rC#Q#P#O#\
N#M#L#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2#1(c1(5(3/d1$wd7.cD.oD$qh4.cD.oD.lH.xH$xz4#c1#b1#a1#Z1\
#Y1#X1#W1#V#U#T.oC.rC#Q#P#O#N#M#L#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2#1(c1(5(3/
LinearEquiv.arrowCongr._proof_1 1 wa1$jg8#c1#b1#Y1#X1.wL.xK#Q#P#M#L#I#H#A#9#3#2.qW1(H/
LinearEquiv.arrowCongrAddEquiv._proof_3 2 jP$uk6.aJ#V#U.nN.pI.xJ$tdA.aJ#Z1#Y1#R#Q#F#E#8#7#V#U#N#M\
#J#I.xJ!dP(H#3.zL.XM(A/8!jP/
LinearEquiv.congrLeft 2 yE$nd7.x8.d9$rh4.x8.d9.uC.aD$yz4#A#A#A#A#F#E#G#G#8#8#8#8#C#B#D#D#6#5#4#4.\
p8.p8.p8.p8.p8.p8.p8.p8$qa2#A#8(2$qa2#A#8(2$qa2#A#8(2$qa2#A#8(2$eY2#A#8(2$eY2#A#8(2$eY2#A#8(2$eY2\
#A#8(2#1$a_4#A#G#8#D#4(5(c1(5(3/D$_d7.x8.d9$rh4.x8.d9.uC.aD$yz4#A#A#A#A#F#E#G#G#8#8#8#8#C#B#D#D#6\
#5#4#4.p8.p8.p8.p8.p8.p8.p8.p8$qa2#A#8(2$qa2#A#8(2$qa2#A#8(2$qa2#A#8(2$eY2#A#8(2$eY2#A#8(2$eY2#A#\
8(2$eY2#A#8(2#1$a_4#A#G#8#D#4(5(c1(5(3/
LinearEquiv.funCongrLeft._proof_1 2 z3$ob3#9#7(2/fD!cH/
LinearEquiv.funCongrLeft._proof_2 2 z3$ob3#9#7(2/eE!bI/
LinearEquiv.funCongrLeft._proof_3 1 Z3$ob3#7#5(2/
LinearEquiv.funCongrLeft._proof_4 1 Z3$ob3#7#5(2/
LinearEquiv.map_zero 1 b8$Y1$ra7#B$Y~6.c3#C,j5E.r4#0$qm2#C%0$oo2#C.p3(2(3(6$lr9#B%0$YYB#B.W4(2(3(\
3$qa7#C$qm2#C%0$oo2#C.p3(2(3$qm2#C%0$oo2#C.p3(2(3(3$ig8#E#D#C#B#A#9#8#7#6#5#4#3#2#1#0$qm2#C%0$oo2\
#C.p3(2(3(G$rq4#C$qm2#C%0$oo2#C.p3(2(3(2(4/
LinearEquiv.ofBijective 1 u8$Yw7#D#C$~_6$xg8#F#E#B#A#5#D#C#9#8#7#6(B#D#D#D^$mh8#F#E#D#C#B#A#9#8#7\
#6#5(B#3(5#0(4/
LinearEquiv.ofEq 2 j7$ld7.Z6.c6$Wq5#7.Y6.b6$X_4#8#7#6#5#4#3#2#1(8(4(3/9$yd7.Z6.c6$Wq5#7.Y6.b6$X_4\
#8#7#6#5#4#3#2#1(8(4(3/
LinearEquiv.ofIsUnitDet._proof_1 1 md1$h7#C$kY1.c4#9.f4.s4.WE$ir2.wA#C.bE.oE.YN#0(6(6.sE$tq3.c4#9\
#C.s4.WE$ir2.wA#C.bE.oE.YN#0(6.rE$ch8#E#E#C#9.r3.r3.Z4.W4#A#7.x3.YN#3!pb1#0(F(8(4/
LinearEquiv.ofIsUnitDet._proof_2 2 cN$YX2.x9#D._9.hA.sJ.wK!ZN#0(8/8!cN/
LinearEquiv.ofIsUnitDet._proof_4 2 oM$YX2.x9#A._9.hA.YJ.cK!lM#0(8/8!oM/
LinearEquiv.ofIsUnitDet._proof_8 1 eP!dP/
LinearEquiv.ofIsUnitDet._proof_9 1 eP!dP/
LinearEquiv.piCongrRight 2 mB$id7.m4.o4$sh4.m4.o4$jj5#9#7#9$g6#8#0(1$h6#8#0(1$e6#8#0(1#6#0(1(2(2(\
2^(3$kj5#9#6#9$bi2#7#0(1$ei2#7#0(1$di2#7#0(1#4#0(1(2(2(2^(3$mh4#9#7#6#9$g6#8#0(1$h6#8#0(1$e6#8#0(\
1#6#0(1(2(2(2^#9$bi2#7#0(1$ei2#7#0(1$di2#7#0(1#4#0(1(2(2(2^#9$c_4#B#B#9#9,s3H,s3H,w3H,w3H#8#0(1#7\
#0(1#6#0(1#4#0(1#5#0(1#3#0(1#2#0(1(F^(6(5(3/B$vd7.m4.o4$sh4.m4.o4$jj5#9#7#9$g6#8#0(1$h6#8#0(1$e6#\
8#0(1#6#0(1(2(2(2^(3$kj5#9#6#9$bi2#7#0(1$ei2#7#0(1$di2#7#0(1#4#0(1(2(2(2^(3$mh4#9#7#6#9$g6#8#0(1$\
h6#8#0(1$e6#8#0(1#6#0(1(2(2(2^#9$bi2#7#0(1$ei2#7#0(1$di2#7#0(1#4#0(1(2(2(2^#9$c_4#B#B#9#9,s3H,s3H\
,w3H,w3H#8#0(1#7#0(1#6#0(1#4#0(1#5#0(1#3#0(1#2#0(1(F^(6(5(3/
LinearEquiv.piCongrRight._proof_1 1 oF!fF/
LinearEquiv.piOptionEquivProd._proof_2 1 kC$r3.Z7$al5.Q.X1.~4.g6.l5.X7$pq4.Y1.m7(2(7(2/
LinearEquiv.piOptionEquivProd._proof_3 1 lH$r3.YC$al5.Y1.f1.~8.XB.o9.WC$pq4.g1.lC(2(7(2/
LinearEquiv.prodCongr 2 zC$od7.d7.g7$th4.d7.g7.eA.zA$nh4#F#D.y9.bA#E#C.wA.nA$d_4#G#G#B#B.~6.~6.Z7\
.Z7#F#E#A#9#6#5#2(F$e_4#G#G#B#B.~6.~6.Z7.Z7#D#C#8#7#4#3#1(F(A(5(3/H$~d7.d7.g7$th4.d7.g7.eA.zA$nh4\
#F#D.y9.bA#E#C.wA.nA$d_4#G#G#B#B.~6.~6.Z7.Z7#F#E#A#9#6#5#2(F$e_4#G#G#B#B.~6.~6.Z7.Z7#D#C#8#7#4#3#\
1(F(A(5(3/
LinearEquiv.submoduleMap._proof_3 1 n9!m9/
LinearEquiv.submoduleMap._proof_4 1 _I!zI/
LinearEquiv.submoduleMap._proof_6 1 yO!pO/
LinearEquiv.symm._proof_1 1 ~H!uH/
LinearEquiv.toContinuousLinearEquivOfBounds._proof_1 1 qA$uh4.h5#E#D.Y6$o1#E$c1#E$W1#E$Z1#E.Y5(2(\
2(2(2$x5#D$fW1#D$eQ#D$Yf1#D.d5(2(2(2(2$qo5.h5#G#F.q4.t4#6#5#4#3#E#D.Z5.e5#8#7$_z4#G#F#E#D.q4.t4.Z\
5.e5#8#7#6#5#4#3(E!nA(H(7/
LinearEquiv.toContinuousLinearEquivOfBounds._proof_2 1 cB$uh4.i5#D#E.Z6$o1#D$c1#D$W1#D$Z1#D.Z5(2(\
2(2(2$x5#E$fW1#E$eQ#E$Yf1#E.e5(2(2(2(2$qo5.i5#F#G.s4.v4#5#6#3#4#D#E.a5.f5#7#8$_z4#F#G#D#E.s4.v4.a\
5.f5#7#8#5#6#3#4(E!ZB(H(7/
LinearEquiv.toEquiv_injective 5 Wf1#9/G#8/3#2/1#1/4$ph8#U#T#S#R#Q#P#O#N#M#L#K.ZZ1.iZ1!wf1(E/
LinearIndepOn.image_of_comp 1 c8$ahC.b5.m5#A#8#7#6#5.c7.e6(9/
LinearIndepOn.insert 2 cA$Xt5#A#9.w4.z4#6.bA(6/o5$Y1.xC.zE!qF#1(4/
LinearIndepOn.insert' 4 YE$WiB#B#A.cA.fA#6.WB(6/z7#2#1#0(2/a1!xM/7$p4._F!bN(2/
LinearIndepOn.span_extend_eq_span 1 j5$iV.b2.Z3.X3$XsA#8#7.W2.Z2#4.X3#2!h5!v3(9(4/
LinearIndepOn.subset_span_extend 3 _B$iV.v1.m3#2$Zq5#7#2(2(4/r8$iV.v1.o3.d3$Zq5#7.d3(2(4/3$x1$uG.\
h2.e3.p3(3$uG.v1.f3.q3(3$~mA.h2#7.p2.e3.p3(5!sK(4/
LinearIndepOn.union 1 ~b1$k2.XE.~E!pF!_b1(4/
LinearIndependent.cardinalMk_le_finrank 1 Z7!X7/
LinearIndependent.cardinal_le_rank 1 _2$c6.n1.q1$viB.c1.l1(2!z2(4/
LinearIndependent.cardinal_lift_le_rank 1 o8$fg4.f2(1/
LinearIndependent.disjoint_span_image 3 ev1$xY4#M#M.zh1#L#J#J.ai1#I.ki1#H.qh1(B/C!iv1/s2!hy1/
LinearIndependent.finite_of_isNoetherian 1 vB!mB/
LinearIndependent.finite_of_le_span_finite 1 YB&v3$qu7$nM#9#9$n3#A,W7H$X7,W7H#A,Z7H(3#4#0(5^(2.u9\
(2.X8.e8!jA!WB(5/
LinearIndependent.linearCombinationEquiv._proof_2 2 fT$x1.yN.mL!sO!eT(4/2$x1$f9.tE$vi8#6#6.e1.l2#\
3#3.c3.t3.Y4.g4.y2!cF.xC(D.oF(3.YD$xi8#6#6.e1.l2#3#3.c3.t3.Y4.g4.y2!cF.xC(D!hT(4/
LinearIndependent.map_of_injective_injectiveₛ 2 rC!qC/k3!ZG/
LinearIndependent.ne_zero 1 vB$xY4#9#9.b2#8#6#6.a4#5.m4#4.w3(B/
LinearIndependent.of_isLocalizedModule 11 ~C!_C/pL$zY4#T#T#M#L.nF.nF#K#I#J#H.dQ(B/ya1$ud1#L.ga2.o\
b2$Xu4#C#L#9#I.nb2(5(4/6$ud1#L.ka2.vb2$Xu4#C#L#9#I.ub2(5(4/W4$sX6#L,rW18.ea2.ob2.vb2#6(6/p4!hm2/e\
B!qx2/v3$sb2#W1#V#U.no1#R._m2._x2(7/i1$sb2#W1#V#U.no1#R._m2.Zy2(7/y3$ez4#X1.WY3.dY3#1#0;qa3E(6/P$\
ez4#X1.WY3.Xb3#1#0;kb3E(6/
LinearIndependent.pair_iff' 1 rG$rd2.bA.yA.cB$qX2.W2(1(4/
LinearIndependent.restrict_scalars 3 rC!iC/fD$p4.cO!tP(2/Y2$dtC#G#I#H.yJ.aL._R.fG#8#0.jG(A/
LinearIndependent.span_eq_top_of_card_eq_finrank' 2 v8&o2._6.m6.h6#1!r8(5/2$XqA#A#9#8#7#6#3.a3;v8\
F(8/
LinearIsometry.comp._proof_1 2 ~B$sg8#I#H#F#E#C#B#9#7#6#4#3#2.o6(D/v4$tg8#J#I#G#F#D#C#A#8#7#5#4#1\
#0(D/
LinearIsometry.inner_map_map 2 wX1&cl6#A#8.yJ.YF.sJ.yE.eC!pX1!lW1(9/B&bl6#A#8.v5.gH.YI.sJ.yJ.eC.i\
5.i9.hA.jC.pC!kK!aG!aR!_T!wX1(I/
LinearIsometryEquiv.injective 1 f4$te7$wz4#E#D#A#9#8#7#6#5#C#B.i3.n3#2#1(E#C#B$zz4#E#D#C#B#A#9.i3\
.n3#2#1#8#7#6#5(E.e4(5/
LinearIsometryEquiv.instEquivLike._proof_3 1 hA$gg8#H#G#F#E#D#C.t8.y8#5#4#B#A#9#8.dA.fA#1#0(I/
LinearIsometryEquiv.piLpCongrLeft._proof_1 2 ab2$av9#D#7._2#6.yZ2;fZ27.Zb2(7/V$bv9#D#B.a4#9.Yc2;f\
Z27#1(7/
LinearIsometryEquiv.piLpCongrLeft_single 1 fQ$ed7._9.kJ$gr4._9.kJ._P._J.bL.iN(6$gr4._9.kJ.YI.rI$h\
q4._9,kJH|._P._9,kJH|$ev4,_9H,kJH,rIH#0(4^$jq4.kJ,_9H|._J.kJ,_9H|$ev4,_9H,kJH#0,_PH(4^.bL.rI!yM(6\
.YI!ZQ(6$hq4._9,kJH|._P._9,kJH|$hv4,_9H,kJH,rIH#0(4^$jq4.kJ,_9H|._J.kJ,_9H|$hv4,_9H,kJH#0,_PH(4^.\
iN.rI!yM(6.YI!ZQ(6(6!ZQ!yM(6/
LinearIsometryEquiv.surjective 1 f4$we7$wz4#E#D#A#9#8#7#6#5#C#B.i3.n3#2#1(E#C#B$zz4#E#D#C#B#A#9.i\
3.n3#2#1#8#7#6#5(E.e4(5/
LinearIsometryEquiv.toContinuousLinearEquiv 4 e9$md7#E#D$ow4#E#D.v6.c7$qa3#G#F#E#D#C#B#A#9#8#7#6#\
5#4#3#2(F(5(3/G$zd7#E#D$ow4#E#D.v6.c7$qa3#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2(F(5(3/H$__7#E#D.v6.c7$qa3\
#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2(F(5/G$z_7#E#D.v6.c7$qa3#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2(F(5/
LinearLocallyFiniteOrder.isMax_of_succFn_le 1 fC$x1.nB.qB!bC#0(4/
LinearLocallyFiniteOrder.le_succFn 2 p2!o2/w1!j4/
LinearLocallyFiniteOrder.succFn_le_of_lt 2 b7$c6.X6.s4!i6!a7(4/0$x1.s4.v4$ek1.q4.j3.l4!v5(4!b7(4/
LinearMap.BilinForm.sum_right 1 W5$cx2#9#9#8#9.f1.f1#6.g1#5.W2.s1(B/
LinearMap.CompatibleSMul.intModule 2 nE$grA#6#6#A#9#5#5.a6.d6#4#3.~5(B/kU$gjC#A#9.g6.v6.Z7.w8!nE#\
2#1#0(A/
LinearMap.GeneralLinearGroup.toLinearEquiv._proof_1 2 w4$YX2.j1#5.m1.z1.y2.h4!t4#0(8/8!w4/
LinearMap.GeneralLinearGroup.toLinearEquiv._proof_2 2 w4$YX2.j1#5.m1.z1.y2.h4!t4#0(8/8!w4/
LinearMap.IsScalarTower.compatibleSMul 1 gJ!ZJ/
LinearMap.applyₗ'._proof_5 1 e9$Yh8#D#B#A#9#7#6#5#4#1#0(A/
LinearMap.codRestrict._proof_2 1 bD!yC/
LinearMap.coe_det 1 wZ1$ko4.YF.jE.gH.lH.oG.xD!uZ1#1(8/
LinearMap.comp._proof_2 3 vB$zh8#J#I#G#F#D#C#A#9#7#6#4#3.t7.w7(E/8$r3.l6!wB(2/L$wYC#G(1/
LinearMap.comp._proof_3 3 jH$iy8.a5#M#L.~B#J#I.Y7.nD.q5!fH#2#1#0(D/i3$v_4#L#K#I#H#F#E#C#B#9#8#6#3\
.WC.ZA(E/c1!uL/
LinearMap.comp_zero 4 ZK!yJ/0!ZK/0!aK/0!bK/
LinearMap.compl₂._proof_2 1 gL$Zh8#W1#S#S#R.m9.t8#N#J#J#F.z9.gA#B.wA.hB#4.Z9.XD#3#1#0(L/
LinearMap.compl₂._proof_4 2 zI$qcA#U#S#P$fo5#U#P$o3#P$y2#P$o1#P.uM(2(2(2$cp4#U#P$o1#P.uM(2$Wp4#U#\
P$ew1#U#L(2.uM$yX5#U#P#L#D#9(5(5(4(4$ho5#S#P$o3#P$y2#P$o1#P.uM(2(2(2$ep4#S#P$o1#P.uM(2.~M(4(4#5(6\
/x9$ah8#W1#S#S#R.m9.t8#N#J#J#F.z9.gA#B.wA$ui8#T#U#S#O#P#K#L#C#D#8#9#G#J#7$rcA#S#U#P$ho5#S#P$o3#P$\
y2#P$o1#P.uM(2(2(2$ep4#S#P$o1#P.uM(2.~M(4(4$fo5#U#P$o3#P$y2#P$o1#P.uM(2(2(2$cp4#U#P$o1#P.uM(2$Wp4\
#U#P$ew1#U#L(2.uM$yX5#U#P#L#D#9(5(5(4(4!zI(6(F#4.Z9#4$ecA#W1#S#N#J#4(5.yL#3#1#0(N/
LinearMap.compr₂._proof_2 2 td1$_i8#Q#M.dL#O#I.WU#8.nU#4#2#1(B/z1!if1/
LinearMap.compr₂._proof_3 3 jj1$ki8#R#N.WN#P#J.lY1#9.WZ1#4#2#1(B/p1$ji8#R#L#K#P#H#G#C#8#3#2.pe1(B\
/9!Yl1/
LinearMap.compr₂ₛₗ._proof_1 1 l3$l_4#A#6#9#8#7#5#4#3#2#1#0(B/
LinearMap.continuous_of_isClosed_ker 13 pX1$us5#C#C#A#C.vL.vL.yL.lM#8.pM.uM(B/t2$re2#C#A#C.vL.yL.\
lM#8.pM#4.mQ#1(B/l4$Xg9#C.rL(2/4!~e1/of1&r~6.pl2#0(2/u7&s~6.~v2$G$0$t4$0$l5$0$m5$0$d6$0.su2(2(2(2\
(2.bt2(3$_5$0.su2.bt2$mA$0$v4.bt2._k2&r~6.bt2#1(2(5(4#1$Y1$V$0$l2$0.mm2(2$m1$0%0$i2$0$u2$0$p6$0$y\
5$0$o6$0.su2(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.su2(2(2(2(2.bt2(3(4$V$0$l2$0.mm2(2$m1$0%0$i2$0$u\
2$0$p6$0$y5$0$o6$0.su2(2(2(2(2(2(3.bt2(4$p5$0.su2$e1.pv2.bt2(5&r~6.bt2#1(2(4(5/0&aB.vs2.ct2!du2!i\
w2(4/hC$re2#N#L#N.~q2.Wq2.hr2#J.lr2#F.as2#3(B/b8&xZ8#N#M.Zs2.di3.Zy2.nh3.Wd3.sX3.rz2.pz2.hy2$cn3#\
N.tg3.Zs2#0(4$cn3#N.tg3.Zy2#B(4!fg3!gf3!ee3!vc3!YX3(I/gv1$re2#W1#U#W1.zt4.Wu4.kz4#S.oz4#O#9#3(B/Z\
3&cg6.xe5.rg5#7!jh5(4/2&yZ8.xe5#B.rg5.sc5#6!kh5!vf5(7/1&yP$aX7#W1.~y4._c5.z_4(4$jf9#W1.xa5._c5(3#\
B!Xc5!oh5(5/
LinearMap.definition._proof_4._@.Mathlib.LinearAlgebra.Determinant.3313153336._hygCtx._hyg.2 1 t9\
$fh8#9#8#7#6#5#4#3#2(8/
LinearMap.det_conj 4 ol2!hl2/dA!sv2/gL$byB.xD.ry2.nb3.qe3.dg3!mk3(6/Z9$ayB.aI.Zm3.bm3.eo3.np3!tt3\
(6/
LinearMap.det_smul 1 xE$a_B#6#0.nB.nC(4/
LinearMap.det_toLin' 1 r7$dt2#5.T#3(3/
LinearMap.det_toMatrix' 1 n6$sn8#5.h1#3(3/
LinearMap.det_zero 2 oC$jw8.Y2#3.p2.z2.k3(5/G&_w8#3#2$X~6._2.Y2.X3.d3.k3$c_7#3.Y2.Y2$vaC#3.Y2$qh8\
#3#3#3#5#5.m1.m1._1._1#1#1.u1$iX7#3#5.q4$fW1#5$eQ#5$Yf1#5#4(2(2(2.s9(5.u9(E(3.b5.Y7(6(6.j5.Z7.a4!\
XB!pC!tA(9/
LinearMap.det_zero'' 2 q2$Zv8#7#6.z1.W2#3#2#0(7/wA&hY2#8#6.r5;jDF(4/
LinearMap.disjoint_ker 1 ~C$i3.b3.k6!tC(3/
LinearMap.disjoint_ker_iff_injOn 3 xJ$_Y4#C#B#A#9.Y3.~3.b3.Z4#4#3#2(B/m1$k2.l9$r1.u5.j9(2$jb2.j9.\
u5(2!bL(4/0$i5.f4.j9.u5!vB!iL(5/
LinearMap.eqLocus 1 h7$zp6#B.w4$Yn6#B#A.w4$br1#A$ax1#A#6(2(2$Zj4#B#A,q5F.X5$oW2#A$br1#A$ax1#A#6(2\
(2(2,Z6F$j_4#D#C#B#A#9#8#7#6#5#4#3(B#2(8$Zj4#B#A,q5F.X5$oW2#A$br1#A$ax1#A#6(2(2(2,Z6F$j_4#D#C#B#A\
#9#8#7#6#5#4#3(B#1(8(6(3/
LinearMap.equivOfDetNeZero._proof_1 1 ZJ$ad3#7.dI.ZE#0(4/
LinearMap.exists_extend 2 yN!xN/1!zN/
LinearMap.exists_leftInverse_of_injective 2 gg1$pgB#H#G#8.Wc1.ua1(5/0!gg1/
LinearMap.ext_iff 1 kA$lW7.n2#A,d3F,q3F#1#0(6/
LinearMap.ext_on 1 t7$og8#G#E#C#B#A.b6#2#0(8/
LinearMap.ext_ring 1 hJ!gJ/
LinearMap.finrank_range_add_finrank_ker 1 dE&ha3.o9.e8.k8.W6!cE!ZD(6/
LinearMap.finrank_range_of_inj 1 Z6.a4/
LinearMap.flip 1 f7$do5#I#K#B$go5#I#B$YW3#B$aW3#B$lW2#B$uo1#B#8(2(2(2(2$dp4#I#B$lW2#B$uo1#B#8(2(2\
$Xp4#I#B$ew1#I#E(2$uo1#B#8(2$_X5#I#B#E#8#4(5(5(4(4$eo5#K#B$YW3#B$aW3#B$lW2#B$uo1#B#8(2(2(2(2$ap4#\
K#B$lW2#B$uo1#B#8(2(2$_o4#K#B$a~1#K#G(2$uo1#B#8(2$vX5#K#B#G#8#5(5(5(4(4#3(6/
LinearMap.flip._proof_1 3 rE$~h8#O#N#G.y6#K#J#D.Z8#A.q8#5#3#1#0(E/2$zx1.y6#F.~6.i7.cA.cD!rE#2(8/8\
!uE/
LinearMap.flip._proof_2 3 _J$qi8#O#N#G.y6#K#J#D.Z8#A.q8#5#3#2#0(E/2$zx1.y6#F.~6.i7.ZB.bG!_J#1(8/8\
!XK/
LinearMap.iSupIndep_map 3 rA$x1$wr2$lj4#A,Ww17(2$oi3#C#A#9#7#5.X9(6$oi3#C#A#9#7#5.v7(6(3$wr2.x4.X\
9.v7(3$isA#C#A#9#7#5.X9.v7(7$xr2$lj4#A,Ww17(2$oi3#C#A#9#7#5.v7(6(2(4/ik1!wu1/z4$c6$nb3#K.hk1,lt1D\
$ks5#L#L#K#J#I#I#H#G#F#E.zc1#D.qc1(D#4(5.td1$lrA#L#L#K#J#I#I#H#G#F#E.zc1#4#D.qc1(E$kqA#L#K#I#H#F$\
ks5#L#L#K#J#I#I#H#G#F#E.zc1#D.qc1(D#4!hv1(8(4/
LinearMap.injective_iff_surjective 1 zG$k_4#6#5#4#3#2#5#3#2#1#1$_6$1$tX5#6#5.Z2.k2#2(5(2#0(C/
LinearMap.injective_iff_surjective_of_finrank_eq_finrank 3 rS&bp3.tJ.zJ.cP.nJ#3!ZQ!oS(7/W7&cp3.tJ\
.zJ.aY1.xQ#3!uY1!pZ1(7/3$i5.kB.rE._A!vZ1!lG(5/
LinearMap.instAdd._proof_1 2 iB$ii4#B$kI#B#7(2.h6.j6.o6(5/_1$ii4#B$kI#B#7(2.t6.x6.z6(5/
LinearMap.instNeg._proof_1 1 mA$r3.r5!eA(2/
LinearMap.instSMul._proof_1 1 g9!X9/
LinearMap.instSub._proof_1 1 ZB!wA/
LinearMap.inverse._proof_1 2 ZB.x7/w1$yh8#G#F#E#D#C#B#A#9#8#7#6#5.j5.l5(E/
LinearMap.inverse._proof_2 1 jG.cC/
LinearMap.isClosedEmbedding_of_injective 1 oK$xs5#L.eJ(2/
LinearMap.isCompl_of_proj 7 yA!xA/_B!wM/W5!xR/R#0/w2!oV/ZD$yY4#9#9#7.vD.z5.z5.W6.ZE#5.hE.mE(B/q2!\
bl1/
LinearMap.isUnit_iff_isUnit_det 1 qO!jO/
LinearMap.isometryOfInner._proof_1 3 zA$uoC#A#5#8#4#3.W7(6/g1$voC#A#9#8#7#6#0(6/6&sH.f7.e9.X7.XA!\
eC!zA!mB(7/
LinearMap.iterateMapComap_le_succ 4 cO!aO/0$xm3.WF.fF.WM.wL.yL!cO!tM(7/K$xm3.WF.fF.bM.WM.yL!xO!dO\
(7/7$x1.uC.lB!wD!ZP(4/
LinearMap.ker_coprod_of_disjoint_range 5 qW1!pW1/d4$ZrA#H#H#C#9#F#F.cE.fF#A#7.mF(B/X6$g_B#9.ZX1.t\
P.jX1!yg1(5/b3!Zk1/cB$Y1.qh1.ph1$cJ.lh1.ph1!to1(3!gv1(4/
LinearMap.ker_eq_bot_of_injective 3 p5!o5/w9$_Y4#E#D#C#B#A#9#8#7#6#5#4(B/r2$uw7#E#D.oG#4#1#0(6/
LinearMap.ker_eq_top 1 hA$pg8#D#B#9#7#5.f6#1#0(8/
LinearMap.leftInverse_apply_of_inj 1 p9$xq3.g4#9,t6F,a7F.p5.w5!n9#0(8/
LinearMap.leftInverse_comp_of_inj 2 dA$r3.f9#0(2/0#0/
LinearMap.lflip 1 uC$do5#M#O#F$go5#M#F$YW3#F$aW3#F$lW2#F$uo1#F#C(2(2(2(2$dp4#M#F$lW2#F$uo1#F#C(2(\
2$Xp4#M#F$ew1#M#I(2$uo1#F#C(2$_X5#M#F#I#C#8(5(5(4(4$eo5#O#F$YW3#F$aW3#F$lW2#F$uo1#F#C(2(2(2(2$ap4\
#O#F$lW2#F$uo1#F#C(2(2$_o4#O#F$a~1#O#K(2$uo1#F#C(2$vX5#O#F#K#C#9(5(5(4(4#7(6/
LinearMap.lift_rank_le_of_injective 1 _6$irA#9#9#8#7#6#6#5#3#4#2.q3(B/
LinearMap.linearIndependent_iff_of_injOn 1 dM!WM/
LinearMap.llcomp._proof_4 1 cG$uh8#K#J#H#G#E#C#B#9#8#6#4(B/
LinearMap.lsmul._proof_1 1 x6$ch3#7#7#5.c2.c2$xsC#7#5$km4#7#6(2$~q3#7#5$yt1#7$km4#7#6(2(2.g1.Z2(5\
(4#1#2#0(9/
LinearMap.map_mul_of_map_mul_tmul 3 aa1!zZ1/vL$~m5#L.go1.po1.gt1.ro1.it1#1#0(8/hE$~m5#J.YY2.gY2.n\
b2.iY2.qb2#1#0(8/
LinearMap.map_sum₂ 1 bA$frA#P#O#H#F#L#K#E#C#B#9#6(B/
LinearMap.mkContinuousOfExistsBound₂._proof_4 1 eY2$_h8#M#K#J.kG.qi1.qF.zi1.fj1.lj1.rk1#6#4#2#1(E/
LinearMap.mkContinuous_norm_le' 1 fD&~M.XC#2.bC.eD.WD(5/
LinearMap.norm_mkContinuous₂_aux 1 jP&~w8.dK.lJ.cM.aK.qJ!uN!hP!wK(8/
LinearMap.pi_apply_eq_sum_univ 5 XG$sqA#9#9.n2#8#6#6.w2#5.c3#4.k2(B/4!bG/4!cG/qB$bi8#B.rH#A#8._H#\
7.eI#6#3.jJ.mK(B/5!WS/
LinearMap.projectionOnto_of_proj 1 wE$lg8#8#6.a4.d4#4.sC!jE#0(8/
LinearMap.quotKerEquivRange._proof_1 1 O$fcA#1.A(2/
LinearMap.quotKerEquivRange._proof_6 1 j3$gcA#8.h2(2/
LinearMap.range 1 q4$wn6#A#9.p3.Z4#0(5/
LinearMap.range_eq_bot 1 c8$Y1.w4$r1.v4.Y3(2$pH.Y3.v4(2!~7(4/
LinearMap.range_eq_top 3 jA!cA/0!jA/1$i5.Y3.u4.b4!q6!lA(5/
LinearMap.range_le_iff_comap 1 XB$Y1.e8$r1.k4.c8(2$pH.c8.k4(2!wA(4/
LinearMap.range_rangeRestrict 2 lA$wi8#B#C#9#A#7#8#5#6#3#4#2#1.W4#0!Y7(F/H!uA/
LinearMap.ringLmapEquivSelf._proof_1 1 oG$Wj8#5#4#3#2#1.y5(6/
LinearMap.smulRight._proof_1 1 gC!ZC/
LinearMap.smulRight._proof_2 2 iL!bL/1!jL/
LinearMap.splittingOfFunOnFintypeSurjective_splits 1 dh1!Wh1/
LinearMap.sub_mem_ker_iff 2 yD$_Y4#D#C#B#A.w2.q3.z2.u3#5#4#3(B/x1!nF/
LinearMap.surjective_of_injective 1 ZI$x1$lw7#7#7.g8(3.h8$k_4#8#7#6#5#4#7#5#4#3#3$_6$1._B(2#2(C#1\
(4/
LinearMap.toContinuousLinearMap₁._proof_1 2 oN&eQ.kH.l8.d8!nN(4/2&lp1.w6.l9.d8.l8!eD!pN(6/
LinearMap.toMatrix'._proof_2 1 Y9$Zb3#8#7#6(3/
LinearMap.toMatrix'._proof_6 1 ~1$Zb3#2#1#0(3/
LinearMap.toMatrix'_apply 1 b7$dt2#8#7#6(3/
LinearMap.toMatrix'_comp 4 fA$dt2#A#9#7(3/u8$r~4#A#9#6(3/rF$jb7.m5.fO.w6$bh8#A#A#A.j4.u5.l4.b3.b3\
.b3.v4.Z6.~4.e5.i6.l5.g4.g4.g4!t6.rM#1!sX1.eO#0!mY1(P(4/dK!ws1/
LinearMap.toMatrix_comp 1 km2!dm2/
LinearMap.toMatrix_id 2 lL$uU#A.mI.qC.pI.tC.bD.mD!pK(8/A!nL/
LinearMap.toMatrix_mul 2 qH!jH/0!qH/
LinearMap.toMatrix_mulVec_repr 4 pS$ab3#H#G#F(3/xX2$f~6.fF.fF!iy2#A#A!oy2.fN.fN!_y2.rN.rN!iz2#2#2\
!rz2.n_1#1!k_2(I/3$r~6.aM#9.lC.mZ2.bN.o_1.uN!m_2(8/1$dX3.lC#F.eL.iL.pZ2.vN!p_2#0(8/
LinearMap.toMatrix_singleton 1 _W1$p4.zP$pn7#4.hE(2(2/
LinearMap.toMatrix_toLin 1 aL!zK/
LinearMap.toSpanSingleton_one_eq_algebraLinearMap 1 t9$na2#4#3.e1.~1.s9(5/
LinearMap.traceAux_eq 3 wg1!vg1/c5!yl1/o5!iq1/
LinearMap.trace_eq_matrix_trace 1 kS$iV#9.cN.zL$uq3.s4.q2.w4.d5.aN.xL!dS#0(8(4/
LinearMap.trace_eq_matrix_trace_of_finset 1 dV$uq3.w6.u4._6.h7.zP.yQ!bV#1(8/
LinearMap.uniqueOfLeft._proof_1 2 lB$zqA#D#C#B#A#9#8#7#6#5#4#3(B/f1!oB/
LinearMap.uniqueOfRight 1 l3$~v7.w1#9#8.k2(4/
LinearOrder.strictConvexOn_of_lt 2 WP.iN/~8#B#8#7#A#9!~X1#4#5#2#3!cX1(A/
LinearOrder.toBiheytingAlgebra._proof_1 1 ZB$wJ.z8.W8!yA(3/
LinearOrder.toBiheytingAlgebra._proof_2 2 q9$tm3#6#5#2#1#3(5/Q$wJ.k8.e7!eA(3/
LinearOrder.toBiheytingAlgebra._proof_4 1 c3$uU#3.v1._1.a2.g2.s2.t1$yg4#3.f1.r1#0(4(8/
LinearOrderedAddCommGroup.tendsto_nhds 2 ZB!XB/i6$nkB#9#A#3#2.qG(5/
LinearOrderedAddCommGroup.toIsTopologicalAddGroup 2 gb1$iW2#E.WR(2/xI$vm1#K.ln1(2/
LinearOrderedAddCommGroup.to_noMinOrder 2 b7$jc2#7.Y5(2/7$Zh6#7.Y5.n3!e7#0#2#1(7/
LinearOrderedField.toPosSMulStrictMono_rat 3 v9$x~9#4#8#7#6#5#3(6/0&xX8#8#7#6#5#2#1.c5#0!v9(9/1&m\
c9#8#7#6#5.f4.c5#1.d4#2!W8!w6!w9(C/
LinearOrderedSemiField.toDenselyOrdered 2 yC.dA/H$_p2#7.X5.cB#1.e5!hD!jD(7/
LipschitzOnWith.add 2 k8$WM.r4.Z7.j6!i7!j8(5/F$qX3.p5.g6.d6(3/
LipschitzWith.add 1 c5$x1.o3.d3!e4!b5(4/
LipschitzWith.comp 1 h6$WM.r2.n5.Y4!r5!g6(5/
LipschitzWith.comp_memLp 1 XE$ur8#D#C#9#E#8#7#5#1(8/
LipschitzWith.of_edist_le 1 W6$r3.Y4#2#1#0(2(2/
LipschitzWith.of_le_add_mul' 1 b4&m5.y1._1#3.e2!a4(5/
LipschitzWith.uniformContinuous 1 z6$nY7#1.k4!u6!x6(4/
List.Forall₂.prod_le_prod 1 b7$YA$uk2#0(1$an2#1(1$yb3#2$ll1#2$ml1#2$kl1#2#1(2(2(2$dW1#2#0(2(3$ub3\
#3$ll1#3$ml1#3$kl1#3#2(2(2(2$dW1#3#1(2(3$xa3#4(1$xa3#5(1$lj8#6#6#6#7$hk2#8$dW1#8#6(2#1#0(4^^#1#0(\
5$mj8$dN#7(1$hi2#7#6(2$eW3#7#5(2#4#3#2#1#0(8^^^^^^^^/
List.IsSuffix.isInfix 1 _4!t4/
List.MergeSort.Internal.splitInTwo_fst 3 ~4.Y3/l1$nj8#2#1#0(3/o1!v7/
List.MergeSort.Internal.splitInTwo_fst_append_splitInTwo_snd 1 p6!g6/
List.MergeSort.Internal.splitInTwo_snd 2 z4.Y3/b3!w7/
List.MergeSort.Internal.splitInTwo_snd._proof_2 1 w4&Xy2.Z2.k3.p2.c2!q3!v4!a4(7/
List.Nat.antidiagonal_succ 1 dJ$fy3#3.S(2/
List.Nat.mem_antidiagonal 2 sD#3/o2#4/
List.Nat.mem_antidiagonalTuple 5 w9$q6.p7$kc5#1(1(2/uI$wb2$1.nO.dF(3/f2$~_5.qQ.WN(2/y2$mdB#6#5.oW\
1#2#1#0(6/q1$i3.qV.hD!eZ1(3/
List.Nat.nodup_antidiagonalTuple 9 a4$j~4.T.q1(2/fD!jH/k4!yL/f8!cU/b2!iW1/W4!ja1/u5!cg1/r3#F/v1!s\
l1/
List.Nodup.erase_eq_filter 5 z9$fO.f8!o9(2/i3$wiB#D#0#7(3/8$Y1.dA.qA!ZB!oD(4/~2$fO.nF!gG(2/n1$k2.\
cH.hH!oH#0(4/
List.Nodup.get_inj_iff 1 g1$rj8#4#3#2(3/
List.Nodup.idxOf_getElem 5 q9&y3.l7!j9(2/k2!YC/i1$x1._C.YD!iD#6(4/l5$q6.XH$fO._G#0(2(2/L&uy1.tG.h\
H$fl8#G#F.YE#8(4#3!pH!nJ!XJ(7/
List.Nodup.insert 1 n4$Y1.x2.r3!d4!m4(4/
List.Pairwise.filterMap 1 h3$ov3#6#5.q2#2#1#0(6/
List.Pairwise.forall_of_forall_of_flip 2 pK$x1.tJ.~J!lK#4(4/R$x1.wK.YL!hL#3(4/
List.Pairwise.map 1 e2$ov3#6#5.m1#1#4#0(6/
List.Pairwise.of_map 1 k2$ov3#6.h1.m1#1#4!j2(6/
List.Perm.bagInter_left 2 bA#0/g1!hB/
List.Perm.countP_eq 1 m2&r3.O.a1.M.X1!X2!_1!l2(7/
List.Perm.dedup 7 c5$k2.r4.v4!W5#0(4/T$k2.n5.r5!u5!X6(4/7&ri1.v2.y2!d5!b6(4/j1$kA.r4!r7(2/f2#0/5$\
kA.n5!cA(2/5&si1.v2.y2!x7!hA(4/
List.Perm.diff_left 7 s6!r6/j6!ZD/q1!uE/_1!tG/W2!uI/zE$Wl8#D#A#9#6#5#3(6/o6!Ye1/
List.Perm.diff_right 1 g8$Y_8#C#5#2#1#0(5/
List.Perm.eq_of_pairwise._f 5 mB$ak8#F.cA#1(3/g1$Wk8#F.cA#1(3/o8#0/W7$zj8#P#G#F#D#2(5/a1!hT/
List.Perm.filter 1 q2$Xk8#4#4.W1#2#1#0(6/
List.Perm.filterMap 8 z5#0/~3#0/X5#0/7#2/r2#0/x3#0/Q#2/c4#0/
List.Perm.mem_iff 1 y9$i3.s8.v8!r9(3/
List.Perm.pairwise_iff 1 zD$Y1.fB.jB$xl8#N.wA#L#E#6#4(6!yD(4/
List.Perm.pmap 1 d9#2!c7!x7(2/
List.Perm.prod_eq 1 y2$WF$eS#0(1$nv3#1(1$nv3#2(1$xj8#3#1#0(3$fk8$fQ#4(1$dS#4#3(2#2#1#0(5^^^^^/
List.Perm.union_left 1 b6$r3.a4$Yk8#9#6#5#2.~3.Y4#0(7(2/
List.Sublist.eraseP 2 j7#0/Y2#0/
List.Sublist.filter 1 q2$jk8#4#4#2#1.W1#0(6/
List.Sublist.filterMap 1 lA$ik8#C.k5.m3#2#3(5/
List.Sublist.map 2 w2$lk8#4.l1(2/w3#0/
List.Subperm.exists_of_length_lt 1 ~B$mk8#F.rB.uC$ya3#F#6#5#4#3(5(4/
List.TProd.elim._f 1 w7$vv3#E#3#6#5#0#2(6/
List.TProd.elim._proof_1 1 y1$ql8#5#2#4#3#0#1(6/
List.TProd.elim.match_1 1 W8!~7/
List.TProd.elim_mk._f 2 kB$vv3#E#3#6#5#0#2(6/i3!qE/
List.TProd.elim_of_ne 1 i3$vv3#8#5#6#4#1#2(6/
List.TProd.ext._f 3 aF!zE/U$uj8#F#5#6#4(4/i4!gK/
List.Vector.get_ofFn 3 v4$es4#2$Wz1#3.e3(2$x6$1$Wz1#3.e3(2#2$e~4#2#3#1(3(4#0(4/U$es4#2$Wz1#3.e3(2\
$x6$1$Wz1#3.e3(2#2$e~4#2#3#1(3(4#0(4/0&n2.h3#2$eN#2#0(2(3/
List.Vector.toList_ofFn._f 1 p7$b~4#5.v5!q6(3/
List.append_cancel_left_eq 1 y2!p2/
List.append_cancel_right 1 X2$Z~4#4#3#2#1#2#0$_6$1$Wz1#4#2(2(2(7/
List.append_cancel_right._f 1 yG$Z~4#5#3#4#1#4#0$_6$1,z6B(2(7/
List.append_eq_append_iff 2 p9$Y1$K.h1.Y9.a9(3$K.h1#1.j8(3$za3#7#1.j8#5(4!m9(4/j9$q6.eI$gY2#A#5.Z\
I(3(2/
List.append_eq_append_iff_of_size_eq_left 3 sL$sk8#6#5#4#3#2$Y1$K.u1$Yv1.u1.u1.u1.W2#5#3(6$Yv1.u1\
.u1.u1.W2#4#2(6(3.c5$Y~4#6#5#3#4#2(5#0(4#1(7/_4$x1$K.o6$Yv1.o6.o6.o6.w6#8#6(6$Yv1.o6.o6.o6.w6#8#5\
(6(3$Z2$l7.o6.o6$Q$K,o6H#9$Yv1,o6H,o6H,o6H,w6H#9#0(6(3$K,o6H#7$Yv1,o6H,o6H,o6H,w6H#0#6(6(3(2^(2$l\
7.o6.o6$Q$K,o6H#9$Yv1,o6H,o6H,o6H,w6H#9#0(6(3$K,o6H#6$Yv1,o6H,o6H,o6H,w6H#0#7(6(3(2^(2(2$Y~4#9#8#\
6#8#5(5$Y1$K.o6$Yv1.o6.o6.o6.w6#8#6(6$Yv1.o6.o6.o6.w6#8#5(6(3,k7F$uk8#9#6#5#8(4#1(4(4/A$i5.f1.v2.\
n1!u3!~Q(5/
List.append_eq_nil_iff 2 f7$q6.s6$gY2#5#2.p6(3(2/J$q6.w5$gY2#5#2#1(3(2/
List.append_inj' 1 a5&dl6.q1,k4F.c2.s1.Y2.o1#0;p4F;e4F!k2(A/
List.append_inj._f 1 pE$r3.cA!jE(2/
List.append_left_eq_self 1 j3$i5.P.Z1.U!i3!l2(5/
List.append_of_mem 1 mC$h7.g8.uA.zA!fC(4/
List.append_right_eq_self 1 i3$i5.P.Y1.U!h3!k2(5/
List.append_right_inj 1 u1$i3.R.U$qk8#3#0#2#1(4(3/
List.apply_prod_le_sum_map 1 eE$qd6#B#8.u9.lC.WC!dE!yC(7/
List.bagInter._sparseCasesOn_1.else_eq 1 Z5#3/
List.bagInter.eq_2 1 b4!y3/
List.bagInter.eq_3 1 X5!u4/
List.bagInter.induct_unfolding 4 aC!ZC/f1$ncB#E.t7#4.y7.y7.y8#3(7/Q#A#4#3(2/u3$pcB#G.kF#6#5#4.pF.\
pF.pG#3(9/
List.bagInter.match_1.congr_eq_1 1 b5$vt3.Y3.v4(2/
List.bagInter.match_1.congr_eq_2 1 iC$mZ6.i3.q3.t3$ocB#9#8#7#5#4#3#0(7(4/
List.bagInter.match_1.congr_eq_3 1 ZD$mZ6.e4.m4.r4$qcB#B#A#4#3#8#7#6#5#0(9(4/
List.canLift 1 e3!d3/
List.cons_subperm_of_not_mem_of_mem 2 eR$k2.fQ.nQ!vQ$o~4#S#F#4(3(4/~7$x1$X~4#T,uX1C.gO(3,sSF$ek8#\
T,uX1C,pSF.gO;vY1C(5$Y1$X~4#T,uX1C.gO(3.kS$cm8#T#G.iS#H(4!eU(4(4/
List.contains_eq_mem 1 o4$wJ.m1.W1!h4(3/
List.countP_append 1 i4&XX6.f1.v1.h1.y1.~2.U.q2!X4!a4!o3!w2!j3(C/
List.countP_cons 4 h4$r3.i2#0(2/0#0/Z2$q6.i2#0(2/4#0/
List.countP_cons_of_neg 1 s3$q6.b2#0(2/
List.countP_cons_of_pos 2 Z4$r3.u2#0(2/V$xk8#4#3.j1#1(4/
List.countP_eq_length 1 t3!m3/
List.countP_eq_length_filter 3 _6&k2.j5.t4!v6(3/2&oR.d3.t4.r2.x2#1!n4!~6(7/s1&pR.d3.t4.r2.x2#1!o7\
!s8(7/
List.countP_filter 1 X3&ey1.L.X2.U.f1!d2!w2!r2(7/
List.countP_go_eq_add 2 l9$r3.d5#0(2/w1$q6.d5#0(2/
List.countP_le_length 1 W2&~E.S.L.H!~1!s1(5/
List.countP_pos_iff 1 o4$i3.R.p1!g4(3/
List.count_cons_of_ne 1 s4&x1.V.X1.Y3!i3!h4(5/
List.count_cons_self 2 r4$r3.o2!j4(2/A&ti1.P.a1.z2!c3!s4(5/
List.count_diff._f 1 v9&qg2.w6.r6.~8.u5.i4.p7.n4!j7!n9!g7!k8!i9!f8(D/
List.count_eq_length 2 g7!Z7/5$i5.x1.q3.j1!g4!l7(5/
List.count_erase._f 10 a5$lc5.h3(1/mA$x6$1.WD.fB$el2._C.aB.fB!wE(4(4/t3$q6.eA$fO.cA#0(2(2/M$wz2.X\
A.eA.hA#3.qA!jJ(6/_6!XR/0$dX1.qL.aP!qP!ZR(4/p1&vm2.aM(1/Y1$dX1.bC.rN!tT#0(4/o1&Xz1.YT._S.wL!eV(4/\
3&~x4.gH.dG.lH.nG.bB.sG.sA!qK!eK!ZL!bK!nV(C/
List.count_erase_of_ne 1 x5&4.m3(1/
List.count_erase_self 1 d5!_4/
List.count_filter 1 l8&c1.n1.w2.p1!t3!k8(5/
List.count_singleton 1 k3&Y1.L.q1!b3(3/
List.decidableBAll.match_3 2 e8!x7/z4!xC/
List.decidableBEx.match_5 2 gE!zD/q5!qJ/
List.diff_cons 2 b5!a5/Y3#0/
List.disjoint_cons_left 1 f3$i3.d1.q1!X3(3/
List.disjoint_cons_right 2 Y4$i3.n1.Z1!w3(3/0$i5.J.n1.Z1!w2!Y4(5/
List.drop_eq_nil_of_le._f 2 w4!n4/p2$qw1.i6(1/
List.drop_of_length_le 2 w2&qR.P.z1!u2!k2(4/0$b~4#3.O!w2(3/
List.drop_take_append_drop 1 y3!r3/
List.dvd_prod 1 hA$xyB#7.f9#5.Y8$zyB#7.c3#5.X8(4.y5(6/
List.elem_eq_mem 1 j4$wk8#4#3#2#1#0(5/
List.eq_nil_iff_forall_not_mem 2 _3$r3.b2$k~4#3#0(2(2/j3$q6.s5$gY2#4#2#1(3(2/
List.eq_replicate_length._f 1 gA$lYB#6.dA#2#1(4/
List.eq_replicate_of_mem._f 1 lC!kC/
List.eraseIdx_sublist._f 2 g4$tcB#6#2#1(3/i1$ya3#7.W5#2#3!q5(5/
List.eraseP_append_left._f 3 W9#0/b3#0/Y5!YH/
List.eraseP_append_right._f 1 pC!dC/
List.eraseP_cons_of_neg 1 ~2$q6.y1#0(2/
List.eraseP_cons_of_pos 1 w2$r3.u1#0(2/
List.eraseP_of_forall_not 2 p6!d6/y1!d8/
List.eraseP_sublist 1 t8$k2.W7.W8!e8$o~4#9#6#4(3(4/
List.erase_append_right 1 w6!p6/
List.erase_cons 4 X7$r3.e5#0(2/7$iV._1.k5#3!Y7(4/b2$q6.e5$fO.l3#0(2(2/5$iV._1.k5.l2!m9(4/
List.erase_cons_head 2 W4$r3.X2!u3(2/A!Y4/
List.erase_cons_tail 2 e4$jk1.g2.k2#0.Q#1.e1(6/9!f4/
List.erase_eq_eraseP._f 3 g9$~k8#9#3#2.p4$_tB#9#8!z8#6#3#0(6(5/g2$kA.kA!mB(2/f1$kA.eC!xC(2/
List.erase_of_not_mem._f 3 ZA$x1.u8.y8!g9!YA(4/t2$XfC.d2$jt1#2.d5(4/A!zC/
List.exists_of_eraseP._f 5 WK#0/6$r3.mI!XK(2/nG$h7.lT.qX1.dZ1!oa1(4/Y2#7/F!ad1/
List.ext_get 1 cB$r3.x2#0(2/
List.ext_getElem 4 t6$kn1#6#5#1!d6(4/u3$c6,~8D,o8D,aAD#2#1!q4!x4(7/6$kn1#6#4#1!q4(4/e4$h7.kB.WC.b\
C!vE(4/
List.ext_getElem?._f 8 h7$q6.j6$gY2#8#3#2(3(2/Y2$kn1#8.g6.s7!j9(4/X1$j8.s7(1/H$q6.d8$me1#8#3(2(2/\
u5$kn1#A.oF.s7!wG(4/A$kn1#A.tF.s7!bH(4/5$v_3#A#5#3!hH(4/W3!aK/
List.filter.match_1.congr_eq_1 1 d2$ns2.d1.x1(2/
List.filter.match_1.congr_eq_2 1 c2$ns2.d1.w1(2/
List.filterMap_eq_filter 4 e7$r3.d6#0(2/l1#0/e2$q6.d6#0(2/i1#0/
List.filterMap_eq_map 1 Y3$sB.A.d2.W2!x2(4/
List.filter_append._f 2 aD!xC/p1!wC/
List.filter_congr._f 5 v8#0/w1!pA/j1!yB/x1#0/c1!xE/
List.filter_cons 4 s4#0/9!t4/n1#0/7!p6/
List.filter_eq_nil_iff 1 u3$i3.K.f1!m3(3/
List.filter_eq_self 2 _C$fO.q8#0(2/i4#0/
List.filter_filter._f 8 x7#0/N#1/v1!dA/~1#0/e1$fO.Z9!jD(2/d1#1/U$fO.Z9!qF(2/O$fO.Z9!jG(2/
List.filter_map 3 f7#0/m3#0/Y1$kA.d8!vB(2/
List.find?_eq_none 3 uF$q6.YD$xo1.XB#0(2(2/B$ZR.rD.mD$me1#8#5(2$kA.mD!~F(2(4/g3$r3.YD#0(2/
List.findIdx_cons 4 q5$q6.X1$fO.U#0(2(2/R$iYB#5#4#2.j1(4/1&cc1.r4.z3.s4!m6!r5(5/i2$r3.X1#0(2/
List.findIdx_eq_length 4 uF$r3.~C!nF(2/d4$q6.~C$xo1.e9#0(2(2/C$ZR.gG.l8$oc5$1$u2$1$sC(2.fA$kb6.dA\
.g7$zp1.d3(1(3(4$kA.l8!eK(2(4/3!mK/
List.findIdx_lt_length 4 z2$hpC.N.l1(2/d8$i5.e5.Y8.Z4!n8!aB(5/2$i5.p1.f3.r1!h4!dB(5/0$x1.s1.m1!z2\
!eB(4/
List.findIdx_lt_length_of_exists 4 rA$r3.c9#0(2/g2$q6.c9#0(2/y3$q6.c9#0(2/y3#2!dH(1/
List.flatMap_singleton' 1 j2!a2/
List.foldlM_append 1 i9$gZ6#B.a9.i8.c7#1(5/
List.foldlM_pure 2 t8$gZ6#A.l8.~6.X8#1(5/X1!n9/
List.foldl_assoc._f 1 b8!_7/
List.foldrM_pure 1 Z9!x8/
List.foldr_hom₂ 1 y5#4.m4.o4#3(3/
List.foldr_map 1 X7!v6/
List.foldr_reverse 1 a3!x2/
List.forall_mem_append 1 X4$i3.a1.m1!v3(3/
List.forall_mem_map 1 n5$i3.W1.k1!f5(3/
List.forall_mem_pwFilter 2 uG$gxB.hE.mE(2/w4!oL/
List.forall_mem_singleton 1 X3$i3.R.T!v2(3/
List.forall₂_eq_eq_eq 1 r5!i5/
List.forall₂_same._f 1 p9$ow5#6.m9#2#1(4/
List.getElem?_append_left 4 _2&rR#1.c1.Y1.s1#0!x2(6/u3&n2#2.v5#0(3/F$kn1#5.x3#2!t6(4/J$kn1#5#4#2#\
1(4/
List.getElem?_cons 2 W6$kn1#4.~3.u1!~5(4/y3$qw1#1(1/
List.getElem?_eq_none_iff._f 1 kC$ZR.k8.o8$kA.k8!_A(2$_b5.m8.w7!dA(3(4/
List.getElem?_eq_some_iff._f 2 v7$kA.e4!q7(2/bF&n2#3.gM#0(3/
List.getElem?_eraseIdx 3 h8$kA.g7!c8(2/X1$kA.z8!f9(2/n5$Xt1#2#1(2/
List.getElem?_map._f 4 _A$du2.eA(1/Z1$bl8#7.p8.g7!_A(4/U$kn1#8.X7.g7!WD(4/~3!vG/
List.getElem?_ofFn 3 o7!m7/w2&qu2.W7#2#4#0!j7(5/W1$aXC.l2$1#3.u2.w2!aB._2#2#0(9/
List.getElem?_range'._f 3 q7$du2.~6(1/V$tv3$1.~5.x3!q7(4/y2$uc3#3#2#1(3/
List.getElem?_replicate 4 Y4&rg2#1#4.g3#0!_3(5/v2$h7.y1.y2.v2!r6(4/s1&qe2#4#1.g3#0!_3(5/Q$h7.y1.y\
2.x2!f9(4/
List.getElem?_reverse'._f 8 mB&Xe5.w9.hA.jA.t9!qA!fB(6/i1$yc9#2.t9#1(3/D$kn1#A.q9.t9!mB(4/_1&pF.h\
A.t9!aB(3/j1&Ye5.hA.t9.jA!aB!fB(5/b1$kn1#A.q7.Y7!zH(4/p6&Ze5#4#3.cN.ZN#0!pN(6/O!bP/
List.getElem_append_right 6 xD$lc5.lD(1/0&tG.gC$Wz1#E#C(2!nC(3/b2$qo2.c9.lD$du2.fD(1(3/t3#0/R&~f2\
$d1$1$1$1.e3.oI.xF(6.gK$Wz1#F#D(2!rK!xI(5/d1$ua9.vF#3#1(3/
List.getElem_cons_drop._f 1 u7$uc3#2.i7#1(3/
List.getElem_drop 2 g2#0/q1$h7#4.Y2.h2!u3(4/
List.getElem_drop' 3 p1&zZ8#2#1.Z1#0(4/u6&_Z8.l6.t7#3#2!z7$Wf1$1$g5#3.s7(4(6/w2!_A/
List.getElem_drop._proof_1 1 k3&vR#1#2.a1!j3(4/
List.getElem_eraseIdx 2 sA$p4.aA$kn1#5#4.Z3!h3(4(2/j1$p4.~B$kn1#5#4#2!i2(4(2/
List.getElem_eraseIdx._proof_5 3 p4&Yn9#3,~3F#4.u1,d3F#2#1#0;h4F;v3F(A/L&Zn9#4.~3.d3.b3#3!h4!c5(7\
/3$ha5#3.p1.u1;f5F(4/
List.getElem_eraseIdx_of_ge 1 l6!e6/
List.getElem_eraseIdx_of_ge._proof_2 1 o5$dl8#5#4#3#2#1$zx3#3#2#0(3(6/
List.getElem_eraseIdx_of_lt 1 e7$vb2.W2.a2#0#5.y2.x3(6/
List.getElem_finRange 2 i2&sR#1$uv3.J.c1(2#2#0!h2(5/d1#0/
List.getElem_idxOf 4 w3$o~A.q2.Z1.X3#0(4/XB$kA.Y8$nd1(2/y1&ru2,zCF.jC.v8.o8;sDF;WFF;pGF(7/p1$r3.c\
9#0(2/
List.getElem_ofFn 6 ~6#0/w4#0/j2#0/f3#0/z1!rH/~2&Wy4#1.sL.ZL#6#0!lL!ZM(7/
List.getElem_of_eq 1 W6$fz7.Q$1#5,s4D,u4D#4#3#2#1#1$_6$1#1(2#0(C/
List.getElem_pmap 2 uQ#0/~1#6!wO#2!jR(3/
List.getElem_range 2 Z5#0/U&m2.a1.Z4#2!o4!d5(5/
List.getElem_reverse 2 h7.g2/7!i7/
List.getElem_set 3 y2,gAF/w3$el8#7#6#5#5#3#0(6/z4#0/
List.getElem_set_self._f 1 fC#1/
List.getElem_take 3 n4&vy1#1.q1.e2#2#0!i4$Wf1$1$g5#2.s1(4(7/A&n2#1.q1#0(3/o1$h7#4._1.z4!e6(4/
List.getElem_take' 1 t6&pZ1.i6.f5#5!r6!g6(5/
List.get_ofFn 1 x5$ly1#2.v1$fj2#2.k1$XW1$1.k1,w4C!u1.k1!v5(6(3!v5(4/
List.get_of_mem 1 q4$k2,d2F$bC$1$1$sR$V$1$o4#0.R(4$V$1$o4#0.R(4$K#5$al8#5#3$fj2,RH#1#0(3(3#4(3^(2\
^(2$zcB,RF,c2F(2!k2(4/
List.idxOf_cons_self 2 e4$r3.c2!W4(2/9&qR.P.z2!b3!f4(4/
List.idxOf_lt_length_of_mem 3 s7&WY4.r5.W6!k7(3/n3&XY4.y9.XA.~9!bB!yA(5/N&WY4.~9.XA!uB(3/
List.inj_on_of_nodup_map 1 y5$lg1.i5(1/
List.insertIdx_eraseIdx_self 3 ~G$fn3$1$1$XG#7.WG#0(6/6!WH/0$a5,sFE#6#2!cH(4/
List.insert_of_mem 2 k4$zk8#5#4$me7#5#4$haC#5#4#3(3(3#2#1#0(6/7$r3.a2!k4(2/
List.insert_of_not_mem 2 n4$YX1.j3.q3#0(3/6$q6.g2$fO.d2!o4(2(2/
List.instDecidablePairwise._f 1 j6$vj8#9#8#4#3#0#1(6/
List.instDecidablePairwise.match_3 1 rA!eA/
List.instLawfulBEq 1 ~3!z3/
List.instLawfulGetElemNatLtLength 3 a5&iJ._1#2#0(3/2$k2.j3.m4!t4!a5(4/e2!d7/
List.isChain_cons_cons._simp_1 1 a1$scB#4#3#2#1#0(5/
List.isEmpty_iff 1 r5$q6.n4$gY2#4#2#1(3(2/
List.isPerm_iff._f 1 s6$q6.y5$gY2#8#2#1(3(2/
List.le_sum_nonempty_of_subadditive_on_pred 3 v8$x1.a8$s5$_a1.a8#1(2$xr2.c6.g6(2(4/vH$XW6#K.oO._O\
.WO$YW4#K#H(2!dQ!oQ.ZO(8/1!pQ/
List.le_sum_of_subadditive 1 w5$uh2.i4$Y5$pz2$Y5$oz2(2(3/
List.le_sum_of_subadditive_on_pred 3 oK$XW6#I.XJ.fI.cE.hD!dK!nK.nG(8/2!oK/0$qd6#I#F.gI.YJ.yE!rK!m\
J(7/
List.length_dropLast_cons._f 1 a5&wy1.t4.k1!X5(3/
List.length_eraseIdx 5 j3$x6$1.j2.~1$snB.j2!c3(2(4/Z7&wy1.ZA.Z9!kA(3/v2&ae5.zB.aB.YC!WD!dD(5/z7$l\
b1.aB.p1$Xc5#2.aB#0(3(3/0&be5.zB.xB.YC.aB!ZE!gE!fL(7/
List.length_eraseIdx_of_lt 1 i3&c1.P.n2.j1!t2!Y3(5/
List.length_eraseP_add_one 1 k4&g_6.i1.a2.t1!a3!c4(5/
List.length_filter_eq_length_iff 5 mA$ow5#5.jA#2#1(4/z3$hb9.aC.fB!jE(3/~2$q6.zE#1(2/B$ZR.vE.iF!WG\
$kA.iF!rH(2(4/_2$r3.yA#0(2/
List.length_filter_le 1 X8$kk8#2$Xl8#2#1#0(3#0$Yl8#2#1#0(3(4/
List.length_map 2 j1&z3/k2&wy1.n3.n2#0(3/
List.length_of_sublistsLen._f 3 n8!e8/v3$ipB.Y2.Y2#2.kB.nB(5/s1$x1.xC.rB!eD!XE(4/
List.length_pmap 2 n6#1!v5(1/2&wy1.x5.o4!n6(3/
List.length_replicate 2 X1&z3/z1&wy1.q2#1#0(3/
List.length_reverse 1 h5$Zk8#1$Ym8#1#0(2#0$m~4#1#0(2(4/
List.length_set 1 d6&wy1.v5.x4!a6(3/
List.length_sublists'._f 1 W9&yg7.g5.c4.r3.n5.Y6.o3!X7!q7!h7!q6!l6(B/
List.length_sublistsLen._f 4 ~4!x4/A&tR.d3.Y3!Z5!~4(4/9&z3/_8&uR.qA.mB.Y7.s9.~8.z8.w7!xB!lD!hB!lA\
!n9(C/
List.length_take._f 2 Y4&bQ.z2!x3(2/r4&wy1.h8.u7!r8(3/
List.length_take_le' 1 _1&cT.I.W1.K!r1$ot1$1$g5#1.K(4(5/
List.lt_length_drop 2 m1&hX3#2#1.V#0(4/c4&kl8.Y3.z3.i2.l2#3#2!Z4!g3!s5$Wf1$1$g5#3.y3(4(A/
List.map_drop._f 1 iC!bC/
List.map_eq_replicate_iff 3 r4$r3.l2!j4(2/g3$mYB#4#3#1#2._7(5/D$i3.T.k1!c8(3/
List.map_get_finRange 1 pA$r3.q6!hA(2/
List.map_id 2 a2!x1/p2!m4/
List.map_id_fun 2 n2!e2/k2!u4/
List.map_pmap 1 p7#1!d6(1/
List.map_pure_sublist_sublists 1 k9$gk8.p2.t3.W4#0.r4(5/
List.map_reverse 1 u7$hl8#6#5#4#2(4/
List.mem_cons 1 t8$WQ.p7.r7$xA#A#9(2(3/
List.mem_drop_iff_getElem 5 fE$ha5#3#7.x7;bEF(4/p2$cl8#8#6#7#3!qE(5/b4&wR#3#7.x7.fI.cK#1!nK$dI.x7\
#7(2(8/O!tL/D$i5.M.e3.q2!d5!fM(5/
List.mem_eraseP_of_neg 2 W9$rH#D#B.w8#9#7#0#3(7/x3$k2.j9.t9!~9!vC(4/
List.mem_filter 6 b9#0/r3$r3.kB!sC(2/x2#0/z2$q6.t6$fO.r6!mI(2(2/A!yI/b1$r3.ZJ$fO.r6!_J(2(2/
List.mem_flatMap 1 lB$k~B#4.D#2,e1F.D$n3#4,DH,GH#0#2(5^(5/
List.mem_iff_getElem 1 X5$ol8#6#4#2#1#5#0(6/
List.mem_insert_iff 1 e7!X7/
List.mem_map._f 2 l7$ZR.s3._3$kA.s3!t5(2$kA._3!f7(2(4/s4$phB#7#6.k9(3/
List.mem_merge 2 aL$rb4.nF.pF(2/D$rb4.nF.tF(2/
List.mem_ofFn 4 u7.t8/t1$h7#9.i8.v8!f9(4/d2&pZ1.g3#5.ZB!nB$eN#5#1(2(5/a1!rC/
List.mem_of_elem_eq_true._f 1 y3$nd1/
List.mem_pmap 2 n3#0/j7!u9/
List.mem_range 1 u4$i3.G.N!m4(3/
List.mem_range'._f 1 kE$qw1#1(1/
List.mem_replicate._f 2 _4$q6.l4$qF.k4$_6$1.Y1(2(2(2/z3$r3.l8$hj1#1(1(2/
List.mem_reverse 1 z2$pv3#2#1.H#0$m~4#2#0(2(5/
List.mem_reverseAux._f 3 aC$rt1.v7.v7.jA.t9$x8$r1.v7.v7(2$WH.v7(1(2!zB(6/0$i5.j6.kA.u9!dB!aC(5/0$\
i5.j6.u9.X9!bC$ag4.v7.s7.z1(3(5/
List.mem_singleton 1 v2$i3.L.Q!n2(3/
List.mem_sublists 3 a5$wJ.o3.L!z4(3/1$i5.L.r2.Y1!b5!b3(5/0$i5.L.Y1.Q!c5!g2(5/
List.mem_sublists' 1 _3$wJ.p1.v1$am8#3#0(2(3/
List.mem_sublistsLen_self 3 yD!xD/q4$nl8.c5.c5.cG#4.oE#0(6/2!pI/
List.mem_take_iff_getElem 4 wE$h7#8.b9.kD!pE(4/c3&rg2#3.l7.dC#1!pC(5/P!sI/D$i5.M.W3.i2!z4!eJ(5/
List.mergeSort_nil 1 q1!j1/
List.mergeSort_perm._unary 1 bc2&p2.mT.kT$k1$1$1$1$bE$1$fE(2.iT.uE(6.mN$Wf1$1$g5.kT.qN(4$iB.iT.uE\
(2(6/
List.mergeSort_singleton 1 z1!s1/
List.merge_perm_append._unary 3 YF$W~4#8.zD#1!vE(4/mC$pYB#C#5#4#3#2(5/g3$oYB#C#5#4#3#2(5/
List.merge_right 2 c2!z1/f2!e4/
List.nil_eq 1 x5$Yd4.7.W1#0(3/
List.nil_merge 1 u1!l1/
List.nodup_attach 1 ~2$sj8.h1#2.p1.m1$svA#2.g1(2#0(6/
List.nodup_flatMap 1 nB$kg1._1.p1.o2.b1$x8$r1._1._1(2$WH._1(1(2!gB(6/
List.nodup_flatten 1 r7.l7/
List.nodup_iff_count_eq_ite 1 Z8$r3.~6#0(2/
List.nodup_iff_count_eq_one 1 j4$tl8#3#1#0#2(4/
List.nodup_iff_injective_getElem 1 iE$ly1.vA._A.XB#0(4/
List.nodup_iff_injective_getElem._proof_2 1 c1&n2.L.J$eN.J#0(2(3/
List.nodup_middle 1 b8$bk8#3.S.W1$_l8#3#2#1#0(4(4/
List.nodup_ofFn 1 nB$Y1.~4.i4!h5!mB(4/
List.nodup_range 1 f2$gl2/
List.nodup_reverse 1 X4$i3.R.o1!v3(3/
List.nodup_sublists 1 m4$lmC.g3.g3.m3#2#1!l4(6/
List.nodup_sublists' 3 e4!X4/0$i5.W2.W3.G!k3!e4(5/0$i5.U.W2.G!w2!f4(5/
List.ofFn_const._f 2 q4$iV.q2._2.Y3!j4(4/x3!d8/
List.ofFn_eq_pmap 2 Y5&jn4.v3#1.W2.Y2!v4!o3!h4(7/dA$ly1#4._7$fj2#4.aB$XW1$1#2._6!z7.aB!eF(6(3!eF(\
4/
List.ofFn_get._f 1 m3!f3/
List.ofFn_injective 1 v4$x1.c4.g4!r4#0(4/
List.ofFn_mul 9 m6&xR.l5#4.g5!X6!l6(5/z4&yR.jA#6.eA#4!~A!jB(6/i1&yR.jA#6.~B#4!~A!wC(6/k1&yR.Y2#5.\
hD#3!q3!fE(6/o3&_R.Y2#5#3!q3(4/u1&YS.jA#6.oI#4!~A!rJ(6/V&~R.jA#6.oI#4!~A!rJ(6/P&WS.jA#6.~B#4.oI!~\
A!wC!lL(8/b2&XS#5#3(2/
List.ofFn_mul._proof_1 1 d3&zR.T#1(2/
List.ofFn_succ 1 ~3&wy1.n3#1!y3(3/
List.ofFn_succ_last 1 aF!~E/
List.pairwise_cons_of_mem 1 ZA$pk2#7#4.c4(3/
List.pairwise_iff_forall_sublist 5 t4$q6._3$gY2#4#1.q1(3(2/i9$x1$qv3#B.hC#7(3$H#B.nC.pC#7#1(5$n~4\
#B#1#7(3#0(4/l2$Y1.dF.YG!lG#0(4/0$ya3#8.XF#4#5!qG(5/W1$i5.j6.o7.~6!x8!rH(5/
List.pairwise_iff_get 1 n5$i5.E.v2.k1!X4!m5(5/
List.pairwise_iff_getElem 8 v6$nWC.m2$s5.Z5.b5!e5$x8$s5$F$S.p2.Z1#6$wj2,hCH$1#7,hHH,jHH,k2J#4$sq4\
$S,i5J$s5,m2J;e5J#2(6(8$wj2,hCH$1#7,hHH,jHH,k2J#3#1(8(2||$Y5(3|$lWC$s5$F$S.p2.Z1#6$wj2,hCH$1#7,hH\
H,jHH,k2J#4$sq4$S,i5J$s5,m2J;e5J#2(6(8$wj2,hCH$1#7,hHH,jHH,k2J#3#1(8(2||$Y5(3^(1(2(6/XA$zYB#5$1.w\
G(3/X7&kn4/~4$yv5$1.~O.kB#0(4/R&rp1#5#3#0(3/t3&n2#2.kI#0(3/f1&n2#3.jJ#1(3/k2&n2#2.jJ#0(3/
List.pairwise_lt_finRange 1 c3!b3/
List.pairwise_lt_range'._f 1 i7$x1.z5.v6!e7#1(4/
List.pairwise_merge 4 j8$i~4#E#D.a7(3/e8$x1.aG.WF!oG#0(4/0$x1.WF.oE$hi1._E.iE.lE!xF(4!sG(4/jA$x1.\
uQ.ZQ!XR#0(4/
List.pairwise_mergeSort 2 yp1&p2.qF.oF$k1$1$1$1$bE$1$fE(2.mF.lC(6.gF$Wf1$1$g5.oF.kF(4$iB.mF.lC(2(\
6/iH$k6$F$1$M$1$1$1.wB.nq1.oF(6.kF(3$F$1.nq1.YX1(3.pq1$pQ.kF.oF(2$F$1$M$1$1$1.wB.nq1.oF(6.kF(3$k6\
$F$1$k1$1$1$1$bE$1$fE(2,mFH,lCH(6,YX1H(3$F$1$k1$1$1$1$bE$1$fE(2,mFH,lCH(6,fCH(3,pq1H$wR,mFH(1$F$1\
$k1$1$1$1$bE$1$fE(2,mFH,lCH(6,YX1H(3&q2$k1$1$1$1$bE$1$fE(2,mFI,lCI(6,nq1I,oFI,gFI#0#1$iB,mFI,lCI(\
2(7^$F$1$k1$1$1$1$bE$1$fE(2,mFH,lCH(6,fCH(3&r2$k1$1$1$1$bE$1$fE(2,mFI,lCI(6,nq1I,oFI,gFI#0#1$iB,m\
FI,lCI(2(7^(6^$F$1.nq1.YX1(3&s2,nq1H,gFH#0(3^(6/
List.pairwise_middle 2 a9$wl8#5.x7#3#1.q1(5/q3$i5.Z2.t4.z1!k5!uC(5/
List.pairwise_ofFn 4 e9&n2#3#5#1(3/6&n2#2#5#0(3/w5$~YB.~A$1.fF(3/0!gF/
List.pairwise_of_forall_mem_list 3 l2!k2/d3$pk2#6#2.w2(3/x1$x1$qv3#6.w2#5(3$H#6.Y3.a3#5#1(5$n~4#6\
#1#5(3$bm8#6#2.w2#5#0(5(4/
List.pairwise_reverse 2 XA$r3.v4$yl8#5#4#2(3(2/l2$va4#7#0#4(3/
List.pairwise_sublists 1 f5$x1.u2.n3!Y4!e5(4/
List.perm_ext_iff_of_nodup 3 t7$i5.o4.w5.t2!s7!u6(5/b4&ey1.n4.k8.v5.f9!W9!ZA!oB(7/3$i5.J._1.Z1!m3\
!WC(5/
List.perm_iff_count 3 y6$qw1.z4(1/Z3&YX6.r8.e8.k9!c9!v9(5/uA&ZX6,WEF,eGF.yA,hJF,ZEF.YB;fHF;zJF;aK\
F;cHF(A/
List.perm_insert_swap 11 j6#0/e1$_a3#7#3#4#2#1(5/i1#1/d1$_a3#7#4#3#2#0(5/m4$pk2#8#4#3(3/k4$q6.jI$\
Wx1.gI.iI#0#2(4(2/7$YX1.kH.qH$kA.kH!iJ(2(3/6$q6.pG$fO.mG!qJ(2(2/d2$q6.aL$Wx1.YL.vD!wL#1(4(2/5$YX1\
.oK.rK$kA.oK!ZM(2(3/5$q6.XK$fO.~J!fM(2(2/
List.perm_replicate 1 ~3$W~4#4#1.V#0(4/
List.pmap_eq_map 1 h6#1!v5(1/
List.prod_append 1 u9$j1$eh1#0(1$or9#1(1$aoA#2#2#2#3$n5#4#4#4$a7#4#3(2#1#0(6^^$Y3#2%1$xL#2#0(2(3(\
4$pr5#3#3#4$n5#5#5#5$a7#5#4(2#1#0(6^^(2$z8#4(1$z8#5(1$dm8$uC#6(1$qg1#6#5(2$ybC#6#4(2#3#2#1#0(7^^^\
^^^^/
List.prod_eq_zero_iff._f 2 yA$~kC#8.j6#5#2.c8(5/x2$hi1.XA.zB.YB!nD(4/
List.prod_inv 1 p2$Zr1$rX7#0(1$kj8#1(1$im8$ip3#2(1$ar6#2#1(2#0(3^^^/
List.prod_isUnit_iff 2 _9$beC#A.j7!W9#6.y7!y9(6/6$ceC#A.j7!W9#6.y7!y9(6/
List.prod_le_pow_length 1 W6$YA$uk2#0(1$an2#1(1$yb3#2$ll1#2$ml1#2$kl1#2#1(2(2(2$dW1#2#0(2(3$ub3#3\
$ll1#3$ml1#3$kl1#3#2(2(2(2$dW1#3#1(2(3$xa3#4(1#5#6$yQ#7$xa3#7(1$gl8#7(1#2#0(5$hk2#8$dW1#8#6(2#1#2\
(4||$gm8$dN#7(1$hi2#7#6(2$eW3#7#5(2#4#3#2#1#0(8^^^^^^^^/
List.prod_le_prod 1 u5$j1$YA$uk2#0(1$an2#1(1$yb3#2$ll1#2$ml1#2$kl1#2#1(2(2(2$dW1#2#0(2(3$ub3#3$ll\
1#3$ml1#3$kl1#3#2(2(2(2$dW1#3#1(2(3$z8#5(1#6#6|#7#7|#8$H#9$z8#9(1$kQ#9(1#3#0(5$hk2#9$dW1#9#7(2#3#\
1(1#2#1(1(4||$hm8#9$dN#8(1$hi2#8#7(2$eW3#8#6(2#5#4#3#2#1#0(A^^^^^^^^^^/
List.prod_replicate 1 cC$q4$dj1#0(1$1#2$jm8$jH#3(1$li1#3#2(2#1#0(4^^^^/
List.prod_toFinset 1 p2$j1$pT$uE#1(1$bq3#1(1#3#3|$z8#4(1$oj8#5#0(2$lm8#6$hp3#5(1#4$lp3#5#3(2#2#1#\
0(7^^^^^^^/
List.prod_toFinset._f 1 qG$Xp7#D#C.tC#5#A#9#B;dGA(8/
List.range'_1_concat 1 b4!y3/
List.range_loop_range'._f 1 X5!W5/
List.range_succ_eq_map 1 fB!eB/
List.replicate_sublist_iff 1 p2&v3.j1#3.l1!d2!o2(5/
List.replicate_sublist_replicate 1 p2&h_6.m1.q1#4#3#0!i2!m2(7/
List.reverse_cons 1 v2!n2/
List.reverse_eq_iff 1 q3$ix7.9.C$Zm8#2(1#1#0(5/
List.reverse_inj 1 e2$i3.H.K!W2(3/
List.revzip_sublists 3 s9$k2$uG.c2.a8.c8(3$Q$uG.c2#3.c8(3$uG.c2#2.c8(3(2$rk8#8#3#2(3#0(4/8$ck8#8.\
a8.c8!s9(4/fK&zo1.nT.yR._R!~T!sT(5/
List.self_eq_append_left 2 z2!s2/0$i5.P.Y1.U!Y2!z2(5/
List.self_eq_append_right 2 z2!s2/0$i5.P.Y1.U!Y2!z2(5/
List.set_getElem_self 4 t2&Y1.m1.o1!k2(3/k3#0/~3!w9/Y2!YC/
List.singleton_disjoint 1 a4$va4#3#0#2(3/
List.sortedLE_iff_pairwise 3 e6$wJ.U.u3!X6(3/0$i5.p1.u3.U!f4!e6(5/0$i5.D.p1.U!v2!f6(5/
List.sortedLT_iff_pairwise 1 t4$i5.D.p1.U!v2!s4(5/
List.splitAt_eq 3 s9&iJ.~4#2#0(3/F$h7.y1.e2.p5$ca2.w1.w1.e2.p5!t9!_9(6(4/Q!uA/
List.splitAt_go 3 y4$h7.v2.y3.~2!r4(4/aL$h7.t6._N.~M$ieC.t6.vN.qJ!mP.xN.sJ.rI.rI;qPF.a8.a8;vPF(C(\
4/0!XQ/
List.sublistsLenAux_append._f 4 ~B$Y1$fX2.d8.n9.ZA(3$fX2.d8.l9.XA(3$rv3#D.l9.XA#1(4!yB(4/c1$Y1$fX\
2.d8.ZA$pz7.d8.d8.d8.~8.uC#1(6(3$fX2.d8.XA.uC(3$rv3#D.XA.uC#1(4!ZD(4/b7$Y1$fX2.nG.vH.vI(3$fX2.nG.\
tH.tI(3$rv3#F.tH.tI#1(4!fK(4/l2!qM/
List.sublists_concat 1 _A!zA/
List.sublists_map._f 2 eR!dR/2!gR/
List.subperm_append_diff_self_of_count_le 5 w7$x1.Z6.o5!~6!v7(4/uB&an9.cH.fH.wF.zF#0!oI!xI(7/Z2$~\
j8#F#E#6.mK#3#2(6/u1#0/D$yj8#C#6.nA.Z9!zN(5/
List.subperm_iff_count 4 ~4$wV.X3.X3,g1H^#0(3/7$i3.i3.g1!~4(3/e2#0/C$~h1.X3.X3,g1H^#0(3/
List.sum_append 1 b5$sl8#7#0(2/
List.sum_eq_foldl 1 n4$j1$sj3#0(1$gc2#1(1$pr5#2#2#3$d3#4#4#4$h3#4#2(2#1#0(6^^(2$ZoA#3#3#4$d3#5#5#\
5$h3#5#3(2#1#0(6^^$Y3#3%0$u3#3#2(2(3(3$z8#4(1$Wm8$vL#5(1$kbC#5#4(2$Wf2#5#3(2#2#1#0(6^^^^^^/
List.sum_hom_rel 1 XC$p4.b7#3#2.z6.Z7#0(4(2/
List.sum_hom₂ 2 _G#6.YE#2.oE#1(4/7$r3.zE!_G(2/
List.sum_induction 1 ~7$x1.a6.e6$Zl8#B#7#3#2(4#0(4/
List.sum_induction_nonempty 4 x4$x1.c4$s5$_a1.c4#1(2$vP.Y3.c3(2(4/b7$ll8#C#5#4(3/0$p4.u7#1#5!XC(2\
(2/a3$c6.oD.sD$gaB#C#9#5#4(4#1(4/
List.sum_map_add 1 l2$em8#5#4#4#4.K.K.K#2,i1E!u1!i2#1#0(D/
List.sum_replicate 2 s5!l5/W6$sB#5.b7.cA!nB(4/
List.sum_reverse 1 g9!Y9/
List.sum_toFinset._f 1 qG$jr7#D#C.tC#5#A#9#B;dGA(8/
List.take_take._f 2 Z6!y5/z1$h7.Y3.k3.q4!e5(4/
List.tfae_cons 1 k3$l~4$S#3#5#2#6#1#0#4(8/
List.tfae_cons_of_mem 1 l3$l~4$S#3#5#2#6#1#0#4(8/
List.tfae_of_cycle 3 y6$r3.W4;n6E(2/o1$r3.Y4;b8E(2/O$k2.v1._1!Z9$mm8#2(1(4/
List.toFinset_cons 3 p5$k2.~4.c5!j5#0(4/p1#0/l1$kA.s7!p8(2/
List.toFinset_eq 1 p1$Y1.M.P!k1#0(4/
List.twoStepInduction._proof_2 1 bD&dp3.u2$oY4#3.J#1(3.g1.i1.r2!d3!W3(7/
List.unzip_zip 2 X7;t6E/d4;WBE/
List.unzip_zip_left._f 2 aC$dw2.m2.p2$WO.m2.p2.ZB.pA(4.qA!XC$vP.p2$_Z1.m2.p2.qA(3(2(6/9!bC/
List.unzip_zip_right._f 3 o8$_k8#7#2$c6.Y8.d8$hgB.q7(1#1(4(3/z1!gA/f4!oE/
List.zipWith.eq_2 1 r4!i4/
List.zipWith_nil_right 1 r3!i3/
List.zip_append._f 2 wC$Y1$i1.~9.eA.zA(3$i1.~9#3.xA(3$tk8#B#3.xA#2(4!tC(4/Y3$Y1$K.o3.ZE.kE(3$K.o3\
#4.x9(3$za3#C#4.x9#3(4!wF(4/
Localization.mk_self 1 f8$Y1.X4.f7!~7!e8(4/
Localization.monoidOf._proof_2 1 pB!iB/
Localization.monoidOf._proof_3 1 bB$i3._3.b4!j8(3/
Localization.monoidOf._proof_4 1 XD!wC/
Localization.monoidOf._proof_5 1 h7$fz4.c3.m3!o6.t3.Z7!f7(6/
Localization.r_eq_r' 4 WC$WR#3.m8.r8.r8.n9.u9$xA#3.r8(2$lt9#3#2#1.m9._8(5(8/df1$ca2#F.lS.Zo1.qp1!\
Wr1!dr1(6/F$ca2#F.lS.io1.zp1!pr1!tr1(6/W3$ca2#F.lS.qp1.zp1#0!lu1(6/
Localization.r_iff_exists 2 XB!uA/7$i3.n4.z5!XB(3/
Localization.r_iff_oreEqv_r 4 iC!hC/cA!oM/X1!xM/sC!ba1/
LocallyFiniteOrder.toLocallyFiniteOrderBot._proof_1 2 X4!w3/0$i5.m1.z1.s1!X3!X4(5/
LocallyFiniteOrder.toLocallyFiniteOrderBot._proof_2 2 d4!W4/0$i5.m1.Z2.v1!d3!d4(5/
LocallyFiniteOrder.toLocallyFiniteOrderTop._proof_1 1 e4$j1$rN#0(1$xv3#1#0(2$iq1#2$_3#2#1(2(2#3#4\
$om8$vA#5(1$oX1#5#4(2$ri5#5#4#3(3$hq1#5$_3#5#4(2#2(3#1#0(6^^^^^^/
LocallyFiniteOrder.toLocallyFiniteOrderTop._proof_2 1 k4$j1$rN#0(1$xv3#1#0(2$iq1#2$_3#2#1(2(2#3#4\
$pm8$vA#5(1$oX1#5#4(2$ri5#5#4#3(3$hq1#5$_3#5#4(2#2(3#1#0(6^^^^^^/
LowerSemicontinuousAt.add' 1 p7$k2.l5.w5!f6!o7(4/
LowerSemicontinuousWithinAt.add' 6 hE$ba8#C#8#A!dE#1.pD#0(7/Yv1$Zn3#c1#a1.xa2.va2#0(5/g3$Zn3#d1#b\
1.oe2.me2#0(5/_B$Zn3#X1#V.lq2.jq2#0(5/vD$Zn3#X1#V.us1.~Y3#0(5/H#A/
Mathlib.Meta.Finset.range_zero' 2 x3$vt4/0!x3/
Mathlib.Tactic.CancelDenoms.add_subst 2 _3$W~1#8.z1#6#5#4(5/Q!m4/
Mathlib.Tactic.CancelDenoms.div_subst 1 oG&Wz9#A#9#8#5#3.g4$cG#A$fZ1#A.b4(2#4(3#7#6.fB#2$cQ#A.b4#\
5#4(4#0#1$cQ#A.b4#7#4(4(F/
Mathlib.Tactic.CancelDenoms.mul_subst 1 vC&vi1#B#A#9#8#7#6#4#5#3#0#2#1(C/
Mathlib.Tactic.CancelDenoms.neg_subst 1 v4!m4/
Mathlib.Tactic.CancelDenoms.pow_subst 1 yA&sg2#9#8.W6.u3.k3#3.i8(7/
Matrix.BlockTriangular.det 3 Zi1$h7.eg1.tg1.gY1!yh1(4/vB!yt1/yL&ZS#R#O.Zv1.yz1.ow1!nW2!vj2(7/
Matrix.GeneralLinearGroup.toLin._proof_1 1 Y2$Zb3#1.N#2(3/
Matrix.GeneralLinearGroup.toLin._proof_2 1 q3$cj8#1.N#2(3/
Matrix.IsHermitian.transpose 1 k4$k2.R.f1!z1!j4(4/
Matrix.PosDef.det_pos 3 ~a1$qkC#N,da1F.aS.eS.mS(5/_3!se1/aR!Ya2/
Matrix.PosDef.diag_pos 3 tH!kH/W3$pt1#7.q1.oI!lK.q7(5/7!uK/
Matrix.PosDef.diagonal 5 pB!nB/0!oB/a1!pB/2$sj6#A.WB(2/sc1$jn2#C.xj1.nk1.nk1.vk1.Yl1$id2#C.nk1(2$\
dn8#D#C#7.~5#5#1(6(8/
Matrix.PosDef.posSemidef 1 rM#0/
Matrix.PosDef.submatrix 9 rG$p4.ZF!jG(2/h4$faC#E.rH.ZI#1#0(5/6$p4.gJ!XL(2/r6$pt1#C.sF.yM!rR.~M(5/\
5$pt1#C.sF.WN!_R#0(5/K$p4.iN!oS(2/i7$Z~1#E.cH._W1.aX1.iT(5/7$Z~1#E.cH.WX1.cX1#0(5/M$p4.iU!~a1(2/
Matrix.PosDef.transpose 9 bH&Xz9#8#7#2#1#0(5/tG#5.uQ.uV#2(3/vC#5.cQ.uV#0(3/W3&Yz9#A#9.jk1.jT(4/7$\
p4.xl1!un1(2/J#5.~g1.uV.cQ(3/W4&Zz9#A#9.ip1.kp1!os1(5/5$bn3#A.im1.lp1!rs1.np1(5/K$p4.zp1!ft1(2/
Matrix.adjugate_fin_succ_eq_det_submatrix 5 mC$an8#5#4#3.b6#0(5/a6&~g7#7#6.zG.XH.YG.qI!zH(7/_9&Wh\
7#7#6.XH.YG.uJ!sQ(6/n2&_g7#5#4.uK.f4.X5!qT(6/4&zg7#5#4.d1.c6.dB.f4.uK.X5.yC.bJ!b7!mC!cV!nK!uI!tS(\
G/
Matrix.adjugate_mul 1 g9$zb7.K$t~4#5#5#4$t~4#5#5#4.d2(4(4.d2$Zo8#5#5#4.d2(4(4/
Matrix.charmatrix_apply_natDegree_le 1 aC&nc9$ss1#8.f4$Yn1$kn2#8$iR#8.f4(2$xb1#8.f4(2$xb1$iR#8.f4\
(2$Wo1#8.f4(2(2(4#8#8$iR#9,f4H(2^$nn2#8$iR#8.f4(2$xb1#8.f4(2$xb1$iR#8.f4(2$Wo1#8.f4(2(2(4$zm2#8.f\
4(2.v9(6(3$ss1#8.f4$ed3$iR#8.f4(2.YA.w9(3(3.v2.Z3!pB!jB!eB(7/
Matrix.charpoly_degree_eq_dim 7 x8!a8/bC$ag2#9$se1#9.zK(2$uy1$iR#9$se1#9.zK(2(2$iR#9$se1#9.zK(2(2\
$iR#9$se1#9.zK(2(2$be4$iR#9$se1#9.zK(2(2.XV(2$Yg3#9$se1#9.zK(2(2$Yn1$kn2#9$iR#9$se1#9.zK(2(2$xb1#\
9$se1#9.zK(2(2$xb1$iR#9$se1#9.zK(2(2$Wo1#9$se1#9.zK(2(2(2(4#9#9$iR#A$se1#A,zKH(2(2^$nn2#9$iR#9$se\
1#9.zK(2(2$xb1#9$se1#9.zK(2(2$xb1$iR#9$se1#9.zK(2(2$Wo1#9$se1#9.zK(2(2(2(4$zm2#9$se1#9.zK(2(2.WL(\
6(6$bk5#9.zK.WL(3(4/g2$e_2#7.rG$aj4#7$ll6#7$zg3#7.u9(2(2(2!bN.iH!fM(6/0$tf4#7.gG.iH.tG!aL!iN(6/f6\
&xy1.XP.w2.tN.nQ.XF.vD!uP!aR!eS!uO!kN(B/0$Y1.qD.xD!nE!tT(4/_A$Y1.uc1.Zc1!ke1!se1(4/
Matrix.charpoly_sub_diagonal_degree_lt 8 jN$mr7.bE.h1.YF.wE.k9.lM.sE!iN(8/d6&uu2#5#4.eM.j4.lL$XX8\
.h1$ml6.h1.rQ(2$m1$2%1$ld1%1(1(3(3!qT!oS.sS(9/P&tu2#5#4.lL.eM.j4.mM!rT(7/gO&su2.zl1.vn1.zh1.cn1.y\
p1.WZ1!ap1!kn1!iq1!vs1!lr1(B/0$Y1.cj1.ji1!cl1!ws1(4/1$Y1.zg1.ah1!nh1!ys1(4/6$x1.vV.xO!lW1!Zt1(4/0\
$zp2.K.aO.vO.j5.S!mU!at1(7/
Matrix.coe_units_inv 1 h8!z6/
Matrix.coeff_det_one_add_X_smul_eq_sum_minors 8 ah1!Xh1/bt2!YY4/1$XX2.kx1$1.nx1.qx1.px3.Wr3!gY4#1\
(8/A$XX2.wi2$1.zi2.Wj2.wl2.rq2!rY4#3(8/qB&Yy4#B#A.Zc4.xd4(4/kE;ex4F/r5&Xy4#9#8.tq2.yn2.gm4.hr4.Zh\
4.df4.nq2.yl2!oZ4!cq4!to4!pk4!qe4!hY5!tY4(H/3&c2#7#6.yX1.jN!qY5(5/
Matrix.conjTranspose_one 2 r6!i6/m1!~7/
Matrix.cons_val_fin_one 1 f2!e2/
Matrix.cramer_eq_adjugate_mulVec 5 uQ$lc6#7.dP.WE.gP.ZE.jL.uL!aQ(8/a1&c_3#7#4.mL.nK!wQ(5/vE$vs5#7\
#7.a6.a6.n5.n5.dT.dT.nT.nT._S(B/x6&Zy4#7#4.eh1.mc1.Xe1.yd1!nm1!em1!zg1(9/cC&_i1#7#6#3.w6.cV.tU!yW\
1!vz1(8/
Matrix.cramer_one 1 nq2&aX6#5#2.oG.yG.oE.jF!mq2!sr1!sm2(9/
Matrix.cramer_row_self 2 zG$ewB.W1.u2.l4#2.f9!yG(6/D&el6#8#7#4.g9.c8.m4!gH!_G(8/
Matrix.detInvertibleOfLeftInverse._proof_1 2 k8&pp1#6#3._6!d8(4/1&ln4#6#3.z4.r3.t3!g6!l8(7/
Matrix.detInvertibleOfLeftInverse._proof_2 2 t9&pp1#6#3.d8!m9(4/2&ll8#6#3.y6.t3.r3!p7!u9(7/
Matrix.detInvertibleOfRightInverse._proof_1 2 t9&pp1#6#3.d8!m9(4/2&ll8#6#3.y6.t3.r3!p7!u9(7/
Matrix.detInvertibleOfRightInverse._proof_2 2 k8&pp1#6#3._6!d8(4/1&ln4#6#3.z4.r3.t3!g6!l8(7/
Matrix.det_comm 1 h7&vu2#6#5.a2.n2.l2.W2!t5!t4(8/
Matrix.det_conj_of_mul_eq_one 1 qG$Wn8#9#5#5#7#C#B.fD#2!jG(9/
Matrix.det_diagonal 5 eU&vg2#7#6.uK.lJ!cU(5/8&on4#7#6.lJ.uK!eU(5/v6&nn4#2#1.mA.v1.l9$Za3#2.d8$m1$\
2%1$ld1%1(1(3(3!gb1!fa1.ja1(9/O$c6$td1#2$qe4#2.ZV$ny1._1._1,_1H$bt3#7#7#6#5#1#0(6^^.i9.j2(4.zW1.n\
A(5.zW1(3.XW1$ve4#2.ZV$ny1._1._1,_1H$bt3#7#7#6#5#1#0(6^^.i9.j2(4.zW1.nA(5$pm3#2.ZV$ny1._1._1,_1H$\
bt3#7#7#6#5#1#0(6^^.i9.j2(4.zW1.nA!mX1(6(4/G&mn4#2#1.g1.o6.l9.mA.v1!m7!hb1!bc1(A/
Matrix.det_eq_of_forall_col_eq_smul_add_pred 1 l7&ay4#7#6.g6.o4.w4.m4!z6!Z6!j7(9/
Matrix.det_eq_of_forall_row_eq_smul_add_pred_aux 20 xK&cX6#C#B.eF.jF.kE!dI(6/0&bX6#C#B.hE.kE.eF.j\
F!eG!xK(8/6$Xn8.X3.dD.dD.gD#9#8#3#2!YL(9/mC#5#C#1(2/q2!ea1/T&dX6#G#F$co8.xX1.xX1#G.tT.YY1.xT.mY1.\
xT#1(9.vV$e_7#G.bY1.bY1.XV.ZV.dV#1(7.iV!cb1!ra1(8/y2&x2#G#F.mT.rb1!Ze1(5/U$rd2.je1.ne1.qe1!Yf1(4/\
yA&fX6#J#I.zo1!up1(4/u4#1/2&gX6.pt1.zr1.xs1.~r1!cu1!kt1!vu1(7/8&eX6#J#I.zo1.yo1!oq1!av1(6/2&eX6#I\
#H.tm1.cn1!go1!dv1(6/jD&hX6#J#I.zo1.Z~1.f_1.s_1!nW2!oc2(8/h8&jX6#K#J.We2.xg2.Zf2.uX2!gj2!sk2(8/m6\
$c6$~1.xi2$xb2#I(1#3#G(4.tp2$apB#I#3#G(3$c6$R.Wj2(1$~1.xi2$xb2#I(1#3#G(4$qj7#I#G#3(3#0(4(4/2&kX6.\
rn2.dt1.pn2.go2!np2!yo2!pr2(7/0!sr2/D&iX6#J#I.zo1.Z~1.yo1.f_1.s_1!fd2!Zs2(9/B&ZS#G#F.lh1.sj1.hg1!\
sk1!hs2(7/
Matrix.det_fin_two 1 dl1&i_6#2#1.X1.XC.z2.Z3.c3.e3!eC!dM(A/
Matrix.det_fromBlocks_one₁₁ 2 lK&v2#9#4.b8.p7!WJ(5/2&u2#9#4.r5.nI.a9.p7!bC!mK(8/
Matrix.det_fromBlocks_one₂₂ 2 cK&v2#9#4.a8.o7!tI(5/2&u2#9#4.q5.a8.Z9.o7!aC!dK(8/
Matrix.det_fromBlocks_zero₁₂ 1 cE&~p5#4#3.jB.d4.hB.~3!_D!cD(8/
Matrix.det_fromBlocks_zero₂₁ 11 kH$oq1#4.r3.~3.tC.d4.mF!aH!jH(8/sj1!a~1/L#0/sE$Wi1._b1._b1,jj2H^$\
x8._b1$fqB.xJ.xb1#0(3(2(3/k7!wk2/XE&du7#6#5.vz2._Y3.qg2.tX3!~Z3(7/mB&et7#6#5.mh3.yT.tV!kl3(6/C&cu\
7#6#5.qg2.vz2.tX3._Y3.zg2.ws2.Zt2.yT.tV.uU.lW1.~z2!Za3!oy2!rl3!db3!pW3!ic3!oY3!hX3(M/uV&bu7#C#B.g\
l4.yi4!ql4!rk4(6/X1&au7#C#B.vY4.~W4!yl4(5/H&Zu7#4#3.e3._9.tC.mF.rW1.qZ1.~3.d4.mK!lG!iX1!ea1!kH!hn\
4!cm3(H/
Matrix.det_fromBlocks₁₁ 2 wV&Wa8#A#5.yN.wN.~4.YM!wS!qR(8/3&~Z8#A#5.ZR.yN.~4.d8.ZI.kP.uJ.bI!wV!zL!\
rN!yO!dQ(F/
Matrix.det_fromBlocks₂₂ 1 oW1&ml8#B#6.wV.ZJ.hM.pN!hW1!tU(8/
Matrix.det_kronecker 7 _d1$un8.rC.rC.rC#C.rT.p8.vT.rU.bV#1#0(B/b8$xn8#C#E#8.yX1.nX1.uW1.cj1(7/o1$\
wn8#D#E#9.yX1.nX1.Zj1.bY1(7/l7&yI#C#5.ig1.tY1.eV.vb1!do1!_d1!_n1(9/g7$pkC#G,z~1F.ht1.pt1.Zt1(5/aA\
$wm8.g5.s7.s7.y7#A#3.y8._M!sg2(9/4&oc9#A#3.z8.qJ.XC.XH.hA.uA!vg2!oI!oK!lF(C/
Matrix.det_le 6 ZP&Yz6#E#B#A#9.iO.lK.aJ!xO!xN(9/M$sy3#C.c5#8#7(4/P$ty3#E.h9#A#9(4/h1$aj6#H#G.XM.c\
M.lM#6.~R(7/W2#4.zR#1(2/Z6&bn9#C#9#8#7.rX1.WX1.u8.W7.mE.wD.y5.vA!uY1!oZ1!nY1!nF!WF!dU!cP(J/
Matrix.det_mul 17 mN&ez9#5#4.b7$zt4.sI#5.rK.XJ.mK(5.jM.pI!lN!dN(8/dJ$tc7#9#9#2(3/c1!nh1/yC&gS#7#6\
$st4#A#7.xo1._o1#A$xZ3#8#8#8,Xr1H#5$wx1,vJH#B,zJH,aKH#4#0(6#0(2#6$wx1,vJH#B,zJH,aKH#2#0(6$wx1,vJH\
#B,zJH,aKH#4#0(6(2(6^(5.ar1.dr1.aq1.so1!wu1!ou1(9/D&fz9#7#6.so1.aq1.ar1.dr1!yu1(7/z1&bz9#7#6.ar1.\
so1.dr1(5/o7&x2#6#5.d_1.eW2!pY2(5/y5&et7#7#6.fc2.ZZ2.~Y2!oe2(6/p1&iz9#7#6.sZ2.so1.ZZ2.~Y2!ag2!ve2\
(8/v4$oq1#8.hp1.hj2.yg2.ak2.ak2!Zl2$yr2#8.ak2(2(8/g1&jz9#8#7.tg2.xg2.Yh2.ak2.vc2.fj2!em2!cl2(A/q2\
&cz9#7#6.ar1.~Y2.so1.so2(6/l3$oq1#3.Y2.~7.xq2.X8._q2!Zs2!rs2(8/7&dz9#3#2.xq2$zt4.l2#3.mn2.y2.zq2(\
5.nq2.~7.X8!zs2!ss2(9/x2&hz9#7#6.ar1.~Y2.so2.so1(6/4&gz9#5#4.Z5.b7.kt2.iu2._t2!qu2!zv2(9/9&az9#3#\
2.lO.XO.uQ.j8.al1.t7.cn2.~7.X8.nq2.h2.d9!YQ!pU!kx1!ip2!_s2!qN!mv1!Yw2!kj1!vm2(O/
Matrix.det_mul_aux 4 iB$Y1.WA.qA$XH.~9.pA!dB(3#0(4/sS&xi1#E#D.zX1.gd1.~a1.ya1.kW1!rd1!Xe1(9/l5&yi\
1#E#D.YY1$Za3#E.mV$w2$2$WG.jW1(3(3.kW1!jj1.oj1(7/Q&wi1#E#D.kW1.zX1.ya1.~a1.YY1.uY1!Ze1!uj1(A/
Matrix.det_one 1 r6&tg2#1#0$st4#4#1.u4.v5#4,_4H^(5.W2!g6!a6(6/
Matrix.det_one_add_mul_comm 2 gI$ud1#7.jE.i4$_m8#9#4#4#6#7#2.iE.h4!ZI(9(4/Z7$~m8#8#3#3#5#7#2.xL.f\
8!fP(9/
Matrix.det_permutation 2 wE&cy4#4#0.rA.q3!iD(5/0&by4#4#0.Y9.q3.mC!vB!wE(7/
Matrix.det_piecewise_one_eq_submatrix_det 5 xR$peC.jQ#3;lRC#2#1#0(6/h4$weC.mV#3;xVC#2#1#0(6/a5$oo\
1#C.wZ1.vY1.Ya1.yY1.YZ1.oU!fa1(8/rB&mX6#9#8.ui1.zB!ql1(5/0&lX6#9#8.qf1.zB.tk1!~j1!Yn1(7/
Matrix.det_smul 2 k8$Xb3#6#5#5#4#3#2.f2.o4!d8(9/e3&j_6#3#2$vm8#6#5#4#3#2$vz7.h1.h1.h1.l4.W3#1(6(6\
.X3.Z3.z3.g2!t8!jB!k8(A/
Matrix.det_smul_of_tower 1 WH&Xh7#8#7.a7.dB.a5.b5!jC!~G(8/
Matrix.det_submatrix_equiv_self 2 wS&x2#5#4.l7.ZQ!qS(5/4&w2#4#3.n7.xH.v5!_S(6/
Matrix.det_succ_column_zero 6 YW1&ZS#3#2.sI._P.pM!eQ!WW1(7/sc1&aS#5#4.aj1$xt4.nK#5.Zn1.af1.aY2(5.\
WY2.vn1.Xj1.ak1.oi1!pa2!nc2!ha2!uX2(D/q5&cS#6#5.df2.zc2.jd2.xf2!di2!xg2.Xh2(9/rw1&_1.lu3(1/Y3&fS#\
9#8.zd4.bY4.vg3.Wx3$ps2$2#9#9.Wb4$w2$2$jB$2$Z8$2$a8$2$r9$2$q9$2$rh1$2$~r1(2(2(2(2(2(2.lu3(3.ax3(6\
.bv3.bx3.fv3.ou3!ce4!md4!_W4!hf4!dd4!z~3(H/D&eS#7#6.zm2.kb3.sc3.pd3.il2.jo2.sw2.~x2.hX3.ao2!hd3!W\
e3!ig4!ox2#0!oY3!~b3(J/
Matrix.det_succ_row 8 ~B&Yq5#6#5.x9.gA.iA._9._B.aB(8/i3&Zq5#6#5.gA.iA._9._B(6/yA&Xq5#4#3.iN$Za3#4\
.wI$m1$2%1$ld1%1(1(3(3.WO!XQ.bQ(7/a6&dS#4#3.~V$Za3#4.wI$m1$2%1$ld1%1(1(3(3.dW1.bQ(6/A&aq5#4#3.iN.\
bV.fV.cS.WO!vU!nW1!mV(A/l2&bq5#4#3.fV.qH.vK.bV.WO!nW1!XZ1!mV(A/kY1&cq5#5#4.ok1.~b1.tZ1.en1.oa1.Y6\
!hl1!rb2!sn1(B/5&Wq5#4#3$xt4.N#4.uH.p1.N$xZ3#5#5#5,cGH,qHH$xZ3#5#5#5.vC$zz7#5$1#5,pGH,mHH$y6,MH#0\
(2(6$xZ3#5#5#5.vC#2#1#0(2$um8.x4.z4.~4#5#4$Xo8.x4,NH,NH.x4#5#2.j5$tj7#3#0(2(8(6(6(6(6^(5.qH.yH.kU\
.Y1.q5.h6.vK!iI!fQ!YC!lF!vW1!fZ1;ub2F(H/
Matrix.det_succ_row_zero 1 jL&eu7#3#2.v5.sA.V.n5!aB!YA!hL(9/
Matrix.det_toBlock 2 lm1&w2#7#6.XF.lG.wC!km1(6/5&Xa8#6#5.W6.X1.n4.oG.aF!e9!iM!qF!om1(B/
Matrix.det_transpose 1 ZK&w2#3#2.u5.sC.o4!YK(6/
Matrix.det_updateCol_add 1 y9&cn9#5#4.d9.x2.n8.u2.g5.m6.p6!m9!X9!d7!~8!k9(E/
Matrix.det_updateCol_smul 1 W9&kz9#5#4.e5#1.k6.p2!Y7!s8(8/
Matrix.det_updateCol_sum 4 yP$gzA#5$S.kM(3/I$rX6.Z9.Z9,Y6H^.s5.q2.ZA!kQ(6/2$Xb3#7#6#6#5#4#3.t5.aA\
!mQ(9/D&zi1#4#3.bA._6.u5!~Q!oQ(7/
Matrix.det_updateRow_add_smul_self 2 YA$bn8#9#8#7#6#5#4#2#3;o9A(9/d1&ug2#6#5.n4#0.z6.k4.e3.c3!g7!\
l6!_4!ZA(C/
Matrix.det_updateRow_eq_zero 1 k3#0/
Matrix.det_updateRow_sum 4 dL&ep3#7#4#3.r4.z4.x2!WL(7/0$rX6.d1.d1,X9H^.a1.x2._4!dL(6/2$Xb3#7#6#6#\
5#4#3.y2.~4!fL(9/L&zi1#4#3.W5.r3.z2!WM!hL(7/
Matrix.det_updateRow_sum_aux 2 tf1&ZY4#D#C.gW1.lP.vX1.zP!kf1!bc1(8/1&YY4#D#C.jW1.zP.vX1.yU.ue1.lP\
!ma1!iX1!tf1(B/
Matrix.det_vandermonde 7 wq1&tn4#8#7.rM._E.y2.bE$i_2#8.rE.y2.zE(4(7/kY1&sn4#D#C.nq2.Yr2(4/Y1&rn4#\
C#B.Xk2.ym2.nn2!~t2(6/Y9$c6$K#6$k8#6.Zv2$kc1.cr1.gv1.px1.pr1(4._w2.ky1(5._w2(3.~v2$reC#6.Zv2$kc1.\
cr1.gv1.px1.pr1(4._w2.ky1(5$po1#6.Zv2$kc1.cr1.gv1.px1.pr1(4._w2.ky1!ux2(6(4/m6&n2.zE#4$eN#4#0(2(3\
/o5&qn4#6#5.wZ3.tf3(4/7&pn4#6#5.lB.pY3.XZ3.lv1.Yv1.rx1.ux1.jy1.WA!nZ3!tv1!tj3!mX3!_q1(G/
Matrix.det_vandermonde_eq_zero_iff 1 zL$jp1#A#7#3!yL(4/
Matrix.det_vandermonde_ne_zero_iff 1 p6$i3.z1.s2!h6(3/
Matrix.diagonal_add 1 rB#0/
Matrix.diagonal_conjTranspose 1 o6!h6/
Matrix.diagonal_map 1 z8#4/
Matrix.diagonal_mul_diagonal 2 oC#0/9$qm1#8.k5.XB!pC.m6(5/
Matrix.diagonal_neg 1 g9#0/
Matrix.diagonal_transpose 2 s8$fn8#7#6#5#4#3#1#2#0(8/F#0/
Matrix.diagonal_zero 1 ~6!_6/
Matrix.empty_eq 1 P$vtB#1.A$ls4(3/
Matrix.ext_iff 1 X4$r3._1!v3(2/
Matrix.fromBlocks_mulVec 2 XK!WK/W7!XR/
Matrix.instAddGroupWithOne._proof_2 1 i8$gX2.F.g7.W4!b8(4/
Matrix.instAddMonoidWithOne._proof_1 1 n5!g5/
Matrix.instAddMonoidWithOne._proof_2 1 _9!z9/
Matrix.instAlgebra._proof_2 1 yA$ps6#A#9#6#5#4#3.x8(7/
Matrix.invOf_eq 1 qE$bcC.v4.~D#3.e7#1$jn8#8#7#6#5#4#3#2(7(6/
Matrix.invOf_eq_nonsing_inv 2 _C!tC/1!~C/
Matrix.invertibleOfDetInvertible._proof_1 1 mF!fF/
Matrix.invertibleOfDetInvertible._proof_2 1 lF!eF/
Matrix.invertibleTranspose._proof_1 1 v8!o8/
Matrix.invertibleTranspose._proof_2 1 v8!o8/
Matrix.kroneckerMapBilinear 1 y8$~n8.n6.r6#I#J#F$bdA#I#F$qw3#I$a~1#I#A(2(2$ay8#I#F$a~1#I#A(2$lX7#\
I#F$a~1#I#A(2$z_2#F#6(2$pv8#I#F#A#6#2(5(5(4(4$adA#J#F$Ww8#J$qB#J#9(2(2$Zy8#J#F$qB#J#9(2$kX7#J#F$q\
B#J#9(2$z_2#F#6(2$nv8#J#F#9#6#4(5(5(4(4#1(8/
Matrix.kroneckerMapBilinear_mul_mul 2 gt3$ri8#Y1#Y1#X1#X1#M#M#N#N#W1#V#U.gt2.Yb2.fb2#G#E#F#D#C.~s\
2.ta2#S#B.y_2.Zo3._o3(Q/we1$erA#Z1#Z1#X1#W1#P#P.pX3.sX3#G#F.kX3(B/
Matrix.kroneckerMap_diagonal_diagonal 3 sG$ntB#K#J.cF.gF.tA.XB.oF(7/g6$ZzA.m7#I.fK(3/y1$jc6#I.dN.\
xN.kN.XO.rN.gB!rO(8/
Matrix.kroneckerMap_one_one 1 e8$p4.h6!W8(2/
Matrix.map_one 2 t9#3/t1#4/
Matrix.mulVecBilin 1 eA$hy7#D#A#B#9$oo5#A#9$XY5#A$ew1#A#7(2(2$uY5#A#9$ew1#A#7(2$Zp4#A#9$ew1#A#7(2\
$hc2#9.~7(2$zX5#A#9#7.~7#4(5(5(4(4$no5#B#9$WY5#B$wn2#B#8(2(2$tY5#B#9$wn2#B#8(2$Yp4#B#9$wn2#B#8(2$\
hc2#9.~7(2$xX5#B#9#8.~7#5(5(5(4(4#3(7/
Matrix.mulVecLin_one 2 kK$uU#6.ZJ.hD.hJ.kD.oC.sD!nJ(8/Y4$uU#6.ZJ.hD.hJ.kD.oC.cE!nJ(8/
Matrix.mulVec_injective_iff 1 m6$ub7.n4.t3$on8#4#3#6.k3#2#1#0(7$do8#4#3#6.i3#2#1#0(7(4/
Matrix.mulVec_injective_of_det_mem_nonZeroDivisors 2 _B&xu2#9#8#7.b7.d7.t5#0!y8(8/1&wu2#9#8#7#2#1\
!~B(6/
Matrix.mulVec_single_one 1 b7!y6/
Matrix.mul_adjugate 1 hX1$lc6#6.WW1.cF.ZW1.fF.s5.uF!_W1(8/
Matrix.mul_adjugate_apply 1 vG$li8#7.d2.d2.b1.s2.s2.a3.a3.b4.i1.dC(B/
Matrix.mul_invOf_cancel_left 1 hA!aA/
Matrix.mul_nonsing_inv 1 YC!xB/
Matrix.mul_one 2 ZA!y9/1!aA/
Matrix.mul_updateCol 1 iF#2/
Matrix.mul_vecMulVec 1 w9$oq1#7.q3.w6.X7.j6.j6$tyB#9#7#5.q3.t3.u6#3(7$yr2#7.j6(2(8/
Matrix.nonsing_inv_mul 1 ZC!yB/
Matrix.one_eq_pi_single 1 _3$oeC#5.h2.M.k2.P.Y1.g1!g3(8/
Matrix.one_mul 2 aA!z9/1!bA/
Matrix.one_mulVec 2 f8!Y8/1!g8/
Matrix.posDef_iff_dotProduct_mulVec 6 mT$Wq2#A.zC.iO.pR!iT(5/7$p4.YS!mT(2/s4$pt1#A.zC.YX1!cY1.cX1\
(5/G$p4.cV!vY1(2/qA$br4.Yi1._i1#1.gj1(4/c5$jn2#B.zg1.jn1.wn1._n1.Xo1!qo1!xo1(8/
Matrix.posSemidef_iff_dotProduct_mulVec 6 kJ$Wq2#9.WE.tD.lH!gJ(5/7$p4.WI!kJ(2/v4$pt1#9.WE.YN!dO.d\
N(5/G$p4.cL!wO(2/f9$br4.uW1.pX1#1.WY1(4/o4$jn2#A.pV.lb1.yb1.Wc1.Zc1!sc1!zc1(8/
Matrix.scalar_comm_iff 1 pC$i3.Y9.q7!hC(3/
Matrix.seminormedAddCommGroup._proof_10 1 n3$yzA.E$~u9#5.l2#5$Wv9#5,~2D#5$xW1#5$_W1#5#3(2(2^(3^(3\
#0(3/
Matrix.seminormedAddCommGroup._proof_6 1 ~4$t_9.D$zrC#5.H#2#5$_rC#5,q3F#2#5$to5#5#2(2^(4^(4(2/
Matrix.separatingLeft_def 1 wK$oX6.pH.pH#I^,aGF#9#8#7(6/
Matrix.separatingRight_def 1 yK$oX6.rH.rH#I^,cGF#9#8#7(6/
Matrix.separatingRight_iff_forall_mulVec_eq_zero 2 m7$keB#7#6#5#4#3#0#1(7/q3!yA/
Matrix.submatrix_mul_transpose_submatrix 1 i7!b7/
Matrix.sum_cramer 2 W8$vs5#7#7.L.L.Z1.Z1.y1.y1.g2.g2.h1(B/4$jpB#2.L.L.y1.y1.i2._2!W8.d3#0#1(B/
Matrix.sum_cramer_apply 2 hJ$Yn8#9#7#7#6#8#5.b9.ZE!gJ(9/2&wg2#8#5.u4.f4.o6!~6!jJ(7/
Matrix.swap_mul_self 1 tB!sB/
Matrix.toLin'OfInv._proof_1 1 XW1$Yo8#B#A#8#9#4#5#6#7#2#3#1#0(C/
Matrix.toLin'OfInv._proof_2 3 c9$Zb3#B#A#8(3/n5$ab3#B#A#9(3/aH!yV/
Matrix.toLin'_apply 1 q6$dt2#7#6#5(3/
Matrix.toLin'_mul_apply 3 Y7$ab3#B#A#9(3/gB$dt2#B#A#8(3/hG!uY1/
Matrix.toLin_apply 2 eA$ab3#G#F#E(3/_L!WW1/
Matrix.toLin_one 1 yG!rG/
Matrix.toLin_self 2 me1$ea1#L.qZ1.kZ1.na1!jd1(5/W6!hk1/
Matrix.toLin_toMatrix 1 pL!iL/
Matrix.toNormedAddCommGroup._proof_2 1 lE$p~9#7#5(2/
Matrix.trace_toLin_eq 1 tC!kC/
Matrix.twoBlockTriangular_det 4 qK$ZwB.hH.hH#5^,zJD#2#1#0(6/q6$Xb3.z4.c6.c6.i6#7#6.a7.oA!dR(9/z5&\
bS#7#6.v3.rA.t4.tA!pW1!bX1(8/G&Yh7#7#6.c2.b7.pA.rA.tA.v3.t4!v9!sX1!fR!dX1(D/
Matrix.twoBlockTriangular_det' 2 wE&z2#7#6.r5.v3.s4!rE(6/1&y2#7#6.c2.s4.r5.v3!jA!wE(8/
Matrix.updateCol_apply 2 d6$vd1#7.v2.f2!W6(4/_1$vd1#7.j2.i2!X8(4/
Matrix.updateRow_apply 2 m6$vd1#7.y2.f2!f6(4/_1$vd1#7.j2.i2!g8(4/
Matrix.vecMulBilin 1 eA$iy7#C#A#B#9$oo5#A#9$XY5#A$ew1#A#7(2(2$uY5#A#9$ew1#A#7(2$Zp4#A#9$ew1#A#7(2\
$hc2#9.k7(2$zX5#A#9#7.k7#4(5(5(4(4$no5#B#9$WY5#B$wn2#B#8(2(2$tY5#B#9$wn2#B#8(2$Yp4#B#9$wn2#B#8(2$\
hc2#9.k7(2$xX5#B#9#8.k7#5(5(5(4(4#3(7/
Matrix.vecMulVec_eq 1 u8$iv7#8#7.j3#5#4.X5(6/
Matrix.vecMul_injective_iff 1 lE$yvB.q4.q4$S^.N.d4.q7!kE(6/
Matrix.vecMul_injective_iff_isUnit 1 Y5!X5/
Matrix.vecMul_one 2 e8!X8/1!f8/
Matrix.vecMul_surjective_iff_isUnit 2 tD$Zn8#9#7#5#8#6#4.p8#0(8/v9!gN/
Measurable.biSup 2 z8$hZ6#F.r8.g7.X8#0(5/~2$hZ6#F.r8.g7.qB#0(5/
Measurable.complex_ofReal 2 g2$Wd2$0$3.f1.Z2.R$~t1(6/1$io8#3$0$3#2$WA$wW2$t1#1!g2#0(A/
Measurable.ennreal_induction 2 mB$x6$d2.yA.cA!fB(4/2$cO.p6.p6$S^#5#1.i6!oB(6/
Measurable.ennreal_ofReal 1 s1$xp4/
Measurable.find 1 Z5$mo8#A#A$1#7#7$ea9.e4!u4!Y5(9/
Measurable.isLUB 1 wG$ud6#M#G,lFF.WF#0#7#1(1(6/
Measurable.isLUB_of_mem 7 rF$x1.ZE.fE!vE!qF(4/0$el3.cE.cE$S^.x9#C#B!rF(6/t8._K/y1#0/h4!lU/d4#1/7!\
WZ1/
Measurable.liminf 1 b3$WD$1$t9$1$YD(2(2/
Measurable.liminf' 13 h8$xg7#K.p3#B#A.t3#8#6#5;_7A(9/p4$fiA#K.n5#1.b7(4/q7$vg7#L#C#B#F#9#7#6#3#2;\
_7B.bF(B/h2$zb2.wF.yF#1#L.eG.cJ(6/p1$jk1.wF.yF#1#L.eG.cJ(6/K$cfA#C.xO!eP(3/bi1!eb2/t1!cd2/8!dd2/f\
4!rh2/L!li2/6!mi2/z4!qn2/
Measurable.map_prodMk_left 1 d6$_q8#7.d2#5.i2#4.z2$le6#8#7#6#5#0(5#2#1(9/
Measurable.prod 2 e6$Y1.j4.z3!w4!d6(4/l2$Y1.~6.v6!g7!t8(4/
Measurable.tsum 2 WF$XkC#M#J.cE(3/0$jo8.~D#M#L.eE#J#E,iEF,zBF!pE!WF(A/
MeasurableEmbedding.ae_map_iff 1 w5$Ww3#7#6#5#4#3#2#0.o4(8/
MeasurableEmbedding.comp 2 s6$Y1.Y5.W6!n6#0(4/0$Y1.~3.Y5!u5!s6(4/
MeasurableEmbedding.eLpNorm_map_measure 4 mN$zo8#E#7#D#6#B#5#3.gL(8/t5$wo8#9#3#2#G#F#8#7#1#5#0(A/\
J$kA.vQ!tT(2/7$x6$d2.u3.aA!zT(4/
MeasurableEmbedding.essSup_map_measure 4 YC$fx5#A#E._A#7.fA(5/0!YC/d2$ex5#F#E.wC.kD.fA(5/0!hE/
MeasurableEmbedding.exists_measurable_extend 1 q4$~x7#A#9#8#4;h4F#2.f2(7/
MeasurableEmbedding.exists_stronglyMeasurable_extend 1 q4$Wy7#A#8#9#6;h4F#7.f2(7/
MeasurableEmbedding.lintegral_map 1 iG!gG/
MeasurableEmbedding.map_apply 3 j9$Y1.W7.h6!i7!i9(4/c6!jF/b5!pK/
MeasurableEmbedding.map_comap 1 Z9$x6$d2.Y3.g7!y8(4/
MeasurableEmbedding.measurable_rangeSplitting 2 _5!z5/d3$Y1.n7.m8!X9#0(4/
MeasurableEmbedding.memLp_map_measure_iff 1 n6$xo8#B#A#9#8#7#6#5#4#3#2#1#0(C/
MeasurableEmbedding.restrict_map 2 y5$Ww3#9#8#7#6#5#4#3.~4(8/9$Ww3#9#8#7#6#5#4.Y3#1(8/
MeasurableEmbedding.setIntegral_map 1 X6!w5/
MeasurableEmbedding.stronglyMeasurable_extend 1 gJ#1/
MeasurableEquiv.Set.prod._proof_2 2 w6$me6.J.u2.o2(3/0$ho8.a1#5#4.v2#3#2.a1#0<0vg2^!w6(8/
MeasurableEquiv.Set.prod._proof_4 2 w6$me6.J.t2.n2(3/0$qo8.a1#5#4.u2#3#2.a1#0<0vg2^!w6(8/
MeasurableEquiv.Set.prod._proof_5 3 Z5$wjC.Z4.N.v4.x1(4/J$WkC.H.m4.i1.y4(4/1$no8.O#5#4.y1#3#2.O$W\
O#6#5$xB#6,W4H$ua1,Z4H,m4H#0(3(3$zJ#5,l4H$_Z1,Z4H,m4H#0(3(3(4^!a5!u5(9/
MeasurableEquiv.Set.rangeInl._proof_1 3 iE$Xr4#8#7#2(3/t7$p4.eK$x1$F$S.YD.dK(3.eK$eV.YD.dK(2!zL(4\
(2/a5$~h1.vE.kO$Ye4#7#6#0#1(4(3/
MeasurableEquiv.Set.rangeInr._proof_1 3 mF$Yr4#8#7#2(3/k8$~h1.qC.uK$Ze4#7#6#0#1(4(3/Y3$p4.oP$x1$F\
$S.YF.nP(3.oP$eV.YF.nP(2!xQ(4(2/
MeasurableEquiv.addLeft._proof_1 1 X2$ip8#3#3.o1#1#1$tjC#3$nF#3.e1(2#1#0(4(6/
MeasurableEquiv.measurableSet_image 1 m5!f5/
MeasurableEquiv.measurable_comp_iff 1 z9#0/
MeasurableEquiv.neg._proof_2 1 r2$x~4#3.n1#2#0(4/
MeasurableEquiv.neg._proof_4 1 v2$x~4#3.r1#2#0(4/
MeasurableEquiv.piCongrLeft._proof_3 1 h6!g6/
MeasurableEquiv.piFinSuccAbove._proof_4 1 a8$lo8.o1.s1#2.b2#1.i3!Z8(7/
MeasurableEquiv.shearAddRight._proof_2 3 X5$ke6#3#3#2#2(4/W1$uo8#3#2.m5#0(4/0$v~4.W1#3#3.d1#2#2.k\
3!X5!Y6(9/
MeasurableEquiv.shearAddRight._proof_4 3 g8$ke6#4#4#3#3(4/n1$~jC#4#4#3#3(4/1$v~4.n1#4#4.u1#3#3.l4\
!g8!z9(9/
MeasurableEquiv.sumProdDistrib._proof_1 4 XH$p4.cF$Xr4#9#8#0(3(2/j2$q6.wH$Ze4#A#9#0#1(4(2/h3$q6.Y\
M$Ye4#A#9#0#1(4(2/v1$p4.kN$Yr4#9#8#0(3(2/
MeasurableSet.iUnion 1 y5$h7.~4.s4.j4$rx7#9$1#8#1#0#5(6(4/
MeasurableSet.of_union_cover 1 eC$cO.d2.d2$S^.z2#5.d4!dC(6/
MeasurableSpace.DynkinSystem.has_sdiff 1 p3$zlA#6#4#3(3/
MeasurableSpace.DynkinSystem.restrictOn._proof_2 2 dA$q6.b5$Zc2.X5.a5#0(3(2/i1$q6.l6$Zc2.j6.a5#0(\
3(2/
MeasurableSpace.comap._proof_5 1 x3!o3/
MeasurableSpace.giGenerateFrom._proof_1 1 c3$fw1.k1.Z2#1#0!b3(5/
MeasurableSpace.giGenerateFrom._proof_3 1 f3$fp8#2#1#0(3/
MeasurableSpace.measurableSet_iInf 1 v4!o4/
MeasureTheory.AECover.aestronglyMeasurable 1 vB$WD$1$t9$1$YD(2(2/
MeasureTheory.AECover.integrable_of_integral_norm_bounded 3 wB!vB/4!wB/r4&P.sD.w8!mG(3/
MeasureTheory.AECover.integral_tendsto_of_countably_generated 1 ZI$jL#C.vB.uA!yH(4/
MeasureTheory.AEDisjoint.symm 1 _3$k2.Q._1!o2!z3(4/
MeasureTheory.AEEqFun.coeFn_mk 2 X5!w4/0$x1.m2.y1!m3!X5(4/
MeasureTheory.AEEqFun.comp._proof_2 2 X4$WW5#B#A#9#8#7#6#5#4#3#2(A/8$WW5#B#A#9#8#7#6#5#4#3#1(A/
MeasureTheory.AEEqFun.ext 1 u6$Y1.c4.x5!p6#0(4/
MeasureTheory.AEEqFun.mk_coeFn 3 gE$js8#6#5#2#4#4#3.h5$op8#6#5#2#4#4#3.Y5!g5(8(8/lD!sR/t6$Y1.bS.b\
X1!zX1!nY1(4/
MeasureTheory.AEEqFun.pair._proof_2 2 z6$YW5#C#B#A#9#8#7#6#5#4(9/H$YW5#C#B#A#9#8#7#6#3#2(9/
MeasureTheory.AEStronglyMeasurable.exists_stronglyMeasurable_range_subset 3 ~C!_C/f4$p4.WE$siA#H#\
G#3#7(4(2/nB$k2._R.WS!gS!wS(4/
MeasureTheory.AEStronglyMeasurable.mul 1 k6$j1$q4$cb2#0(1$Xw3#2(1$Xw3#3(1$iW5#4#0(2#5#5|#6#6|$tw3\
#6(1$on4#7#6#0(3$ZW5#9#8#7#6#5#3#4(7$ZW5#A#9#8#7#6#3#5(7$np8#B$jH#A(1$tb6#A#9(2#8#7#6#5#4$jp3#A#3\
(2$ia6#A#9#3#2(4#1#0(C^^^^^^^^^^^^/
MeasureTheory.Add.sigmaFinite 2 y4$_uB.n1#4#3(3/h1$zuB.n1#4#3(3/
MeasureTheory.Content.borel_le_caratheodory 10 j6!i6/tL$~T$d2.nQ.iQ$fH.sY1!gR!~R.WQ(8/w2$tX4#E.lU\
.yO.wO#2$ijA#E.wO#8(3(6/n3$yL$d2.vX1.pX1$fH.sY1!aR!nY1.oW1(8/iI$yL$d2.~p1.xp1$fH.sY1!aR!_q1.vn1(8\
/XB$WM.Wq1.yp1.tp1!~q1!WW2(5/9!gW2/2$WM.wX1.qX1.sX1!oY1!jW2(5/3$WM.pQ.kQ.ZQ!bS!nW2(5/9!xW2/
MeasureTheory.Content.empty 3 X9$dlB#2.l5(2/e4$fvC.j1.hC.v1(3/X1$Wx3/
MeasureTheory.Content.innerContent_bot 4 jA$ohA#4.u8#0(3/S!jA/a2$qp8#5#4#3#2.x9#1(6/5$x1.k2.X2!v3\
!qD(4/
MeasureTheory.Content.innerContent_iSup_nat 7 c8$k2$~1$d2.x7.Z4.u4(4$F$d2.Z4.u4(3$jn3$d2.Z4$WW1.s\
4!_7(5!W7(4/d8$yL$d2.WF.nD$fH.x7!aG#0.kD(8/3!kG/0$WM.sB.XF.oD!hF!oG(5/gO$_J#A#A$S^,wa1F#5#4#3(6/b\
A$wX6.eY1.qY1.vY1#A.oZ1!Zp1(6/d4!ht1/
MeasureTheory.Content.innerContent_iUnion_nat 1 t4$udC#6$1#5.g4#1(5/
MeasureTheory.Content.instFunLikeCompactsENNReal._proof_1 3 o~1;n_1C/S;o~1C/S;lW2C/
MeasureTheory.Content.is_add_left_invariant_outerMeasure 1 wR$w~6.o3.q3$d2.v3._3.u4.x5!uR(8/
MeasureTheory.Content.mono 2 u3$we2#5#4#3#2(4/F$we2#5#4#3#1(4/
MeasureTheory.Content.outerMeasure_lt_top_of_isCompact 1 o7$WM.f5.k6._5!x6!n7(5/
MeasureTheory.Content.outerMeasure_preimage 2 aT$mXC,xIF,WJF,aLC$byA#E#D#A#9#8#7(6(4/x5$wX6.g6.g6\
$d2^.Y3.Y6.~7!~Y1(6/
MeasureTheory.Content.regular 1 Y6$oq8#8#4.i2.p2!X6#1!f3(7/
MeasureTheory.Content.sup_disjoint 2 g7$we2#7#6#5#4(4/F$we2#7#6#5#3(4/
MeasureTheory.Content.sup_le 3 r4$we2#4#3#2#1(4/F$we2#4#3#2#0(4/K$we2#4#3#2.f1(4/
MeasureTheory.DominatedFinMeasAdditive.of_measure_le 1 dD$jg2.Z9.h9.l9!hB!cD(5/
MeasureTheory.DominatedFinMeasAdditive.of_smul_measure 3 h7$q6.o6$kk1.t5.n6#4(3(2/zA#0/mE&dy4#8.b\
E.eE.jE.mD!rJ!hI(7/
MeasureTheory.DominatedFinMeasAdditive.smul 2 xG&pu1.t8.qB#8.~8!wG!mG(6/1&WZ3.oB.t8.qB#8.~8!WC!xG\
(7/
MeasureTheory.FinMeasAdditive.map_empty_eq_zero 2 j3$fb3#6#5#4(3/a5$c6$or3#4.h4$st3#4#4#4.s5.h4.h\
4(6(3$or3#4.h4.a4(3$WhC#4.~3!x4.h4.h4(5!l8(4/
MeasureTheory.FinMeasAdditive.map_iUnion_fin_meas_set_eq_sum 4 yG$~h1.YA.YA,gGH^$ot4#6#0(2(3/w3$~\
h1.YA.YA,rIH^$ot4#6#0(2(3/g3$p4.XI!wN(2/zv1$hp7#B#J.wS#5#4#A(6/
MeasureTheory.FinMeasAdditive.smul 1 t8!k8/
MeasureTheory.Iio_ae_eq_Iic' 1 _6$zt8#5.u1.x1!~1#3.k2.y2#0(8/
MeasureTheory.Integrable.abs 2 ~4!_4/X1$bw3#9#6#8#7#5#1#0(7/
MeasureTheory.Integrable.add_measure 1 X9$Y1.d6.c6$cJ.Z6.c6!b8(3!w8(4/
MeasureTheory.Integrable.coeFn_toL1 1 q2$tp8#6#5#4#3.t1$beA#5$vo5#5.q1(2(2#1#0(8/
MeasureTheory.Integrable.left_of_add_measure 2 y4$Y1.h4.f4!t4#0(4/1$x1.k2.s1!i3!z4(4/
MeasureTheory.Integrable.measure_enorm_ge_lt_top 2 h8$qI.f6.f6,v7H^#0(3/g3$Zq4.z4.l4$aq4.k4(1$wmC\
$d2.a1$Xy1.z4.u1!rB(6(4/
MeasureTheory.Integrable.mul_bdd 1 YC&m7.rA#5.pA#0.XC(5/
MeasureTheory.Integrable.norm_toL1 1 WH&S.n6.iD!vG(3/
MeasureTheory.Integrable.norm_toL1_eq_lintegral_enorm 1 WB&_2.p4.d7.k5!a8!sA(5/
MeasureTheory.Integrable.of_measure_le_smul 2 j6$Y1.y5.w5!e6#0(4/1$x1.d4.m3!b5!k6(4/
MeasureTheory.Integrable.re 2 f9$Y1.q8.c8!a9#0(4/1$x1.v5.X5!t6!g9(4/
MeasureTheory.Integrable.right_of_add_measure 2 y4$Y1.h4.f4!t4#0(4/1$x1.k2.s1!i3!z4(4/
MeasureTheory.Integrable.smul_measure 2 u5$Y1.d5.b5!p5#2(4/2$x1.s3.~2!q4!w5(4/
MeasureTheory.Integrable.sup 3 _6$bw3#B#8#A#9#7#3#1(7/K$bw3#B#8#A#9#7#2#0(7/1$x1.v4.X4!t5!q7(4/
MeasureTheory.IntegrableOn.integrable_of_ae_notMem_eq_zero 1 YE$x1.Z4.u3!X5!XE(4/
MeasureTheory.IntegrableOn.restrict_toMeasurable 3 iF$jW1$d2.eC.mD.t3!_D!hF(6/e2$WD$1$t9$1$YD(2(2\
/m5$WkA#L$1#5#3#1!aN(6/
MeasureTheory.IsAddLeftInvariant.isAddRightInvariant 1 e5!~4/
MeasureTheory.L1.SimpleFunc.integrable 1 k8$x1.Y7.q6!W8!j8(4/
MeasureTheory.L1.SimpleFunc.integralCLM'._proof_1 1 _D&fp3.p8(1/
MeasureTheory.L1.SimpleFunc.integralCLM'._proof_2 1 mK&sP.xI.zJ!dK(3/
MeasureTheory.L1.SimpleFunc.norm_eq_integral 1 YK&Xd2.k8.vB.n9!~C!YI(5/
MeasureTheory.L1.SimpleFunc.norm_eq_sum_mul 2 kb1$cN$d2.mZ1.kW1!bb1.oW1(5/O$jW1$d2.pW1.pZ1.fT!kb1\
$jr3(6/
MeasureTheory.L1.SimpleFunc.norm_integral_le_norm 1 YG&~2.f9.gE.y9!kF!XG(5/
MeasureTheory.L1.SimpleFunc.norm_setToL1S_le 1 wN&mp1.ZG#2._L.iF!vN!WN(6/
MeasureTheory.L1.SimpleFunc.toLp_one_eq_toL1 1 q8$vp8#6#5#4#2#3._7#0(7/
MeasureTheory.L1.dist_eq_integral_dist 1 nI&lz9.p6.bE.dB.e9.ZC!iE!qE!iF!mI(9/
MeasureTheory.L1.integrable_coeFn 1 c7$x1.w5.i5!u6!b7(4/
MeasureTheory.L1.integralCLM'._proof_3 1 X1$Xj3#1.I!V(3/
MeasureTheory.L1.norm_def 1 lD$Zw3#5#4#3#2.k1.X9(6/
MeasureTheory.L1.norm_eq_integral_norm 4 vD$jp8#5#2#4#3.k1.j9(6/uA$xc6$d2$kd1.eA.gC(4/e5$vc6$d2$j\
t1.Z8.dA(4/3$vc6$d2$jt1.m9.cA(4/
MeasureTheory.L1.norm_setToL1_le_mul_norm 1 ZP&iS.pL#3.~L!qO.XP(5/
MeasureTheory.L1.setToL1'._proof_5 1 X1$Wq8#1#0(2/
MeasureTheory.L1.setToL1._proof_3 1 r3$jb3#2#1#0(3/
MeasureTheory.L1.setToL1_congr_left' 1 ai1!zh1/
MeasureTheory.L1.setToL1_eq_setToL1SCLM 1 lM$p4.YI!dM(2/
MeasureTheory.L1.setToL1_smul_left 3 nF$iY2#D#A#9(3/ZC$iY2#C#9#8(3/YM!tn1/
MeasureTheory.L1.setToL1_zero_left' 1 ~U$p4.sR!WU(2/
MeasureTheory.LipschitzWith.integrable_comp_iff_of_antilipschitz 1 rB$jj8#4#3#H#G#B#A#2#1#D#C#0#8\
#7#6#5(F/
MeasureTheory.Lp.LpSubmodule._proof_1 1 gI!fI/
MeasureTheory.Lp._proof_1 1 tD$k2.q8.x8!k9!sD(4/
MeasureTheory.Lp._proof_2 1 lB$k2.m4.i5!~5!kB(4/
MeasureTheory.Lp._proof_3 1 cB$k2.g6.n6!a7!bB(4/
MeasureTheory.Lp.coeFn_le 2 fD!XD/0!fD/
MeasureTheory.Lp.const_smul_mem_Lp 1 lJ$Y1.vA.fC!ZD!kJ(4/
MeasureTheory.Lp.dist_def 1 cL&_2.h6.nA.u8!hE!bL(5/
MeasureTheory.Lp.edist_def 1 cK!bK/
MeasureTheory.Lp.edist_dist 1 bI$x6$d2.lF.iF!_H(4/
MeasureTheory.Lp.instIsBoundedSMul 1 oX1$ss8#C#A#9#8#7.xF.e8$lp8#C#A#9#7.e8$qvA.g8.YI$Y_7#B.zA.zA\
$taC#B.zA$scA#B.zA$eq6.zA$kq6.zA$ki4.zA$cp3.g8$aw3#C#A#9#7.e8.lG$oa3#A.e8.r8.u8(4(7.w8.~8$v~2.w8.\
g8$Z~2.g8.v8(2.~8$u~2.g8.v8(2(5.d9(6(2(2(2$nX7#B.zA$ki4.zA$cp3.g8$aw3#C#A#9#7.e8.lG$oa3#A.e8.r8.u\
8(4(7.w8.~8$v~2.w8.g8$Z~2.g8.v8(2.~8$u~2.g8.v8(2(5.d9(6(2$hX7#B.zA.yG$cp3.g8$aw3#C#A#9#7.e8.lG$oa\
3#A.e8.r8.u8(4(7.w8.~8$v~2.w8.g8$Z~2.g8.v8(2.~8$u~2.g8.v8(2(5.d9(6$ov8#B.zA.xG$Wq6.g8$mp8#C#A#9#7\
.e8.ZH$oa3#A.e8.r8.u8(4(7.w8.~8$v~2.w8.g8$Z~2.g8.v8(2.~8$u~2.g8.v8(2(5.d9(6.rD(5(5(4(4(3#1#0(6(3(\
6.cI$Zq8#C#B#A#9#8#7#6#5#4#3#1#0(C(A/
MeasureTheory.Lp.instNormedAddCommGroup._proof_4 1 eB$rE$d2$fH.q7.n9.s7.t9!aB!dB(8/
MeasureTheory.Lp.instNormedAddCommGroup._proof_5 1 e7$p4.t5!W7(2/
MeasureTheory.Lp.mem_Lp_iff_memLp 1 m5$i3.v2.f4!e5(3/
MeasureTheory.Lp.nnnorm_eq_zero_iff 3 lK!cK/0$x1.cD$Xg7#8#7.t9.nA$ir9.pA%0$~XB.pA$mu9#8.vA#8$fp3#\
8$oW2#8$br1#8$ba7#8,nCH,yCH(3(2(2(2^(3(2(3(5$us8#8#6#5#4#7.nC.xC.nA;lG2(9!lK(4/w1!ZM/
MeasureTheory.Lp.nnnorm_zero 2 aG$sZ7/2!cG/
MeasureTheory.Lp.simpleFunc._proof_1 1 fZ1$w_1.YI.vX1.gY1.kY1.nY1.qY1!YZ1!eZ1(8/
MeasureTheory.Lp.simpleFunc.add_toSimpleFunc 1 Xu2#0/
MeasureTheory.Lp.simpleFunc.coeFn_le 2 hI!ZI/0!hI/
MeasureTheory.Lp.simpleFunc.denseRange_coeSimpleFuncNonnegToLpNonneg 3 jU$p4.lQ$ckA#6.~O.YO(3(2/d\
p3!qn4/S!no4/
MeasureTheory.Lp.simpleFunc.exists_simpleFunc_nonneg_ae_eq 2 wu2$ho4.Zx1#M.cx1.gx1.us2.ut2!tu2#0(\
8/fE$ho4.qy1#N.ba2.fa2.uy2.dc3!Xd3#1(8/
MeasureTheory.Lp.simpleFunc.isDenseEmbedding 3 uo1$fb7.iC._f1#2$dq8#A#9#8#6#5#7#2#1(8(4/0$qX6.iC.\
iC,ck1H^.fe1#2._f1!uo1(6/1$el3.ck1.ck1$S^.ud1.ge1.~f1!wo1(6/
MeasureTheory.Lp.simpleFunc.smul_toSimpleFunc 1 nh3#0/
MeasureTheory.Lp.simpleFunc.toSimpleFunc_eq_toFun 2 mL$qX6.ZI.ZI,hAH^,vKD#2#1#0(6/j5$el3.fA.fA$S^\
.m6.a9.t9!zQ(6/
MeasureTheory.Lp.simpleFunc.toSimpleFunc_toLp 1 rE!qE/
MeasureTheory.Lp.tendsto_Lp_iff_tendsto_eLpNorm' 1 nN!gN/
MeasureTheory.Lp.toLp_coeFn 1 vC$aq8#7#6#5#4#3#2.~7#1$qr8#7#6#5#4#3#2.z7#0(8(9/
MeasureTheory.Measure.AbsolutelyContinuous.smul 6 kC#0/1!lC/0$ju2$d2.Y1.x8$br3.q6.cA!mC(7/1$Y1.n9\
.Y9!~9!oC(4/0!pC/1!rC/
MeasureTheory.Measure.AbsolutelyContinuous.smul_left 1 d8!_7/
MeasureTheory.Measure.FiniteAtFilter.exists_mem_basis 1 Z5$sp1#C#A#9#2#0#3#1(7/
MeasureTheory.Measure.FiniteSpanningSetsIn.pi._proof_1 1 _6!r6/
MeasureTheory.Measure.FiniteSpanningSetsIn.pi._proof_4 2 a9$gq8.b2.R.L.E.9(5/Z1!~9/
MeasureTheory.Measure.FiniteSpanningSetsIn.prod._proof_3 1 h8!Y8/
MeasureTheory.Measure.InnerRegularCompactLTTop.instInnerRegularOfIsFiniteMeasure 2 z8$Y1.Y7$r1.f2\
.m1(2$pH.m1.f2(2$xe1.e2.m1!j8(3(4/3$cO.v2.v2$S^.a1.d1.g2!W9(6/
MeasureTheory.Measure.InnerRegularWRT.exists_subset_lt_add 1 gA$bZ7.b2#6$jr3#1(4/
MeasureTheory.Measure.InnerRegularWRT.isCompact_isClosed 4 b6!_5/h3$WD$1$t9$1$YD(2(2/e1$ip1$1$W4$\
1$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/s2$x6$d2.d8.p6$eo4.g6.Z3$d2.m6#7.c8#6#0(8(4/
MeasureTheory.Measure.InnerRegularWRT.measurableSet_of_isOpen 6 s7$duB$d2.p3$ed2.d7#1#0(6/gH#3/yb\
1$~T$d2.dy1.Yy1$fH.X7!_z1!u_1#R(8/3!__1/Q$yL$d2.Xy1#R$fH.X7!uz1!y~1.gv1(8/1$~T$d2.Yy1.qx1$fH.X7!_\
z1!z~1#R(8/
MeasureTheory.Measure.InnerRegularWRT.of_pseudoMetrizableSpace 2 wL$WD$1$t9$1$YD(2(2/e1$ip1$1$W4$\
1$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/
MeasureTheory.Measure.InnerRegularWRT.of_restrict 5 h6$~p5#B.h4#5(3/M!x6/g3$WD$1$t9$1$YD(2(2/e1$i\
p1$1$W4$1$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/s1$x6$d2.a9.m7$kr1.d7.u3$d2.j7#9.Z9#4#0(8(4/
MeasureTheory.Measure.InnerRegularWRT.of_sigmaFinite 5 i5!b5/q3$WD$1$t9$1$YD(2(2/e1$ip1$1$W4$1$dg\
1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/_1$x6$d2.q7.w5$kr1.n5.Z2$d2.t5#7.p7#5#0(8(4/g8$sp1#C#B#A.nJ\
!pK.oJ!hK(7/
MeasureTheory.Measure.InnerRegularWRT.smul 2 oF#0/1!pF/
MeasureTheory.Measure.InnerRegularWRT.weaklyRegular_of_finite 13 Zk1$p4.Xh1$bX5#Q#P#M#9#I#L!yj1#H\
#F#0(A(2/Q$p4.dh1$bX5#Q#P#M#I#D#L#H!tk1#F#1(A(2/ba1$~T$d2.nh2.uj2$fH.Yi2!ol2!_o2.qh2(8/Y1$yL$d2._\
i2.qh2$fH.Yi2!il2!cq2.li2(8/1$~T$d2.~i2.ni2$fH.Yi2!ol2!dq2.qh2(8/0$WM.rh2.Xj2.pi2!bp2!fq2(5/c7$rE\
$d2.tv2.li2.li2.yv2#D$_6$d2.li2(2!gx2(8/u1$WM.sc2.dy2.Xy2!ry2!fz2(5/x1!X~2/R$yL$d2.xp2.qh2$fH.Yi2\
!il2!XW3.lc2(8/G$yL$d2.qh2#D$fH.Yi2!il2!oW3.lc2(8/2!pW3/1$WM.sc2.xx2.vc2!e~2!tW3(5/
MeasureTheory.Measure.IsAddHaarMeasure.nullSingletonClass 2 oA$eZ6.z7#C!mA(3/~A$Wb8#H#G#E#8!kL#4#\
2(7/
MeasureTheory.Measure.OuterRegular.of_restrict 9 f4$Ye6$d2.k2$Xy1.o3#1#0(6/mG$~p5#E.ZJ#6(3/L$h7.d\
A.ZK#5!fL(4/oO$fmA#V$1.uh1#G#1!yj1(6/2$sp1#V#U#R.wi1#6.uh1!Zk1(7/1$jW1$d2.ph1.vh1.t3!fi1!dk1(6/vK\
$WM.zz1.jX2._W2!wX2!XZ2(5/c1$rE$d2$fH.tW2.cW2.fW2.fW2!aa2!ea2(8/W2$x1.nb2.~a2$ce6$d2.fW2#L.cW2$cu\
1.oa2$tX3$sX3(8#3(4/
MeasureTheory.Measure.OuterRegular.smul 6 lE$eZ7.t9.oB#6#4#5(5/X1$zp4.tA.mB#7#5#6(5/Q$zp4._A.kB#8\
#6#7(5/E!qG/r6#0/1!oN/
MeasureTheory.Measure.absolutelyContinuous_of_le 1 o5$Wr8#6#5#4#3#2#1(6/
MeasureTheory.Measure.addHaarMeasure_closure_self 1 p4!i4/
MeasureTheory.Measure.addHaarMeasure_self 1 eA!XA/
MeasureTheory.Measure.addHaarMeasure_unique 1 w9$~w1$d2$wU$rX3$hl2$d2$yM$d2$nr1(2$ar3(3.~5,YHF(6/
MeasureTheory.Measure.addHaar_ball_center 1 _D$x6$d2.ZC.j8!tD(4/
MeasureTheory.Measure.addHaar_ball_mul 3 XJ$bN.uG!WJ(2/8$bo3$0$iI,uGC;XJC(4/B$cN$d2.hC.bB!kJ.uB(5/
MeasureTheory.Measure.addHaar_ball_mul_of_pos 2 iB$ct1$0$t8$W5#2!aB#1(6/j9!nK/
MeasureTheory.Measure.addHaar_closedBall_center 1 _D$x6$d2.ZC.j8!tD(4/
MeasureTheory.Measure.addHaar_closedBall_mul 1 XK!uJ/
MeasureTheory.Measure.addHaar_eq_zero_of_disjoint_translates 3 xE!wE/w3!oI/e3!sL/
MeasureTheory.Measure.addHaar_preimage_smul 5 ~C$jb3#A#9#8(3/V$gu2$0.hA#2#1(4/W7!~K/0!WL/0!XL/
MeasureTheory.Measure.addHaar_singleton 2 q9$_J#9#9$S^.c5#5#4#3(6/d8$kr1.s1.v1$d2.~1#4.e2.g4!wH(8/
MeasureTheory.Measure.addHaar_smul 4 rP$qM$d2.tN.fK.bN!ZP(5/zJ#1/T$cN$d2.tN.oX1!ek1.qX1(5/7!uk1/
MeasureTheory.Measure.addHaar_sphere 1 cB!~A/
MeasureTheory.Measure.addHaar_sphere_of_ne_zero 4 _8$Y1$K.y3.q6._5(3,g8A$ju8#B.h4#3#2(4#0(4/T!p9/\
f1.Y7/~A!~L/
MeasureTheory.Measure.addHaar_submodule 7 XK$Y7.YC.bC&bn3&cn3(4/oU!io1/D!~o1/x8$cO#M#M$S^.up1.cq1\
.gr1!zx1(6/q2$hq2$0$r9$0$q9$0$YS(2(2.ly1.ny1!o_1(5/k8$h7#O$m3$0#O#O$t3$0#O$ta2$0#O$dh1$0$wN$0.aD(\
2(2$lY2$0#O$wN$0.aD(2$Xp1$0#O$wN$0.aD(2.w~1.eW2(5(4(4(3$G$0.bH.qW2(3$m3$0#O#O$t3$0#O$ta2$0#O$dh1$\
0$wN$0.aD(2(2$lY2$0#O$wN$0.aD(2$Xp1$0#O$wN$0.aD(2.w~1.eW2(5(4(4(3.qW2#E(6(6#E$uz2$0#O.ZD$Xp1$0#O$\
wN$0.aD(2.w~1.eW2(5.qW2#0#E(7(4/0$cO#O#O$S^.k~1#E.hX2!Yd2(6/
MeasureTheory.Measure.addHaar_unitClosedBall_eq_addHaar_unitBall 3 nH$dY7$0.d8.X9.v8.i4!sB!YG(7/z\
3$vF/a7&8/
MeasureTheory.Measure.ae_smul_measure 2 wA!pA/2!yA/
MeasureTheory.Measure.apply_eq_zero_of_isEmpty 1 b4!_3/
MeasureTheory.Measure.bind_apply 1 _6!t6/
MeasureTheory.Measure.comap._proof_1 2 Z9$aq5#9#8#5#0#2;w8C(6/a1$tiA#9#8#5;XAE#0#2(6/
MeasureTheory.Measure.comap_apply₀ 1 XG!WF/
MeasureTheory.Measure.dirac.instIsFiniteMeasure 1 T$ct8#2#1#0(3/
MeasureTheory.Measure.ext 2 t3$_r8#4#3.u1.w1#0(5/K!b4/
MeasureTheory.Measure.ext_of_generateFrom_of_cover 9 d8$bj1#G#F#E#3#1#0(6/3$bj1#G#F#D#3#1#0(6/jC$\
x1.ZG.cG!nH!uK(4/Z5$x6$d2.kN.aN$bj1#K#J#I#7.XN;pPC(6(4/3$x6$d2.pN.cN$bj1#K#J#H#7.XN;pPC(6(4/u1$dX\
5$1#K#J.iN$og1#3#2#1(8/_3$x6$d2.kT.YT$bj1#N#M#L#A.oO.~M(6(4/4$x6$d2.pT.bT$bj1#N#M#K#A.oO.~M(6(4/G\
$dX5$1#K#J.nN$og1#3#2#1(8/
MeasureTheory.Measure.finsetSum_apply 1 X5!w4/
MeasureTheory.Measure.haar.addCHaar_mono 3 oE$ha3.o6$0.h9.n2#1#0.w8!nE(8/2!qE/gR&a3.W4._3!~f1(3/
MeasureTheory.Measure.haar.addCHaar_nonneg 1 Z5$x1.f4.j4!~4#0(4/
MeasureTheory.Measure.haar.addCHaar_self 2 gB$ha3.t2$0.u5.k1#1#0.Z5!fB(8/2!iB/
MeasureTheory.Measure.haar.addCHaar_sup_eq 8 ux1$ws2$0.bv1$W5$kt1(4/fK$ha3.t~1$0.kd2.bv1#2#1.uc2!\
Xm2(8/2!am2/oi1$uz5.nv3$0.yx3.uc2.~v3(5/m6$up5#t1.vW4.~W4.dX4#U!eZ4(6/K$up5#t1.vW4.hX4.dX4#J!zZ4(\
6/5&rJ.fx3._w3.Wx3!Za4(4/W1&fu7.ny1.py1.ly1!Zb4(4/
MeasureTheory.Measure.haar.addCHaar_sup_le 3 b5$ws2$0.m2$W5$kt1(4/tB!yG/xR&Ya8.Z6.b6.X6!ui1(4/
MeasureTheory.Measure.haar.addHaarContent._proof_6 2 m6$qq8#8#7#6#5#4#3#2#1#0(9/0$srB$0.r4.w4$pO$\
0$jm5(2$v4$Xj1$0$x2$v4$vV(4.t4.y4(8/
MeasureTheory.Measure.haar.addHaarContent._proof_8 1 b5!Z5/
MeasureTheory.Measure.haar.addHaarContent_outerMeasure_self_pos 1 uA$WM.e1.i8.r5!w8$pp8#7#5.k5.h8\
.q5#0(6(5/
MeasureTheory.Measure.haar.addHaarContent_self 1 s4&rf1/
MeasureTheory.Measure.haar.addIndex_elim 2 d9$X_5.h4$1.k4.Y6.b6(5/0!d9/
MeasureTheory.Measure.haar.addIndex_mono 1 wE$Y1.n9.xB!oC!vE(4/
MeasureTheory.Measure.haar.addIndex_pos 5 s9!r9/e1$X_5.X2$1.b2.q4.d1(5/iJ!ZU/r1$x1.nV.rV!_V#0(4/D\
&ey4.u1.s4.m8!i5!x8!kW1(6/
MeasureTheory.Measure.haar.addIndex_union_eq 12 aO!ZO/sZ1$ba1#U.mw1.pw1#L#9(5/c3$p4.dz1#0(2/G$vjA\
#U#U$oB.gv1#U.kv1.rw1(4#U$~w2#V#V#V$d3#W1#W1#W1,hk1I#1#0(6^#P(4^#9#F!l~1#0(8/b1$Xy3.zI.WH$_X4.uE$\
1.dG.~G.yI!oW2(6(3/cJ$c6$H#P.bg1.wg1$~w2#P#P.go2#J(4#8(5.wo2$gy2#P#P.go2#J#8(5#6(4/y1$x1$K#P.io2$\
d3#P#P#P.Yb1$sT#P.~i2#8(3.kq2(6(3$K#P.qo2.kq2(3$Zd4#P#O.io2#8.kq2(5!rr2(4/8!zr2/y2$c6$H#P.bg1.wg1\
$~w2#P#P.go2#J(4#3(5.lu2$gy2#P#P.go2#J#3(5#1(4/S$x1$K#P.Zu2$d3#P#P#P.Yb1$sT#P.~i2#3(3.kq2(6(3$K#P\
.fu2.kq2(3$Zd4#P#O.Zu2#3.kq2(5!xv2(4/5!Ww2/j2&ce5.WE.rY2.yD.gY2.Zb2.uY2!ja2!Xa2!oy2!~w2(A/
MeasureTheory.Measure.haar.addIndex_union_le 3 YP!XP/o2$Xy3.xJ.~H$_X4.kH$1.ZF._H.wJ!kR(6(3/8&nX6.\
aF.yE.pG.~E.vE#4#0!yR(8/
MeasureTheory.Measure.haar.addPrehaar_mem_addHaarProduct 1 j8$Y1.c7.r6!p7!i8(4/
MeasureTheory.Measure.haar.addPrehaar_mono 4 xA$sG/F$k2$V$0.f7$m1$0%0$i2$0.c6(2(3$X1$0$cL$0$yM$0$\
_U$0$W6$0$g1(2(2(2(2.r3(3(4.a7$sU$0$g1$e1$v5$fB.r3(6!gB(4/l1$Y1.wB.rB!eC!wC(4/0$Y1.g5.g4!iB!xC(4/
MeasureTheory.Measure.haar.addPrehaar_nonneg 2 b8&L.p2$cA$0$g1$e1$v5.o2(5(2/O&L.W3$cA$0$g1$e1$v5.\
~2(5(2/
MeasureTheory.Measure.haar.addPrehaar_self 2 w6$sG/G$Y1$i7$0.w5.e5(3$i7$1.X2.e3(3$eT$0.s4!w6.X2(4\
$nQ.X2!f7(2(4/
MeasureTheory.Measure.haar.addPrehaar_sup_eq 4 hC$uo2$0.hB.m6.t6(4/Q$sG/3$jb4$0.hB!cD.c6.tA(5/F&z\
u3.d6$G$0$P.h6(3.n6.u6!vD(5/
MeasureTheory.Measure.haar.addPrehaar_sup_le 6 lD$sG/F$k2$V$0.WA$m1$0%0$i2$0.z8(2(3$X1$0$cL$0$yM$\
0$_U$0$W6$0$g1(2(2(2(2.q3(3(4.x9$sU$0$g1$e1$v5$fB.q3(6!_D(4/o1$uo2$0.oB.w3.X4(4/G$YeB$0.oB$e1!_C$\
oH!lD.m3.nE(8/D&gu7$G$0$P.r3(3.n3.x3.Y4$Y1$V$0.WA.nA$G$0$t4$0$l5$0$m5$0$d6$0.p4(2(2(2(2.r3(3(4.pA\
$p5$0.p4$e1$oU$0.o8$e1$pU$0.v8.z8$4$qW1$0$g1$e1$6(4(5(4.r3(5!~D(4!mG(6/0&Wk6.n3$G$0$P.r3(3.x3.Y4!\
nG(5/
MeasureTheory.Measure.haar.add_left_addIndex_le 5 wW2$gy2#Y1#Y1.Zx1#S.u_1(5/n1$yfB#X1#X1.fw1#O#0(\
5/j4$ZW6#W1#V#9#O#H(5/X1$c6$H#W1.ks1.ms1$~w2#W1#W1._o1#Q(4#H(5.~c2$gy2#W1#W1._o1#Q#H(5#0(4/t1$Y1.\
fC.dF!wF!pf2(4/
MeasureTheory.Measure.haar.add_prehaar_le_addIndex 1 cA$sG/
MeasureTheory.Measure.haar.is_left_invariant_addCHaar 4 ~G$ha3.p8$0.rB.t3#1#0.XB!_G(8/2!XH/zP$uz5\
.mb1$0.ag1.XB._b1(5/z3&qs2.g6.i6!zk1(3/
MeasureTheory.Measure.haar.is_left_invariant_addIndex 1 eJ&~E._3.f2.i2!dJ!mH(5/
MeasureTheory.Measure.haar.is_left_invariant_addPrehaar 1 y6$rq8#8#7#6#5.l4;q6E#1#3#2(9/
MeasureTheory.Measure.haar.le_addIndex_mul 5 _S!zS/c5!aY1/pY1$c6$H#Y1.X_1.Z_1$~w2#Y1#Y1.qw1#S(4.d\
_1(5.fa2$gy2#Y1#Y1.qw1#S.d_1(5#0(4/j1$Xy3.oN.rL$_X4.~K$1.eH.qL.nN!Wc2(6(3/A&yy1.tG._I.fH.XH.aH!lc\
2#4#0(8/
MeasureTheory.Measure.haar.nonempty_iInter_clAddPrehaar 4 q3$dr2$0$gg2.Y1$mR.c2.Z3(6/~R$ilB.fO.~I\
.fU.tR(4/c4!wZ1/r1$ghA.gG#D$oB.iG.gG.mG#7(4.gG$WyA#E#C$~xA#E#C,cFH#0(4(3^.iF#0(6/
MeasureTheory.Measure.instAdd._proof_1 1 z7$rE$d2$fH.Y3.f4.b3.j4!~6!r7(8/
MeasureTheory.Measure.instCompleteLattice._proof_2 2 uE$c6,cDF,zCF,oEF#1#0(5/W2$k2$K.z3.g7.rF(3,c\
DE$cy2#5.g7(2#0(4/
MeasureTheory.Measure.instCompleteLattice._proof_5 1 Z4!Y4/
MeasureTheory.Measure.instFunLike._proof_1 1 f6$wr8#4.b6.d6#0(4/
MeasureTheory.Measure.instInnerRegularOfPseudoMetrizableSpaceOfSigmaCompactSpaceOfBorelSpaceOfSig\
maFinite 1 m6$kq8#9#8#7#5#4.Z4!k6(7/
MeasureTheory.Measure.instSFiniteMap 3 k6$bu8#6$1#4$og1.v3$1$mW5#8#7#5#6$au8#8#6#4#2#0(5$dt8#8#6#\
4#2#0(5#3(7^(6/x4$~s8#9#7.XA$~p8#9#7.XA$mW5#A#9#7#8.WA$bt8#A#8(2#5(7(4(4/g3$ofB#8#7#6#5#4#3#1(7/
MeasureTheory.Measure.instSMul._proof_1 3 i8$cX5$1#9#7#3$og1#2#0#1(8/1!j8/e2!sA/
MeasureTheory.Measure.instSubsingletonOfIsEmpty 1 v3$x6$d2.o1.z1!o3(4/
MeasureTheory.Measure.integral_comp_mul_left 4 pI!iI/m8$_Z3$0$0.bO$WA$Yo1.bO$WA$Yo1.wP(9/~5!XX1/t\
2$Yd1#2(1/
MeasureTheory.Measure.isAddHaarMeasure_addHaarMeasure 2 ~4$~w1$d2$wU$rX3!z4.w2!h4(6/f1$jW1$d2.w2.\
j3.b5!h4$vr2(6/
MeasureTheory.Measure.isAddHaarMeasure_map 1 fN$nq8#D#A.XG.kG!eN#1$yuC#D#B#1(3(7/
MeasureTheory.Measure.isAddLeftInvariant_addHaarMeasure 1 e5!d5/
MeasureTheory.Measure.isTopologicalBasis_isOpen_lt_top 1 mF$sp1#E#D#B#5#0.oD!jF(7/
MeasureTheory.Measure.join._proof_1 1 o5!f5/
MeasureTheory.Measure.join._proof_2 1 W6$cX5$1#6#5#0$og1#3#1#2(8/
MeasureTheory.Measure.join_zero 1 x4!o4/
MeasureTheory.Measure.le_ae_join 2 YD!XD/z3$x1.wE.iF!zF!~G(4/
MeasureTheory.Measure.le_sum 1 x4!v4/
MeasureTheory.Measure.liftLinear._proof_1 2 wC$yi8$d2.W5.Y5.E.a5.c5.i5.o5#5.w7.W8(B/u1!_D/
MeasureTheory.Measure.liftLinear._proof_2 3 aJ$Zi8$d2._4.W5.E.Y5.a5.g5.m5#5#3.mA(B/0!aJ/l2!fK/
MeasureTheory.Measure.lintegral_join 1 ew1;cw1F/
MeasureTheory.Measure.map_addHaar_smul 3 XJ$dY5.tB$0.eC.oC.ZD(5/9&Zh7.vG.uD.eH!wH!YJ(5/~9!YT/
MeasureTheory.Measure.map_congr 4 XB$x1.XA.z9$XH.WA.g2!xA(3#0(4/n8#2/L#1/g1#0/
MeasureTheory.Measure.map_finset_sum 1 h9!a9/
MeasureTheory.Measure.map_linearMap_addHaar_eq_smul_addHaar 3 hC&zo1.pB.q9.gA!ZC!WC(5/h2$av8$0.wC\
$u_1,ZRD.pD(5/Xa1$YX2.bd1#H.fd1.pd1.zj1.rl1!so1#0(8/
MeasureTheory.Measure.map_linearMap_addHaar_pi_eq_smul_addHaar 4 cV$tA$0$W7(2/0$gu9#8.kF.aJ#8,pUH\
^#8;cVH^(5/c2$dh8#8$0.i7#7$g1.j5.zF.bG.bJ!dV!iX1#6(C/g3!oa1/
MeasureTheory.Measure.map_of_not_aemeasurable_of_ne_zero 1 _9!r9/
MeasureTheory.Measure.map_smul 1 xM$Xi8$d2.b6.y5.R.XI.jG.fI.fH.dJ#2#5(B/
MeasureTheory.Measure.map_sum 1 hC$~q8#B#A#9#8.g5#5#1#0(1#3#2(9/
MeasureTheory.Measure.map_zero 3 xD$tqA$d2$d2.g2.X2.e4.e4.q8.t8._8.b9.m4(B/D!WE/v1!zF/
MeasureTheory.Measure.mapₗ_congr 4 x9#4/u6$dY6.oC.j9.uC.gD.wE!p9(6/U#3/Z2$dY6.oC.jH.hI.oI.rI!nH(6/
MeasureTheory.Measure.measure_inter_eq_of_measure_eq 4 h4$sh3#9#5#4#6#1(5/b4$wh3#9#5#4#6#1(5/1$yL\
$d2.u5.Z5$fH.n9!k7!o8._2(8/q2$wt8#A#9#8#5.b9!gA!cB(7/
MeasureTheory.Measure.measure_toMeasurable_inter_of_cover 9 hI$oh3#C#7.nA.uA!_H!gI(6/x9!cS/a5$hq5\
#G.nN.kE#B!hX1(5/9$WM.pV.XW1.zV!jX1!rX1(5/x3$kr1.yI.fE$d2.YJ#E.yZ1.lY1!ib1(8/k2$WM.hK.qN.xM!qd1!W\
e1(5/r1$hb3#F#E#D.kK(4/P$sh3#F#A#4#1#2(5/wB$vb2.rn1.tn1#0.o4.fo1.sp1(6/
MeasureTheory.Measure.ofMeasurable._proof_1 1 eD$x6$d2.l6.r8!YD(4/
MeasureTheory.Measure.pi.isAddLeftInvariant 1 gI!XI/
MeasureTheory.Measure.pi_caratheodory 7 h6#0/aG!lM/N!dN/Q$vt8.y9.vI.xI#4.zJ#2(6/C$ur2.iJ$Wo4.mI.o\
I.qI.sI.yI.zJ(6$wW5.y9.yI.hJ(3$wW5.y9.yI.zJ(3(4/a2$vW5.pP.ZP.uP.mP.bQ#3!pQ(7/J$vW5.pP.ZP.uP.mP._Q\
#3!dR(7/
MeasureTheory.Measure.pi_empty_univ 2 j4$Yr8#5#4#3#2#1#0.l2(7/m1!t5/
MeasureTheory.Measure.pi_eq_generateFrom 2 oI!nI/t2!XL/
MeasureTheory.Measure.pi_of_empty 1 r9!k9/
MeasureTheory.Measure.pi_pi 1 d7!W7/
MeasureTheory.Measure.prod_eq_generateFrom 1 wS!pS/
MeasureTheory.Measure.prod_prod 5 pG$c_2$d2.YC.bF.~2.iB!WG!jG.lC(8/x2!eJ/K$WM.mC.zE.iE!nJ!ZK(5/P$\
Wu8#F#D#B#1#3(5/0$WM.mC.iE.yD!aK!_K(5/
MeasureTheory.Measure.prod_prod_le 4 u9$WM.m3$q_6.k2.n2.p2.t2.W3.x6(6.j6!z7!t9(5/n7$aX5#A#8#6.s8$\
nt8#A#8#6#3(4.tE(6/e3!gK/i2$xK$d2.X4.m4.X5._4.Z5!XM!uM(8/
MeasureTheory.Measure.prod_sum 1 z7!q7/
MeasureTheory.Measure.prod_sum_left 2 q8$gb3#9#8#7#6.i3#3#2#1#0(9/g3$gb3#A#9#8#7.w3#4#3#2#1(9/
MeasureTheory.Measure.prod_sum_right 4 t8$gb3#A#9#8#7#4.o3!s8#1#0(9/d3$gb3#B#A#9#8#5.W4!_B#2#1(9/\
n4$lr8#B#8#9#7#5.i6(6/s2!XJ/
MeasureTheory.Measure.prod_swap 2 nX1$zq8.pR.XR.vR.cR.mS.zR;sW1E.~S;iX1E(9/z3$sr2.kU.WU(2/
MeasureTheory.Measure.quasiMeasurePreserving_fst 2 dA!cA/h4$cN$d2.qD.jB#0.xB(5/
MeasureTheory.Measure.quasiMeasurePreserving_snd 2 dA!cA/g4$qM$d2.pD.uB.xB#0(5/
MeasureTheory.Measure.regular_addHaarMeasure 1 k8$Y1.x5.g7!v7!j8(4/
MeasureTheory.Measure.restrict_add_restrict_compl 1 n5!g5/
MeasureTheory.Measure.restrict_apply' 2 X8!g7/1!Y8/
MeasureTheory.Measure.restrict_apply_eq_zero' 1 u3$ap1$d2.g1.~1.q1!o3(5/
MeasureTheory.Measure.restrict_apply_le 1 m2$ew3#4#3.X1#2!k2#0(6/
MeasureTheory.Measure.restrict_apply₀ 1 ZE!ZD/
MeasureTheory.Measure.restrict_apply₀' 1 g6!Z6/
MeasureTheory.Measure.restrict_biUnion_finset_congr 4 rA$qI.q3.q3,dAH^$nt4#6#0(2(3/m7$gp7#9#A,iDF\
#3#2#4(6/d1$_kB#9,iDF#3#2.hJ(5/h3$WU.sJ.gF.dF#0(4/
MeasureTheory.Measure.restrict_congr_mono 1 h4!a4/
MeasureTheory.Measure.restrict_congr_set 2 y2$qW5#5#4#3#2#1$~r3#5#2#1.f2#0(5(6/C$qW5#5#4#3#1#2$~r\
3#5#1#2.f2!d3(5(6/
MeasureTheory.Measure.restrict_eq_self 2 f3$ew3#5#4.i1#3!d3#2(6/v3!y6/
MeasureTheory.Measure.restrict_eq_zero 1 o4$ap1$d2.Z2.p1.y1!i4(5/
MeasureTheory.Measure.restrict_iUnion_ae 1 b6$kr8#9#8#7#1.k3#0(6/
MeasureTheory.Measure.restrict_iUnion_apply_eq_iSup 3 u5$bj1#8#6#5.Y2#1#0(6/l1$bj1#9#7#6.W2#2#1(6\
/j2!l9/
MeasureTheory.Measure.restrict_inter_add_sdiff₀ 6 o6$ylA#7#3#4(3/4$eX3.g2.i2.k2.o2.i3.h5!q6#1(8/h\
1$bj1#7#6#5.Z3#1#0(6/L$bj1#7#6#5.f5#1#0(6/7$rE$d2$fH.x6.Z4.W7.i4!n8!W9(8/3$bj1#7#6#5#3#1#0(6/
MeasureTheory.Measure.restrict_map_of_aemeasurable 1 lD$fr8#8#6#4.k2.p2;fDE(6/
MeasureTheory.Measure.restrict_mono 1 x2$hr8#7#6#5#4#2#1$lf8#7$ls8#7.q1.u1!y1#2(5#5#4#3(5#0(8/
MeasureTheory.Measure.restrict_mono' 2 YB$ew3#9#8#5#4#2.r4(6/0$WM.d3.Y5.s4!x9!YB(5/
MeasureTheory.Measure.restrict_restrict_of_subset 1 q6!j6/
MeasureTheory.Measure.restrict_smul 1 Y9$ni8.h1.h1._1._1#5$d2.O.c6.p2.c6.p2$~g8.h1.h1._1._1#5$d2.\
O.c6.p2.c6.p2#4$lW5#7#5$d2#6#4#3$dh3$d2$d2$xm1$d2$lW1$d2$pO$d2$~J$d2$yM$d2$nr1(2(2(2(2(2$mX3$d2$d\
2$pO$d2$~J$d2$yM$d2$nr1(2(2(2$lX3$d2$d2.l4$~J$d2$yM$d2$nr1(2(2$ow3$d2$d2.O$dd2.e2(5(5(4(4!o2#4#3(\
A$lW5#7#5$d2#6#4#3$dh3$d2$d2$xm1$d2$lW1$d2$pO$d2$~J$d2$yM$d2$nr1(2(2(2(2(2$mX3$d2$d2$pO$d2$~J$d2$\
yM$d2$nr1(2(2(2$lX3$d2$d2.l4$~J$d2$yM$d2$nr1(2(2$ow3$d2$d2.O$dd2.e2(5(5(4(4!o2#4#3(A(E.j3#2#1(F/
MeasureTheory.Measure.restrict_sum_of_countable 4 o4$mr8#7#6#5#4.m2#1(6/v1$bj1#7#5.a2#2#1#0(6/i1$\
bj1#8#6.j2#3#2#1(6/f1!w8/
MeasureTheory.Measure.restrict_toMeasurable_of_cover 2 j5$fw3#8#7#6.e3#1#0(6/e1$fw3#8#7#6#5#1#0(6/
MeasureTheory.Measure.restrict_toOuterMeasure_eq_toOuterMeasure_restrict 1 ZE!wD/
MeasureTheory.Measure.restrict_union_add_inter₀ 1 bB!_A/
MeasureTheory.Measure.restrict_union_congr 4 W8$bj1#A#9#8.p5#1#0(6/L$bj1#A#9#7.p5#1#0(6/mG$gq5#I#\
9#D(3/n1$gq5#I.hK#D(3/
MeasureTheory.Measure.restrict_union_le 1 ~6$rE$d2$fH.g6.l4.l6.n4!v6!_6(8/
MeasureTheory.Measure.restrict_univ 2 i3$gr8#4#3#2#1.m1$lmA#4#1(2(6/8!i3/
MeasureTheory.Measure.restrictₗ._proof_3 1 cA$rE$d2$fH.d5.Y6.k5.c6!e9!bA(8/
MeasureTheory.Measure.sInf_caratheodory 1 cK$tt8#6#5#0#1(4/
MeasureTheory.Measure.sigmaFinite_of_countable 1 i7$fb3#6#5#4(3/
MeasureTheory.Measure.sum_apply_eq_zero 1 l4$i3.p1.c2!d4(3/
MeasureTheory.Measure.sum_apply_of_countable 2 wC$vwC$d2#A$dd2$du1.YA.WA.cA#0(8/8!wC/
MeasureTheory.Measure.sum_apply₀ 1 mD$zr8#B#A#A$nr8#C#A#8#0(1(3^#5#8#3(6/
MeasureTheory.Measure.sum_bool 1 c4!~3/
MeasureTheory.Measure.sum_coe_finset 1 n4!g4/
MeasureTheory.Measure.sum_sum 3 k6$sW5#6#5#3#1.q2#0(6/l1$jr8#7#5#4#2.o2#1(6/x1$ir8#6.x2#3#1.c3#0(\
6/
MeasureTheory.Measure.sum_zero 2 m5$sW5#4#3#2#1.k2#0(6/G!u5/
MeasureTheory.Measure.withDensity._proof_1 1 t3!k3/
MeasureTheory.MeasurePreserving.comp 1 Y7!x6/
MeasureTheory.MeasurePreserving.lintegral_comp 1 ~4$x6$d2.b2.n1!u4(4/
MeasureTheory.MeasurePreserving.lintegral_comp_emb 1 q4$x6$d2.a2.m1!j4(4/
MeasureTheory.MeasurePreserving.measure_preimage 1 t6$x6$d2.t2.z1!m6(4/
MeasureTheory.MeasurePreserving.restrict_preimage 1 i5$sB.f2.t2.n2!b5(4/
MeasureTheory.MeasurePreserving.skew_product 1 js1$x6$d2.qn1.jp1$eo4.mY1.oY1$d2.tY1#F.pn1.ip1!cs1\
(8(4/
MeasureTheory.MeasurePreserving.symm 1 gA!ZA/
MeasureTheory.MemLp.induction 5 gZ1$zi2.xN#J._N.YO.nW1.uY1!dZ1#0(8/b1$XY4#J#0(2/B$el3.wS.wS$S^#A.\
vR.pS!xa1(6/w1$fb3#I#G#D(3/lA$x1.vj1.zj1!uk1!cn1(4/
MeasureTheory.MemLp.norm 2 n3$uW5#7#6#5#4#3#2#1#0(8/o2&mS.W4.f2!r5(3/
MeasureTheory.MemLp.of_comp_antilipschitzWith 3 iE&l_6.q7.a6.YA.k6!hE!sB(6/0&k_6.q7.u5.a6.k6!_8!i\
E(6/p3$vr8#E#C#A#F#9#7.zH#4(8/
MeasureTheory.MemLp.of_measure_le_smul 2 hH$Zq4#4.h6$aq4.g6(1#3(4/3$Y1.i3.Y4!t4!kH(4/
MeasureTheory.MemLp.re 2 m8&sP.o4.j5!l8(3/u2$uW5#8#4#7#6#5.c9#2#1(8/
MeasureTheory.MemLp.sup 3 j7$gt2$0$W7(2/Y2$tW5#C#B#A#8#9#7#3#1(8/3$tW5#C#B#A#8#9#7#2#0(8/
MeasureTheory.MemLp.zero 1 Z5$k2.X2.x2!p3!Y5(4/
MeasureTheory.NullMeasurable.congr 1 ~3$Y1.q1.k2!e3!_3(4/
MeasureTheory.NullMeasurableSet.congr 1 l3$Y1.i1.a2!x2!k3(4/
MeasureTheory.NullMeasurableSet.exists_measurable_superset_ae_eq 2 zB$x1.tA.wA!ZB$~r3#8#5#3.d4#0(\
5(4/A$k2.l8.h9!r9!_B(4/
MeasureTheory.OuterMeasure.addCommMonoid._proof_2 1 ~1$vZ4.9$d2$dF.4.9.P.p1$Y3.4%0$u3.4.H(2(3(5(3/
MeasureTheory.OuterMeasure.addCommMonoid._proof_3 1 ~1$vZ4.9$d2$dF.4.9.P.p1$Y3.4%0$u3.4.H(2(3(5(3/
MeasureTheory.OuterMeasure.addCommMonoid._proof_4 1 x2$vZ4.7$d2$dF.4.7.s1.l2$Y3.4%0$u3.4.F(2(3(5(\
3/
MeasureTheory.OuterMeasure.boundedBy._proof_2 3 o5$dz2$d2.w3.K.m1$YY4#1(1(5/A!o5/8!z5/
MeasureTheory.OuterMeasure.boundedBy_caratheodory 7 iC$dz2$d2.WA.j6.s6$c6$K.e3.i6.~4(3$R.j6(1$cy2\
#5.i6(2!kB(4(5/A!iC/a1$dz2$d2.WA.x6.X7$c6$K.e3.w6.~4(3$R.x6(1$cy2#5.w6(2!jD(4(5/1!yD/S$dz2$d2.WA.\
b7.f7$YY4#5(1(5/1!xE/cE$~fC$d2.k4.WA.o4.i4#0!ZT(7/
MeasureTheory.OuterMeasure.comap._proof_1 1 k3!b3/
MeasureTheory.OuterMeasure.dirac._proof_1 2 W3$XY4#1#0(2/A!Y3/
MeasureTheory.OuterMeasure.dirac._proof_2 1 _3$j1#0$I#1(1$I#2(1$b3$I#3(1$gD#3(1#1#0(4$ziA#4$d2,ML\
$wU#2#1#4,d1M^#0#4$ZuB#5$d2^#0(1#5$YK$d2,MN(2^#0(1$ed2,d1M(4^#3(A^^^^^/
MeasureTheory.OuterMeasure.dirac_caratheodory 7 rB$q6.dA$wq5#6#2#4#5#0(5(2/4$kA.dA!rB(2/W2$kA.g8!\
tD(2/J$p4.qA#0(2/u1#0/_1$kA.yG!ZI(2/b1$kA.lI!fJ(2/
MeasureTheory.OuterMeasure.exists_measurable_superset_eq_trim 4 qM!pM/g9$Y1$i7$d2.oU.ZV(3$i7$d2.n\
U.w8(3$fr3.nU(1$Wq4#0(1(4/t5$WD$1$t9$1$YD(2(2/Z7!wi1/
MeasureTheory.OuterMeasure.f_iUnion 2 ~C$wmA#8.i9(2/h1$Yq5#6$1.~D#4(4/
MeasureTheory.OuterMeasure.instSMul._proof_1 1 t6!k6/
MeasureTheory.OuterMeasure.instSMul._proof_3 2 f6$x6$d2.i4.c2$wg6#5$d2.w3#4#3#2.b2(7(4/z1$x6$d2.m\
4.Z3$wg6#6$d2.w3#5#4#3.Y3(7(4/
MeasureTheory.OuterMeasure.instSupSet._proof_4 1 c8$WM.f5.f6.g7!t7!b8(5/
MeasureTheory.OuterMeasure.isCaratheodory_empty 1 m4$rE$d2$fH.k1._2.t1.N!c4!l4(8/
MeasureTheory.OuterMeasure.isCaratheodory_iUnion_lt._f 2 X7$_a1.q6$Wc5#0(1(2/n3$au2#1#4.m8#0(4/
MeasureTheory.OuterMeasure.isCaratheodory_iUnion_of_disjoint 7 ZC$_J#A#A$S^,y7F#5#4#3(6/j2!eE/i2$\
yr8#6#5#4#3#2#1#0(7/w2$~T$d2.wI.hI$fH.~J!oJ#0.qI(8/e6$Yq5#7$1$1$V$1$o4#0#1(4^#5(4/0$WmA#7#2.dI.hK\
!YQ(5/1$yL$d2.jK.~L$fH.~J!iJ!aQ.fI(8/
MeasureTheory.OuterMeasure.isCaratheodory_iff_le' 1 f3$Y1$r1.t1.~1(2$r1.~1.t1(2$pH.t1.~1(2$mf8$d2\
$WW1.Q.s1!d3(5(4/
MeasureTheory.OuterMeasure.isCaratheodory_inter 1 s3$x1.c1.U!W2!r3(4/
MeasureTheory.OuterMeasure.isCaratheodory_sum._f 4 wA$_a1.jA$Wc5#0(1(2/jD!aO/r4!xS/t2!mV/
MeasureTheory.OuterMeasure.isCaratheodory_union 7 pH$Zo2#6.iF#3(3/Q$eq5#6#4#0.cD(4/Q$Zo2#6#0#4(3/\
T$Zo2#6.iD#3(3/M$eq5#6#0.hD.cD(4/q1$Zo2#6#3#4(3/L$Zo2#6#0.x1(3/
MeasureTheory.OuterMeasure.le_boundedBy 5 xC$dz2$d2.lA.l6.p6$c6$K.u3#1.b9(3$R.l6(1$cy2#4#1(2#0(4(\
5/A!xC/z2$kYC$d2.lA.l6.p6#0(5/7$i3.r6.t6!bG(3/A!mG/
MeasureTheory.OuterMeasure.le_boundedBy' 3 j9$qI.x4.x4,s1H^$c6$K.h1#1.h6(3$R.x4(1$cy2#4#1(2#0(4(3\
/g1$Y1.X5$r1.W5.s1(2$pH.s1.W5(2$vd4.s1.x4#0(3(4/A!yA/
MeasureTheory.OuterMeasure.le_ofFunction 2 e8!c8/1$WM.o5.l5.x4!~5!f8(5/
MeasureTheory.OuterMeasure.le_pi 2 uC!tC/P$p4.vA$pgA.m9.z4.sA#2#1(5(2/
MeasureTheory.OuterMeasure.ofFunction._proof_1 1 bD$x1.m3.Z3!x4!aD(4/
MeasureTheory.OuterMeasure.ofFunction._proof_2 3 _C$yL$d2.rB.vB$fH.ZD!kC!zC.lB(8/YH!~T/Z1$Y1.eU$i\
7$g3.g5.T(3$bX2.g5(1!aV(4/
MeasureTheory.OuterMeasure.ofFunction_le 3 ~7$~h1.f6.f6,~6H^$qF.e6$_6$1.l4(2(2(3/v2$p4.p8$hj1#0(1\
(2/N$p4.b9#4(2/
MeasureTheory.OuterMeasure.orderBot._proof_2 1 h3!g3/
MeasureTheory.OuterMeasure.restrict_trim 1 mK$x1.wJ.zJ!iK#3(4/
MeasureTheory.OuterMeasure.sum._proof_1 1 t4!k4/
MeasureTheory.OuterMeasure.top_apply 2 o8!n8/B$k2.t5$F$d2.l5.Z4(3$gwC$d2$WW1$Xy1.l5(4!o8(4/
MeasureTheory.OuterMeasure.trim_binop 6 bJ$Zn1.xB.zB.~B.XC.vF.qH!YJ#6(8/E$Zn1.xB.zB.~B.XC.zF.uH!n\
J#7(8/o2$Zn1.xB.zB.~B.XC.eH.bL!aM#6(8/D$Zn1.xB.zB.~B.XC.iH.fL!oM#7(8/q1$yqC.XD.ZN.bN$x8.XD$F$S$F$\
d2$dF,y9H,_9H,WAH,YAH$cb3,y9H,d2H#A,hAH$kp1,d2H#0(2(5#6(6$dF,y9H,_9H,WAH,YAH$ib3#E#D$cb3,y9H,d2H#\
A,hAH$kp1,d2H#0(2(5(3#7(6(3$F$d2$dF,y9H,_9H,WAH,YAH$db3,y9H#0(2#6(6$dF,y9H,_9H,WAH,YAH$ib3#E#D$db\
3,y9H#0(2(3#7(6(3(3|$zoB.XD$F$S$F$d2$dF,y9H,_9H,WAH,YAH$cb3,y9H,d2H#A,hAH$kp1,d2H#0(2(5#6(6$dF,y9\
H,_9H,WAH,YAH$ib3#E#D$cb3,y9H,d2H#A,hAH$kp1,d2H#0(2(5(3#7(6(3$F$d2$dF,y9H,_9H,WAH,YAH$db3,y9H#0(2\
#6(6$dF,y9H,_9H,WAH,YAH$ib3#E#D$db3,y9H#0(2(3#7(6(3(3^(1(2(4/_2!YR/
MeasureTheory.OuterMeasure.trim_congr 2 k4$yWC.p1.F.p1$Zp8#5#4#0(3$d2^^.w2.Z2#0(6/0$st8#4.f1,TF$x\
r8#4(1#1(5/
MeasureTheory.OuterMeasure.trim_zero 1 d4$xt8#2.f1.m1!p3.w1#0.e3!w3!b4(9/
MeasureTheory.Restrict.isFiniteMeasure 1 g4$hb3#4#3#1#2(4/
MeasureTheory.Restrict.sigmaFinite 1 e5$sp1#5#4#3.r2!d5.b3!~4(7/
MeasureTheory.SimpleFunc.add_lintegral 3 wB$qX3.jB.lB.vB(3/x1!lD/X2$x6$d2.W3.Y6$rE$d2$fH.t2.x5.~2\
.X6!tE!oF(8(4/
MeasureTheory.SimpleFunc.approxOn.congr_simp 4 ~7#D/l3#6/2!lB/3#5/
MeasureTheory.SimpleFunc.approxOn_mem 1 y2,p6D/
MeasureTheory.SimpleFunc.approxOn_range_nonneg 1 m8$p4.~5$Xr5#C#5.X5(3(2/
MeasureTheory.SimpleFunc.approxOn_range_nonneg._proof_1 1 t4$c6$b3.B$gD#3(1.g1.h1(4.j1$XlB#3.f1.h\
1(3$imA#3.Q.g1(3(4/
MeasureTheory.SimpleFunc.bind._proof_1 1 WE$jhA#8#7#9.~2._D(5/
MeasureTheory.SimpleFunc.coe_injective 1 p1$Xs8#5#4#3#2#1#0(6/
MeasureTheory.SimpleFunc.coe_restrict 1 i9!b9/
MeasureTheory.SimpleFunc.const_lintegral 3 gD$qM$d2.q8#1.oB$mq8#7#6#3#5.nB(5(5/h1$Zn1._6.W7.Y7.b7\
#3.dE!pE.e7(8/3$qM$d2.q8#2.f7!sE(5/
MeasureTheory.SimpleFunc.const_mul_lintegral 1 o9!f9/
MeasureTheory.SimpleFunc.edist_approxOn_y0_le 3 y6$yL$d2._4.x4$fH.u2!W6!x6.x4(8/3!y6/0$WM.l4.~4.X\
5!f5!W7(5/
MeasureTheory.SimpleFunc.edist_nearestPt_le 1 _5$oc3#1#0(2/
MeasureTheory.SimpleFunc.finMeasSupp_iff 1 wH$Y1.WA.WB!vB!vH(4/
MeasureTheory.SimpleFunc.iSup_approx_apply 1 oS$sB#F.lQ.yO$mm3.gQ.iQ#1#F.yO.eO(6(4/
MeasureTheory.SimpleFunc.induction 10 vK$tX6.j5.j5$S^#5#1.X9!uK(6/oH#5/o9$Zz2#F#F$S^,zh1F#8#7#6(6\
/n2$Y1.jd1.yd1!he1!mo1(4/N!Yp1/mG#0/T$tX6.yT.yT$S^#C#4.lq1!ta2(6/x2!pd2/r7$q6.~g2$Y1$R.~g2(1$nr3#\
H.mW2.Xy1(3$fy7#I#H.~x1.b~1#1(5!kX2(4(2/n8$cj2.zp2.kq2.~r2!Wt2(4/
MeasureTheory.SimpleFunc.instFunLike.match_1 1 pF!cF/
MeasureTheory.SimpleFunc.integrable_approxOn 3 ~8$dW5#F#E#D#8#B#9#6(7/P$dW5#F#E#D#8#B.b9#1(7/2$x1\
.y6.a6!w7!x9(4/
MeasureTheory.SimpleFunc.integral_eq_integral 1 ZC$cW5#8#7#4#3#6.k4#0(7/
MeasureTheory.SimpleFunc.integral_mono_measure 4 zS$xd8$0#F.jS.nS.pJ$WI.zM#8(8/t3$bs8#G#F#C#E#7#6\
#3.tL!qW1(9/b3!wZ1/v5$kA.ad1!mf1(2/
MeasureTheory.SimpleFunc.lintegral_eq_lintegral 1 v5$ht2#5#4#2#1#3#0(6/
MeasureTheory.SimpleFunc.lintegral_eq_of_subset 2 zI$Yi2$d2.~6#2.l9#0(5/2$es8#8$d2#7#5#2#6!zI(7/
MeasureTheory.SimpleFunc.lintegral_finsetSum 1 d5$qs5$d2$d2.O$d2.d1.d1.T$dd2.d2.y1.l1(B/
MeasureTheory.SimpleFunc.lintegral_mono_fun 1 oC$c_2$d2.gA.kA.f6$YK$d2.o1(2!cC!iC.pB(8/
MeasureTheory.SimpleFunc.lintegral_mono_measure 1 a7$Xf1$d2.X6.a6.g2$YK$d2.v1(2!m6!Z7#1(8/
MeasureTheory.SimpleFunc.lintegral_smul 1 yD$mi8.x1$d2.W2$dd2#4$d2.R.qA.s2#3.h2$_g8.x1$d2.W2$dd2#\
4$d2.R.qA.s2#3.h2#3$wq8#7#4$d2#6#3#2$dh3$d2$d2$xm1$d2$lW1$d2$pO$d2$~J$d2$yM$d2$nr1(2(2(2(2(2$mX3$\
d2$d2$pO$d2$~J$d2$yM$d2$nr1(2(2(2$lX3$d2$d2.n7$~J$d2$yM$d2$nr1(2(2.y9(5(4(4!r2#3#2(A#2(E.l6#0#5(F/
MeasureTheory.SimpleFunc.lintegralₗ._proof_2 1 x9$rr2#1.t9.w9(3/
MeasureTheory.SimpleFunc.lintegralₗ._proof_3 2 sF$_h2$d2.h6#1#3.WE(5/0!sF/
MeasureTheory.SimpleFunc.map_lintegral 1 gV$xl7#9.sL.sL!YV.uM.wL.rF.rF!fV(9/
MeasureTheory.SimpleFunc.map_preimage 1 xA!wA/
MeasureTheory.SimpleFunc.measurableSet_cut 1 rF$hhA#6#7#7.Z3.pF(5/
MeasureTheory.SimpleFunc.measure_lt_top_of_memLp_indicator 1 qC$cs8#5#4#3#2#1#E#0#D#C(9/
MeasureTheory.SimpleFunc.measure_preimage_lt_top_of_memLp 3 e8$bb4#B#9.f5#7(4/~7$i3.kC.aD!WG(3/Z2\
!hI/
MeasureTheory.SimpleFunc.memLp_approxOn 6 yD$ko8#F#G#D#C!_C#E#G$dw4#G#G#G.h6#A#0(1#5(6^$ro8#F#G#D\
,g6F#E#9$wz6#F.s5#D#A,g6F$pe8#F.s5,e6F,eHF(4(6#7#4(9(8/f4$rr8#H$0#F#C#9.l9.p9.cF$tr8#H#G#F#C#9#D#\
H$dw4#H#H#H,h6H#B#0(1#6(6^!bI(8(9/XF&ja3.bF.cX1(2/Q&ia3.vJ$uy3#H$eeA#H.aX1(2.aF(3.gK!YY1!fX1(5/g4\
$tA$0$W7(2/zD$Y1.yc1.Zd1!vd1!hq1(4/
MeasureTheory.SimpleFunc.memLp_approxOn_range 1 XB$hs8#C#B#8#5(4/
MeasureTheory.SimpleFunc.memLp_of_finite_measure_preimage 3 v9$Y1.s6.u8!j9!u9(4/iM$cN$d2.tR.hQ!eV\
.lR(5/f1$Y1.dA.pC!aD!lX1(4/
MeasureTheory.SimpleFunc.monotone_approx 1 X4$ut4#2#1#0(3/
MeasureTheory.SimpleFunc.nearestPtInd_le 4 o2&Wu2/a8&_S$u5$1.W8$gx3#2.a8$1$~1$1$l6#0#3(4$sa3$d2$c\
u1,_4H$Yr3#B,u4H#7#1(1#5(4(4^^(3.Z9.t9(5#2!jA(3/Y1&Xx8.t9#2$u5$1.W8$gx3#2.a8$1$~1$1$l6#0#3(4$sa3$\
d2$cu1,_4H$Yr3#B,u4H#7#1(1#5(4(4^^(3.Z9.t9(5#1!gB(5/2&Wx8.u3$u5$1.b5$gx3#1.g5$1$~1$1$l6#0#2(4$sa3\
$d2$cu1._4$Yr3#A.u4#6#1(1#4(4(4^^(3.r3.m6(5#1!l7!yB(5/
MeasureTheory.SimpleFunc.norm_approxOn_y₀_le 2 p7&mz9.g5.a6!m7(3/e4$rE$d2$fH.y8.lB.y8.lB!vB!vB(8/
MeasureTheory.SimpleFunc.norm_integral_le_integral_norm 2 t9&sP.k8.q8!~8(3/C&~i1.Y3.r4!z9(3/
MeasureTheory.SimpleFunc.norm_setToSimpleFunc_le_integral_norm 1 tJ&_y1.YC.fB#3!oH(4/
MeasureTheory.SimpleFunc.norm_setToSimpleFunc_le_sum_mul_norm_of_integrable 3 yT&yg2#7.aR.zQ.tQ!j\
T!~S(6/y2&zg2.rI#6.YJ.xI!hV$ln3#F,zSF#2(3(6/o4&xg2.r9$gs2#C$0$x2.WA#C$E$0$0$0,_6H$kf9,X6H,o6H#5$b\
Y4#E#D.rA$gY1#D.wA.zA#0(4(4(1(3$nu2#D.eB#0(3(6^(5#3.oB.YY1.bZ1!~D!rY1!Yb1!_W1(A/
MeasureTheory.SimpleFunc.norm_setToSimpleFunc_le_sum_opNorm 1 mC&e2.r7$~t4#7$0$x2.r4#7$ml2#9$hh3#\
9,o9H(2$y_6.~5#8.Z6.o6#2$ilA#A#8.a7$~nA#8.f7.i7#0(4(4(1#0(6(3^(5.i9!r9!lC(5/
MeasureTheory.SimpleFunc.piecewise.congr_simp 1 a4#8/
MeasureTheory.SimpleFunc.range_eq_empty_of_isEmpty 1 c5$ZR.o1.u1$kA.o1!x4(2$nt4#3#0(2(4/
MeasureTheory.SimpleFunc.range_indicator 2 i8$op5#8#7#5#3#1(5/o1$op5#8#7.p6;t9D#0(5/
MeasureTheory.SimpleFunc.range_zero 1 a5$ds8#5#4#3.p2#0(5/
MeasureTheory.SimpleFunc.restrict_apply 1 e3!~2/
MeasureTheory.SimpleFunc.restrict_const_lintegral 1 r4!k4/
MeasureTheory.SimpleFunc.restrict_lintegral 6 nB$_iA#9$d2$wU#5#3#1.s9(7/z1$gw3#8$d2#7$wU#5#4#3#2(\
8/W1#0/H!vE/m5$cN$d2.qI.XI#0.bI(5/b1$cN$d2.qI.XI#0.hI(5/
MeasureTheory.SimpleFunc.restrict_lintegral_eq_lintegral_restrict 1 f7$x6$d2.k1.Y4!Y7(4/
MeasureTheory.SimpleFunc.restrict_preimage 2 q5$~iA#8#7#5#3.p2#1#0(7/F!x5/
MeasureTheory.SimpleFunc.setToSimpleFunc_add 4 iR!ZR/7!jR/t3!dV/z1$jL#D.YG.mF$YV#D.hB.xF.dF.XG.lF\
!aX1!jW1(8(4/
MeasureTheory.SimpleFunc.setToSimpleFunc_congr 3 yO$omC#J.hK#4.jK!YO!xO(6/~1!xQ/2$x1.kP.uP!eQ!_Q(\
4/
MeasureTheory.SimpleFunc.setToSimpleFunc_congr' 3 no1!go1/q6!ju1/A!kv1/
MeasureTheory.SimpleFunc.setToSimpleFunc_indicator 9 jK!qJ/rL$rkA#G#5(2/D!fg1/lF$nn7#E.kA(2/q8$Y1\
.wX2$eu2#E#3.kA(3$go7#E#3.kA(3#0(4/sG$Y1.po2.so2$XH.oo2.ro2!Zp2(3!ip2(4/i1!nq2/2!xq2/6$gX3.uB#E.x\
B.aC.vW2.rl1!Yr2#3(8/
MeasureTheory.SimpleFunc.setToSimpleFunc_nonneg' 1 oW1$x1.yV.cV!kW1#1(4/
MeasureTheory.SimpleFunc.setToSimpleFunc_smul 4 ZR!yQ/7!aR/0!hR/d6!kX1/
MeasureTheory.SimpleFunc.setToSimpleFunc_smul_left 3 z8$eu8#9#6#5(3/~E$emB$0#8#9.dA.mA#1#9$wi2.c5\
#A.eB.tB#3$hlA#B#A.gC$_nA#A.lC.oC#0(4(4(1#0(6^.ZB(8/0!zN/
MeasureTheory.SimpleFunc.setToSimpleFunc_smul_real 4 mP!fP/7!nP/0!uP/X9!rY1/
MeasureTheory.SimpleFunc.tendsto_approxOn 1 i3,X9F/
MeasureTheory.SimpleFunc.tendsto_approxOn_L1_enorm 2 nC&8/oC&W3/
MeasureTheory.SimpleFunc.tendsto_approxOn_Lp_eLpNorm 2 dc1!Wc1/e1$w~1$1.aR.nc1.wc1#0(5/
MeasureTheory.SimpleFunc.tendsto_approxOn_Lp_eLpNorm' 4 _m1$_J.Wk1.Wk1$S^,mi1F#5#4#3(6/t7$_J$d2$d\
2,ko1H^.w9.WA.~g1!ru1(6/a5$mt8#K#I#C(3/W7$_J$d2$d2,ko1H^.w9.WA.pW2!xa2(6/
MeasureTheory.SimpleFunc.tendsto_approxOn_range_Lp_eLpNorm 1 mH$vkA#C.eE.kD.bE$nkA#C#D#6#0(4(5/
MeasureTheory.SimpleFunc.tendsto_approxOn_range_Lp_eLpNorm._proof_1 1 q5$pq5#2.x1.y1.P$sp6#2$o1#2\
$c1#2$W1#2$Z1#2.q1(2(2(2(2(2(5/
MeasureTheory.SimpleFunc.tendsto_nearestPt 2 t6$WD$1$t9$1$YD(2(2/sF$xh2$d2#A.rL.bL.b3#2!hM(7/
MeasureTheory.StronglyMeasurable.isSeparable_range 1 d9$WD$1$t9$1$YD(2(2/
MeasureTheory.StronglyMeasurable.mul 1 X6$j1$q4#1#1|#2#2|$Xw3#3(1$cb2#3(1$tw3#4(1$on4#5#1#0(3$xW5\
#7#6#2#3#5(5$xW5#8#7#3#4#5(5$is8#9$jH#8(1#7#6#5$tb6#8#4(2$jp3#8#3(2$ia6#8#4#3#2(4#1#0(A^^^^^^^^^^/
MeasureTheory.StronglyMeasurable.piecewise 1 aC#1/
MeasureTheory.absolutelyContinuous_of_isAddLeftInvariant 2 WH$Y1$F$d2.mE.q4(3,kGE$rt8#G#F#E#D#B#A\
#4#8#6#0(A#2(4/x2$ju2$d2.b5.r9$br3.k9.ZA!xJ(7/
MeasureTheory.addHaarMeasure_eq_volume_pi 4 cF$dv1$0$WA.mD.c1$tU$Ym1(6/A.fF/W5$dv1$0.YD.mD.c1$tU$\
Ym1(6/~1$tA$0$W7(2/
MeasureTheory.ae_eq_bot 3 l3$Zz5#2.S(2/l1$ufB#2.I.M!Q#0.Y2(6/~1!u6/
MeasureTheory.ae_eq_empty 1 r5$i3.t1.j2!j5(3/
MeasureTheory.ae_eq_of_ae_subset_of_measure_ge 2 zC$owC$d2$dd2$WW1$qr2$tX3$sX3.q6.y7#4(9/6$ur4#8#\
5#4.W3#3!YD(6/
MeasureTheory.ae_eq_set 1 n4$i3.Y1.e2!f4(3/
MeasureTheory.ae_eq_zero_of_eLpNorm'_eq_zero 2 oQ!ZQ/K!_Q/
MeasureTheory.ae_measure_preimage_add_right_lt_top 2 rP;nPF/gB$yiA#M#M$d2$wU#5.cQ.lQ$mnC#M.jQ(2#0\
(9/
MeasureTheory.ae_measure_preimage_add_right_lt_top_of_ne_zero 2 lA!kA/0!lA/
MeasureTheory.ae_norm_ofReal_f_le_bound 2 y6$Y1.x5.u5!t6#0(4/f3$WD$1$t9$1$YD(2(2/
MeasureTheory.ae_of_ae_restrict_of_ae_restrict_compl 1 jC!cC/
MeasureTheory.ae_restrict_eq 2 j7$dr8#7#6#1#4#0#3(6/f3$lb2.p4.m4(2/
MeasureTheory.ae_restrict_iff'₀ 3 m5$er8#5#4#3#2.x2#0(6/fH$s~6.V.e2$d2.Z1#3.z2.i3!tM(8/6$i3.f3.l3\
!WN(3/
MeasureTheory.ae_restrict_iff₀ 2 ZN$ko1.n2.p2.s2.b3.q3!XN(6/7$i3.n3.t3!gN(3/
MeasureTheory.ae_tendsto_ofReal_norm 4 mF$_J.oC.oC$S^,YBF#5#4#3(6/t2!~H/j4!lM/0$_J$d2$d2,lIH^.z2.\
a3.m5!sM(6/
MeasureTheory.ae_withDensity_iff' 5 j4$cb4#5.Y1.c1!g1.m1#2(6/j1$cb4#5.Y1.c1!g1#3.a2(6/wH$db4.l3.i\
5(2/G$kr1.Y1.l2$d2.c1#3.e6.r4!aO(8/6$i3.h6.u4!jO(3/
MeasureTheory.ae_withDensity_iff_ae_restrict' 1 ZG;qFF/
MeasureTheory.aemeasurable_withDensity_ennreal_iff' 10 oE$iy4$g3.gC$mn1$ez1$mW3$g3$mn1$ez1$zZ5(4$\
j~1$g3$mn1!fE(3$Zc6$g3$mn1.uB(3(7/y5!kK/e5!tP/2$x1.eO.pO!cP!wP(4/l5$Y1.tU$i7$g3.qU.uB(3$bX2.qU(1#\
0(4/t2$xK$d2.x3.jV.pV.lV.rV$k2$F$d2.jV.pV(3$F$g3.iV.oV(3$_jB.iV.oV(2#2(4!xX1(8/o1!rZ1/qC!gm1/~9$x\
1$F$d2.xq1$E$d2$d2$d2.y3.pq1.yq1(6(3.zq1$~p4.pq1.mq1.yq1!xu1!_u1(5$x6$d2$E$d2$d2$d2.y3.pq1.yq1(6.\
xq1$gZ7.pq1.xq1!xu1!_u1(4(4(4/A$k2.fj1.rk1!Xl1!rw1(4/
MeasureTheory.coe_toNNReal_ae_eq 2 g7!a7/9!h7/
MeasureTheory.compl_mem_ae_iff 1 h4$i3.i1.Y2!Z4(3/
MeasureTheory.continuous_L1_toL1 11 hG$Y1.hD$K._A.bD.gB(3$Xr8#9#6.bD(3!zF(4/1$x1.tB.hB!mC!iG(4/oX\
1!~n1/g7&mc1#1$G$0$P.jp1(3#0$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.xt1(2(2(2(2(\
2(3$G$0$t4$0$l5$0$m5$0$d6$0.xt1(2(2(2(2.jp1(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o\
6$0.xt1(2(2(2(2(2(3.jp1(4$p5$0.xt1$e1.wu1.jp1(5!gv1(4(4/xU!_t2/0!du2/s2&eq5$bX7.rv2$v_9.rv2$XeA.r\
v2$qf9.rv2$bq8#H#G#E.a5#D#F$r~B(7(2(2(2#4#7(4#6$G$0$P.Yk2(3.Yk2.qk2#3!_w2!tw2(8/j3$q6.qy2$Wx1.ny2\
.py2#8#A(4(2/4$kA.qy2!j_2(2/1!p_2/B&dq5#6.bl2.Yk2.qk2$G$0$P.Yk2(3.gj2#5!lu2!r_2!~w2!hu2(B/
MeasureTheory.dominatedFinMeasAdditive_weightedSMul 1 XA&sP.m8.m7!x8(3/
MeasureTheory.eLpNorm'_add_le 2 aB&we1#7#1(2/s1&um2$G$0$P#6(3$Y1$V$0$l2$0.d9(2$m1$0%0$i2$0$u2$0$p\
6$0$y5$0$o6$0.rB(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.rB(2(2(2(2#6(3(4$V$0$l2$0.d9(2$m1$0%0$i2$0$u\
2$0$p6$0$y5$0$o6$0.rB(2(2(2(2(2(3#6(4$p5$0.rB$e1.oC#6(5&x4#6#0(2(4(2/
MeasureTheory.eLpNorm'_add_le_of_le_one 1 wD&Yj1$G$0$P#6(3#6$zK$0.pB#6(3#1(4/
MeasureTheory.eLpNorm'_congr_enorm_ae 1 z5!q5/
MeasureTheory.eLpNorm'_const 4 zA&um2$G$0$P#4(3$Y1$V$0$l2$0.t7(2.n8$G$0$t4$0$l5$0$m5$0$d6$0.h8(2(\
2(2(2#4(3(4$V$0$l2$0.t7(2.n8#4(4$p5$0.h8$e1.fA#4(5#0(4(2/p6&fh1#4$G$0$P#4(3.gH(3/o1!_I/7$xK$d2.z1\
.t6.Z2.s3.s3!dJ!hJ(8/
MeasureTheory.eLpNorm'_eq_zero_of_ae_zero 1 Y6!x5/
MeasureTheory.eLpNorm'_le_nnreal_smul_eLpNorm'_of_ae_le_mul 9 eI&he5$G$0$P#1(3#1(2/g6$x6$d2.vM._L\
$cX2.xL#2;jOE(3(4/S$x6$d2.~M.hE$cX2#3#1!aF(3(4/7$x6$d2.ZN.fM$cX2.cM#2;gPF(3(4/3$xK$d2.hD.hE.~M.hM\
.bN!mP!xP(8/a2$x6$d2.dQ.cN$YX5#C#9#8.~M.aN$pX3._M(1(6(4/q9!rb1/0!sb1/0$x1.n9.g9!hA!tb1(4/
MeasureTheory.eLpNorm'_mono_enorm_ae 1 h9&Yj1$G$0$P#7(3#7$zK$0._6#7(3#1(4/
MeasureTheory.eLpNorm'_mono_measure 1 a7&Yj1$G$0$P#6(3#6$zK$0.t4#6(3#0(4/
MeasureTheory.eLpNorm'_smul_measure 1 _9&jS.n8#3$zK$0.y7#3(3#2(4/
MeasureTheory.eLpNorm'_zero 1 _C&5.oB$Y1.pB.sB$p5$0.zA$e1.rC#5(5#0(4(2/
MeasureTheory.eLpNormEssSup_const 1 z3!s3/
MeasureTheory.eLpNormEssSup_le_nnreal_smul_eLpNormEssSup_of_ae_le_mul 1 ZB$aX2.pA.uA#0(3/
MeasureTheory.eLpNormEssSup_le_of_ae_nnnorm_bound 1 d6$aX2.x5#3#0(3/
MeasureTheory.eLpNormEssSup_measure_zero 1 y4!n4/
MeasureTheory.eLpNormEssSup_zero 1 c8!s7/
MeasureTheory.eLpNorm_add_le 1 sT$tZ7.n1#A#0#5(4/
MeasureTheory.eLpNorm_add_le' 5 pM$qM$d2.jJ.yI.ZJ!iM(5/hN$da1.ri1.xj1#0$d2.fi1.yN(6/C$xK$d2.b3.fO\
.~W1.uT.uT!fk1$_6$d2.uT(2(8/0$_J$d2$d2$S^.eP.vT.XX1!ik1(6/m2!tm1/
MeasureTheory.eLpNorm_congr_ae 1 b9$x6$d2.u5._5!_8(4/
MeasureTheory.eLpNorm_const 1 xE$zW5#A#9#8#7#5#6#4#2#0.b5$qs8#A#9#4#8#8#6#3(7(B/
MeasureTheory.eLpNorm_const_smul_le 1 lW1$cN$d2.mR.xQ!cW1.tJ(5/
MeasureTheory.eLpNorm_eq_lintegral_rpow_enorm_toReal 1 c6!~5/
MeasureTheory.eLpNorm_eq_zero_iff 2 mB$ZR.c6._5$ir3!lB(4/j5!tG/
MeasureTheory.eLpNorm_indicator_eq_eLpNorm_restrict 8 XL$pY7#E#D#B#6.pH#5(6/6!XL/~C!dY1/W4!Zc1/P!\
zc1/p1$kA.n4!oe1(2/g1#1/M#0/
MeasureTheory.eLpNorm_le_of_measure_le_smul 2 d6!a6/0$WM.Z5.k3.X5!m5!d6(5/
MeasureTheory.eLpNorm_measure_zero 6 e5!~4/l3!o8/X3$zW5#8#7#6#5#4.e6#3;tA1#0#2!e8(B/k6#1/4&5.bG$Y\
1.cG.fG$p5$0.mF$e1.fH.Z9(5!hI(4(2/8!nI/
MeasureTheory.eLpNorm_mono_nnnorm_ae 1 j8$aX2.s7.Y8#0(3/
MeasureTheory.eLpNorm_neg 1 uB$x6$d2.f9.m9!nB(4/
MeasureTheory.eLpNorm_one_eq_lintegral_enorm 1 ~8!s8/
MeasureTheory.eLpNorm_smul_measure_of_ne_zero 5 XH#6/b4$kW5#B#9#2#6#5(5/Z2#0/k1#1/z7$x6$d2.WM.vA!\
oW1(4/
MeasureTheory.eLpNorm_smul_measure_of_ne_zero_of_ne_top 8 fI&pc9.vH.lH.w5!YI!eH(5/5$xK$d2.j2.kA.x\
5.d8.d8!gI!kI(8/uB&5.yS$Y1.zS.WT$p5$0.dS$e1.~T.sQ(5#1(4(2/a2$kW5#E#C#B#4!iW1(5/a2#0/n1#3/e5$p4.re\
1$rpC$0$v4.jS.zW1#2(5(2/C$x6$d2.XX1.X1!rf1(4/
MeasureTheory.eLpNorm_zero 6 r6!i6/w4$vs8#8#4#7.j7#5#3.a8$yW5#8#4#3#7#7#5.r3(7(8/F!wB/r2$ts8#8#4#\
7#6.j7#5#3;rD2#0.a8$yW5#8#4#3#7#7#5.r3(7(B/S#1/9!tF/
MeasureTheory.exists_measurable_le_lintegral_eq 2 iL$x6$d2.bJ.qG$_s8#B#A#9#8(4(4/vA$WD$1$t9$1$YD(\
2(2/
MeasureTheory.exists_null_pairwise_disjoint_sdiff 2 nB$hjA#6#7,a5F.d4#7$H#8,yCH.r4,bDH#0(5#4#1(1^\
^(5/aO$mlB#D#E.hT#4#E$H#F,xGH,zGH,gTH#0(5#B#1(1^^(5/
MeasureTheory.extend_eq 2 l1#0/u2$rZ6$d2.Z4.U.M!l1(5/
MeasureTheory.extend_eq_top 1 Z5$sXC$d2.p1.t2,i3F#0(5/
MeasureTheory.extend_iUnion_le_tsum_nat 1 a8$h7.X6._5.s4$mYC#6$1$lQ.v5#1(5(4/
MeasureTheory.extend_iUnion_le_tsum_nat' 1 s9$ZW2$d2.k7.Y8.t7.r7!i8!r9(7/
MeasureTheory.extend_iUnion_nat 1 l7$x6$d2.q2.Y3!f7(4/
MeasureTheory.extend_union 2 ~G$kA.ZG!wG(2/W2$rE$d2.fC.~D.t5.jE.v5!zH!~I(8/
MeasureTheory.forall_measure_preimage_add_iff 1 k7$ap1$d2._1.p3.W2$x6$d2.p3._1!e7(4(5/
MeasureTheory.hasFiniteIntegral_const_iff 2 r6.f6/Z1$i3.k1.q2!n7(3/
MeasureTheory.hasFiniteIntegral_iff_ofReal 1 e5$_eB#4$0#3#2.t2#1(6/
MeasureTheory.hasFiniteIntegral_of_dominated_convergence 2 wB!vB/4$Y1.x4.x5!q6!_B(4/
MeasureTheory.hasFiniteIntegral_toReal_of_lintegral_ne_top 2 w3!p3/kA$kZ7.Y4(1/
MeasureTheory.hasSum_setToFun_of_dominated_convergence 2 bg1!ag1/wI$jg2.dx1.mx1.px1!fy1!~y1(5/
MeasureTheory.iSup_lintegral_measurable_le_eq_lintegral 1 iB$bb4#5#4#1#3(4/
MeasureTheory.iSup₂_lintegral_le 2 yJ$cO.y3.y3$d2^.d2.q2.y4!xJ(6/1$_J$d2$d2$S^.Z2.r2.z4!zJ(6/
MeasureTheory.iUnion_spanningSets 1 s4!j4/
MeasureTheory.inducedOuterMeasure_caratheodory 3 eE!dE/3!eE/w4$wh3#D#3#2#5#0(5/
MeasureTheory.inducedOuterMeasure_eq_iInf 1 rB$WM._6.kA.j5!zA!qB(5/
MeasureTheory.instSFiniteOfNatMeasure 1 w3$h7.B.o2.L!p3(4/
MeasureTheory.instSFiniteOfSigmaFinite 1 n3$sp1#4#3#2.p2!m3.Z2!e3(7/
MeasureTheory.instSFiniteSumOfCountable 1 i3$h7.a2.l1.V$cu8#6#4.V.J(4(4/
MeasureTheory.integrableOn_Iic_of_intervalIntegral_norm_bounded 1 lA$k2.Z7.m7!e8!kA(4/
MeasureTheory.integrableOn_const 1 z4$cd3$d2$WW1$Xy1.s3#1(5/
MeasureTheory.integrableOn_singleton_iff 1 _8!r8/
MeasureTheory.integrable_comp_smul_iff 5 zA$lw3#E#D#C(3/V$gu2$0.X8#1#0(4/wD$up8#F#C#9#H.hC.eK#4#3\
.bI!oP(A/cH$sB#D$os2$0#D#D$ae4$0#D,y9F(3#4$os2$0#D#D$ae4$0#D,y9F(3$G$0$t4$0$l5$0$m5$0$d6$0.X8(2(2\
(2(2#4(3#0(6(6#0$vg6$0#D.X8,Z9F#4#3#0(7(4/0$sc4#D#D#G^#5#0.yT!~g1(6/
MeasureTheory.integrable_const_iff 1 w7$i3.g3.n2!o7(3/
MeasureTheory.integrable_const_iff_enorm 1 l6!e6/
MeasureTheory.integrable_finsetSum 1 q5$hb7.l4.f5.c3$gr7#A.y4#3.Z5#2#1(6(4/
MeasureTheory.integrable_finsetSum_measure 3 r6$qI.a4.a4,Z6H^$bo7#5#0(2(3/m6#1/X2$~kB#8.Y9#3#2.bF\
(5/
MeasureTheory.integrable_indicator_iff 3 zA$aX5#8#6#4#5#0.e5(6/m2$hsB#D#4#3#B#2#1#0#A#5(9/L$x1$F$\
S.s9.i5(3.u9$eV.s9.i5(2!yD(4/
MeasureTheory.integrable_norm_iff 2 gA$i3.X4.s4!YA(3/1$kg1.r3.g4.X4.s4$nT.r3.g4;s8E#0(4!gA(6/
MeasureTheory.integrable_smul_const 3 uD$isB#D#1#0#A#9#8#7#6#5#4#3#2(C/kM$i3.mV.~R!~Z1(3/6$zk3.i8\
.Y8.u8!ja1(4/
MeasureTheory.integrable_zero 1 W4$Y1.e2.d2$cJ.t1.d2$rs8#5#3#2#4#4#0.m3(7(3$zs8#5#4#0#3#2#1(6(4/
MeasureTheory.integral_Ico_eq_integral_Ioc 1 l5$_t8#A#9#8#7#6#5.v1.a2#4$rp8#A#8#4#0#3#2#1(7(A/
MeasureTheory.integral_Iic_of_hasDerivAt_of_tendsto 2 kS!jS/f1$fW5$0#E.d4#C.cR.b7._4.X7._S#4$hgA$\
0$v4#1#B(4(B/
MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto 2 uQ$fW5$0#F.d4#D.bO.sP.z4.wL._P#5$igA$0$v4.f\
L#C(4(B/0$Y1.nN.dO!hP!uQ(4/
MeasureTheory.integral_add_compl₀ 1 sB!lB/
MeasureTheory.integral_add_left_eq_self 1 p7$or8#B#A#8#7#9#6#B#9.w2#6$ot8#B#9.t2#4#6#3#1(7#0#2(D/
MeasureTheory.integral_add_measure 4 n7$la2#8.z3.X4.q5.a4.y5!i7!m7(8/fC.iE/q4!gO/N!ZP/
MeasureTheory.integral_const 1 rH!lH/
MeasureTheory.integral_div 1 l8&kS#3#2.Y6.h4,o7F.s3.p5$gyB#3.z5.h4#1(4!k8!_7(A/
MeasureTheory.integral_eq 1 cA!z9/
MeasureTheory.integral_eq_lintegral_of_nonneg_ae 6 u9$yU$0.y1.m9$ca1(4/S$ZX5#6#5#4.c5$Zh4#6#5.p8#\
4!pA(5(5/1!sA/z7&hu7.oF.X6$vZ7(3/z3!oM/k6&hC.zN$bq4(2/
MeasureTheory.integral_eq_lintegral_pos_part_sub_lintegral_neg_part 4 cV&Za8.iS.oS!uU!XV(4/XF&ba8\
.qc1.aF#5.zX1.wZ1!~i1!_h1(7/4&aa8.~V.zX1.aF.kW1.wZ1.wV.oi1.bW1!pZ1!qa1!pd1!sX1!ek1(D/kX1&ca8.fc2.\
We2.ce2.ic2.ff2.lf2.Wh2$Yt8#E$0$W7.iA#D#C#E$M$0$0$0,ho1H#9#0(1#8#0(1(6^(7.fi2$Yy1$WX5#E#D#C#E$aj2\
$w2$0$wB$M$0$0$0,ho1H#9#0(1#8#0(1(6(3(1^(4(1#3#2!sh2!ud2!hk2!Yc2(G/
MeasureTheory.integral_eq_zero_iff_of_nonneg_ae 2 qG$ZX5#5#4#3.u4$Zh4#5#4#2#3!oG(5(5/n6$i3.xI.iL!\
_M(3/
MeasureTheory.integral_eq_zero_of_ae 1 l6!c6/
MeasureTheory.integral_indicator 4 rB$YV#8.j5.l6.t5.n6.h6!cB!qB(8/g2!tD/i4$x1$r1.xG$eW5#9#8#7.q8.\
sG#4#3#2(8(2.yG$fz2$eW5#9#8#7.q8.sG#4#3#2(8.xG#0(3!eI(4/7!kI/
MeasureTheory.integral_indicator_const 1 X9!v8/
MeasureTheory.integral_inter_add_sdiff₀ 1 bA$jL#9.q4.z3!_9(4/
MeasureTheory.integral_mono_ae 1 cM$x1.r8.k7!v9!bM(4/
MeasureTheory.integral_mono_measure 3 na1$x1.rZ1.uZ1!ja1#8(4/ZA!qk1/e1$WD$1$t9$1$YD(2(2/
MeasureTheory.integral_mul_const 2 o7$at8#6#5#4#3#2#1#0(7/D&fl6#3#2$Zt8#6#3.d1.v1#5#4#6$xz7#4#4#4\
,o3H#2#1#0(1(6^(7#1.r3.W3!o7!t6(8/
MeasureTheory.integral_norm_eq_lintegral_enorm 1 oC&b7.g3._2._1!eC!hA(5/
MeasureTheory.isAddLeftInvariant_map 2 gH!bH/Z7$nl6#G#B#E#9#6#2#0(7/
MeasureTheory.isFiniteMeasureRestrict 1 x3$hb3#4#3#2#1(4/
MeasureTheory.isFiniteMeasure_restrict 2 b5$hb3#3#2#1#0(4/I$i3.M.m1!m5(3/
MeasureTheory.isOpenPosMeasure_of_addLeftInvariant_of_compact 2 Z6!Y6/uB!pH/
MeasureTheory.ite_ae_eq_of_measure_compl_zero 2 d5$Y1.h4.X4!Y5#0(4/a4!Z9/
MeasureTheory.le_iInf₂_lintegral 1 zJ$cO.i3.i3$d2^.S.X2.k4!yJ(6/
MeasureTheory.le_lintegral_add 1 o5$rE$d2$fH.Y1.p3.c1.y3!k5!n5(8/
MeasureTheory.le_measure_sdiff 1 d5$~T$d2.l3.o1$fH.N!p4!X5.y1(8/
MeasureTheory.lintegral_add_aux 7 f7$rE$d2$fH.f5.t1.j5.v1!Z7!e7(8/j5$WD$1$t9$1$YD(2(2/e1!uD/lB$bb\
4#7#6.eN#5(4/r1$ht2#9#8#7.rN.nQ!uQ(6/C$ht2#9#8#7.uN.iR!nR(6/y1$x6$d2.n3.g3$rE$d2$fH.j3.Y3.m3.f3!v\
S!gT(8(4/
MeasureTheory.lintegral_add_left 2 _D$yL$d2.y8.W9$fH.h3!zB!zD.k8(8/0$WM.h8.z8.X9!kB!_D(5/
MeasureTheory.lintegral_add_left' 1 b7!_6/
MeasureTheory.lintegral_add_measure 6 mM!lM/0!mM/D$ht2#A#9#7.zG.iK!nM(6/G!lN/0!mN/2$ht2#A#9#6.oK.\
iK!nN(6/
MeasureTheory.lintegral_add_mul_meas_add_le_le_lintegral 4 YF$rE$d2$fH.sA.mC.iB.iB#0$_6$d2.iB(2(8\
/r2$~T$d2.k2.qA$fH.fA!uF!y5#7(8/6$Xf1$d2.hB.tC.v3.fA!lG!_H#6(8/0$yL$d2.iB.uC$fH.fA!oF!~H.mC(8/
MeasureTheory.lintegral_congr 2 f2$wl3#5.X2#2#1#0(5/9!g2/
MeasureTheory.lintegral_const_mul 2 jH$Xf1$d2.eG.iG.r1$YK$d2.cE(2!uG!iH#6(8/s3!_K/
MeasureTheory.lintegral_const_mul' 6 y5$cN$d2.c3#4#1.q2(5/T$cN$d2.c3#3#0.w2(5/q2$ZZ7#4#1#2(3/z4$y\
w5$d2._B#6.YA.zA(5/n3$yw5$d2._B.XH#7.wA(5/J!oI/
MeasureTheory.lintegral_const_mul'' 1 i8!b8/
MeasureTheory.lintegral_const_mul_le 3 m8!l8/Y7$Xf1$d2.oE.eE.V$YK$d2.bE(2!cF!f1#4(8/4!pF/
MeasureTheory.lintegral_enorm_of_ae_nonneg 1 f9!Y9/
MeasureTheory.lintegral_eq_iSup_eapprox_lintegral 2 q7$x6$d2.n3.c1!l7(4/c4!sB/
MeasureTheory.lintegral_eq_nnreal 2 dZ1$as8#C$d2#B#8.a9(5/2$gw3#C$g3#B$dz1.YT.mT!dZ1#0(8/
MeasureTheory.lintegral_eq_top_of_measure_eq_top_ne_zero 2 t7#0/I$ur2.c2.q2$cr3.c2(1!f8(4/
MeasureTheory.lintegral_eq_zero_iff' 3 e9$WM.~6.h7.k4!d9!p7(5/lD$xjB$d2.hH$WW1$wU!sM(5/m2!eP/
MeasureTheory.lintegral_finsetSum' 2 W8$lt8#7#5#4(3/hB!hJ/
MeasureTheory.lintegral_iInf_ae 4 p4$qZ6._3$1.c4.h3.W2(5/a1$qZ6$d2$1.k5._4.W2(5/X5#1/k4$rwC$d2.r5\
.mE$tX3$sX3.xE._E!bF#0.sE(A/
MeasureTheory.lintegral_iSup 10 pW1!oW1/Z4$pg1$g3.oY1$fj1$dz1$Xs1$g3$va3$g3$u4(2(2#0(6/nA$k2.iM.h\
M!pM!el1(4/wG!z~1/p6$WD$1$t9$1$YD(2(2/Z2!te2/t2$Xf1$d2.Zg2.wf2.v9.v4!mg2!ph2#3(8/wJ$cO.nT.la2.qa2\
.wm2.Yn2!j~2(6/1$xK$d2.v9#1#1.xm2.Zn2!pm2!m~2(8/f7!wc3/
MeasureTheory.lintegral_iSup' 2 oE$ei1$d2.hC.jC.vC.bB!nD(6/b1$ei1$d2.hC.jC.vE.fB!nD(6/
MeasureTheory.lintegral_iSup_ae 2 oF$w~1$1.hF.bF.iE#0(5/oG!_V/
MeasureTheory.lintegral_iSup_directed 6 jN$ei1$d2.dL.fL.qL.~J!iM(6/b1$ei1$d2.dL.fL.pN.ZK!iM(6/j3$\
ei1$d2.dL.fL.ZR.pQ!iM(6/i7$_J#9#9$S^.bV#5#4#3(6/z4!de1/q3!yh1/
MeasureTheory.lintegral_iSup_directed_of_measurable 3 uB!jB/h8$jt2#C#A#9.eI.WJ#0(6/6!aK/
MeasureTheory.lintegral_iUnion₀ 1 c5!z4/
MeasureTheory.lintegral_indicator 2 fB$x6$d2.s8._7$fs8#7#6#5#1#4#3(6(4/l7$gw3#8$d2#7$wU#2#5#4#0(8/
MeasureTheory.lintegral_indicator_const₀ 1 q4!j4/
MeasureTheory.lintegral_indicator_le 5 yM$cN$d2._K#1#0.kK(5/Z1$cN$d2._K#1#0.pK(5/dL#0/d1$kr1.cF.e\
F$d2.jF#7.jK.oK!jk1(8/0$xK$d2.oC#1#1.kK.pK!sQ!mk1(8/
MeasureTheory.lintegral_indicator_one 2 W7$it8#4#3#2#1$ap8#4#3#2#1#0(5(5/8!W7/
MeasureTheory.lintegral_liminf_le' 2 _I$WM.rE._F.cF!nI!zI(5/R$WD$1$t9$1$YD(2(2/
MeasureTheory.lintegral_lintegral_mul 3 l4$ft8#7#6#5.c2#3#1(6/G$jt8#9#8#7.r2#3#1(6/9!X5/
MeasureTheory.lintegral_map 4 d6$WY3.z4.i5.w1$zx7#8#7$d2#3#2(5(4/oH$Ws8#A#9#8#7#5#4#1#3#2(9/A!yN/\
5$_J$d2$d2$S^.~9.s6.iA!gO(6/
MeasureTheory.lintegral_mono' 1 l9$Zs8#9#8#7#6#1#5(6/
MeasureTheory.lintegral_mono_ae 4 qM$q6.~L$qF._L#0(2(2/5$kA.lL!rM(2/d2$k2.lL.~L!bM#0(4/~2$k2.lL.~\
L!~R#0(4/
MeasureTheory.lintegral_mul_const' 2 n5$YX5#5#4#3#2#1#0(6/8!n5/
MeasureTheory.lintegral_mul_const'' 1 e5!~4/
MeasureTheory.lintegral_one 1 r4!k4/
MeasureTheory.lintegral_prod 1 yH$go8#9.f9#7.m9#9$WO#B#A#2#0(4^#5$le6#A#9#8#7#1(5(7/
MeasureTheory.lintegral_prod_mul 2 p7$Zr8#A#9#8#7#6#5#4(7/j1!u8/
MeasureTheory.lintegral_prod_symm 1 q7$x6$d2.~3.k2$kt8#9#8#7#6#5#4#3#2#1(9(4/
MeasureTheory.lintegral_rpow_enorm_eq_rpow_eLpNorm' 1 t9$x6$d2.h9.x1!m9(4/
MeasureTheory.lintegral_sum_measure 2 aI$ZYC$d2.u1.h5.uF.ZI(5/c1$YYC$d2.nG.f6.uF.gJ(5/
MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone 1 cG$x6$d2.tE.t3$dYC$d2$1$du1$zY7$dr3!lF$t\
9$1$YD(2.pE.t3#1#0(B(4/
MeasureTheory.lintegral_tsum 1 eF!~E/
MeasureTheory.lintegral_withDensity_eq_lintegral_mul 7 k7$br8#7#6.u2#1.b6#0(6/h4$sr2.h9#4(2/Y9$rr\
2.cI.eI.h9(3/W6$Xf1$d2.vP.qP._1$YK$d2.wM(2!jQ!zQ.cI(8/3!_Q/j3#3/x2$sfB$d2#A$cZ7._1#9#7.k4$~Y7#6,d\
OF(A/
MeasureTheory.lintegral_withDensity_eq_lintegral_mul₀' 4 cH!bH/c1!iI/hE$cN$d2.rU.eO!mW1.gV(5/A$cN\
$d2.rU.eO!mW1.zO(5/
MeasureTheory.lintegral_zero 1 u3!l3/
MeasureTheory.lintegral_zero_measure 2 x6$tY7.d2(1/A!z6/
MeasureTheory.map_measureReal_apply_of_aemeasurable 1 m4&P.l2.W3!d4(3/
MeasureTheory.meas_ge_le_mul_pow_eLpNorm_enorm 7 e6!X6/f5#1/0#2!oB(1/s1$cN$d2.Y8.d7!XD.s7(5/b2$pg\
1$d2#3$WW1$wU!jF#2(6/N$pg1$d2#4$WW1$wU!jF#3(6/s8$x1.xJ.zH!oK!_O(4/
MeasureTheory.measurableSet_exists_tendsto 1 kI$cJ.oH#0$vi7#M#2#C#1#8(5(3/
MeasureTheory.measurable_measure_add_right 5 sU$mb4#A#A.vR#4#0(5/J$mb4#A.WS.cS.jT#0(5/K$mb4.WS.WS\
.XT.iT.rA(5/X2$kr1.e9.g9$d2.l9#5.fA._B!_X1(8/2$cO#8$d2|#8$d2|$S^.c9.hA.WC!ZY1(6/
MeasureTheory.measurePreserving_add_prod_neg 1 WJ$h7.tD.ZG.yF$WaC#D#D.vF.YG.vF.xF$xA#D.vF(2$x1$K#\
D.WG$d3#D#D#D.sC.xF$sT#D.WD#0(3(6(3$K#D.YG.xF(3$pzB#D#B.WG.xF#0(5!xH(4(8(4/
MeasureTheory.measurePreserving_piCongrLeft 1 lK!eK/
MeasureTheory.measurePreserving_piFinSuccAbove 3 in1$is4#C#0#7(3/h4$mfB.la1.ab1.~c1#0(4/F$j~6.kB.\
mB$d2.rB.ZA.yB.~K!bs1(8/
MeasureTheory.measureReal_add_sdiff 1 ~5&Wj1.Z3.h2.r2.~2!_4!_5(6/
MeasureTheory.measureReal_restrict_apply 1 k3$fw3#5#4#3#2#1#0(6/
MeasureTheory.measureReal_sdiff' 1 gH&ah7._2.g2.a3!t5(4/
MeasureTheory.measureReal_union₀ 1 j6&eI.Z4.p3.s3!c6(4/
MeasureTheory.measureReal_union₀' 1 n6&Xj1.b3.~2.z2!g5(4/
MeasureTheory.measure_add_measure_eq 1 q~2;o~2F/
MeasureTheory.measure_add_right_null 2 wC$bM#A.s8.z8#0.~8#1!sC!vC(8/Z4$i3.l5.p5!tG(3/
MeasureTheory.measure_biUnion_lt_top 3 j9$_J#A#A$S^,c5F#5#4#3(6/cC$nX6.hF.hF,d2H^.n2.~2.u3!pL(6/1\
$cO.d2.f2.k2.W3.v3!rL(6/
MeasureTheory.measure_biUnion_null_iff 2 w9!q8/k1#2.z4!eB(2/
MeasureTheory.measure_compl_le_add_of_le_add 3 mA$yL$d2.~4.h7$fH.w8!a9#0.W5(8/m2$x6$d2$M$d2$d2$d2\
.u1$M$d2$d2$d2.u1.W5.c3(6#1(6.i7$uY7.W5.c3#1(3(4/2$Y1.Z5.W6!t6!ZD(4/
MeasureTheory.measure_compl₀ 1 c5$x6$d2.z2._1!~4(4/
MeasureTheory.measure_eq_iInf 1 q7!i6/
MeasureTheory.measure_eq_sub_vadd 3 cG$x6$d2.tF.h7!~F(4/5!hG/0!iG/
MeasureTheory.measure_eq_trim 1 x3!w3/
MeasureTheory.measure_iUnion 1 v9#1#0(1/
MeasureTheory.measure_iUnion_le 1 Z9$WM.d3.m4.r4!p7!Y9(5/
MeasureTheory.measure_iUnion_null_iff 1 h6!a6/
MeasureTheory.measure_if 1 Y9#0/
MeasureTheory.measure_inter_add_sdiff₀ 1 nD$~lA#C#8#6#9#4(5/
MeasureTheory.measure_lintegral_sub_measure 3 kS$yp4.tP.lP;YSE;fSE(4/8!kS/9!WT/
MeasureTheory.measure_lt_top_of_isCompact_of_isAddLeftInvariant 1 jC$pz5#G#0#2(3/
MeasureTheory.measure_lt_top_of_isCompact_of_isAddLeftInvariant' 2 q5$cd3$d2$WW1$Xy1.j4#2(5/0$sp1\
#C#B#8#4!q5.Z3!_4(7/
MeasureTheory.measure_lt_top_of_subset 1 y2$sp1#6#5#4#3!x2#2#1(7/
MeasureTheory.measure_mono_ae 2 v6$WM.Y2.h3.t2!l6!u6(5/f3!_9/
MeasureTheory.measure_preimage_add 1 b7$Zn1.b2.d2.f2.j2.p3#3!_6#0(8/
MeasureTheory.measure_sUnion_null_iff 1 s5!l5/
MeasureTheory.measure_union_add_inter₀ 1 eB!XB/
MeasureTheory.measure_union_le 2 gA$kA.i9!bA(2/z1$rE$d2.z5.r7.q1.w7.s1!bB!dC(8/
MeasureTheory.measure_union_null 2 k4$p4.o2#1(2/E$p4.s2#0(2/
MeasureTheory.measure_union_null_iff 1 m9$i3.p1.z1!e9(3/
MeasureTheory.measure_union₀ 1 c6$x6$d2.g4.p1$wY7.p1(1(4/
MeasureTheory.measure_union₀' 1 w5!p5/
MeasureTheory.memLp_congr_ae 2 a5$Y1.a2._2!v3!Z5(4/W1$Y1.f5.Z4!q5!a6(4/
MeasureTheory.memLp_const_enorm 2 zF&Yj1$G$0$P.tB(3.tB$zK$0.kD.tB(3!yF(4/F$Y1.m1.c2!X3!iG(4/
MeasureTheory.memLp_indicator_const 1 bD$Y1.Y6.a5!q6!aD(4/
MeasureTheory.memLp_indicator_iff_restrict 2 X7$ws8#9#8#7#6#5#4#3#1#2#0(A/A$i3.d3.j3!a7(3/
MeasureTheory.memLp_map_measure_iff 1 e5$xs8#C#B#A#9#8#7#6#5#4#3#2#1#0(D/
MeasureTheory.memLp_one_iff_integrable 3 _5$Y1.g2.s3!l4!z5(4/j4$x1.q9.x8!cA#0(4/1$k2.k7.v7!f8!jA(\
4/
MeasureTheory.memLp_top_of_bound 1 m6$Y1.k3.a4!~4!l6(4/
MeasureTheory.mem_L1_toReal_of_lintegral_ne_top 1 n7$Y1.l4.c5!X6!m7(4/
MeasureTheory.mul_meas_ge_le_pow_eLpNorm 1 m5!l5/
MeasureTheory.mul_meas_ge_le_pow_eLpNorm' 5 _9$_J#A.~L,t5F#5#4#3(6/rD$Y1.eM$r1.f4.h3(2$pH.h3.f4(2\
!jN(4/3$dt1#A$S|#A$S|,q2H^.~2.i3.g4!tN(6/2$kr1.n2.q2$d2.w2#4.j3.h4!vN(8/1$xK$d2.x1.i2.i2.k3.i4$_6\
$d2.i2(2!xN(8/
MeasureTheory.norm_integral_le_integral_norm 2 _6&lO.a5.q5.z5!c6!y6(5/l6&o8.X8.z5!tA!jD(4/
MeasureTheory.norm_integral_le_lintegral_norm 3 s5&rf1/x3&cY4.W2.e7!a9(3/F&bY4.e3.u5.W2.m1!h6!j4!\
WA(7/
MeasureTheory.norm_integral_le_of_norm_le 1 f9$jg2.z3.m4.p4!y4!e9(5/
MeasureTheory.norm_integral_le_of_norm_le_const 1 gA&fy4.m8.x3#1.f3.x2!u8!z7!m4(8/
MeasureTheory.norm_setIntegral_le_of_norm_le_const_ae 2 n8$qt8#B#9#4#5(4/F&zy1.q5#3.v6.a6!~8!o8(6/
MeasureTheory.norm_setIntegral_le_of_norm_le_const_ae' 3 pb1$rW5#C#A#5#6#0(5/r4&wH.ff1#8!eg1.cg1(\
4/y2&oD.xg1#9.Xh1!_h1!bj1(5/
MeasureTheory.norm_setToFun_le 2 jX1&qD#5.iE#1.iX1(4/0&Xx2$ml2#D$deA#D.fW1(2$cD#D%0$iD#D$hd3#D$~a\
2#D$Yb2#D$jW2#D$wo5#D.fW1(2(2(2(2(2(2(3(3#5.iE.gC!gW1!jX1!ZW1(7/
MeasureTheory.norm_setToFun_le_toReal 2 ~G&f2#5(1/WQ&nU.Y7.n7.a8;xVF(4/
MeasureTheory.norm_weightedSMul_le 4 k9$iY2#5#4#3(3/~4&d3.aD.tB!eE.jE(4/W1&c3.tB.aD!kE(3/u2&b3.tB\
.n4.r3!dI!mF(5/
MeasureTheory.not_isFiniteMeasure_iff 1 e4$i3.G.h1!W4(3/
MeasureTheory.ofReal_integral_eq_lintegral_ofReal 1 XC$gt8#6#5#4#3#1(5/
MeasureTheory.ofReal_integral_norm_eq_lintegral_enorm 2 u8!t8/8!w8/
MeasureTheory.ofReal_toReal_ae_eq 2 g7!a7/9!h7/
MeasureTheory.piPremeasure_pi 1 Y7!X7/
MeasureTheory.pow_mul_meas_ge_le_eLpNorm 1 zC&Yj1$G$0$P.g3(3.g3$zK$0.kA.g3(3!yC(4/
MeasureTheory.sdiff_ae_eq_self 2 u6$p4.b3$k2.b3.c4!m4!l6(4(2/m1$i3.g1.d2!X8(3/
MeasureTheory.self_mem_ae_restrict 1 c5$ns8#4#3#2#1#0(5/
MeasureTheory.setIntegral_empty 1 o5!h5/
MeasureTheory.setIntegral_eq_of_subset_of_ae_sdiff_eq_zero 1 jX1!cX1/
MeasureTheory.setIntegral_eq_of_subset_of_ae_sdiff_eq_zero_aux 4 sD$jL#D.yB.x9!lD(4/sG$nT.iT.lT!Y\
U#0(4/z7$zp8#E#D#C#9#8#7#6.ub1.zb1#2#5(B/5!ic1/
MeasureTheory.setIntegral_map 2 d7$pi6#D#7#B#6#5#8#0.q3(8/c1!d8/
MeasureTheory.setIntegral_mono_ae_restrict 1 tG;~8F/
MeasureTheory.setIntegral_sdiff₀ 1 WB$th2#A.q3.Z3.x3.~3!~A(6/
MeasureTheory.setIntegral_union₀ 1 n7!e7/
MeasureTheory.setLIntegral_congr_fun_ae 3 y5!x5/3$k2.~3.c4!s4!~5(4/7!X6/
MeasureTheory.setLIntegral_measure_zero 2 nH$uz7$d2$d2$d2,g9F,yD7,dBC;zGD$cO.fA.fA$d2^,cBC#7#6#5(\
6(8/p2$rW5#6#5#4#3#1(5/
MeasureTheory.setLIntegral_mono_ae 1 vC!uC/
MeasureTheory.setLIntegral_one 1 w4!p4/
MeasureTheory.setToFun.congr_simp 3 sL#5/2!sL/2!vL/
MeasureTheory.setToFun_add 1 wY1!pY1/
MeasureTheory.setToFun_add_left' 10 qb1$xe2#L#K#J#I#H#G#F#E#D#A#7#2#1#4#0(F/H$xe2#L#K#J#I#H#G#F#E\
#D#C#9#2#1#6#0(F/5$xe2#L#K#J#I#H#G#F#E#D#B#8#2#1#5#0(F/0$YV#J.xK.XL.hT.cL.nT!cc1!ic1(8/r1!wd1/o5$\
Yz1#L#K#J#I#H#G#F#E#D#A#7#2#4#0(E/9$Yz1#L#K#J#I#H#G#F#E#D#C#9#2#6#0(E/4$Yz1#L#K#J#I#H#G#F#E#D#B#8\
#2#5#0(E/0$YV#J.xK.XL.~e1.cL.~e1!Wk1!bk1(8/X1$jz8#J.uK(2/
MeasureTheory.setToFun_add_left'' 2 aZ1$vr2/s5$nv5$d2.wW1.hc1.ab1$sq8#W1$d2#P.hc1.yc1$de8$d2$d2.h\
c1.oe1(4(6.hb1(6/
MeasureTheory.setToFun_congr_left' 5 ZV$xe2#I#H#G#F#E#D#C#B#A#9#7#2#1#5#0(F/5$xe2#I#H#G#F#E#D#C#B\
#A#8#6#2#1#4#0(F/o1!pW1/n5$Yz1#I#H#G#F#E#D#C#B#A#9#7#2#5#0(E/4$Yz1#I#H#G#F#E#D#C#B#A#8#6#2#4#0(E/
MeasureTheory.setToFun_congr_measure 2 sO$Yz1#N#M#L#K#J#I#H#G#F#E#D#2#4#1(E/W2$jL#L.cG.YH$Yz1#N#M\
#L#K#J#I#H#G#B#E#C#2#3;tP4(E(4/
MeasureTheory.setToFun_congr_measure_of_add_right 1 dI$yq8#G#9#8#8#4!rH(6/
MeasureTheory.setToFun_congr_measure_of_integrable 5 XZ1!WZ1/0!XZ1/_6$jL#O.vZ1.nb1!wf1(4/u7$YV#Q.\
mj1.pj1.zk1.rj1.~k1#1#0(8/bJ!wa2/
MeasureTheory.setToFun_congr_smul_measure 3 tS!kS/7$jL#G.zL.uM!uS(4/e2$k2$i7$d2.cU.q3(3$i7$d2#5._\
A(3$ox5#5(1#0(4/
MeasureTheory.setToFun_finsetSum 2 uJ$gX2.e9.p9.e8$au4#F.i9#3.k9#2#1(6(4/1$Xu8#F#E#D#C#B#A#9#8#7#\
7$xA$iW5#F#8(2#7(2#6#6$Xb7$I#F(1$gz6$0$0$g1$g1,o1H#F.u6.X8#E$zzA#E$y_9#E$to5#E$fd5#E#B(2(2(2(2,n8\
H$eg9$0#F$z6.r6#C(5$fg9$0#E$z6$fd5#E#B(2#A(5(D|#6(2#5#5$_6$0#5(2#4.e8.p9!uJ(L/
MeasureTheory.setToFun_finsetSum' 2 sQ#2/nF$au4#K.iK#8.oK#3#6(6/
MeasureTheory.setToFun_measure_zero 2 ZA$k2$K.x8.~6.~8(3$K.r6#5.p9(3$dfB#D#6#5(3#0(4/a5!XF/
MeasureTheory.setToFun_neg 2 nX1!gX1/i3$Y1.Ya1._Z1$XH.Xa1.zZ1!va1(3#0(4/
MeasureTheory.setToFun_nonneg 2 wW1$Yu8#K#H#G#F#D#C#9#J#I#7#6#3#1#5#0(F/j5$Zu8#K#H#G#F#D#C#9#J#I#\
7#6#3#5#0(E/
MeasureTheory.setToFun_simpleFunc 2 z9$cW5#E#D#7#6#B.r8#0(7/lb1$ag7#H#G.fk1.aK.yj1$cq8#H#G#A#E.W9\
#9#4#2(8(6/
MeasureTheory.setToFun_smul 5 jp1!cp1/c9#6/5!qy1/5!wy1/a7$Y1.iX2.mX2$XH.hX2.lX2!Wa2(3#1(4/
MeasureTheory.setToFun_smul_left 8 iB$iY2#C#9#8(3/W6$iY2#B#8#7(3/ZX1$xe2#F#E#D#C#B#A#9#8#7.aW1.eW\
1#2#1!wY1#0(F/9$xe2#F#E#D#C#B#A#9#8#7#6#5#2#1#4#0(F/m1!Zq1/Y5$Yz1#F#E#D#C#B#A#9#8#7.aW1.eW1#2!wY1\
#0(E/6$Yz1#F#E#D#C#B#A#9#8#7#6#5#2#4#0(E/P$kz8$0#D$g1.aL.kL#3(6/
MeasureTheory.setToFun_top_smul_measure 3 YG$p4.rF$ir3(2/W2$gn3$d2.q8.lA.ZD#0(5/F!iI/
MeasureTheory.setToFun_zero 1 kW1!dW1/
MeasureTheory.sfinite_sum_of_countable 1 gC!fC/
MeasureTheory.stronglyMeasurable_const' 1 gD$dl3,r2F,r2F$S^.b1#3.X2!fD(6/
MeasureTheory.sum.sigmaFinite 4 jA!iA/b1$sp1#B#A.f9.tA!oB.r9!gB(7/X2$WD$1$t9$1$YD(2(2/x2!eG/
MeasureTheory.sum_restrict_disjointed_spanningSets 1 t7!m7/
MeasureTheory.tendsto_integral_approxOn_of_measurable 1 kW1$Ys8#J#I#H#G#F#E#D.t9#1#0(1(9/
MeasureTheory.tendsto_integral_approxOn_of_measurable_of_range_subset._proof_1 1 q5$du8#3#2#1#0(4/
MeasureTheory.tendsto_lintegral_filter_of_dominated_convergence' 5 m6!l6/g2$WD$1$t9$1$YD(2(2/4!~8\
/f9!fI/l3$Y1.ZL.dL!rL#7(4/
MeasureTheory.tendsto_lintegral_norm_of_dominated_convergence 9 b6$WD$1$t9$1$YD(2(2/k1$ip1$1$W4$1\
$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/eI$WM.uM.dO.tN!yP$iZ7.oN.rN(2(5/P$WM.uM.tN.cN!zP!sQ(5/x1\
!iS/o6$x1.sX1.lY1!WZ1#0(4/_5!Wf1/X6!cl1/3$_p4.k9.xd1.~e1!gl1(4/
MeasureTheory.tendsto_lintegral_of_dominated_convergence 1 q7$WD$1$t9$1$YD(2(2/
MeasureTheory.tendsto_lintegral_of_dominated_convergence' 2 X7$w~1$1.v6.X5.s5#0(5/~I$w~1$1.v6.bP.\
jP#1(5/
MeasureTheory.tendsto_setToFun_approxOn_of_measurable_of_range_subset._proof_1 1 q5$gs8#3#2#1#0(4/
MeasureTheory.tendsto_setToFun_filter_of_dominated_convergence 5 xE!wE/r2$WD$1$t9$1$YD(2(2/4!rH/m\
A!cS/j8$Y1._Z1.Ya1!ma1#6(4/
MeasureTheory.tendsto_setToFun_of_L1 6 Wk1!~j1/G$Zw3#N#M#G#F.wQ.ri1(6/1$Zw3#N#M#G#F.wQ.ui1(6/o9$y\
s8#O#N#H.zT#G.zU.pm1.qi1(8/Wg1$cY6.yx2._x2#3.qx2.Xy2.xy2(6/YI$cY6.fm3.hm3#0.cm3.mm3.gn3(6/
MeasureTheory.tendsto_setToFun_of_dominated_convergence 7 aD$WD$1$t9$1$YD(2(2/k1$ip1$1$W4$1$dg1$1\
$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/er1$gfB#P.ut1.zW2(3/8&_2.xd1.hn1.xe1!ap1!aa2(5/9$Y1.~V.nX1!gY1\
!ka2(4/YA$Yz2.th2.th2$S^,dg2F#5#4#3(6/u5$tc4#L#L,nm2H^.Zb2.mb2.Wf2!gq2(6/
MeasureTheory.tsum_meas_le_meas_iUnion_of_disjoint₀ 2 ~6!_6/v5$hiA#7#6,m7F#3(4/
MeasureTheory.union_ae_eq_left_iff_ae_subset 2 y8$Y1.w6.t4!w7!x8(4/C$ur4#5.m3#2.f3!y8!d9(6/
MeasureTheory.weightedSMul_smul 1 t9!k9/
MeasureTheory.weightedSMul_smul_measure 2 Y8$iY2#6#5#4(3/dB!fJ/
MeasureTheory.weightedSMul_union' 3 kF$YV#B.fA.jA.uD.mA.yD!fF!jF(8/q3!wI/2!bJ/
MeasureTheory.withDensity_apply_eq_zero' 8 Y6#1/eJ!gP/w1$x1.qP.~O!gQ!bR(4/3$x1$F$d2$dF.c6.e6.g6.j\
6.ZN.u6(6.t1(3.b7$cr8#8#7#6.X7.u6!eO(6$c6$sr4#8.sW1.aN(3$F$d2$dF.c6.e6.g6.j6.ZN$dD#8#8$R$F$d2#6#0\
(1,t1H(3(1^(2(6.t1(3$cb4#8.c6.j6!oL.ZN.sW1(6!dR(4(4/_3$pq5#A#2.fT#3$k2.wT.jU$wo2#A#2.eT(3#0(4(5/Z\
D!ii1/d1$ap1$d2.rh1.vh1.t1#0(5/u6!jq1/
Membership.mem.hcongr_5 1 c6$Wz2#E#E$S^.y5#2#1!b6(6/
Metric.ball_eq_empty 2 n2$gz5#3.I(2/k2$cB.y2.f1.y2&_q2#1#0(2^.f1&Yw7#1#0(2^(4/
Metric.ball_subset_ball' 2 d5$wm1$0$t_1(2/D&yu2#4.m2#3.i2._2#2!e3!o5(8/
Metric.ball_zero 1 e2$Y1.W1.d1!_1!d2(4/
Metric.closedBall_eq_empty 2 n2$gz5#3.I(2/k2$cB.y2.f1.y2&oX6#1#0(2^.f1&pX6#1#0(2^(4/
Metric.closedBall_subset_ball' 1 i4&e3#4.q2#3.m2.Y3#2!i3!f4(8/
Metric.closedBall_subset_closedBall' 1 X4&fq5#4.k2#3.g2.t2#2!X3!_3(8/
Metric.continuousAt_iff 1 _5!t5/
Metric.continuous_infEDist 1 _1$vr2/
Metric.edist_le_infEDist_add_ediam 2 W9$yL$d2.m7.W4$fH.c7!g8!~8.q3(8/0$WM.j7.n7.X4!w7!W9(5/
Metric.exists_ball_subset_ball 2 w6$cB.y3.~3.y3&~y1#2,r2H#0(3^.~3&kD,r2H#2#0(3^(4/c2&Wz1.r2#1(2/
Metric.iUnion_inter_closedBall_nat 1 z3!s3/
Metric.infEDist_closure 1 k8$rY7.o3$Y1$i7$d2.o3.Z3(3$i7$g3#2.Y2(3$bX2#2(1!j8(4(2/
Metric.infEDist_eq_top_iff 2 x4$nT.u2.x2!e4$_X1.m1.r1(2(4/e1$ZR.k1.s1$iX5#4#3#2#1#0(5$qp5#4#2#0(3\
(4/
Metric.infEDist_lt_iff 1 X8$i3.i4.Z2!v7(3/
Metric.inseparable_iff 2 ~4$k2.h3$r1.g3._1(2$jb2._1.g3(2!u4(4/1$i5.J._1.g1!X3!W5(5/
Metric.inseparable_iff_nndist 2 h5!a5/1$i5.J.f2.g1!l3!i5(5/
Metric.isBounded_closedBall 1 q5$jg2.g4.m4.p4!w4!p5(5/
Metric.isBounded_iff 2 y9!x9/0$i5.G.o2.z1!f4!y9(5/
Metric.isBounded_image_iff 1 t7$i3.k2.h3!l7(3/
Metric.isBounded_range_of_tendsto_cofinite_uniformity 1 ~B&8/
Metric.isCompact_iff_isClosed_bounded 1 y2$~a8#4.q1$fyA#4.q1$cY7#4.q2(2(3#3#0(5/
Metric.isOpen_eball 3 e8$k2._5.X6!k6!a8(4/q7$x1$V$d2.i5.cA.dC(4$V$d2.i5$M$d2$d2$d2.aC.cA.~A(6#4(4\
$piC$d2.cA#4.~A$cu1.XC$tX3$sX3(8!uF(4/2$k2.b9.i9!t9!~F(4/
Metric.isOpen_iff 1 p5$i3.J.c2!h5(3/
Metric.mem_ball' 1 z3!s3/
Metric.mem_ball_self 2 a3&un4#1.m1#0!W3(4/0$Y1.d1.o1!g2!a3(4/
Metric.mem_closedBall_self 2 a3&W7#1.m1#0!W3(4/0$Y1.d1.o1!g2!a3(4/
Metric.mem_closure_iff 1 u7$x1$F$S.d2.y2(3.p3$eV.d2.y2(2!m7(4/
Metric.mem_closure_iff_infDist_zero 1 v4$q6.p3$iX5#4#3#2#1#0(5(2/
Metric.mem_closure_range_iff 1 W6$i3.Z1.g2!u5(3/
Metric.mem_thickening_iff 2 d5!W5/t4$i3.t6.k6!t9(3/
Metric.uniformity_basis_dist_inv_nat_succ 1 a5&vu1$G$0$P.c3(3$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0\
.p3(2(3$G$0$t4$0$l5$0$m5$0$d6$0.Y2(2(2(2(2.c3(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0.p3(2(3.c3(4$p5\
$0.Y2$e1.X3.c3(5&vB.a3$cA$0$g1$e1$v5#1(5(2(4(2/
Metric.uniformity_eq_comap_nhds_zero 1 nB$rh3$S.t4.cA$xa2$S.t4(2$xa2$S.cA(2(5/
MetricSpace.replaceTopology_eq 1 W3&dn9#3.q1(2/
Module.Basis.baseChange._proof_1 1 i1$tu8#4#2#3#1#0(5/
Module.Basis.baseChange_apply 4 u9.pG/jq1$fW7.hv1.uA.dr1.wv1.ox1.ez1!Z_1.~j1(8/~6$ru8#8#A#9.q5#6#\
5#1#0(8/C$p4.d6!hb2(2/
Module.Basis.baseChange_repr_tmul 7 rU.eH/yI$lo4.u4.e3.Y5.t5.h6.xa1!ln1.t6(8/y9._h1/q3._h1/7$rg8#\
6#6.uK.vF#5#5.ZL.hG.WM.gH.j2.j2!o2!o2.fO(F/X2$lo4.YT.e3.bT.wT.aa1.dq1!hX2.t6(8/4$dW7.u1#A.x1.W2.u\
6.pQ!mX2#0(8/
Module.Basis.coe_singleton 1 r4!i4/
Module.Basis.constr._proof_1 2 yU!xU/y1$iqC#9#C.gN.oW1.rH(5/
Module.Basis.constr._proof_2 1 we1!ve1/
Module.Basis.constr_apply 1 _O$r3.WN$rv8#D#G#B#F#7.sM(6(2/
Module.Basis.constr_basis 2 nK!eK/N!YL/
Module.Basis.constr_range 1 zO.p4/
Module.Basis.det._proof_1 5 hD$mt2#7#7#C#A.Z2.c2#8#4#3#2#6.Z3(C/f3$tk6.j7#A.w6.~2.WE.l8$qdA.j7#C#\
C.t3.t3.h6.h6!m6!m6#A.w6.c2.W7#8.i7$eg8#C#C#A.w6.t3.t3.c2.W7#8.i7.h6.h6!m6!m6(E!lG(H.v8#1#0(A/W1$\
mt2#7#7#C#A.Z2.c2#8#4#3#2#6#1(C/5$mt2#7#7#C#A.Z2.c2#8#4#3#2#6#0(C/8&gq5#C#B$sm8#7#6#5#C#B$bo8#7#7\
#C#6.v4#2$xj2.nA.nA.nA$pp2.nA$Yw2#7.v5#7,n4H^(3(2.y8.X9(6(7(6._8.Z9.a4.W4.c3!aH!zH!tH!vG(C/
Module.Basis.det._proof_2 2 pE$mt2#7#7#C#A.Y2.b2#8#4#3#2#6.Y4(C/g3$mt2#7#7#C#A.Y2.b2#8#4#3#2#6#0(\
C/
Module.Basis.equivFunL._proof_1 1 nH$eh8#2#B#9#1.j6.sA.W7#7#6$oe8#9#6$uj6#9#8(2#5(4#4.mH(C/
Module.Basis.equivFun_symm_apply 2 bJ$p4.iH!zI(2/l1!jJ/
Module.Basis.equiv_apply 1 nI$eW7.gC.g7.a8.vC.tD.iH!kI.lE(8/
Module.Basis.ext 1 YS$hrA#F#9#E#6#D#8#C#5#B#4#7(B/
Module.Basis.injective 2 t5$re7.q2.e1#5.h3.b4(5/~1$mw7#7.e1#5.c4.c5!t5$Zu7#7#6.d1,a5F;o7E(5(7/
Module.Basis.injective_constr_of_linearIndependent 3 ~M$Xy7#I#E#4(3/3$go4.rH.t9.uH.bI.jL.kI!WN.zC\
(8/B$go4.rH.t9.uH.bI.jL.kI!WN.~C(8/
Module.Basis.isTorsionFree 2 z4$qe7.Y3#4.c1.X4.h4(5/rA$p4.oA!hF(2/
Module.Basis.is_basis_iff_det 4 cd1$zm8#8#7#7#6#D#C.mC.iJ!ad1(9/0$cO#D#D$S^.qA.nC.jJ!cd1(6/nb1!oi\
2/2!xi2/
Module.Basis.linearIndependent 1 yD!rD/
Module.Basis.map_addHaar 3 qA!pA/fX1#0/H$Y1.y9.ZC!rE!li1(4/
Module.Basis.mem_span_iff_repr_mem 1 Xv1$oX5#K#J#I.Xj1.aj1#9.fk1#3(8/
Module.Basis.mem_span_repr_support 1 eH$Y1._E.zE$cJ.rD.zE$yt7#7#6#6#4.~3.h4.u5(7(3!wG(4/
Module.Basis.mkFinCons._proof_1 1 vD$h7.r1.bB#1!oD(4/
Module.Basis.mk_apply 1 x8!o8/
Module.Basis.mk_eq_rank 1 t5$xq4$jl4._2.p1$lv6#3#7.w2!l5(4(4/
Module.Basis.mk_eq_rank'' 4 fH$vd1#8$l_6.hF.bF.kF.rF.zF#0(6.lG!YH(4/H$k2.c6.q7!e8!wH(4/X2$fg4.l2(\
1/4$ov6.m1.nI.t3!YJ!XK(5/
Module.Basis.nonempty_fintype_index_of_rank_lt_aleph0 1 j6$Y1.z4.w5!e6#0(4/
Module.Basis.norm_extends 6 Z7!z6/kD$dX3.aC#8.rE.vE.fI.mJ!lK#1(8/h3$wV.kE.kE,WMH^$x8.kE$q~5#7#6#0\
(3(2(3/_2&lS$W9#D$rq1#D.nQ(2$Y3#D%0$u3#D$iM#D$kJ#D$lJ#D$rL#D$~_1#D.nQ(2(2(2(2(2(2(3(3.hM.jM!oQ!aP\
$kn3#D.nQ#2(3(6/a1&mS.hM.jM!nR(3/f2&y6.jT.y5!dU(3/
Module.Basis.norm_mul_le_const_mul_norm 10 gB&wH$W9#C,tRC.rA(3.p5!fB.yA(4/zF&vB.rL#0(2/b~1$dX3.wT\
#C.zW1.XX1.zj1.by1!hw2#1(8/b2&iu7#H#F.kZ1.hp1.nr1$gS,hv1F#C.zW1,lv1F$tp7#C,hv1F.uX1.vM.ay1(5#1(6.\
zx1.~j1.hf1!ar1!es1!tw2!ft1!fy2!kw2(F/~I$uc1#M#K.Yh3.ci3(4/Z4$uc1#M#K.zg3.Xh3(4/Y3&ZZ4.ri3.xl3.ti\
3.vl3!ws3!os3!ls3.us3(8/D&qD.vl3.xl3.dt3.us3(4/4&ku7.pi3$W9#M$nd5#M#K(2.zg3(3$W9#M$nd5#M#K(2.Xh3(\
3.ri3.ti3._i3.yi3!ht3!xs3!Zs3!ft3!up3(C/y5&ju7.g~2.j~2$_t4#D$0.iu3.xZ1.kv3(5.c~2.oa3.da3!dz3!kw3!\
dw3!rt3(A/
Module.Basis.norm_smul 2 ja1$uc1#D#B#2.lW1(4/9$js7$0#7$ya1.aA.aA!dT!fA.dE.cN!sa1(A/
Module.Basis.ofIsLocalizedModule_apply 1 mH!fH/
Module.Basis.ofIsLocalizedModule_repr_apply 5 rf2$na2#L#K.jJ.wN.mc2(5/B!Wg2/1!Xg2/2!bg2/2!dg2/
Module.Basis.parallelepiped._proof_6 4 fJ$p4$V$0$l2$0$W4$0$e1(2(2.wD.WE(4$hn2(2/y5$qgA.v9#5.wM.gN\
#0(5/pH$dt1.qN.qN,qNH^._J.hT.aN!vg1(6/1$cO.qN.qN$S^.qJ.iT.bN!xg1(6/
Module.Basis.reindexRange_self 2 _C$pu8#A#9#8#7#6#5#4#1(8/w3!mG/
Module.Basis.repr_algebraMap 1 rN;dNF/
Module.Basis.repr_reindex 1 rE$p4.WD!jE(2/
Module.Basis.repr_support_subset_of_mem_span 2 sZ1$jeB#E#D#D#B.wT.aU#7#4(8/1!tZ1/
Module.Basis.repr_symm_apply 2 aF$ok6.Z3.i2#5.w3$qt7#7#6$bx1#6$r~2#6$oq2#6$lu2#6.y1(2(2(2(2(3,_FE\
$rdA.Z3#6#6#4#4.z1.z1!Y2!Y2.i2#5.r2#3.X3#2.w3!XF(H(7/c4!aJ/
Module.Basis.repr_symm_single 1 qK!pJ/
Module.Basis.restrictScalars_apply 2 ZE$oX5#F#E#D.j8.q8#4.n9#0(8/c1!XF/
Module.Basis.restrictScalars_repr_apply 1 vn1$qaA#G#E.WO.Xc1.un1(5/
Module.Basis.singleton._proof_1 1 X5!u4/
Module.Basis.singleton._proof_3 1 c3!z2/
Module.Basis.singleton._proof_4 1 v3!m3/
Module.Basis.singleton_apply 1 r6$k2.y5.Z6!l6$rq4#3.Z2(2(4/
Module.Basis.span._proof_2 2 rP.YC/jF$Y1$kr3.ja1#9#3(3.ua1!hb1!Yf1(4/
Module.Basis.sum_equivFun 1 kD!dD/
Module.Basis.sum_repr_mul_repr 6 gU!bU/v4$pk6.rA#9.k9.gB,oCF$rt7#B#A,oa1F(3$sdA.rA#A#A.t1.t1._9._\
9!YA!YA#9.k9#7.gA#6.qA.gB!XZ1(H(7/6$io4.k9#B.n9.r9.wE.yU!eZ1#0(8/rB$io4.k9#B.n9.r9.yU.Zb1!_k1#0(8\
/yF!u_1/0!__1/
Module.Basis.sum_toMatrix_smul_self 2 yE$uu8#C#B#A#9#8#7#6#5#4#1#3(B/X2!rG/
Module.Basis.tensorProduct._proof_1 1 h4$su8#5#4#3#2#1#0(6/
Module.Basis.tensorProduct._proof_4 1 k3$bWC#5#4#4#3#2.X1.W2#1#0.u2!i3(B/
Module.Basis.tensorProduct._proof_5 1 i1$us6#4#3#2#1#0(5/
Module.Basis.toLin_toMatrix 2 cS!~R/0!cS/
Module.Basis.toMatrix_map_vecMul 1 mJ!dJ/
Module.Basis.toMatrix_self 3 zA$aW7.y3#9.~3.a4.k7.XA!wA#1(8/q1$km3#8.p9._7.s9.X8.l8.s8!sB(8/9!pC/
Module.Basis.toOrthonormalBasis._proof_1 7 tf1$mt9#D#B#C.WS#9#E#8.jT#6.lS#1(B/C&m_6#B#A.lE.uL$hu3\
#B#9.xE$mS#C#9.ZF.dF#C$_j2#C#A#A$qp2#C#A$rn2#C#A.fG$Wj2#C#A.dG$~i2#C#A,nc1F.cG,~g2F(5(4(4(3$no2,~\
HH,qBH#2#0(4$vi2.WJ#D.ZJ.gJ#6#0(6(6^(5$mS#C#9.ZF.dF#C$_j2#C#A#A$qp2#C#A$rn2#C#A.fG$Wj2#C#A.dG$~i2\
#C#A,nc1F.cG,~g2F(5(4(4(3$no2,~HH,qBH#1#0(4$vi2.WJ#D.ZJ.gJ#6#0(6(6^(5(5$lZ1#C#B.uA.dF#C$hu3#C#A,x\
EH$mS#D#A,ZFH,dFH#D$_j2#D#B#B$qp2#D#B$rn2#D#B,fGH$Wj2#D#B,dGH$~i2#D#B.nc1,cGH.~g2(5(4(4(3$no2,~HI\
,qBI#3#0(4$vi2,WJH#E,ZJH,gJH#7#0(6(6^(5$_j2#C#A#A$qp2#C#A$rn2#C#A.fG$Wj2#C#A.dG$~i2#C#A,nc1F.cG,~\
g2F(5(4(4(3$no2,~HH,qBH#1#0(4$vi2.WJ#D.ZJ.gJ#6#0(6(6(5^(5!vP!mX1!yf1(9/fK$nX6#A#A#C^,ew1F#5#4#3(6\
/k6$awB#A#A#C^,xW2F#5#4#3(6/o9!hk2/t1!Zm2/6&n_6#C#B.no1$hu3#C#A.bQ$mS#D#A.eH.zN#D$_j2#D#B#B$qp2#D\
#B$rn2#D#B,fGH$Wj2#D#B,dGH$~i2#D#B.nc1,cGH.~g2(5(4(4(3$no2,~HH,qKH#3#0(4$vi2,WJH#E,ZJH,gJH#7#0(6(\
6^(5$mS#D#A.eH.zN#D$_j2#D#B#B$qp2#D#B$rn2#D#B,fGH$Wj2#D#B,dGH$~i2#D#B.nc1,cGH.~g2(5(4(4(3$no2,~HH\
,qKH#2#0(4$vi2,WJH#E,ZJH,gJH#7#0(6(6^(5(5._n1.Xo1#0!u~1!hm2(9/
Module.Basis.unique._proof_2 1 y3!t3/
Module.Dual.extendRCLike._proof_2 3 jK$~W4$0#8.i9.m9.qA.fB.iB(7/_1$~W4$0#8.i9.m9.qA.aD.fD(7/V&qc9\
#8#7.sE.pF.nD.tD.vB.yE.pD.vD!YH!jK!kM(D/
Module.Dual.extendRCLike._proof_3 2 WG$Yi8$0#7$0$g1.a6.r6#5.w6#2#1#0(B/e1$h~9#9#8#1.l9(4/
Module.Dual.extendRCLike._proof_4 2 ZN$m_4#9.ZB#7.iB#4.sB.mE#0(8/k1&nz9#9#8.xG.sB.qD.~G.mE.qE!sJ!\
hN(A/
Module.Dual.extendRCLike._proof_6 12 cP&cj1#9#8.f7.X9#1(5/O&bj1#9#8.f7.X9.q6!cP(6/u3$yqA$0$0#6$0$\
g1$g1.oA.Z6#4.e6.l6(B/2$Zj8$0$0#6$0$g1$g1.oA.Z6#4.e6.l6#2(C/p1$m~9#8#7(2/V&aj1#8#7.xA.XY1.tV#0(6/\
C&Zj1#8#7$eH.ZU$0.vY1.fU.kV.rG(6.dE.xA.tV.XY1.fa1!lV!yT!lW1!uR(C/x9&uP$ui2.WD#6.ZD.jD#2$il2#6$ioA\
#6.p9(2#1(3(6.sV.ea1!tg1!ig1(5/j4$j~9#8#7.sV(3/1&fj1#8#7$eH.ZU$0.vY1.fU.kV$w2$0$co2$0$eD$0$W5(2(2\
.sV(3(6.zY1.fa1.xA!cl1!vg1(8/k3&ej1#8#7.xA.XY1#0(5/g1&dj1#8#7.xA.XY1.fa1.tV!to1!el1(8/
Module.Dual.extendRCLike._proof_8 1 dY1$kR#B.pH.xK.iL.uI(5/
Module.Dual.norm_extendRCLike_apply_sq 2 sJ$kg3#8#7.x8.Z9(4/q6$kv3#8#6#8.i7.l7.X8#3.c8.u8.zB#0(B/
Module.Dual.norm_extendRCLike_le_seminorm 3 fY1&g5.qQ.dI.~J!YY1(4/0&zu2.dI.ZS.aS.cR.YU.~J!xS!aT!o\
T!XT!fY1(B/p5&_u2.vX1.gW1#0(3/
Module.Dual.re_extendRCLike_apply 2 WJ&ha1.fH.hH.bE!yI(4/g1&la3.WF.mA.YF.fH.hH.oH.qH.fE.bE!vG!zH!\
rJ!rF!WJ(E/
Module.End.isUnit_apply_inv_apply_of_isUnit 2 a5$xq3.l1#6.o1.b2.a3.q4!X5#0(8/8!a5/
Module.End.isUnit_inv_apply_apply_of_isUnit 2 a5$xq3.m1#6.p1.c2.b3.q4!X5#0(8/8!a5/
Module.Finite.base_change 3 nE$qxA#A#7#9#8.m5#4.t5#3(8/gT$hwA#E#D#D#C#B#A#9.oM.vM.kU!xh1#8#7(D/mJ\
!i~1/
Module.Finite.exists_fin' 2 vG#0/0$x1.iE.jD!mF!vG(4/
Module.Finite.iff_addGroup_fg 2 d3$wk6#2.W1!c3(3/E$yk6#2.W1#0(3/
Module.Finite.of_basis 1 v8!m8/
Module.Finite.of_restrictScalars_finite 3 sA$zu8#A#8#7#5#4#0(6/x9$Y1.e4.f6!v6!nK(4/0$~u8#9#8#6#5#\
3!oK(6/
Module.Finite.of_surjective 3 tA$yu8#D#C#B#A#9#2(6/vD$Y1.~3.~5!l6!mO(4/0$_u8#8#7#6#5#4!nO(6/
Module.Finite.trans 2 ZM!yL/2!bM/
Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le 1 tI$x1.aI.ZG!pI#0(4/
Module.Free.instFaithfulSMulOfNontrivial 1 x9$pe7.a5.i1#5.u5.g9(5/
Module.IsTorsionFree.trans_faithfulSMul 1 bE$p4.bC!zD(2/
Module.Projective.of_basis 2 _W1$ou8.u2.h3#2#7#5#6#4#3#1.r3$1$ZM.cD!kE.fH#0(G/g6$wqA#7#7.u2#5#6#6\
.h3#4.r3#3.Z3(B/
Module.addCommMonoidToAddCommGroup._proof_3 1 mC&zQ.W4(1/
Module.addCommMonoidToAddCommGroup._proof_5 2 mB$fZA#6#4#1(3/a4&zQ$X1$2$u1#1(3(1/
Module.addCommMonoidToAddCommGroup._proof_6 1 eE!XE/
Module.card_fintype 1 p7$uu7#9#8.b2#3#1(5/
Module.compHom._proof_1 1 p9!g9/
Module.compHom._proof_2 1 q1$dX4.L#2#3.G.K.b1!o1(7/
Module.finite_of_finrank_pos 1 u3&_g2.d2!h3(2/
Module.finrank_eq_rank 1 q4!j4/
Module.finrank_fin_fun 1 W3&o2.h2#0.i1!s2!p2(5/
Module.finrank_fintype_fun_eq_card 1 r1$mv8#4#2#1#3#0(5/
Module.finrank_le_finrank_of_rank_le_rank 1 Z7&rc6.r3.j5$c~6$ax8$uW2$1$jb6$uW2$om4$uW2$ol4(2(2$bl\
2(4$uW2$uW2$1^$fx8$uW2$1$jb6$uW2$om4$uW2$ol4(2(2$bl2(4$Xw6.i3(6.o4!a6!W6!Y7(7/
Module.finrank_mul_finrank 2 nG&Y1.pE.Y9!gG(3/3&o_6.uD.XA.hC.Y9.t7.v8!iE!oG!fB!dD(A/
Module.finrank_of_not_finite 1 r6$gdB$nW3$fv6.u2$ll4(4/
Module.finrank_pos_iff 1 c9!b9/
Module.finrank_prod 3 mB$k2.lA.zA!XB!iB(4/t1$k2.dC.rC!vC!aD(4/M&da8$Z~6.j6$hu6.m6.s6$~v6.z7(6.W4.\
Y8.Y5.W7.n8!vD!zD!c9!fD(A/
Module.finrank_self 1 m3!a3/
Module.finrank_subsingleton 1 e6$Y1.g2$sa7$nW3.d2.i3(3$Yw6.d2(1!a4(4/
Module.finrank_zero_of_subsingleton 1 p5$Zw6/
Module.isTorsionFree_iff_algebraMap_injective 1 b6!_5/
Module.projective_lifting_property 5 yV!tV/~A$zY4#I#I#D#A#H#H#C#9#B#8.bF(B/a2$s_4#K#F#C#J#E#B#D#A\
#8#0.sd1(B/o5$~qA#I#I#G#A#H#H#F#9#E#8.bF(B/n1$r_4#K#I#C#J#H#B#G#A#7#0#1(B/
Module.punctured_nhds_neBot 4 fK$ko1.hH.hH$S^,wFF#5#4#3(6/wB$te1#F.~7#3#3.m9.YD!XS!YW1(8/_4$sB#E$\
gf1#E#E#E$op2#E$~l6#E.ea1(2(2#2$e2#E%0$f2#E$cm6#E.ea1(2(2(3(6#2$zl6#E.ea1#2(3(4/0$WwB#E#E,hW1H^.i\
B#2.bE!Zb1(6/
Module.rank_lt_aleph0 2 r7$xu8#6#5#4#3#2#0(6/a3$~hC$nW3.i1.j3$ll4.a1!f4!vA(7/
Module.rank_self 1 g4$x1.f1.Z1!Y2!f4(4/
Module.toAddMonoidEnd._proof_1 1 g8!X8/
Module.toAddMonoidEnd._proof_2 1 _C$zm6#6#6.W1#4.s9.w9#0(7/
Monoid.toOppositeMulAction._proof_1 1 p1$j1$cj1#0(1$ce1#1(1$ce1#2(1#3$am6$uC#4(1$ki1#4#3(2#2#1#0(\
5^^^^^/
MonoidHom.CompTriple.instComp_id 2 b4!z3/8!b4/
MonoidHom.apply_mnat 1 h9$h7#3.b7.s1$Yd2.f1.7.j1.p1.Z7#1!a9#0(8(4/
MonoidHom.comp._proof_1 3 u4$kw8#7#6#4#3#0(5/N$jY2#6#5#3#2#1(5/9!n5/
MonoidHom.comp._proof_2 3 l6$fw8#9#8#6#5#2#1#0(7/P$vk2#8#7#5#4#3.f4.i4(7/8$r3.X3!g7(2/
MonoidHom.coprod_comp_inl 1 n8$mw8#7#6.c6.m3#1(5/
MonoidHom.coprod_comp_inr 1 u8$lw8#8#6.b6.l3#2(5/
MonoidHom.eqLocusM._proof_1 2 l6$gY5#9#8#7#6#5#3#2(7/L$gY5#9#8#7#6#4#3#2(7/
MonoidHom.eqLocusM._proof_2 2 f6$sB#4.i3.k4!Y6(4/1$k2.s2.j3!W4!g6(4/
MonoidHom.fst._proof_1 1 g1$j1$q4$hb1#1(1$mY2#1(1$bn6$uC#3(1$jH#2(1$Xb1#3#1(2$qW2#2#0(2(4^^^^/
MonoidHom.fst._proof_2 1 q1$j1$q4$hb1#1(1$mY2#1(1$pB#3#2(2$pB#4#3(2$cn6$uC#5(1$jH#4(1$Xb1#5#3(2$q\
W2#4#2(2#1#0(6^^^^^^/
MonoidHom.instFunLike._proof_1 1 t4$wr9#6#5.Y1.c1.p4.r4#0(7/
MonoidHom.isOfFinOrder 1 ZG!yF/
MonoidHom.map_finprod_plift 1 lE!eE/
MonoidHom.map_isConj 2 bC!_B/2$k2.y6.f8!w8!dC(4/
MonoidHom.map_neg 2 e8$qb3#6#5.q1.v1#1.e4#0(7/t2!vA/
MonoidHom.map_neg_one 3 p7$fY5#5#4.s5#2#0.x3.b4(7/o3$iw8#5#4.Z2.e2#0(5/6!cB/
MonoidHom.mk'._proof_1 2 _4!z4/a3$h7#4.n3.l2!y7(4/
MonoidHom.mrange._proof_1 1 j1$q4$j1$YA$yv7#0#2#1(3#1$vn6#4#3#2#1#0(5^^^^^/
MonoidHom.mul._proof_1 3 f5$jY2#5#4.X2.u1#1(5/2$jY2#5#4.X2.u1#0(5/F!p5/
MonoidHom.mul._proof_2 1 dB$bf6#6.v9.a3.f3.c3.h3(6/
MonoidHom.snd._proof_1 1 g1$q4$j1$mY2#1(1$hb1#1(1$xn6$jH#3(1$uC#2(1$qW2#3#1(2$Xb1#2#0(2(4^^^^/
MonoidHom.snd._proof_2 1 q1$j1$q4$hb1#1(1$mY2#1(1$pB#3#2(2$pB#4#3(2$yn6$uC#5(1$jH#4(1$Xb1#5#3(2$q\
W2#4#2(2#1#0(6^^^^^^/
MonoidHom.toHomUnits._proof_3 2 l3$tw8#5#4#3#2#1#0(6/7$uw8#5#4#3#2#1#0(6/
MonoidHom.toOpposite._proof_1 1 l6$vk2#7#6.e2.h2#3#1#0(7/
MonoidWithZeroHom.ValueGroup₀.embedding_strictMono 1 uD!tD/
MonoidWithZeroHom.ValueGroup₀.instLinearOrderedCommGroupWithZero._proof_1 3 aN$eoA.~E#A.eI.nE.tH;\
zME#1#0(8/_1$lY5.g9#8.aC.ZB.sC#4#2(7/2$lY5.g9#8.aC.ZB.sC#4#1(7/
MonoidWithZeroHom.ValueGroup₀.restrict₀._proof_1 2 XD$p4.u2!vC(2/8!YD/
MonoidWithZeroHom.ValueGroup₀.restrict₀._proof_3 3 aI$dqC#3.v2.cC!hE(4/G$gs5.v8.XA.uA(3/Y3!fK/
MonoidWithZeroHom.ValueGroup₀.restrict₀._proof_5 11 xG$mY5#7#6._5.k3#3#2#1(7/2$rd6#6.l3.yD.aE!yG(\
5/6$eg4#6.l3.yD.aE!yG(5/ci1$rP#8.nW1.qo1#0.vo1(5/E#2!jz1(1/1$k2$K.ow1.Wt1$Y3.ow1%0$u3.ow1.ca2(2(3\
(3$s5$ew5.vb1.~s1(2!yz1(4/c4$ea1#7.lF.dV.iV#0(5/C#1!bY2(1/1$k2$K.x~1.qh1$Y3.x~1%0$u3.x~1.yQ(2(3(3\
$s5$ew5.fK.ph1(2!oY2(4/o4!Yd2/g2!hf2/
MonoidWithZeroHom.ValueGroup₀.restrict₀_range_eq_top 6 s9!r9/e8!sH/dG$z_A#9.zI!wW1#4(4/H#3/u3!gc1\
/C!_c1/
MonoidWithZeroHom.comp._proof_1 1 b8!_7/
MonoidWithZeroHom.comp._proof_3 2 x7$nY5#9#8#6#5#2#1#0(7/X1$gx8#8#7#5#4#3.Y5.b5(7/
MonoidWithZeroHom.funLike._proof_1 1 Y7$kw5#6#5.b1.i1._6.W7#0(7/
MonoidWithZeroHom.map_ite_one_zero 2 r8!i8/e2!tA/
MonoidWithZeroHom.ofClass 2 r4$uj3#8#7.g3.l3$eYB#8#7#9.g3.l3#4$nx8#9#8#7#6#5#4#3(7#2(8(5/A$fi5#8#\
7.w3.Y4$iY5#8#7.v3.X4$~w8#8#7#9.v3.X4#4$mx8#9#8#7#6#5#4#3(7#2(8(5(5/
MonoidWithZeroHom.valueMonoid._proof_1 2 lG$mY5#C#B.eC.sC#8#3#1(7/g3!vJ/
MonoidWithZeroHom.valueMonoid._proof_2 1 t4!k4/
MonoidWithZeroHom.valueMonoid_eq_valueGroup 2 oL!fL/~2$sB.g1$vsA.b1.f1.m5(3.q1$at5.b1.f1.m5.q1!vL\
!mO(6(4/
MonoidWithZeroHomClass.ext_rat' 1 nE!mE/
Monotone.le_leftLim 1 pM$vx8#D#C.m5.f8#7#6._8#5$k2$H#D,rID,uID._8#5(5$e5#D,YCF#5#4(4$rkB#D.f8#4#5\
(4#3(4$wtB#D.f8#4(3(A/
Monotone.leftLim_le 4 oB$p4.Z8#0(2/z2!fE/y3$ih7#D.~H#0.z7!iI(5/0$ogA#D#C#7.z7!jI(5/
Monotone.map_inf 1 u3$od6#7#5#0#1(4/
Monotone.map_inf_le 2 m3$oY5#7#6.u1.z1#3.h1#1#2!l3(9/8$oY5#7#6.u1.z1#3.h1#0#2!u3(9/
Monotone.measure_iInter 3 ZE$WD$1$t9$1$YD(2(2/d5$eX5#J#H#G.wI.tI!fJ#2(7/l2$WM.mB.vB.~B!rJ!wL(5/
Monotone.measure_iUnion 2 ~9!q9/k7$WD$1$t9$1$YD(2(2/
Monotone.mul_const' 1 a2$j1$q4$eh1#1(1$rN#2(1$ba2#2(1#3#5|$~e2#5#3$_3#5#2(2(3$qx8#5#6#2#3#1(5#7$r\
x8$uC#8(1#7$qg1#8#6(2$wt1#8#5(2#4#3#2#1#0(9^^^^^^^^^/
Monotone.of_left_le_map_sup 1 t3$iV#8.X2#1$nh6#8#6#2#1#0(5(4/
Monotone.seq_le_seq 1 Y6$au2#1#5._1#0(4/
Monotone.stieltjesFunction._proof_1 1 Zm1$ae6#T.Xl1#N#7#3#5#1(7/
MonotoneOn.csInf_eq_of_subset_of_forall_exists_le 3 eH!aH/5$h7.x6#7.x7$yp5#D#7!iH(3(4/x7$dh2#B#A#\
7#5.eP(5/
MonotoneOn.csSup_eq_of_subset_of_forall_exists_le 3 sH!lH/5$h7.x6#7.x7$yp5#D#7!wH(3(4/e9$dh2#B#A#\
7#5.YR(5/
MonotoneOn.integrableOn_isCompact 3 w9$_p8#H#G#F#4#B._5#C.c5.j5;k9E$k2$b3.w5$gD#H(1#B._5(4$K.w5#B\
._5(3$xkB#H#B(2#0(4(B/ZD$pc8#O.mM#I.pM#6(5/w2$_r9#K.mO.yO$gp8#K.yO(2(4/
MonotoneOn.intervalIntegrable 2 u8$sp2$0.I$WA#8#7(5/o1$xp8#A.i3.p3#3#2#1#8!d9(8/
MonotoneOn.tendsto_nhdsLT 1 yJ$h_5#E#D#6.pC.wJ(5/
MonotoneOn.tendsto_nhdsWithin_Ioo_left 2 ZG$h_5#F#E#7.mF.XG(5/mC$niC#N.wP#D#7#1#3!oS(7/
MulAction.mem_orbit 1 t1$q4$YA$ncA#1#0(2#1#3$ij6$jH#4(1#3$cr6#4#3#2(3#1#0(5^^^^^/
MulAction.mem_orbit_self 1 c4$j1$YA$cj1#1(1$qY5#2#1#0(3#2$jj6$uC#4(1#3$ki1#4#2(2$Wk4#4#3#2#1(4#0(\
5^^^^^/
MulAction.mem_orbit_symm 1 b4$j1$q4$nc1#1(1$uw3#2#1$cR#2$oc1#2#0(2(2(3#2#3$kj6$uC#5(1#4$cc1#5#3(2\
$kp3#5#4$cR#5$oc1#5#3(2(2#2(4#1#0(6^^^^^^/
MulAction.orbitRel._proof_3 1 z2$q4$j1$tZ3#1(1$rb3#2#1$ZX2#2$zX2#2#0(2(2(3$lj6$jH#3(1#2$cW3#3#1(2\
$bW3#3#2$ZX2#3$zX2#3#1(2(2#0(4(4^^^^/
MulAction.orbit_eq_iff 1 g8$j1$q4$nc1#1(1$uw3#2#1$cR#2$oc1#2#0(2(2(3#2#3$mj6$uC#5(1#4$cc1#5#3(2$k\
p3#5#4$cR#5$oc1#5#3(2(2#2(4#1#0(6^^^^^^/
MulAction.orbit_smul 1 d6$j1$q4$nc1#1(1$uw3#2#1$cR#2$oc1#2#0(2(2(3#3#3$oj6$uC#5(1#4$cc1#5#3(2$kp3\
#5#4$cR#5$oc1#5#3(2(2#2(4#1#0(6^^^^^^/
MulAction.orbit_smul_subset 1 Y6$j1$YA$cj1#1(1$qY5#2#1#0(3#3#3$pj6$uC#5(1#4$ki1#5#3(2$Wk4#5#4#3#2\
(4#1#0(6^^^^^^/
MulActionWithZero.compHom._proof_1 2 y9$nY5#9#A.t1.c2#3#2#1(7/L!fA/
MulActionWithZero.compHom._proof_2 1 y8!p8/
MulActionWithZero.subsingleton 1 W9$sr3#6._5.c7!v8(4/
MulAlgebraNorm.instFunLikeReal._proof_2 1 l6$~y8#6.v1.h6.j6#0(5/
MulEquiv.instEquivLike._proof_1 1 m4$er4#7#6.i4.k4#1#0(6/
MulEquiv.refl._proof_1 1 U$j1$eh1#0(1#1#2$kk6$uC#3(1$qg1#3#2(2#1#0(4^^^^/
MulEquiv.symm_map_mul 1 ~2$ny8#5#6#3#4.y2#1#0(7/
MulEquiv.trans._proof_1 3 t6$my8.t1#9#8#6#5.a2!o6#3#1#0(A/r1$ly8.W1#8#7#5#4.j1!e8#2.r3.t3(A/6!j8/
MulEquivClass.toZeroHomClass 2 h8$Wq2#5#2.r2.o3!a8(5/8!h8/
MulHom.comp._proof_1 1 b6!y5/
MulMemClass.mul_mem_add_closure 3 gA$y~2#8.z2.j6.e7$Y1$n3#8.Z6.f6$Wr2.Z6$x~2#8.z2(2(2.e7(5$i1#8.e\
7.d7(3$z~2#8.z2.e7(3!a8(4(5/w5$eaC#E#D#9#5#4(5/L$w~2#E.xD.hE.gF.iF#1#0(7/
MulMemClass.mul_right_mem_add_closure 3 cC$y~2#8.k2.f8.a9$Y1$n3#8.~7.b8$Wr2.~7$x~2#8.k2(2(2.a9(5$\
i1#8.a9.Y9(3$z~2#8.k2.a9(3!WA(4(5/m4$_c5#E#D#5#4#8(5/L$w~2#E.hE.xE.xF._F#1#0(7/
MulOpposite.instAddGroupWithOne._proof_2 1 d7$nn1#2.p1#0(3/
MulOpposite.instAddMonoidWithOne._proof_1 1 W4!~3/
MulOpposite.instAddMonoidWithOne._proof_2 1 y4$nn1#2#1#0(3/
MulOpposite.instDistrib._proof_1 1 a2$yo4#4#3.~1.X2.Z2(5/
MulOpposite.instDistrib._proof_2 1 c2$wo4#4#3.X2.Z2.b2(5/
MulOpposite.instDivInvMonoid._proof_1 1 e3$j1$mr1#0(1$ce1#1(1$ce1#2(1$uo6$uC#3(1$cr1#3#2(2#1#0(4^\
^^^/
MulOpposite.instDivInvMonoid._proof_2 1 dC$j1$mr1#0(1$1$ce1#2(1$vo6$uC#3(1$cr1#3#2(2#1#0(4^^^^/
MulOpposite.instDivInvMonoid._proof_3 1 v2$j1$mr1#0(1$ce1#1(1$wo6$uC#2(1$cr1#2#1(2#0(3^^^/
MulOpposite.instDivInvMonoid._proof_4 1 ~2$j1$mr1#0(1$1$ce1#2(1$xo6$uC#3(1$cr1#3#2(2#1#0(4^^^^/
MulOpposite.instDivInvMonoid._proof_5 1 v2$j1$mr1#0(1$1$ce1#2(1$yo6$uC#3(1$cr1#3#2(2#1#0(4^^^^/
MulOpposite.instGroup._proof_1 1 ~1$j1$nc1#0(1$ce1#1(1$oo6$uC#2(1$cc1#2#1(2#0(3^^^/
MulOpposite.instMonoid._proof_4 1 v2$j1$cj1#0(1$ce1#1(1$po6$uC#2(1$ki1#2#1(2#0(3^^^/
MulOpposite.instMonoid._proof_5 1 g3$j1$cj1#0(1$1$ce1#2(1$qo6$uC#3(1$ki1#3#2(2#1#0(4^^^^/
MulOpposite.instMulOneClass._proof_1 1 u1$j1$hb1#0(1$ce1#1(1$so6$uC#2(1$Xb1#2#1(2#0(3^^^/
MulOpposite.instMulOneClass._proof_2 1 u1$j1$hb1#0(1$ce1#1(1$to6$uC#2(1$Xb1#2#1(2#0(3^^^/
MulOpposite.instSemigroup._proof_1 1 z1$j1$fh3#0(1$ce1#1(1$ce1#2(1$ce1#3(1$ro6$uC#4(1$dW3#4#3(2#2\
#1#0(5^^^^^/
MulOpposite.op_inj 1 R$j1#0#1$zo6#2#1#0(3^^^/
MulOpposite.unop_mul 1 X1$j1$eh1#0(1$ce1#1(1$ce1#2(1$_o6$uC#3(1$qg1#3#2(2#1#0(4^^^^/
MulPosReflectLT.toMulPosStrictMono 1 v6!p6/
MulRingNorm.funLike._proof_1 1 o4$Wz8#4#3.k4.m4#0(5/
MulRingNorm.isPowMul 2 h9$Yz8.o3#8$0.n3$g1$e1.u3!f9(8/O$djC#5$0,d1E,k1E,Y2E$d7;h9D#3#2#1(A/
MulRingNorm.mulRingNormEquivAbsoluteValue._proof_3 1 k5&b7$dF$zy8#4.k3(2#4.s1$_y8#4.k3(2.a2#0(6.g\
2.d2!a5!z4(5/
MulRingNormClass.toRingNormClass 1 x3$icA#9#8#7.e2#4#3#6#0!w3(9/
MulRingSeminorm.funLike._proof_1 1 e6$a~2#4.T.a6.c6#0(5/
MulRingSeminormClass.toRingSeminormClass 1 _5$Xz8#B#A#9#7#6#5#8#3(8/
MultilinearMap.alternatization._proof_4 3 ~Y1!hY1/I!nZ1/J!zZ1/
MultilinearMap.alternatization._proof_5 4 _g1!eg1/B!fh1/b5!lm1/i1!yn1/
MultilinearMap.alternatization_apply 1 eM!mE/
MultilinearMap.compLinearMap._proof_1 1 WI$~i8#K.e6.g6#F.i6.k6.m6.o6.Z7#3#2(B/
MultilinearMap.compLinearMap._proof_2 1 vK$hi8#K.d6.f6#F.h6.j6.l6.n6.Y7#3#2(B/
MultilinearMap.domDomCongr._proof_1 4 WC$ms2#9#H#A#1#6#5#8#4.n4#0(A/Q$ms2#9#H#A#1#6#5#8#4#3#0(A/E\
$ms2#9#H#A#1#6#5#8#4#2#0(A/o4!sH/
MultilinearMap.domDomCongr._proof_2 3 bE$ms2#9#H#A#1#6#5#8#4.j5#0(A/I$ms2#9#H#A#1#6#5#8#4#2#0(A/X\
5!pJ/
MultilinearMap.instAddCommGroup._proof_1 1 Z6$fb2.r1#5$WX2.o1.r1.x3.l5$b_1.o1%0$l~1.o1.i2(2(3(5(3/
MultilinearMap.instAddCommGroup._proof_2 1 g7$fb2.r1#5$WX2.o1.r1.Y5.s6$b_1.o1%0$l~1.o1.i2(2(3(5(3/
MultilinearMap.instAddCommGroup._proof_3 1 g7$fb2.r1#5$WX2.o1.r1.Y5.s6$b_1.o1%0$l~1.o1.i2(2(3(5(3/
MultilinearMap.instAddCommGroup._proof_5 1 z7$fb2.r1#5$WX2.o1.r1.s5.f7$b_1.o1%0$l~1.o1.i2(2(3(5(3/
MultilinearMap.instAddCommGroup._proof_6 1 i5$fb2.t1#5$WX2.o1.t1.b3.u4$b_1.o1%0$l~1.o1.k2(2(3(5(3/
MultilinearMap.instAddMonoid._proof_2 1 v4$fb2.o1#5$WX2.j1.o1.l2.Z4$b_1.j1%0$l~1.j1.f2(2(3(5(3/
MultilinearMap.instAddMonoid._proof_3 1 v4$fb2.o1#5$WX2.j1.o1.l2.Z4$b_1.j1%0$l~1.j1.f2(2(3(5(3/
MultilinearMap.instAddMonoid._proof_4 1 e6$fb2.m1#5$WX2.j1.m1.Y4.q5$b_1.j1%0$l~1.j1.d2(2(3(5(3/
MultilinearMap.instNeg._proof_1 1 m8!d8/
MultilinearMap.instSMul._proof_1 1 f8!W8/
MultilinearMap.instSub._proof_2 1 wB$Yp2#C.g5.m5.s5.f7.h7(6/
MultilinearMap.instZero._proof_1 1 g2$h7#1$d3#1#1#1$h3#1$XF#1.O(2(2.R.R(6.R!Z2(4/
MultilinearMap.instZero._proof_2 1 f3$h7#4.i2.c1!Y3(4/
MultilinearMap.map_coord_zero 2 s5!j5/_B!kH/
MultilinearMap.map_piecewise_add 13 aR#5/p1#0/A!xS/w9#1/y2#0/uP$cn7#P#G#C#3(4/Z1!iZ2/i3$an7#Q#H#4\
#2#D#0(6/~1$q6.Zd2$Wx1.~c2.Yd2#1#0(4(2/4$kA.wc2!cg2(2/R#0/I#1/b3$iZA#J.im1.Zq1.Zq1.ur1.rq1!mx1!_k\
2(8/
MultilinearMap.map_piecewise_smul 3 mT#3/p1#0/A!dV/
MultilinearMap.mk'._proof_1 8 x9$cO#9#9$S^.n5#5#4#3(6/u9$Y1$eu1.~A.t3.n4(3$Q$f9.e3$eb1#C#B#4#3#2.\
s3#2(7.s3(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4,s3I#1(7#5#1(1(3||(2$_u1#C#B#7#2.s3#3.t3(7$x1$eu1.\
~A.t3.t3(3$Q$f9.e3$eb1#C#B#4#3#2.s3#2(7.s3(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4,s3I#1(7#5#1(1(3|\
|(2$_u1#C#B#4#2.s3#3.t3(7$hd2.~A.t3(2(4(4/0$Xz2.~A.~A#B^#6.t3.n4!qJ(6/W5$Y1$eu1.~A.c4.q4(3$Q$f9.e\
3$eb1#C#B#4#3#2#1#2(7#1(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4#3#1(7#5#1(1(3||(2$_u1#C#B#7#2#1#3.c\
4(7$x1$eu1.~A.c4.c4(3$Q$f9.e3$eb1#C#B#4#3#2#1#2(7#1(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4#3#1(7#5\
#1(1(3||(2$_u1#C#B#4#2#1#3.c4(7$hd2.~A.c4(2(4(4/0$Xz2.~A.~A#B^#6.c4.q4!sO(6/B$Y1$eu1.~A.f4.t4(3$Q\
$f9.e3$eb1#C#B#4#3#2#0#2(7#0(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4#2#1(7#5#1(1(3||(2$_u1#C#B#7#2#\
0#3.f4(7$x1$eu1.~A.f4.f4(3$Q$f9.e3$eb1#C#B#4#3#2#0#2(7#0(3#C$oS#D#0#3(3$f9#D#1(1$eb1#E#D#6#5#4#2#\
1(7#5#1(1(3||(2$_u1#C#B#4#2#0#3.f4(7$hd2.~A.f4(2(4(4/0$Xz2.~A.~A#B^#6.f4.t4!ZP(6/2$bM#A.Z4.d4.r4.\
g4.u4!uO!bP(8/
MultilinearMap.mk'._proof_2 6 gD$cO#9#9$S^.Y9#5#4#3(6/s9$Y1$eu1.kE.t6.a8(3$Q$f9.n5$eb1#F#E#4#3#2.\
s6#2(7.s6(3#F$oS#G#0#3(3$f9#G#1(1$eb1#H#G#6#5#4,s6I#1(7#5#1(1(3||(2$_u1#F#E#7#2.s6#3.t6(7$x1$eu1.\
kE.t6.t6(3$Q$f9.n5$eb1#F#E#4#3#2.s6#2(7.s6(3#F$oS#G#0#3(3$f9#G#1(1$eb1#H#G#6#5#4,s6I#1(7#5#1(1(3|\
|(2$_u1#F#E#4#2.s6#3.t6(7$hd2.kE.t6(2(4(4/0$Xz2.kE.kE#E^#6.t6.a8!XN(6/n3$Y1$eu1.kE.y7.d8(3$Q$f9.n\
5$eb1#F#E#4#3#2#0#2(7#0(3#F$oS#G#0#3(3$f9#G#1(1$eb1#H#G#6#5#4#2#1(7#5#1(1(3||(2$_u1#F#E#7#2#0#3.y\
7(7$x1$eu1.kE.y7.y7(3$Q$f9.n5$eb1#F#E#4#3#2#0#2(7#0(3#F$oS#G#0#3(3$f9#G#1(1$eb1#H#G#6#5#4#2#1(7#5\
#1(1(3||(2$_u1#F#E#4#2#0#3.y7(7$hd2.kE.y7(2(4(4/0$Xz2.kE.kE#E^#6.y7.d8!qQ(6/1$dt1#D#D#E^.x7.z7.e8\
!sQ(6/
MultilinearMap.mkPiAlgebra._proof_1 1 x6$kR#7.l2#1#0.l4(5/
Multiset.Nat.mem_antidiagonal 2 i4!b4/0$i5.q1.z2.h1!o3!i4(5/
Multiset.Nodup.add_iff 1 W4$i3.U.f1!u3(3/
Multiset.Nodup.disjSum 2 e5!d5/B$yvA#9#3#8#1(4/
Multiset.Nodup.mem_erase_iff 2 z4!s4/0$i5.~1.h3.d1!Z4!z4(5/
Multiset.Nodup.powersetCard 1 d1$c_8#3#1#0(3/
Multiset.Pi.cons_eta 2 k9!d9/i3!rC/
Multiset.Pi.cons_injective 3 b7#2/e1$ob7.x4.x5.c7!d8(4/b2!lA/
Multiset.Pi.cons_swap 9 ZM#6/0$wt2#M#C#F(3/s3$tt2#H.jD#E#7#4!wP(6/F#0/0$tt2#H#A#D#7!xP!hQ(6/L$tt2\
#H.xD#D#7#3!hQ(6/2$tt2#H#A#E#7!YR!wP(6/u8#3/0$wt2#L#B#E(3/
Multiset.add_sub_cancel_right 1 d5&ZK.b4.e2.c2.k3!y4!s3!u4(7/
Multiset.bind_congr 1 r4$__8#5.Y1#3.s2#1#1!x3#0(8/
Multiset.bind_hcongr 1 n6$nZ6.W3.c3.f3!X6(4/
Multiset.bind_singleton 1 m4$vd1.h1.c2.n2!f4(4/
Multiset.card_coe 1 m4&jR.w3.Q.W2.M!b4!W4!_2(7/
Multiset.card_disjSum 1 _6&dY4.f6.f1.b5.b1.h2!r6!v5!q4(8/
Multiset.card_join 1 o1&z3/
Multiset.card_of_cardBound 1 nA&hq5.j6.W7.i4.s7.k7.c5.o4!e7!o6!b9!k9!_8!gA(D/
Multiset.card_powerset 1 c5$r3.c2!_4(2/
Multiset.card_powersetCard 1 k4$p4.p1!c4(2/
Multiset.chooseX._proof_1 2 cH$wuA#I.cG$dd1#I.cG#A#9(4#7!aH(5/2;cHE/
Multiset.coeEquiv._proof_1 1 e3!d3/
Multiset.coeEquiv._proof_2 1 q3$x1.l2.j2!g3!p3(4/
Multiset.coe_count 1 j4$ohB#4#2#0(3/
Multiset.coe_fold_l 1 y4!p4/
Multiset.cons_add 1 p4!i4/
Multiset.cons_eq_cons 4 mB$WQ.W5.n5$Y1.W5.y4$xe1.~4.y4!y7(3$xA#8#7(2(4(3/e7$r3.kI#4(2/k3!WM/s3!tP/
Multiset.countP_map 5 f6&bQ.W5!Y6(2/1&~u2.~2.n2!x4!g6(4/dB&ah1.WB.eA(2/3&Wv2.vD.nE.yC.WB.eA!cF!fE\
!rH(8/2&~g2.x9.WB.b8.eA.y7#0!wA!uH(8/
Multiset.count_eq_card_filter_eq 1 i3&Y1.e1.X1!b3(3/
Multiset.count_eq_zero_of_notMem 1 g2$Y1.c1$R,y1F(1$m_8#4#3#1#2(4#0(4/
Multiset.count_filter_of_pos 1 n4$iP.W4.Y4#1(3/
Multiset.count_map_eq_count 4 bA$vzB#C.o7.k9(3/P$mY6#A.b5.d5(3/p2&2.l2.b2.j2!iD!cD(5/s3&nh7.hG.mF\
.gE.WE#0!cG!eH(7/
Multiset.count_map_eq_count' 3 v6$xa4#8#7#4.W3#3(5/Z3$o_8#7#5.W3.b3!y9(5/0&~k4.h3.c3!q4!z9(4/
Multiset.count_nsmul 1 WB&en9.n8#1.s7$Zc3#6#5#4$d3.p6.p6.p6$h3.p6$cs1#6(1(2.m8#2(6(4.p7#0!WA!v9(8/
Multiset.count_pos 1 c9$hd4#3.c1#1(3/
Multiset.count_replicate_self 2 p9$x6$1.r7.J$j_8#3#2#2#1#1$xA#3#1(2.q7.I!j9(9(4/H&lY1.r7.Y1#0.J!q\
8!aA!p9(7/
Multiset.count_sum' 1 w3&Y1.X2.h2!p3(3/
Multiset.count_tab 1 j6$uzB#7#3.q5(3/
Multiset.decidableDexistsMultiset.match_1 1 WC#7/
Multiset.decidableDforallMultiset._proof_2 1 e6#2$xB#5.v2#1(3$gm1#5.v2#1(3(2/
Multiset.decidableDforallMultiset.match_1 1 x4#0$xB#5.y3#2(3$gm1#5.y3#2(3#1(3/
Multiset.decidableEqPiMultiset._proof_2 1 k3$wJ.v1.o1$i3.v1.o1!e3(3(3/
Multiset.dedup_cons 3 v3$k2.e3.i3!p3#0(4/l1#0/M$kA.e3!y5(2/
Multiset.dedup_ext 1 Y4$i3.L.b1!w3(3/
Multiset.disjoint_left 3 u7!t7/K!i8/0$Y1.h5.m5!c6!j8(4/
Multiset.disjoint_map_map 1 hC$i3.d1.e2!ZC(3/
Multiset.dvd_gcd 2 ~6$qI.k3.k3,j6H^$xt2#5#0(2(3/f9$~cB#7._1#2#1(4/
Multiset.dvd_sum 1 f8$Y~8#9#1#5#4#0(5/
Multiset.encoderOfCardBound._proof_1 1 Z5!z1/
Multiset.encoderOfCardBound._proof_4 1 j2$r_8#4#3#2#1#0(5/
Multiset.exists_mem_of_ne_zero 1 d8$k2.a6.l6!s6$pk2#6#2#1(3(4/
Multiset.filter_attach' 4 YA#0/h2#0/Z1#0/y1!kF/
Multiset.filter_cons_of_neg 1 j3$fO.q2$YX1.n2.p2#0(3(2/
Multiset.filter_cons_of_pos 1 a3$iP.n2.p2#0(3/
Multiset.filter_eq' 1 W6!v5/
Multiset.filter_tab 1 z4.n1/
Multiset.find?._proof_1 1 X8!W8/
Multiset.find?_eq_none_iff 1 e6$~h1.Y4.Y4,s5H^$xt2#6#0(2(3/
Multiset.fold.congr_simp 2 t3#9/3#8/
Multiset.fold_add 2 X7!v6/d8!ZF/
Multiset.fold_cons'_right 1 e4!X4/
Multiset.inf_cons 1 X2$j1$cw1#0(1$iq1#1$_3#1$r2#1$d5#1#0(2(2(2(2#2$X2#3(1$v~8$vA#4(1$yv1#4#3(2$hq\
1#4$_3#4$r2#4$d5#4#3(2(2(2#2(3#1#0(5^^^^^/
Multiset.inf_zero 1 v1$j1$cw1#0(1$iq1#1$_3#1$r2#1$d5#1#0(2(2(2(2$x~8$vA#2(1$yv1#2#1(2$hq1#2$_3#2$\
r2#2$d5#2#1(2(2(2#0(3(3^^^/
Multiset.inl_mem_disjSum 3 p9$i3.e2.i1!h9(3/0$i5.~2.e2.i1!g7!p9(5/0$i5.Y1.~2.i1!Y4!q9(5/
Multiset.inr_mem_disjSum 3 p9$i3._2.i1!h9(3/0$i5.~2._2.i1!g7!p9(5/0$i5.Y1.~2.i1!Y4!q9(5/
Multiset.instCanonicallyOrderedAdd 1 W2$du6.4.7.G;n1D!y1!~1(6/
Multiset.instFintypeElemProdNatOfPredLtSndCountFst._proof_12 1 XM$j~B$1$1$V$1$o4#0,z5H(4^$1,pKH^#\
1(4/
Multiset.instIsOrderedCancelAddMonoid 2 g4$e_8#4#0#3#2#1(5/p2$z_8#4#2#1#3#0(5/
Multiset.inter_le_right 3 l7$yp2.t4.o5.s6#1.z4!k7!b7(7/p1#0/R$r3.y7#2#1(1(2/
Multiset.le_inf 1 XL$j1$cw1#0(1$iq1#1$_3#1$r2#1$d5#1#0(2(2(2(2$X2#2(1#3$w~8$vA#4(1$yv1#4#3(2$hq1#\
4$_3#4$r2#4$d5#4#3(2(2(2#2(3#1#0(5^^^^^/
Multiset.le_inter 1 tA$x1.b9.X8!z9!sA(4/
Multiset.map_eq_map 4 h8$Zv4#9#8#7#6#1#0(6/L$i3.s4.b3!v8(3/0$i5.n1.s4.b3!t5!X9(5/0$i5.n1.b3.Z1!Y9\
!d4(5/
Multiset.map_eq_map_of_bij_of_nodup 9 t8!s8/N#0/v4!YD/r1,i2E/x1#0/i1#1/b1#9#3!gJ(2/Y3$sB.~K.gM.mL\
!gN(4/X1!kO/
Multiset.map_eq_zero 2 d3$YpB#2.J(2/s1!t4/
Multiset.map_filter 1 _6$Zv4#C#B#8#7#1#0(6/
Multiset.map_hcongr 1 p6$nZ6.y2.Y3.c3!Z6(4/
Multiset.map_univ 1 x4$jL#7.b4.e4$wx7#9#7#2#5#1#0(6(4/
Multiset.map_univ_coeEmbedding 1 XG!WG/
Multiset.mem_antidiagonal 1 bJ$ca2.rC.rC.aH.xG$xA.rC.yG(2!_I(6/
Multiset.mem_disjSum 1 z6$i3.W4.q2!r6(3/
Multiset.mem_join 1 qK$g~B.~5.~5$H#6,~5H,g6H#0#5(5^#2(3/
Multiset.mem_pi 3 g8$r3.k7$k2.k7$dq4.i5#1.i4(3$XdB.i5.i4#1(3#0(4(2/mV$tt2#L#E#F#2#1#0(6/i4!Xi1/
Multiset.mem_product 1 zG$i~B#6.l6#1(3/
Multiset.mem_singleton 1 g3$i3.M.R!Y3(3/
Multiset.mem_singleton_self 1 i2!h2/
Multiset.mem_sub_of_nodup 2 w7$dc5.k4.m4!v7(3/0&qR.g3.n4!f5!w7(4/
Multiset.ndinsert_le 2 eB$x1.WA.d9!pA!dB(4/0$h_8#8#5.e8#6!eB(5/
Multiset.nodup_bind 3 eD#4#0(1/h2#5#1(1/2.nA/
Multiset.nodup_tab 3 d6$e~8#3#2#1.o4$jv7#3#0(2(5/j3$wV.f8.f8,c1H^$ss3#6#2#0(3(3/I$i3.N.e1!WA(3/
Multiset.pi._proof_2 1 ZT$g_8.mG.h9#1.e6.k9#0(6/
Multiset.powersetCardAux_eq_map_coe 1 Z4!y3/
Multiset.powersetCardAux_perm 2 _B$Y1$K.h9.XB.iB(3$K.h9.~A.gB(3$za3.Z4.~A.gB.XA(4!xB(4/W1$Y1$K.h9\
.iC.qC(3$K.h9.gC.oC(3$za3.Z4.gC.oC.eA(4!yC(4/
Multiset.powersetCardAux_zero 1 f4!W4/
Multiset.prod._proof_1 1 W2$j1$mi1#0(1$l~8$uC#1(1$pW2#1#0(2(2^^/
Multiset.prod_add 1 v5$pT$bq3#0(1$eZ5#1(1$eZ5#2(1$m~8$hp3#3(1$lp3#3#2(2#1#0(4^^^^/
Multiset.prod_cons 1 Y2$q4$bX1#0(1#1$ib1#2(1$n~8$jH#3(1$jY1#3#2(2#1#0(4^^^^/
Multiset.prod_hom' 1 s9$cwB.z6.z6#5^,W9D#2#1#0(6/
Multiset.prod_induction 1 d4$h~8#6#5(2/
Multiset.prod_le_pow_card 1 d5$q4$bX1#0(1$ba2#1(1$tb3#2$vb3#2$bs1#2$as1#2$yt1#2#1(2(2(2(2$vM#2#0(\
2(3$ib1#3(1#4#5$n3#6$ib1#6(1$nl1#6(1#2#0(5$xO#7$vM#7#5(2#1#2(4||$q~8$jH#6(1$jY1#6#5(2$mp3#6#4(2#3\
#2#1#0(7^^^^^^^/
Multiset.prod_le_prod_of_rel_le 1 h9$q4$bX1#0(1$ba2#1(1$ib1#2(1$ib1#3(1$tb3#4$vb3#4$bs1#4$as1#4$y\
t1#4#3(2(2(2(2$vM#4#2(2(3$d_8#5#5#5#6$xO#7$vM#7#5(2#1#0(4^^#2#1(5$r~8$jH#6(1$jY1#6#5(2$mp3#6#4(2#\
3#2#1#0(7^^^^^^^/
Multiset.prod_map_le_prod_map 1 W4$j1$q4$bX1#0(1$ba2#1(1$tb3#2$vb3#2$bs1#2$as1#2$yt1#2#1(2(2(2(2$\
vM#2#0(2(3$X2#4(1#5#5|#6#6|#7$H#8$X2#8(1$f5#8(1#3#0(5$xO#8$vM#8#6(2#3#1(1#2#1(1(4||$s~8#8$jH#7(1$\
jY1#7#6(2$mp3#7#5(2#4#3#2#1#0(9^^^^^^^^^/
Multiset.prod_replicate 1 m2$q4$bX1#0(1$1#2$t~8$jH#3(1$jY1#3#2(2#1#0(4^^^^/
Multiset.prod_toList 2 u4!p4/h1$sB#2.i1.X1!~5(4/
Multiset.rel_eq 1 z4!r4/
Multiset.rel_map_right 1 o5$i5.t1.t3.g1!f4!n5(5/
Multiset.rel_zero_left 2 tB$i3.m3.j1!lB(3/0$i5.U.m3.j1!r4!tB(5/
Multiset.rel_zero_right 1 iB$i3.m3.j1!aB(3/
Multiset.revzip_powersetAux_lemma 4 t5!s5/g6$sB.o7._8.t7$nz9.m7.m7._8.t7$vP.m7.x7(2!xB(6(4/8$Y1.e\
3.v3!p4!gC(4/Z3$Y1.zC.cE!sE!kF(4/
Multiset.singleton_le 1 _4$yp2.Z3,_3E.d3#3,u3E!s4!z4(7/
Multiset.sub_add_cancel 2 _5$lb1.t2.y3$p_8#5#4#0#2#3#1(6(3/A&~g2.w3.o4.r2.y3.t2!a5!b4!_5(8/
Multiset.sub_le_self 1 r2$Y1.b1.q1!i2!q2(4/
Multiset.sum_hom₂ 1 w9$fm8#D#C#B#A.a7.v7,l9E#0#5#4#3#2#1(D/
Multiset.sum_induction 1 w5$q4$mk1#0(1#1$S|$ib1#2(1#3#4#3#1(1#4#1(1#5$gf1#7#7#7$op2#7$vq2#7$f4#7$\
x5#7$b6#7#6(2(2(2(2(2#3#2(6(1||||#2$e2#4%0$f2#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2(2(3(1#5$n3#6$ib1#6(\
1$nl1#6(1#3#0(5#5#1(1||$j~8$of1#6(1$yk2#6#5(2#4#3#2#1#0(7^^^^^^^/
Multiset.sum_induction_nonempty 3 i5$x1$i1.o3.x3.i4(3$s5$_a1$i1.o3.x3.i4(3#1(2$vP.o3.i4(2(4/X8,nE\
F/0$p4.w9#1#5!kD(2(2/
Multiset.sum_map_add 1 l2$p~8#5#4#4#4#3#3#3#2,g1E!s1!i2#1#0(D/
Multiset.sum_map_mul_left 1 WB$le9#7#6#5.q7.u7(5/
Multiset.sum_map_sub 1 q2$o~8#5#4#4#4.K.K.K#2,g1E!p1!n2#1#0(D/
Multiset.sum_map_sum 3 j6!a6/w7$du4#A#B#4#5#9.v8,kFC#3(8/p1$du4#8#9#2#3#7.x9.h9#1(8/
Multiset.sum_singleton 1 i3!Z3/
Multiset.sum_sum 1 t3$WF$pT$ci2#1(1#1$X_8#3(1|$ia1#2(1$k~8$gv1#4(1#3$zk2#4#2(2#1#0(5^^^^^/
Multiset.sup_add 1 Z5$t_8#4.v1.v1!y3!z1!X2.p2.r2$h7#4.r2.p2$zn3#4#3.p2(3(4.f1.f1!x4(C/
Multiset.tab_def 2 ~9$xs4#3.d1.V$~d2#3#1.d1(3$~d2#3.c1.V(3(5/1$Y1$K.v2.e1.W1(3$K.c3.d1.V(3$gt7#3.\
d1.V(3!~9(4/
Multiset.tab_eq_iff 3 ~6$l_8#6.c3.c3#0#0$id2#6#0(2.i3.v4#1(9/1&de5.w4.v2.j3.m2!z5!m4!~6(7/g7!bE/
Multiset.tab_involutive 3 h6&2.v3$bY9$aN#7#7$f9#7#5#3#0(1(1,b2H(3^(2(1.k1!h5!g6(5/1&o2.h2.q1.k1!j\
3!i6(5/_D$r3.rH!aK(2/
Multiset.toFinset_card_of_nodup 1 l1$b_8#3#2#1#0(4/
Multiset.toFinset_nsmul._f 2 XB!WB/m4!kF/
Multiset.toFinset_sum_count_nsmul_eq 1 i4!b4/
Multiset.toFinsupp._proof_2 1 f9!e9/
Multiset.toFinsupp._proof_5 3 uG$x_8#4$vD#4.Y2.v2.WD.sF(5.dE$iZ5#4$vD#4.Y2.v2.WD.sF(5(2$iZ5#4.dE(\
2(5/W6&gl6$kZ1#4$1$e8.WD#4$u5$1$K#5#1#0(3#4#1#0(2$dF,W2H#5,n4H,r4H#3#0(6,j4H(5^(5.sH$u5$1$R.o7(1.\
kL.Z7.j4(5.u7$Zc3#4#3#0$b4.z2.W2.X3.d3.g3#2(6(4.~D!bL!sM!lM!YH!yK(B/v1!xM/
MvPolynomial.C_0 1 o3$YbA#2.C.M.j1.n3(5/
MvPolynomial.C_add 2 r6$~ZA#4.E.P.m1.Z2#2#1(7/8!r6/
MvPolynomial.C_dvd_iff_dvd_coeff 5 zd1!yd1/q6$se4.xh1._h1#0#B.Yi1.ji1(6/w1!dm1/M$sc6.xh1._h1#0#B.\
Yi1.ji1(6/b2$x1.Zk1.gn1!cp1#0(4/
MvPolynomial.C_eq_coe_nat 1 ZH$ziC#3.d3.w3.k3.v3.Y4$wZA#3.d3.k3.v3(4.c4#0(9/
MvPolynomial.C_pow 1 m3$yaA#4.E.N.b2.i3#1#0(7/
MvPolynomial.IsHomogeneous.prod 1 hD#2/
MvPolynomial.IsWeightedHomogeneous.coeff_eq_zero 1 d8!c8/
MvPolynomial.X_mem_supported 1 W7$i3.p2.z2!u6(3/
MvPolynomial.aeval_sum 1 h7$lbA.w2.V#8$rm6#9.m1.q1$nu4#7$1$pO$1$uY2(2(3(4.a5.a3$wr6.w2#9.V#8#6.h2\
.w1.u2#4$qr6#9.V#8#6.h2.w1.u2#4(8$nr6#9.V#8#6.h2.w1.u2#4(8(B(7/
MvPolynomial.algHom_ext 1 ~8$yoA#8.Z6#5#6.u3.Z4#4#3(8/
MvPolynomial.coe_vars_subset_iff 1 jZ1$kW9#8#7#6#5(4/
MvPolynomial.coeff_C_mul 2 kK$p4.ZG!cK(2/sH$oo1#5.bU.ab1.zU.eb1.k4.cM!yb1(8/
MvPolynomial.coeff_map 5 xE$uW6#8#7.Y5.lA.WB#1.tB(7/p2$vd1#7.bD.gB$keC#7.lA.lA!XG.WB.WB.~7.~7;yGF\
.aD.fB;cHF(C(4/dH$en5.sO._L.XP.cP.vP#4#3(7/tA$ln5.eL.YJ.pL.uL.hM#3.vb1(7/m4$uW6#A#9.ZN.wc1.cd1.ke\
1.am1(7/
MvPolynomial.coeff_mul_X' 3 qE$oo1#6.X6.kA.l6.nA.t7._7!zB(8/Y2$oo1#6.p8.gF.v8.qF.r7._7!mG(8/_4$he\
C#6.kA.gF$_fB.jA(1.nA.qF.t7.r7;eLF._7._7;oEF(C/
MvPolynomial.coeff_mul_monomial' 5 nL!mL/4!nL/g6$iV#7.hD.hA$l~6.u7.l7#7.W8.fA.gD#4!yR(8(4/oC$Y1.y\
d1.ud1!le1#0(4/c6$tn3.ng1.eh1$_3.ng1.fk1(2!ok1#9#4(6/
MvPolynomial.coeff_rename_eq_zero 3 ~8!_8/v9!uI/vB!oU/
MvPolynomial.constantCoeff._proof_1 1 l5!c5/
MvPolynomial.constantCoeff._proof_2 1 uF$p4.j4!mF(2/
MvPolynomial.degrees_def 3 tW1$dt1.~S.~S.wS^,f1F#1#0!sW1(6/7$dt1.wS.wS,mPH^.d1.g1.k3!_W1(6/R$cO.G\
.G$S^.q3.f3.p3!wX1(6/
MvPolynomial.degrees_map_of_injective 1 p8$jW9#7#6#5#4#3#2#1#0(8/
MvPolynomial.degrees_monomial_eq 1 r6$vm6#5.m1.f1.q1.z1.W2.q3#2#1#0(A/
MvPolynomial.eval_map 6 _O$en5.sF.tD._F.WF.oG#3#2(7/m1$ZaA.tD#A.WF.ZF.oF.tL.wL(7/G$yW4#A.oK.uL.rK\
.xL.tK#1#0(8/X8$ln5.eD.fB.mD.oC.aE#2.XT(7/q1$iaA.fB#9.oC.rC.aD.eW1.lW1(7/L$oq1#9.bV.fW1.eV.mW1.gV\
#0!ib1(8/
MvPolynomial.eval₂Hom_zero 1 bE$abA#6#5.q4.t4#1(5/
MvPolynomial.eval₂_C 1 gD!ZD/
MvPolynomial.eval₂_add 5 eK$qm1#8.iI.lD!~J.jE(5/7$p4.~E!eK(2/oA$WaA#B#A.nP.qP#4#1#0(7/E$lh3#A.YE.\
bS.fS.oR(5/7$p4.jS!pV(2/
MvPolynomial.eval₂_assoc 1 sH$db7,aFF$mZA#9.n2#8.e5.c4.h4._4.i3(8#3$hW9#6#9#8#5#4#3#2(7(4/
MvPolynomial.eval₂_comp_left 3 qL$daA#D#9.xC.WD#7.qJ.tJ(7/G$te1#9.oI.rJ.rI.uJ.tI#1#0(8/d8$maA#C#8\
.~A.aB#6.mR.qQ(7/
MvPolynomial.eval₂_eta 3 p5$p4.k3!h5(2/r8$p4.l9!YE(2/r5$p4.uF!uJ(2/
MvPolynomial.eval₂_monomial 2 s9$qm1#7.v7.z5!j9.v6(5/8!s9/
MvPolynomial.eval₂_mul 8 WJ$reA.cC.iD#0#4#3(5/Y1$yW4#B.dH.aI.hH.dI.kH!zJ!YK(8/T$seA#B.zD.YE.gH.jH\
(5/zD$nw2#B#A.nQ.qQ#5(5/0$oq1#A.oB.iQ.iO.nR.vW1!bX1!~Y1(8/w2!pb1/7$oq1#A.oB.oR.iO.ZT.kO!gZ1!Yc1(8\
/m1$oq1#A.oB.rc1.hO.ZT.kO!nd1!Yc1(8/
MvPolynomial.eval₂_mul_monomial 12 vC$faA#A#9.e3.v5#4#2#0(7/zI$ueA.tK.vO#5#4.sQ(5/d1$yW4#C.uT.xU.\
~T.~U.bU!sW1!_W1(8/l1$lh3#C.lI.xT.XU.sR(5/7$lh3#C.lI.zT.ZU.rS(5/_9!ri1/jB.et1$j8,zt1H&rI#0(1(2^/t\
1$p4.jr1!sv1(2/Y5$p4.dz1!u_1(2/s2!kX2/z4!kX2/3$oq1#B.sL.~Z2.wj1.Ya2.gj1!sb2!tc2(8/
MvPolynomial.eval₂_rename 2 wQ$la2#A.sK.sL.vK.vL.xK#1#0(8/l9$jZA#9.zS.zT.WT.aU.ZT#0!fa1(8/
MvPolynomial.eval₂_sum 1 h3$~tA.c1#8.p2.s2(4/
MvPolynomial.expand_bind₁ 1 bF$~~6.x6.X3.W4.g4.j7.j6!_E#0(8/
MvPolynomial.frobenius_zmod 6 fF&ee5#4#3#2$eH.o6.g1.r6.x6.W7.hD(6$r8.o1$1.o1.sD.Y7#3(6.b7.Y7.Z7!c\
E!WB!pC!cF(C/gE$ma2._2._2.k8.k8.x9#1#0(7/o2$sr6.s2._2._2.z2.uF.uF.ZG.ZG.rG#1#0(B/q5&fe5#7#6#5.eO.\
oO.cO.mO#0#1(9/y4$za1._2._2.k8.k8.x9#1.se1(7/k5&ge5#6#5#4.XQ.gQ.Zd1.rd1#0!Xm1(9/
MvPolynomial.funext 10 xN&Y4#A#9.cI(3/G&Y4#A#9.hI(3/~F&pp1#H#G._Z1!be1(4/k2&zI#E#D.~U.pS.sR!vg1!w\
f1(7/z8$z~6.aQ.lP.dQ.jQ.qm1.kn1#3.rR(8/1&qX6#E#D.sm1.yl1.mn1._l1!en1!xo1!vp1(9/2&wI#E#D.hj1.rj1.m\
j1.cl1!Xl1!tl1!yp1(9/mQ$WuA.bf2#D.gh2.jh2(4/x3&sX6#D#C.Xl2.uk2.zh2!tm2!pk2(7/n7&rX6#A#9#6#5#4!yv2\
(6/
MvPolynomial.instCharP 1 YD!xC/
MvPolynomial.isHomogeneous_C 1 d7&y3.v4!c7(2/
MvPolynomial.isHomogeneous_X 1 Z8$ku7#3$1.h2$m1$1%1$uA$1$hv1(2(3#0$aX1(6/
MvPolynomial.le_degrees_add_left 13 XT#0/0$cs3#7.xP$Y1.yP$hd9.z6#2.i9(3$ju7#7$1.i1#2(4!XT(4(3/0!Y\
T/0$lt4#7.xP!ZT(3/bA$~w5#B#A#9#8#2(5/0!gd1/m2$x1.if1.le1!uf1#4(4/a1$~w5#B#A#9#7#2(5/0!Xh1/l1!ni1/\
s4$x1.lm1.tm1!Zn1#2(4/5$Y1.mH.tI!hJ!kn1(4/7$km7.g6.z6.s6.cH.eH.y7#2!ln1(8/
MvPolynomial.map_X 1 eC$nw2#6#5.b7.q3#1(5/
MvPolynomial.map_expand 1 WF$~aA.g4.t2.cA.c7.wB.mA#3(7/
MvPolynomial.map_rename 5 Wi1$aaA.dP.eN.ZT.gT.zT.pb1.sb1(7/G$hZA.eN.wZ1.qb1._Z1.tb1.Xa1#1#0(8/_2$\
YaA.YU.ZS.lY1.qY1.eZ1#3#2(7/YD$jaA.~I.ZH.xM.YN.rN.Zs1.gs1(7/g3$haA.wN.xL.tR.yR.mS#2.rp1(7/
MvPolynomial.mem_supported 1 zO$Y1._4$r1.c3.y4(2$pH.y4.c3(2$fW9#3#4#2#1#0(5(4/
MvPolynomial.monomial_sum_index 2 xK$cb7.R$vn4.c2#6.j2.w2.l3.ZI(6$vn4.c2#6.j2.w2.l3#0(6$k~6.c2#6.\
R.w2.l3.ZI#0!qK(8(4/0!xK/
MvPolynomial.ne_zero_iff 2 l7$i3.v5.g3!d7(3/1!m7/
MvPolynomial.notMem_support_iff 1 k4$i3.l1.x2!c4(3/
MvPolynomial.rename_C 1 aR$on6.rP.gL.wP._P.h6(5/
MvPolynomial.rename_comp_expand 2 yE$~oA#4.h4.Z4#3.w4.l5.b5.t5(8/1$WcA.v9.h4.Z4.bA.mD.zD!yE(7/
MvPolynomial.ringHom_ext 1 v9$ttA.m6#5.t6.W5(4/
MvPolynomial.support_map_of_injective 1 cE!bE/
MvPolynomial.support_map_subset 3 rB!qB/rA$kg2#9#8.qG.tG#4(5/6!hM/
MvPolynomial.totalDegree_mul 2 g8$Yc1$1.Y7(2/T&nX2.s3.X4.a4!w8(4/
MvPolynomial.vars_X 1 o8!h8/
MvPolynomial.vars_map_of_injective 1 p6$gW9#7#6#5#4#2#3#1#0(8/
MvPolynomial.vars_monomial 1 y8!r8/
MvPolynomial.vars_monomial_single 1 q6!j6/
MvPolynomial.vars_rename 5 qF!pF/q6!eM/u4$Xn7#8#7#5.wD#4.tO!xQ(7/eA$m~6.z9.d4._6.jA.pA.gZ1#2#0(8/\
7$x1.kB.zA!eC!ob1(4/
MvPolynomial.weightedHomogeneousSubmodule_mul 9 aC!ZC/Zc1$rP#M.cl1._l1#0.ln1(5/8!eo1/v3$k2.aq1.rr\
1$_h6.rr1(1#2#1(1(4/6$c6,er1F,aq1F,fs1F#1!ns1(5/6$ea1#M.cl1.ro1.bm1!os1(5/5!vs1/eA$yi4.dt1#K.kt1.\
rt1.eu1.vh1.Wi1(7/6!eX2/
MvPowerSeries.C._proof_1 1 W7$gX2.D$zn4.o1#3.u1.b2.z4.t3(6$zn4.o1#3.u1.b2.W3.t3(6$cX3.o1#3.u1.b2.\
z4.W3!s6.t3(8(4/
MvPowerSeries.add_mul 3 _J$wj1#7.yE.cH.WI.jH.jH!xJ$vP#7.jH(2(8/B$uw2#7#6.zH.~H.jH(5/r2$te1#5.rA.Y\
L.zA.aL.ZB!wM!~M(8/
MvPowerSeries.coeff_add_monomial_mul 2 hC$sg6.w2.d3$_3.w2.oB(2!YC#3#2(6/n3!dF/
MvPowerSeries.coeff_add_mul_monomial 2 iC$tn3.w2.d3$_3.w2.pB(2!ZC#2#3(6/o3!fF/
MvPowerSeries.coeff_monomial 1 fH!YH/
MvPowerSeries.coeff_monomial_mul 2 vQ!ZQ/~4!mV/
MvPowerSeries.coeff_monomial_ne 1 z9$yZ5#6#5#4#2(4/
MvPowerSeries.coeff_monomial_same 1 w8$yZ5#4#3#2#1(4/
MvPowerSeries.coeff_mul_monomial 2 vQ!ZQ/t4!eV/
MvPowerSeries.coeff_zero_X 1 c9!~8/
MvPowerSeries.constantCoeff._proof_1 1 lH!cH/
MvPowerSeries.constantCoeff._proof_2 1 Y7$aj8#1#1.A#1#0#0.X1.W1.j1.i1.N.X7(C/
MvPowerSeries.instAddMonoidWithOne._proof_1 2 _9$lW9#2#1#0(3/8$p4.c4!~9(2/
MvPowerSeries.instAddMonoidWithOne._proof_2 2 z8$oeA#2#1#0(3/y1$p4.c5!oA(2/
MvPowerSeries.monomial_def 1 jB$dl3#9#9$S^.~6#5#4#3(6/
MvPowerSeries.monomial_mul_monomial 4 aT$sB#9.hS.zQ!_S(4/o9!Xc1/h1$c6.Wd1.cd1._d1#1!xc1(5/z3$tn3.\
~M.tO$_3.~M.lh1(2!uh1#5#6(6/
MvPowerSeries.mul_add 2 tJ$un2#7#6.mG.rH.tH(5/p2$te1#5.mA.lK.tA.nK.yA!cM!gM(8/
MvPowerSeries.mul_assoc 9 lq1$woB.~j1.pp1#4#3#6(5/b7$p4.mu1$k2.mu1.tu1$bx5.~8.dH.nH#2.lt1(5!kx1(4\
(2/o3!Y~1/9!i~1/7!o~1/h1!ZX2/4!fX2/5!hX2/m2!vZ2/
MvPowerSeries.mul_one 1 Y9$fo4.~2.e2.Y3.l3.s4.h7!~8.w6(8/
MvPowerSeries.mul_zero 1 hC!YC/
MvPowerSeries.one_mul 1 Y9$fo4.~2.e2.Y3.l3.s4.i7!~8.w6(8/
MvPowerSeries.zero_mul 1 hC!YC/
NNRat.add_def 1 nA&hm7.X3.Z3.c3.e3(4/
NNRat.cast_add_of_ne_zero 1 bJ!yI/
NNRat.cast_divNat_of_ne_zero 6 eA!dA/eG$_w1#Q.YO.kP#6.mP(5/9!oQ/XA$qW9#1#0#K#E#2#D(6/N$pW9#7#C(2/\
U$Y1.lW1.fX1!XY1!pc1(4/
NNRat.cast_injective 6 _8$Y1$i7$gA.i2.a8(3$i7$1.h2.b7(3$eT$gA.Z2$gc3.h2(4!z8(4/U$Y1$i7$gA.l3.a8(3\
$i7$1.k3.b7(3$eT$gA.Z2$gc3.k3(4!y9(4/~7$Y1$o8#5.dD.gH(3$i7$1.h2.b7(3$Yl2#5.zC#3.h2(4!z8(4/Q$Y1$o8\
#5.YD.gH(3$i7$1.k3.b7(3$Yl2#5.zC#3.k3(4!y9(4/2!wI/h2$Y1$F$gA$t2$gA$gA$gA$f6$gA$Yp1$gA$pW1$gA$ni2$\
gA$Zt2$gA$yb2(2(2(2(2(2.e2.i2(6$t2$gA$gA$gA$f6$gA$Yp1$gA$pW1$gA$ni2$gA$Zt2$gA$yb2(2(2(2(2(2.i3.l3\
(6(3$F$gA$E$gA$gA$gA$r4$gA$aY1$gA$p6$gA$y5$gA$o6$gA$ni2$gA$Zt2$gA$yb2(2(2(2(2(2(2(2.e2.l3(6$E$gA$\
gA$gA$r4$gA$aY1$gA$p6$gA$y5$gA$o6$gA$ni2$gA$Zt2$gA$yb2(2(2(2(2(2(2(2.i3.i2(6(3$dyB$gA$Zt2$gA$yb2(\
2.e2.i2.i3.l3!_8!z9(8!cL(4/
NNRat.cast_mul_of_ne_zero 1 fG!WG/
NNRat.cast_natCast 1 Y5!v4/
NNRat.cast_smul_eq_nnqsmul 1 rC$ctC#7#6#6.w2.o7#4.X3.W9.g3#0(A/
NNRat.coe_eq_zero 2 ~4$rh3$S.L.c3$xa2$S.L(2$xa2$S.c3(2(5/k1$x6$h1.v5.a3$nW9.w2(1(4/
NNRat.divNat_inj 3 d6#1/G#0/r2$i3.v3.j1!c9(3/
NNRat.instContinuousSMulOfIsScalarTowerOfRat 4 h7!g7/4!h7/v1$nwB$gA#5.p3#4(4/A$_wB$gA#5.p3#4(4/
NNRat.instContinuousSMulRatReal 1 Y1$sG/
NNRat.instDistribSMul._proof_1 1 d5!W5/
NNRat.instDistribSMul._proof_2 2 j7$W~1#4.k1.t2#1#0(5/6!j7/
NNRat.instSemifield._proof_6 1 v5$kA.m4!q5(2/
NNRat.num_coe 2 ~2$k2.g2.s2!w2$oW9#0(1(4/1$qx4.D!~2(2/
NNRat.smul_one_eq_cast 1 q4!j4/
NNRat.tendsto_algebraMap_inv_atTop_nhds_zero_nat 4 iE$_sB$gA#4$ha6#3#2(5/4$ud1#4.vC.y3!iE(4/0$sX6\
#4#4,e5H^.k3.y3.t4!nE(6/1$uc4.e5.e5$S^.h3.z3.u4!pE(6/
NNRatCast.ofScientific_eq_ite 6 bJ&vF.bC(1/2&Xa1.w5.jC.cA!wC!cJ(5/1$nZ4$h1.s3.w5.cA!eJ!_5(6/r4&Xa\
1.w5.jC.oK!wC!vL(5/1$nZ4$h1.s3.w5.oK!WO!_5(6/4!cO/
NNReal.Lp_add_le 4 ZD&W3/a2$rE$g3.t2.e6.b7.k6.e7!iE!dF(8/xB$ZX9.~Q.XR.ZR(3/v1$WX9.fO.lM$Xa5.fO(1$\
Xa5.lM(1(4/
NNReal.add_rpow_le_rpow_add 8 s2&x4#3#0(2/o7!ZA/_1#0/f1$x1.ZD.bD$XH._7.c8!W9(3#0(4/x3!eH/i3$q6.ZK\
#3(2/v5$Xf1$g3.YM.wM.mL._2$aX9!qQ.tL(8/~9$YX9.dN.uZ1._Y1(3/
NNReal.bddAbove_coe 1 t6$xx8$g3$0.O$v4$Zx3$uW9#1#0(8/
NNReal.coe_le_one 1 j2$_z5#0.c1(2/
NNReal.coe_lt_one 1 j2$Wk3#0.c1(2/
NNReal.coe_sSup 1 z5!o5/
NNReal.coe_sum 1 n5$kF$g3$0.P.T(4/
NNReal.coe_tsum 2 r2$j~1$0.g1$cd2$0.m2(2(3/p4$kF$g3$0.Q.U(4/
NNReal.continuousAt_rpow 2 bB$vc4$g3$0$mn1.q5._5(5/B$gl3$g3$0$mn1.q5._5(5/
NNReal.enorm_eq 1 n2!e2/
NNReal.eq_iff 1 f3$i3.7.F$px5#1#0(2(3/
NNReal.exists_le_hasSum_of_le 1 Z3$aX2.q1.o2!I(3/
NNReal.exists_pos_sum_of_countable 1 v4$pg1$g3#5$fj1$dz1!s4#4(6/
NNReal.geom_mean_le_arith_mean_weighted 2 nA$x6$0.f9.b8$~w3.z7(1(4/Z1#0/
NNReal.hasMeasurablePow 2 ~2$Y_2$g3$0$ez1$WA(4/A$Z_2$g3$0$ez1$WA(4/
NNReal.hasSum_iff_tendsto_nat 2 y6$i3.z3.m1!q6(3/0$i5.Y2.z3.m1!g4!y6(5/
NNReal.holderTriple_coe_iff 3 sA$x6$0.u9.e6$~w3.v5(1(4/i3$Y1.c5$r1.I.a5(2$pH.a5.I(2!yD(4/1$i5.D.W\
2.I!z2!aE(5/
NNReal.inner_le_Lp_mul_Lq 10 jC!cC/_A&he5$G$0$P#6(3#6(2/j4!nR/6!WS/e5&he5$G$0$P#5(3#5(2/r2!wZ1/6!\
ca1/t9#0/0!~j1/2$x1.rc1.bd1!af1!Yk1(4/
NNReal.instIsTopologicalSemiring 1 r5$hwB$g3$0.U.f4$rA.a2!d5.Y3!p5$gX9(A/
NNReal.instSemiring._aux_24 1 e2&L.t1$cA$0$g1$e1$v5#0(5(2/
NNReal.inv_le 2 t4$pg1$g3#2$fj1$dz1!q4#0(6/k2$icC$g3.l5$fj1$oU$g3$zD$g3$zt2(2$fj1$pU$g3$aY1$g3$zD\
$g3$zt2(2(2$u2$g3$zD$g3$zt2(2(2$Xx3!z3(5(4#2#1!t4(7/
NNReal.inv_le_of_le_mul 1 v5#0/
NNReal.isGreatest_Lp 13 WE$tz2$0.nC#3!vD(4/d3!ZH/h5$qM$g3.fJ.qJ.eK!jM(5/T$tz2$0.nC#3!iN(4/j2$r3.t\
P!iN(2/m2!iS/8!pS/a8$x6$g3.zY1.YZ1$fX9.wY1#6#3.gX1(4(4/j1$jp2$0.nC#6.~3;ec1E(5/j2$ip2$g3.i9$fj1!d\
e1#1#0.iV#4(8/iC$x1$V$g3.x6.o9.~I(4.oj1$zqC$g3.~I$fj1.m9.W8(5$eX9._I.yI#2(3(4/c4$x6$g3$a1$g3$0$g3\
.j2.fU.~3(6.fU$dX9.fU(1(4/4$Y1.jU.~i1!fr1!pv1(4/
NNReal.lt_iff_exists_rat_btwn 2 t8$Wk3#6.w5(2/V$Wk3.w5#5(2/
NNReal.measurable_of_tendsto' 3 r5!q5/W2!r7/7$k2.v1.a2!m2!z7(4/
NNReal.mul_self_sqrt 1 i4!b4/
NNReal.nndist_eq 4 o5$lq2$g3.n1.m2$Za5$Wa5#2#1#0(8/4$lq2$g3.n1.m2$Za5$Wa5#1#2#0(8/u4$rw1$0$W5.o6!\
hA.r6._6.W7(7/4$rw1$0$W5.o6!hA.W7._6.r6(7/
NNReal.nnnorm_eq 1 x2&P.Y1.R!o2(3/
NNReal.not_summable_iff_tendsto_nat_atTop 2 m6$WD$1$t9$1$YD(2(2/T$x_7$g3.B$mn1#1#4#0(6/
NNReal.powOrderIso._proof_2 1 w6!h6/
NNReal.rpow_eq_zero_iff 2 x2$px5.J.T(2/b2$hx5#1(1/
NNReal.rpow_inv_eq_iff 2 Y5&qd2.k4(1/b1$ap1$g3.~3#3.j1!Y6(5/
NNReal.rpow_inv_le_iff 1 j5&qd2.v4(1/
NNReal.rpow_inv_rpow_self 4 hE&fh1#2$G$0$P#2(3$_5$0$z9$0$pA$0.v3(2(2#2#1(4(3/n4!yI/k2!hL/j1!nM/
NNReal.rpow_le_self_of_le_one 3 kL.p3$ZF$0$v4,k3H&vZ4#5#0#3(3(4^/f3#0/1!vO/
NNReal.rpow_pos 4 d3$lg6$g3.t1.m1.9$dz1$Xs1$g3.iC(2!c3(7/w3$pg1$g3.f5$fj1$dz1$Xs1$g3.iC(2$~w1$g3$\
dz1$Yx3!~6.f5!_5(6(6/X8&uJ#5#0(2/1$~b6$g3.jA$fj1!lC.d9!bF(6/
NNReal.rpow_self_rpow_inv 4 hE&ev1#2$G$0$P#2(3$_5$0$z9$0$pA$0.v3(2(2#2#1(4(3/n4!yI/k2!hL/j1!nM/
NNReal.sqrt._proof_1 1 K$hj1.I(1/
NNReal.sqrt_eq_one 1 d4$i3.g1.j1!~3(3/
NNReal.sqrt_eq_zero 2 e5$aa5/A$i3.g1.j1!h5(3/
NNReal.sqrt_mul 1 u6$Y1.s1.r2!f3!t6(4/
NNReal.sqrt_one 1 w1$k2.e1.l1!q1$_6$g3.b1(2(4/
NNReal.sqrt_zero 1 w1$k2.e1.l1!q1$_6$g3.b1(2(4/
NNReal.summable_coe 1 YD$azA.vA.gB.fA(3/
NNReal.summable_sigma 1 rF$lY7.o2.uD.H(3/
NNReal.tendsto_rpow_atTop 1 j3!i3/
NNReal.young_inequality_real 1 w5$rE$g3.k1.i2.v2.p2.z2!W5!v5(8/
Nat.Coprime.coprime_div_left 1 j4$kX9.P#5#4!b3#2(5/
Nat.Coprime.coprime_dvd_left 1 x2#1/
Nat.Coprime.gcd_mul_left_cancel_right 1 c3&gp3.P.T.z1.N!t1!z2!h2(7/
Nat.Coprime.isPrimePow_dvd_mul 10 W8!~7/qA$yb5#G#F#C#B(4/e5$edB$1$1.X4.YG#8(5/x1$XcB$1$yI#8.~L.ZN\
(5/y1$x1.bO.dN!qO!sR(4/1$x1.aM.iL$hi1.YM.eL.hL!yM(4!uR(4/g4.eS$mM,iTH,lTH&vn4#9,ZSH,kTH#0#1(5(3^/\
e2.eS$WQ,iTH,lTH&wn4#9,hTH,cSH#0#1(5(3^/q1$xa5#8#7#0#6(4/K$ix3#6#7(2/
Nat.Coprime.pow_left 1 a4$ca5.m2#5#6#1#3(5/
Nat.Ico_image_const_sub_eq_Ico 4 _C&nS.sA.xB.z9!oC!yC(5/W3&pS#3,t8F.kE#5#0!_F!sF(7/h2&rS#4.t8.dH#\
1!dI(5/e1&sS.n8#4#6#7#2$dI.l8#7(2(6/
Nat.Ico_pow_dvd_eq_Ico_of_lt 3 jC$za5.nB#6#C#4#0(5/0$al2#C!jC(2/a2!oE/
Nat.Ico_zero_eq_range 2 b4!_3/1!c4/
Nat.ModEq.add 1 Y7$qb5#6.Q.T!X7(4/
Nat.ModEq.add_left_cancel 3 XB$pX9#6#5#4#1(4/1$x1$mW1$2$aa3.f1.i3(4.u1$nX8.f1.i3.t1!tA(4!XB(4/0$q\
b5#6#3#2!ZB(4/
Nat.ModEq.mul_left' 1 ~3&gy4.h1#1.o2.e1.l1!Z3!i2!z3(8/
Nat.Prime.coprime_iff_not_dvd 1 l2$wyB$1$ja9#4#3#0.Z1(6/
Nat.Prime.dvd_choose_pow 1 sA$x1.v7.z7!j8!rA(4/
Nat.Prime.emultiplicity_choose 1 wE$_J$1$1$_I^.z1.X2.p4!vE(6/
Nat.Prime.emultiplicity_choose' 10 r7$Wy5.l1.y1._1(3/i3$cx3#4#3(2/aH&kj1.gR.kR.dR!YS(4/6&rc9.iJ.c\
H.vJ.yL.rF!nQ!jS(7/r1$rE$_I.dM.gT.XN.iT.bN!WU!ZU(8/3$rE$_I.dM.YO.cN.zL.zL!bU$_6$_I.zL(2(8/u1$rE$_\
I$np2.sF.bN.dH.XN!ZU!WU(8/4$rE$_I$np2.s5.fN.eH.iN!mV!bW1(8/c1$ar1$1$pl1(2/X2$wY2._1.w5!iZ1!kZ1(4/
Nat.Prime.emultiplicity_choose_prime_pow 1 WB&t2.p8.y6!vA(3/
Nat.Prime.emultiplicity_choose_prime_pow_add_emultiplicity 5 oD$Xt1#0#5(2/v4&op3.Y9.XE!~H(3/_1$bu\
2#1.gJ$sW1#9#0;aKE(3(3/k6$uo2$_I$~l3.xL.jN(4/y7$ee4.n2.t2!sX1!sY1(4/
Nat.Prime.emultiplicity_factorial._f 3 YG!xF/p3$rE$_I$np2.X4.h4.qC.lC!YI!lJ(8/e6$uo2$_I$~l3.g4.kC\
(4/
Nat.Prime.emultiplicity_factorial_mul 3 hA$~d4#1(1/w5$uoB$_I.v6.g6.b6.d6(5/5$rE$_I$np2.h6.b7.o6.h\
7!dG!hG(8/
Nat.Prime.emultiplicity_factorial_mul_succ 10 re1&Xv2#4#5#1(3/q3!fi1/E$x1.ig1.lf1$w~B$1$hA#6.ef1(\
4!ti1(4/0!vi1/hD$x6$_I.ht1._p1$wp7$_I.so1.bw1.X1.pk1.bm1#3#1(8(4/X3$on1/3!hz1/q8$x1.jb2.mb2!zb2#0\
(4/9$zb5#A#B#1!Zc2!ec2(5/0$Y1.eY2.rY2!ZZ2!hc2(4/
Nat.Prime.eq_one_or_self_of_dvd 1 e5&ie5#9#7#1(3/
Nat.Prime.eq_two_or_odd 1 u2$ic5.d1(1/
Nat.Prime.eq_two_or_odd' 1 t4&kJ.W4.n3#2#0.j4(5/
Nat.Prime.factorization 2 _7&q3.k3.q5.t1!i6!j5(5/1&eo1.a2.o1.t1!Y3!~7(5/
Nat.Prime.factorization_pow 1 i5!Z5/
Nat.Prime.five_le_of_ne_two_of_ne_three 1 X5&tS#4#0(2/
Nat.Prime.mod_two_eq_one_iff_ne_two 1 z2!y2/
Nat.Prime.pow_dvd_iff_le_factorization 2 m4$bN.v2!l4(2/i3!s7/
Nat.Prime.pow_minFac 1 x2&o2.h1#3.d1!p2!Z2(5/
Nat.Prime.primeFactorsList_pow 1 y3$x1$~_4$1.X1.C(3$F.6.X1.C(3$~l8$1#0#2.X1(4$Y1$~_4$1.X1.C(3.i1$\
zl8$1.X1.C(3!w3(4(4/
Nat.Simproc.add_eq_add_le 1 s5!l5/
Nat.Simproc.add_sub_add_le 3 q6$_x3#6#0(2/n5&Y1.w9.pA!XC(3/3&c1.f7.w9.l7!hA!dC(5/
Nat.ToInt.add_congr 1 y2&mf3.e2#2.a2#3#0#1(6/
Nat.ToInt.finVal 1 c5#0/
Nat.ToInt.ofNat_toNat 1 a2&o1$X1$2$u1.A(3.Y1!x1(3/
Nat.ToInt.of_le 2 g1$tx4#6#5#0(3/y1&ma3$X1$2$u1#7(3#5.S#4#3#0#2(7/
Nat.ToInt.of_not_le 2 z4$Y1.d4.Y4$XH.c4.X4!u4(3#1(4/6&hp3.k3#3.o3#4#1#2;z4F(7/
Nat.ToInt.toNat_nonneg 1 o2&ic1$X1$2$u1#0(3$aJ#0(1(2/
Nat.WithBot.add_one_le_of_lt 3 fA!eA/3$Y1.j7.a8!t8!iA(4/1!kA/
Nat.WithBot.one_le_iff_zero_lt 4 eA!dA/K#0/3$Y1.j6.f6!~6!WB(4/0!XB/
Nat.absNorm_under_prime 6 ~8$qX5$2.m2(2/0$YY8/w3$X~7$2$xD#7#6.YC#4#5$ou3#3#0(A/2$jm1.p4!zC(2/e1$x\
1.i6.X5!~C!cE(4/0$Y1.q4.X5!r5!dE(4/
Nat.add_add_add_comm 1 n3&fe4#3#2#1#0(4/
Nat.add_choose_eq 2 YF$p4.nD!wE(2/J&av5.f5.V.y3.aA.a5!v6!WB!e9!lF(9/
Nat.add_choose_mul_factorial_mul_factorial 2 k4&ma8.S.V.Y1(3/1&Yx8.S.Y1.r1.b1.V!y2!l4(7/
Nat.add_div 15 gI&oj1.r6#2!dI(3/T&wc9.r6#2.h6.j6!gI(5/O&h~1.r6#2!_J(3/N&xc9#2.h6.j6.r6#0!XK(6/a5&\
yc9.nL.pL#4.zL.ZM#0$dI.XM.o2(2(7/V&h~1.zL#4!xQ(3/2&~c9.zL#4!_Q(3/Z1&_c9#4(1/N$rx3.qL.gR$_X9.nL#4.\
pL#4#2#1(6(3/1&zc9.nL.pL.iR.bQ.ZM!zS!eS!aR(8/5$Y1.eF.~F!nG!aT(4/0&vc9._B.q2.j1.m1!bT(5/2&uc9.~9.m\
1.pA.j1.q2!aB!dT(7/3&tc9.r5.j1.Z7.~7.m1.q2!r7!v8!hT(9/1&sc9.g1.e3.j1.m1.q2!e5!kT(7/
Nat.add_div_left 1 l3&x3.u1.i1!e3(3/
Nat.add_lt_add_right 1 a2&h3#3#2#0#1(4/
Nat.add_lt_of_lt_sub 1 Z4&vS#5#4#3#0(4/
Nat.add_mod 1 y2&zo1.g1.S.b1!q2!a2(5/
Nat.add_mod_eq_sub 4 x6!w6/3!x6/M$x6$1.g2.S$cx3.S.Z2(2(4/0&q3.S.g2.a2!s7!a7(5/
Nat.add_mul_div_right 1 x3&hv5.X2.u1#2!q3(4/
Nat.add_mul_mod_self_left._f 3 w4&4.u2(1/_2&o2.Z2.w1.Z6!q7!e7(5/1&Y1$k1$1$1$1.B$M$1$1$1.K#5$E$1$1\
$1.V#4$M$1$1$1.K#1$m1$1%1$q8%1(1(3(6(6(6#4(6.w1!w7(3/
Nat.add_mul_mod_self_right 1 e3&Y1.n1.g1!X3(3/
Nat.add_one_mul_choose_eq._f 5 Y5&xn4/X2&yn4#1(1/t1&zn4.x7#1.v7!s8!f8(5/O$Yc1$1.V(2/_7&_n4.z1.v1.\
aC#2#1.gA.aA!pG!jE!wC!eB(B/
Nat.add_sub_cancel' 1 s2&sY5.X1#1#2!k2(4/
Nat.add_sub_self_left 1 c5$jc3#1#0(2/
Nat.and_one_is_mod 7 w3&2.w1.t2.t1!p3!c3(5/mC$cq2$1$yI.t6(3/A$q6.uC$fO.sC!mG(2(2/L&i3.p6._C.wA.vA\
.xA#1!ZH!jC!YC!tG(A/x1$iP.r6.nC#1(3/D$r3.uC!lJ(2/Q&j3.p6._C.wA.vA.xA#1!ZH!jC!YC!tJ(A/
Nat.and_zero 3 z7$q6.p1$fO.n1!t7(2(2/a2$q6.b2$fO.Z2!z9(2(2/H&wS.V.Y5.l6!v5!iA!cA(6/
Nat.beq_eq_true_eq 1 _1!r1/
Nat.beq_refl 1 j2#0/
Nat.bit_bodd_div2 1 z1&Wh2.f1.9#0.A!x1!l1(6/
Nat.bit_decide_mod_two_eq_one_shiftRight_one 1 wA$iP.p2.s2#1(3/
Nat.bit_div_two 3 u4&zE/W3$~t6#1(1/M&na3.t2.f3#0!v4!w7(5/
Nat.bitwise_div_two_pow 2 z4$Xd3#5#1#4#3.k3(5/E$Xd3#5#1.h2.j2#0(5/
Nat.bitwise_lt_two_pow 19 g8$x1$V$1$o4#3.k4(4.i2$la4#3(1#1(4/7$r3.i2!g8(2/j1&tX6.Z2.X6.t8.~2!v6!r\
9!l9!p8(8/h7$r3.xC#0(2/z7&uX6.zN.ZO!aP(3/X2$r3.nH#0(2/9&bX1#4.hQ.tH#2!jR(5/V$q6.nH#0(2/y4$r3.gT#1\
(2/u2&uX6.kZ1.pZ1!ca1(3/b2$r3.fK#0(2/9&vX6#6.hb1.db1.lV#4!Wc1!pc1(7/Q$q6.fK#0(2/B&bX1.yT.hQ.oT!Ye\
1!va1(5/b5$r3.dY1#0(2/s2&wX6.zN.th1.hh1.yf1.ih1.mh1#1!si1!gj1!li1$kW1$1$hA.T#9(4(B/Y1$q6.dY1#0(2/\
I&xX6.zN.th1.hh1.yf1.ih1.mh1#1!si1!an1!li1$kW1$1$hA.T#9(4(B/8&jN.mA.YC.qA!mC!_n1(5/
Nat.bitwise_mod_two_pow 4 e5$Xd3#5#1#4#3#0(5/F$Xd3#5#1.h2.j2#0(5/X3$iP.u6.x6#0(3/k2$YX1.u6.x6#0(3/
Nat.bodd_add_div2 1 d6&ea8.h2#1.x1.n2.f2!k4!a6!~3(8/
Nat.bodd_bit 2 X8!z7/D$iP.v6.y6!X8(3/
Nat.bodd_succ 3 _6!y6/F$iP.Z4.d4!~6(3/y4$iP.z7.W8#1(3/
Nat.card_eq_of_equiv_fin 1 k1$gh1#1(1/
Nat.card_fin 1 y1&o2.G#0.8!q1!c1(5/
Nat.card_fun 1 o5&cD.J.v1.c3.g1!s2!s3!m5(7/
Nat.card_image_of_injOn 2 e5&gp3.e2.Y3._2.a2!X4!_4!y3(7/Y2&~k4.f6.b6!c7!X7(4/
Nat.card_le_card_of_injective 2 u6$k2.~5.j6!n6$jv6#3#2(2(4/1&rc6$wn4$Xx8$dr1$1$hb6$dr1$mm4$dr1$ml\
4(2(2$bl2(4$dr1$dr1$1^$cx8$dr1$1$hb6$dr1$mm4$dr1$ml4(2(2$bl2(4$_v6.t1(6.n3.o1.r2!e4!a4!v6(7/
Nat.card_le_card_of_surjective 2 n8$k2.u7.c8!g8$iv6#5#3(2(4/1&rc6$a~6$Zx8$tW2$1$ib6$tW2$nm4$tW2$n\
l4(2(2$bl2(4$tW2$tW2$1^$ex8$tW2$1$ib6$tW2$nm4$tW2$nl4(2(2$bl2(4$Ww6.v3(6.p5.s3.t4!f6!b6!o8(7/
Nat.card_ne_zero 1 k3$i3.H.P!c3(3/
Nat.card_sigma 1 b5&p3$su7.U.u1(2.~1.V.k1!x4!v2!X4(7/
Nat.card_sum 1 q4&ip3.h1.W2.e1.y1$ru7.R.t1(2.S!l3!g3!g4!x2(A/
Nat.card_units 1 qC$jc3.c1.k7(2/
Nat.card_zmod 1 d4&cc1.v2#1.g2!~3!l3(5/
Nat.card_zpowers 3 YU&p_2.pT$YI.R.hI!XU(3(2/d7!bb1/K&uE.yC.f2.X2!eD!zb1(5/
Nat.cast_add._simp_1 1 u1$kb2#3#2#1#0(4/
Nat.cast_card 1 f3!Y3/
Nat.cast_card_eq_zero 1 X5!w4/
Nat.cast_dvd_cast 1 d2$si6#4$1$ZM#3(4/
Nat.cast_eq_one 1 w3$vw7$1#3.K$pa5#3#2#1(3#0.i1.X1!r2(8/
Nat.cast_ite 1 y4$itB$1#5.I#3#2#1#0(7/
Nat.cast_le_one 1 t5!m5/
Nat.cast_le_one._simp_1 1 h3$tpB#6#5#4#3#2#1#0(7/
Nat.cast_le_pow_div_sub 1 WA&il6#6#5#4#3$zi1#6#6#6$y~1#6$~x1#6$de2#6.d6(2(2(2.b5.n5(6.b5$cG#6$fZ1\
#6.t3(2.n5(3$zi1#6#6#6$y~1#6$~x1#6$de2#6.d6(2(2(2.k5.n5(6$cQ#6.t3.b5.n5(4$cQ#6.t3.k5.n5(4$Y1$e5#6\
$l8#6.w2(2$Y3#6%0$u3#6$a6#6$rD#6$qD#6$oY1#6.d6(2(2(2(2(2(3$cG#6$jO#6$rO#6$lP#6$ff1#6.d6(2(2(2(2.n\
5(3(4$e5#6$l8#6.w2(2$Y3#6%0$u3#6$a6#6$rD#6$qD#6$oY1#6.d6(2(2(2(2(2(3.n5(4$gk1#6.d6.v2$ok5#6.k6.v2\
$pk5#6.r6.v6#4$bz4#6._4.v2#3(4(5(4.n5(5&hl6#6#5#4#3#2#1(6(4(B/
Nat.cast_le_pow_sub_div_sub 2 hE&q_6#6#5#4#3#2#1(6/3&p_6#6#5#4#3.y5.l5$cG#6$fZ1#6$ip4#6.f3(2(2.x5\
(3#2.l3$cQ#6$ip4#6.f3(2.u5.x5(4$Xr1#6.Y4.x5$qe2#6.z2.x5$Y3#6%0$u3#6.f7(2(3&hl6#6#5#4#3#2#1(6(5(4$\
sY2#6.e5.y2.wB#0(5$Y1$e5#6.v7$Y3#6%0$u3#6$a6#6.l6(2(2(3$cG#6$jO#6$rO#6$lP#6$ff1#6.Y4(2(2(2(2.x5(3\
(4$e5#6.v7$Y3#6%0$u3#6$a6#6.l6(2(2(3.x5(4$gk1#6.Y4.y2$ok5#6.W7.y2$pk5#6.b7.f7#4$bz4#6.e5.y2#3(4(5\
(4.x5(5&hl6#6#5#4#3#2#1(6(4!jE(E/
Nat.cast_min 1 q2$mu2#5#4._1!o2(4/
Nat.cast_mul 5 p5!o5/G$ea1#3.W4._2.W3!o5(5/q4!uA/u1$be9#5#4#1(3/C$zc5#5.n7.s7.j8.rB(5/
Nat.cast_natAbs 1 m3$h7#2.i1.L!f3(4/
Nat.cast_prod 1 Z2$mt5$1#4$mx3.W1(4/
Nat.cast_smul_eq_nsmul 2 uA$jL#5.m5.i7$mxC#5.v3#0(3(4/XB$urB#7.fB#2#1.uC(5/
Nat.cauchy_induction_mul 2 Z9$xx3.L#8#2#6!W9(5/0&kq6#2#8!Z9(3/
Nat.ceil_add_natCast 4 bP$cy4#C.ZL!uN(3/r3$cB.eQ.WQ.eQ&np3#3#6,nHH#0(4^.WQ&h3#3,nHH#6#0(4^(4/T$Y1\
.XQ$r1.WQ.bM(2$pH.bM.WQ(2!oT(4/W2$ij1#9#8.Y9!eV(4/
Nat.ceil_lt_add_one 1 f6&kb4.X4.y2!d6(3/
Nat.ceil_natCast 1 Z7!y6/
Nat.choose_eq_zero_of_lt._f 1 r6&~n4.s3.y3.Y6!w4!r5!i6(6/
Nat.choose_mul 7 n9&iy4.n5.h5.u5.k5!b8!n7(6/p1$my5#6#4#8#0#1(5/W1&ky4.q9.n5.k5!cB(4/1&jy4.k5.n5.u\
5.h5!dC!n7(6/Y9$vj3#C#A#6(3/d5&my4.pP.nL.tO.vP.yP#1!lQ(7/a1&ly4.iM.kM.rL.pM.rK.nL.tO.wF.nN.jJ.tQ.\
xE.nK#3!qQ!kO!pR#2#0!hN(K/
Nat.choose_mul_factorial_mul_factorial._f 14 k5!g5/E!v5/C&yX6.s2.i1.y2!~5(4/e2&_X6.Y7!k8(2/D&zX6.\
Y7.a7.f7!s8(4/i7&~X6._A.X2.aB.eB,oAF#3!tC!aE(8/~2&WY6$YM$M$1$1$1.t6,oLF.Y3(6(1,oLF,pLF!dJ(4/q5&XY\
6.mL.mf1.pL.yJ.tJ!aL(6/_E&bY6._b1#8.uU!cd1(4/7&aY6$gj1#8.sU(2,YQF.iT$YM$d1$1$1$1.b1#8.sU(6(1.uU.Y\
Q#8.dY1.~Z1#7.jT#1!uZ1!WZ1!ra1!ae1#2(H/0&ZY6.dQ,YQF.jT#7.uU$gj1#8.sU(2.YQ#3!ge1(9/2&YY6.dQ,YQF$YM\
$d1$1$1$1.b1.rP.sU(6(1$gj1#8.sU(2.YQ!ie1(6/v2&dY6.zg1.vg1!dh1!Zh1(4/Q&cY6.te1.oA.ye1!sh1(4/
Nat.choose_mul_succ_eq 2 qE&jl6.p7#2.c8.gA.v7.wD#4.t7!WC!lD!dE!i9!cB(D/t2&kl6.p7.t7.v7#4!aG!ZF(6/
Nat.choose_ne_zero 1 U$bN.G!T(2/
Nat.choose_one_right 2 U&z3/w2&zn4.m2#1.i2#0!a3(5/
Nat.choose_pos._f 1 q4&xS.W4!k4(2/
Nat.choose_succ_right_eq 1 k5&lu7#1.Z1.e1#0!i5(5/
Nat.choose_symm_of_eq_add 2 a2&gn6#3#2#1#0(4/l2$bZ9.k1#2$Zu2#2#3(2(3/
Nat.clog.go_spec 4 gT$kc9#9.wO(2/oJ$Yc1$1.of1(2/m2$r3._f1!gp1(2/t8$r3.Ys1#0(2/
Nat.cons_self_properDivisors 1 x2!q2/
Nat.coprime_add_mul_left_right 3 a4$ap1$1.d1.j2.l1!_3(5/0!a4/0!b4/
Nat.coprime_add_mul_right_left 3 e4$ap1$1.e1.l2.m1!Y4(5/0!e4/0!f4/
Nat.coprime_add_self_left 3 v3$ap1$1.S.Z2.a1!p3(5/0!v3/0!w3/
Nat.coprime_add_self_right 3 r3$ap1$1.R.X2.Z1!l3(5/0!r3/0!s3/
Nat.coprime_div_gcd_div_gcd 2 h4&l3.p2.X3!Z4!p3(4/0!h4/
Nat.coprime_mul_iff_left 2 c4$ca5#5#3#4#1#0(5/0!c4/
Nat.coprime_mul_iff_right 2 m4!f4/2$i5.J.T.P!y1!o4(5/
Nat.coprime_mul_left_add_right 3 a4$ap1$1.d1.j2.l1!_3(5/0!a4/0!b4/
Nat.coprime_of_dvd 1 m4!l4/
Nat.coprime_pow_right_iff 1 v3!o3/
Nat.coprime_zero_left 1 e2$ae1.D.M!W2(3/
Nat.coprime_zero_right 1 e2$i3.D.M!W2(3/
Nat.decidableExistsLT._proof_5 1 k3$kA.U!f3(2/
Nat.decidableForallFin._proof_1 1 g1#1$y6#3#0(2$jZ1#3#0(2(2/
Nat.decidableForallFin.match_1 1 a1#0$y6#3#1(2$jZ1#3#1(2(2/
Nat.decidableLoHi._proof_1 1 l2$Wd3#2#5#6#1#0(5/
Nat.digits._proof_3 1 X5&yn3#0(1/
Nat.digitsAux.eq_2 1 Z3!_2/
Nat.digitsAux.eq_def 1 Z8!w7/
Nat.digitsAux_def 1 z8!t8/
Nat.digits_add_two_add_one 1 Y9$eZ9.P!r1#0(3/
Nat.digits_def' 3 k3&ny4/T&oy4/b5&yn3#1(1/
Nat.div_add_mod' 1 v2&fz8#0.Y1.m1#1!u2(5/
Nat.div_div_eq_div_mul 6 g5&~k4.p2.m2!X5!o4(4/Z4&y3.j8!g9(2/l3$hx3.e6#4(2/2&fn9.g6#4#5#6!~C(5/h2$\
hx3#6.rA(2/1&gn9.k6#4#5#6!kF(5/
Nat.div_div_self 3 r4$yz2$1$sC#6#2#0(5/P$Yi2$1$sC#6#2#0(5/8&Y1.w2#6!n5(3/
Nat.div_eq_iff 1 s6$i5.w2.d4.o2!r4!r6(5/
Nat.div_eq_iff_eq_of_dvd_dvd 2 ~5&t2#6.l3!_5(3/1$x1._1.k1!v2!W6(4/
Nat.div_eq_of_eq_mul_right 1 Z3&Y1.p1#2!y2(3/
Nat.div_eq_of_lt 1 u4&qR.N.v2!k3!m4(4/
Nat.div_eq_of_lt_le 1 y4&Xo4#2#4#3#0#1(5/
Nat.div_eq_sub_div 1 u4&l2.a1.w2.x1!t3!m4(5/
Nat.div_eq_zero_iff 3 g7!f7/0!g7/s3.r8&y3,b9H;tAH(2^/
Nat.div_gcd_pos_of_pos_left 1 a3&r_6.a1#2!q2(3/
Nat.div_gcd_pos_of_pos_right 1 e3&r_6.e1#2!u2(3/
Nat.div_le_div_right 1 ~3&m3.o2.q1.s1!z2!w2(5/
Nat.div_le_iff_le_mul 2 e6!X6/1$i5.n2.Y4.h2!n4!f6(5/
Nat.div_lt_iff_lt_mul 1 e4$i5.t1.Z3.j1!d4!v3(5/
Nat.div_lt_of_lt_mul 1 d3&mu7#3#2#1.v2.Y1#0!a3(7/
Nat.div_mul_cancel 1 r2&vc5#2.W1#1!j2(4/
Nat.div_mul_le_self 1 _2&Zx8#0.k1(2/
Nat.div_one 1 W4&Wd9.e3.~1#1#0!x3(5/
Nat.div_pos 2 Z3&hn9#4,e1F#1#0(4/X4$qw1#3(1/
Nat.div_self 1 j3&oz9.x1.v1!p2!i3(4/
Nat.divisorsAntidiagonal.match_1 1 l6#0$nB$1$1#3(3$a9$1$1#3(3#2#1(4/
Nat.divisorsAntidiagonal_zero 2 a5$q6.r4$qF.q4$_6$1.D(2(2(2/G$ZR.c1.f1$kA.c1!g5(2$lp1.4#0(2(4/
Nat.divisors_one 1 g4$p4.n3$aX1(2/
Nat.divisors_prime_pow 2 Y9$Xt1#0#2(2/H$Y1._3$r1.f3.y3(2$pH.y3.f3(2$x1$F$S.f3.y3(3$r1.f3.y3(2$eV.\
f3.y3(2!k9(4(4/
Nat.divisors_zero 2 y3$q6.j3$qF.i3$_6$1.A(2(2(2/G$ZR.Z1.c1$kA.Z1!Y4(2$lp1$1#0(2(4/
Nat.dvd_div_of_mul_dvd 1 g5&yS#6#8#7#1#0(5/
Nat.dvd_of_mem_primeFactorsList 1 X4$x1.t2.j1!x3#1(4/
Nat.dvd_of_mod_eq_zero 1 ~3&pa3.g3#2#3.q2#1#0(6/
Nat.dvd_of_mul_dvd_mul_left 1 i3&jp3#6#4#5#1#0(5/
Nat.dvd_of_primeFactorsList_subperm 1 oD&py4.yC#9$~a3$1$cV$hv1.rA(4.Z7$~a3$1$cV$hv1.qA(4#2!eD!s9!\
oC!Z8(A/
Nat.dvd_prime_pow 1 _6$i3.i2.r1!s6(3/
Nat.emod_pos_of_not_dvd 1 z1$x1.S.f1$XH.R.e1!v1(3#0(4/
Nat.emultiplicity_eq_card_pow_dvd 4 d8$rY2.f3(1/pD$za5.uK#6#C#5#0(5/0$al2#C!xL(2/i3!eP/
Nat.eq_mul_of_div_eq_left 1 W3&gj1#4#3#2!u2(4/
Nat.eq_mul_of_div_eq_right 1 ~2&Zz1#3.g1#4#2!t2#0(6/
Nat.eq_of_mul_eq_mul_right 1 q2&qa3#4#3#2#0(4/
Nat.eq_one_of_dvd_coprimes 1 z2$nc3#3!y2(2/
Nat.eq_prime_pow_of_unique_prime_dvd 1 Z7&qy4.Y3#4.k4.w1!s3!Y5!W7(7/
Nat.eq_two_pow_or_exists_odd_prime_and_dvd 1 h6$Y1.h3.g3$cJ.e3.g3!b4(3$Y1.g3$F$1$k1$1$1$1$bE$1$fE\
(2.Y3.i1(6.b6(3$xY2.Y3(1$_6$1.b6(2(4(4/
Nat.eq_zero_of_dvd_of_div_eq_zero 2 u3&zw4.l1#3#0(3/0&ll6.l1#3#2!h2!u3(5/
Nat.eq_zero_of_dvd_of_lt 1 o2$~t2#2#3#0(3/
Nat.eq_zero_of_gcd_eq_zero_right 1 k1&n3.N.R#0!h1(4/
Nat.eq_zero_of_not_pos 1 Z1&dc1#1#0(2/
Nat.even_iff 2 v3&nu7#3#1#0(3/G&i1.c3.~1!W4!y3(4/
Nat.exists_coprime 1 a7&Xd9.t3#1(2/
Nat.exists_eq_add_of_lt 1 k3&pz9#2.p1#1!c3(4/
Nat.exists_testBit_ne_of_ne 10 b8$r3.s7$xo1$f7$_6$y1$f7(2(2(2/1$xo1.x6#0(2/f6.fB$k6$V$1$l2$1$W4$1\
$Z6$1$g5(2(2(2#5#7(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#7#5(4$s5$jI$1$g5#5#7#4(5$V$1$l2$1$W4$1$Z6$1$g5(2\
(2(2#5#7(4$j8,f1I&Yo4#6#8,z1I,WBI,yAI,aBI#0#1#2;xDI,hEI(B(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#7#5(4$j8\
,f1I&Zo4#8#6,z1I,WBI,yAI,aBI#0#1#2;xDI,hEI(B(2^(6^/jA.xJ$F$y1,yKH,ZLH(3$k6$V$1$l2$1$W4$1$Z6$1$g5(\
2(2(2,gII,vJI(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,vJI,gII(4$s5$jI$1$g5,gII,vJI#1(5$V$1$l2$1$W4$1$Z6$1$g\
5(2(2(2,gII,vJI(4$j8,f1J&ao4,gIJ,vJJ#0#4(4(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,vJI,gII(4$j8,f1J&ao4,vJ\
J,gIJ#0#6(4(2^(6^^/Q$r3.xJ#4(2/V$iP.~K.YL#1(3/D$r3._Q$fO$aD$_6$y1$aD(2(2(2/b1$r3.xJ#4(2/M$iP.iJ.x\
K#3(3/k1.xJ$F$y1,yKH,ZLH(3$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,gII,vJI(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,v\
JI,gII(4$s5$jI$1$g5,gII,vJI#1(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,gII,vJI(4$j8,f1J&bo4,gIJ,vJJ#0#6#4(5(\
2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,vJI,gII(4$j8,f1J&co4,vJJ,gIJ#0#6#4(5(2^(6^^/
Nat.exists_testBit_of_ne_zero 4 p8.b5$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#5,BH(4$V$1$l2$1$W4$1$Z6$1$g5\
(2(2(2,BH#5(4$s5$jI$1$g5#5,BH#3(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#5,BH(4$j8,BI&Y3#6#0(2(2^$V$1$l2$1$W\
4$1$Z6$1$g5(2(2(2,BH#5(4$j8,BI&ry4#6,_4I,w4I#0#2#1,k8I(7(2^(6^/u1!ZA/Z2$iP.bB.fB#0(3/6!nC/
Nat.factorial_mul_pow_le_factorial._f 3 d4&ou7.t2#1(2/W5&qu7.W2.b2#2.f2#1.l4!c9!w7(8/2&pu7.p4#2#1\
.f2.W2.l4!g6!e9(8/
Nat.factorization_choose 1 e7&o2.p4.e4.o1!i6!d7(5/
Nat.factorization_choose' 9 ~7$cx3#4#3(2/p7$bN.b8!oF(2/Q$wY2.c2.W6!hG!jG(4/0$bN.h8!kG(2/l1$Wy5.b8\
.c2.W6(3/aF&kj1.dW1.hW1.aW1!~W1(4/w1&jj1.gJ.bN.zQ.gR.eM.gM.tO.Z9.wS!bS!lO!oQ!jY1!kV!gX1(F/2&ij1.d\
I.gJ.Z9.k8!yJ!XZ1(6/4&hj1.e8.k8.Z9!cZ1(4/
Nat.factorization_choose_le_log 3 e3&dP._1.X2#0(3/j3!j6/k4&cT.r4.p9.z6!mA!aB(5/
Nat.factorization_def 5 q8$Y1.W7.s6!q7!p8(4/Z7!fF/U$qo2.pD.g9$gl2(3/8&zm2.X2.d3!_G(3/3&eo1.l1.U.Y\
1!h2!ZH(5/
Nat.factorization_div 5 z6$al2#3#0(2/6!W7/g6$pxC.c1.m4.l8!W9.f2!g9.~A(7/r2$ar1$1$pl1(2/b5$bN.XA!g\
L(2/
Nat.factorization_eq_zero_iff 1 W7$i3.z4.u1!u6(3/
Nat.factorization_eq_zero_of_not_prime 1 c3$p4.n1#0(2/
Nat.factorization_factorial._f 2 sI&ei1.wH.yH(2/s8&s_6.oC.hC.h4.q4$w1$1$1$__2$1$af2(2.j4$1$u5$1$m\
W1$1$kb1$a1$1$1$1,x2H#A#0(6,XBH(4$_t2$a1$1$1$1,x2H#A#0(6,XBH(2$m1$1%1$uA$1$zL$1$yM$1$af2(2(2(2(3$\
m1$1%0$i2$1$xm1$1$lW1$1$pO$1$~J$1$yM$1$af2(2(2(2(2(2(2(3(5^(5.aP.WC.bB!zN!pK!_P!nP!iR!vI(E/
Nat.factorization_factorial_eq_zero_of_lt 2 s3!j3/a9&bh7.t9$q2.c8$1.P.g8.eC#5(6!fB!nC(4/
Nat.factorization_gcd 3 f6$al2#9#1(2/z3$agC.U.j1.j8.v4.o5#1#0(7/l2!mC/
Nat.factorization_lt 1 X5&WH.a2$Zu6$1$ks9$1$YK$1$W4$1$lQ(2(2$ab5(3(2#3!p4!W5(5/
Nat.factorization_mul 3 k6$_j8$1.g3.p4.f5!i6#0(6/a2$ht7#5#4#3#2#1#0(6/b1&ru7$q2.f1$1.a2.f2.p2#0(6\
.l3$q2.f1$1.a2.f2.v1#0(6.o3.g5.n2.q4.t2!i9!m9!r6!v4!~8!k6(E/
Nat.factorization_pow 2 lA&YT$a1$1$1$1.~E.l8.o7(6$a1$1$1$1.R.l8#3(6$kW1$1$hA.l8#3(4(3/wC$x6.A$c7$\
1.A.A$Y9$1.A$wI.A$sI.A.X3(2(2(3.a6.f6(6$M.A.A.A$p8.A$pk1.A.Z3(2(2.f6$c7$1.A.A$Y9$1.A$wI.A$sI.A.X3\
(2(2(3#2.f6(6(6$WvC.A.X3.f6#2(4(4/
Nat.factors_eq 3 o9$qX9#1!n9(2/0$ez9$1$qc3$Yu2#1!o9(5/y2$x1.u4.h4!l5!lC(4/
Nat.factors_lemma 1 n1$Xd9#0(1/
Nat.findGreatest_eq_iff 4 x9$wJ.r2.v2!w9(3/0$i5.c2.v2.r2!_3!x9(5/ZA&k2#7#9#0(3/~1$i5.nK.eL.zB!sL!\
~L(5/
Nat.findGreatest_eq_zero_iff 2 o4$q6.t3$qF.s3$_6$1.O(2(2(2/R$i3.P.j1!c5(3/
Nat.find_eq_zero 1 i4$i3.U.W1!a4(3/
Nat.find_le 1 ~1$yZ9#3#2#1#4#0(5/
Nat.finiteMultiplicity_iff 4 tA$al2#3!sA(2/j3$am3$F$1#6.W1(3$F$1#6.M(3#2#1$x1$~1$1$l6#6.M(4$Z2$F$\
1#6.W1(3$F$1#6.M(3(2$va9#6(1#0(4(5/w4$dv3$1$hA#4.y9$k2$cv3$1$hA.y9(3$F$1.y9.M(3$Yk3.y9(1!vH(4(5/j\
1$x1.g1.a1!Z2!jK(4/
Nat.floor_eq_iff 3 o7$ubB#6#5.i2#3#2#1#0(7/y2$kb2#6.c3#1.z7(4/z3$cB.n2.wA.n2$Y7,t4H,vAH&b1,l2H#2#\
0(3&do4,l2H#2#0(3(4^.wA$oL,l2H#2&fi1,l2H#2#0<1Q(3&w3#2,l2H#0<0Q(3(4^(4/
Nat.floor_eq_iff' 2 eA$kb2#7.W3#2.s7(4/W4$cB.e2.pA.e2$Y7,o4H,oAH&b1,c2H#3#0(3&do4,c2H#3#0(3(4^.pA\
$oL,c2H#3&fi1,c2H#3#0<1Q(3&w3#3,c2H#0<0Q(3(4^(4/
Nat.floor_mono 1 r5&dP.p3.r3!l5(3/
Nat.floor_natCast 1 e7!X7/
Nat.four_dvd_or_exists_odd_prime_and_dvd_of_two_lt 3 h5&su7/f2&tu7/d8#6/
Nat.four_pow_le_two_mul_self_mul_centralBinom 8 l4$_b1$1$1._2(3/g1&fa8.~2!j5(2/_2&ha8.b8.d8!t8(3/\
I&ga8.b6!y8(2/d4&mx7.WD.YD!oD(3/2&ha8.mC.oC!rD(3/C&ia8.t9!xD(2/s3&ja8.vE#1.yE!oF(4/
Nat.four_pow_lt_mul_centralBinom 8 sE&ha8.~D.XE!qE(3/m2&mx7.pG.rG!bH(3/2&ha8.ZG.bG!eH(3/z2&mx7.sJ\
.uJ!cK(3/2&mx7.cJ.eJ!fK(3/2&ha8.sI.uI!iK(3/J&nl8.g5!pK(2/ep1&ol8#4.tN.s4.iN.eP!fe2!~P!XR(8/
Nat.gcd_add_mul_left_right 1 z2&Y1.d1.X1!s2(3/
Nat.gcd_add_mul_right_left 1 d3&jR.Y2.Y1.c1.V!_2!l2!z1(7/
Nat.gcd_add_self_left 1 v2&uE.b1.e1.j1!u2!m2(5/
Nat.gcd_assoc 1 g1$~Z9.6#1#0!b1(4/
Nat.gcd_div 2 u4&kp3.g4.y2.v1.q1!m4!b4!k4!Y4(8/i4&lp3.v1#3.t1.w6.q1!m6!m7!Z9(8/
Nat.gcd_div_gcd_div_gcd_of_pos_left 1 e3&l3.j1.a1!W3!i2(4/
Nat.gcd_eq_gcd_ab 2 a4&ke5.g1.X2(2/g1&le5.X2.g1(2/
Nat.gcd_eq_iff 1 c5$x6$1#7.s4$Wa9#6#5#7#3#1#0(6(4/
Nat.gcd_eq_one_iff 1 Y5$i3.I.X1!w4(3/
Nat.gcd_eq_right 1 Y2&c1.F.K#1!f1!w1(5/
Nat.gcd_mul_lcm 1 Y3$xa5.H#1!z2#0(4/
Nat.gcd_mul_left 1 x6&qe5.X4.g5#6.c4.h4!z5!v6!Z5(8/
Nat.gcd_mul_left_add_right 1 w2&Y1.c1.X1!p2(3/
Nat.gcd_mul_left_left_of_gcd_eq_one 1 z2&Y1.e1.Y1!s2(3/
Nat.gcd_mul_right 1 a4&gj1.Z2#1.P!y3(4/
Nat.gcd_mul_right_left_of_gcd_eq_one 2 W3$da5#3#2#0(3/O&ZK.7.Y1.V.b1!m3!y1!X3(7/
Nat.gcd_mul_right_right_of_gcd_eq_one 1 ~9$lX9.G#8#F$Xa9#8(1$cl2#F(1#4(6/
Nat.gcd_pow_left_of_gcd_eq_one 1 z5$mX9#2#1#3#0(4/
Nat.gcd_pow_right_of_gcd_eq_one 2 X3$da5#2#1#0(3/8&ZF.a1.f1!_1!Y3(4/
Nat.gcd_right_eq_iff 2 j4$wa5.e3#3#1!W4!h4(5/Q$wa5.g3#3#2!z4!c5(5/
Nat.iSup_le_succ 1 k9!o8/
Nat.iSup_lt_succ 1 h7!Y7/
Nat.image_div_divisors_eq_divisors 3 d5!c5/b2!i7/3!j7/
Nat.image_fst_divisorsAntidiagonal 1 pA$wb2$1#2.Z2(3/
Nat.insert_self_properDivisors 2 x6$~s1#1#0(2/k2$x6.G$u5.G.b7.e7.e3.g7(5.e3$da1.b7.e7!~8.G.e3.g7(\
6(4/
Nat.instAntisymmLe 1 Q$uZC$1$lQ(2/
Nat.instConditionallyCompleteLinearOrderBot._proof_5 1 X6$vy5$1$1$~1$1$l6#0#1(4^(2/
Nat.instConditionallyCompleteLinearOrderBot._proof_6 1 i2$x1.j1$s5$_a1.j1#0(2$is9$1$WP$ab5#1(4(4/
Nat.instConditionallyCompleteLinearOrderBot._proof_9 1 s4$vy5$1$1$~1$1$l6#0#1(4^(2/
Nat.instIsMulTorsionFree 1 x1$hj8$1$jz1(2/
Nat.instIsOrderedAddMonoid 1 Y1$ud8$1$e8$WP$bf2(4/
Nat.instIsOrderedCancelAddMonoid 2 X1$vX9#3#2#1#0(4/d1$ra9#2#3#1#0(4/
Nat.instLawfulBEq 1 Y4!v3/
Nat.instLawfulEqOrd 1 Y2$YoA$1$ga6$1$yI(2.6$XoA$1$YK$1$W4$1$Z6$1$g5(2(2(2$l2$1$W4$1$Z6$1$g5(2(2(2\
$ga6$1$yI(2.6$bbC$1$g5(2(6$da9(5/
Nat.instLawfulIdentityHMulOfNat 1 y1$YdA$1$fa9(2/
Nat.instLawfulOrderLT 1 o3$r3.T$cb9#1#0(2(2/
Nat.instLocallyFiniteOrder._proof_1 1 z1$gl2/
Nat.instLocallyFiniteOrder._proof_3 3 Z6$i5.f4.h5.m2!w5!Y6(5/0$i5.w2.f4.m2!u4!Z6(5/0$i5.X2.w2.m2!\
y3!a6(5/
Nat.instLocallyFiniteOrder._proof_5 3 b6$i5.a4.j5.h2!y5!a6(5/0$i5.r2.a4.h2!p4!b6(5/0$i5.s1.r2.h2!\
t3!c6(5/
Nat.instLocallyFiniteOrder._proof_7 3 d6$i5.l4.l5.s2!_5!c6(5/0$i5.W3.l4.s2!_4!d6(5/0$i5.X2.W3.s2!\
Y4!e6(5/
Nat.instLocallyFiniteOrder._proof_9 3 b6$i5.h4.j5.o2!y5!a6(5/0$i5.y2.h4.o2!w4!b6(5/0$i5.Z2.y2.o2!\
_3!c6(5/
Nat.instMulDivCancelClass 1 p1$oa1#1#0(2/
Nat.instMulLeftMono 1 e1$eu6$1$ia9$l6$aa9(4/
Nat.instNeZeroHPow 1 y1$nQ.U!x1(2/
Nat.instOrderedSub 1 a6$tc9#2#1#0(3/
Nat.instStarOrderedRing 1 hB#1/
Nat.instTrichotomousLt 1 a1$rbC$1$g5(2/
Nat.instWfDvdMonoid 6 a8$q6.r7$qF.q7$_6$1.s4(2(2(2/h1$Yk3#0(1/p6,lNF/M$~d4#3(1/a6$ei1$_I.tK.wK.X2\
.zK!iM(6/M$ei1$_I.mC.pC.X2.sC!lN(6/
Nat.isUniformEmbedding_coe_real 1 q1&8/
Nat.lcm_mul_gcd 1 d2&lj1.L.H#1#0!z1(5/
Nat.lcm_zero_left 1 y2$am5.x1.~1!p2(3/
Nat.lcm_zero_right 1 a2$dd9.q1(1/
Nat.le_add_of_sub_le 2 ~4&sy4.m3#2#4.s3#1!i4(6/q1&ty4#3#7#5#6#0(5/
Nat.le_div_iff_mul_le 6 f7$r3.g3#3(2/m3$cB,z7F.a5,z7F&ch7#3#7#6#1(4^.a5&dh7#3,x8H#1(3^(4/k6$i5.nE\
.pD.sE!mG!eH(5/2$i5.xB.zC.uB!gD!hH(5/0$i5.pB.xB.uB!rC!iH(5/h5$cB,vKF.eJ,vKF&ch7#3#6#5#0(4^.eJ&y3#\
3#1(2^(4/
Nat.le_find_iff 1 k4$i3.Q.d1!c4(3/
Nat.le_iff_lt_or_eq 1 y1$Zd6$1$lQ#1#0(4/
Nat.le_log2._f 4 y3$cB.e2.i2.e2&qz9#4;q3H(2^.i2&~S,u1H(1^(4/h5$qo2.C.X6$du2#2(1(3/h3&zE/2$hc5.C.x\
6$va5.g1#4#0!qC(4(3/
Nat.le_log_of_pow_le 1 X4$bh2#6#3(2/
Nat.le_max_left 1 s2&w3#1.E$mN$1$g5#1#0(4(3/
Nat.le_min 1 k2$dd6$1$g5#1#0#2(5/
Nat.le_mul_of_pos_left 1 t1&eY4#1#2!s1(3/
Nat.le_mul_of_pos_right 1 s1&eo4#1#2!r1(3/
Nat.le_mul_self 1 Y3&uy4#0(1/
Nat.le_of_add_le_add_left 1 b3&me5#3#2#1#0(4/
Nat.le_of_add_le_add_right 1 t2.N&eY6#3#2#1#0(4^/
Nat.le_of_mul_le_mul_left 1 b2$_b5.v1.x1#0#3(4/
Nat.le_of_mul_le_mul_right 1 t2&eh7#4#2#3#1(4/
Nat.le_of_not_le 1 W1&Zh1#2#1#0(3/
Nat.le_of_sub_le_sub_left._f 2 l4&pl8$d1$1$1$1.H#3.~1(6$d1$1$1$1.H#3.q3(6#4#1!Y4!X4(6/X2&h_6.j5.n\
5.r5.t5#1!h6!k6(7/
Nat.le_of_sub_le_sub_right._f 1 o5&h_6.i4.n4.r4.t4#1!h5!l5(7/
Nat.le_one_iff_eq_zero_or_eq_one 1 i3$p4.U$x1$F$S.G.T(3.U$eV.G.T(2!b3(4(2/
Nat.le_pow 1 d6$xa9#1$bN#1#0(2#2(3/
Nat.le_self_pow 2 m3$~s1#3#2(2/1&mp3#0.e2!n3(3/
Nat.le_sqrt_of_eq_mul 1 c4&vy4#4#3#2#1!Z4(5/
Nat.le_sub_of_add_le 1 Y6&X_2#3#2#1,o1F#0$dI#1#2(2(6/
Nat.le_sub_of_add_le' 1 z1$~1$1$l6.u1#1(4&qS#1#3#2,i1E#0$dI#2#1(2(6^/
Nat.le_sub_one_iff_lt 1 p1$wJ.e1.b1$ib5#1#2#0(3(3/
Nat.le_succ_iff 2 k1$wa9#2#1#0(3/b1&_S#3#2#0(3/
Nat.le_zero 1 j1$i3.F.K$fb5#0(1(3/
Nat.le_zero_eq 1 m2$cB.F.K.F$oL#1,EH&ze6#1#0(2&~S#1(1(4^.K&gY2#1#0(2^(4/
Nat.log.go.fun_cases_unfolding 2 WA!~9/a9!aJ/
Nat.log.go.match_1.congr_eq_1 1 p2$ns2.m1.d2(2/
Nat.log.go.match_3.congr_eq_1 1 f3$ns2.c2.z2(2/
Nat.log.go.match_3.congr_eq_2 1 l3$ns2.i2.Z3(2/
Nat.log.go_spec 1 wS&c1.uO.kR.sP#4!rS(5/
Nat.log2_lt 1 y4$mt1$1$1$g5$g5#1.L.i1#2!p4(9/
Nat.log2_terminates._f 1 t9&o3#2.i1$k1$1$1$1$bE$1$fE(2#2.E(6#0$iB#2.E(2(5/
Nat.log2_zero 2 z3$qo2.H.q1$mp9(3/A&qR$gb5.H(1$u5$1.a3$nV.q1.H(2$M$1$1$1.Z2$gb5$t2$1$1$1.i2.H.q1(\
6(1.r2(6.H(5!y2!_3(4/
Nat.log_anti_left 1 t3&dP.c2.e2!_2(3/
Nat.log_eq_iff 7 n7$~x5.Z4#5(2/t2!YA/u3$x1.mD.qD!_D#1(4/2$x1$Z2.rC.iB(2.cB$rt1.rC.WB.iB.ZB!fD!xB(\
6!YE(4/w9$wb2$1.C#6(3/r1$h_2$1$jU#7#6$di1$1$jU$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1(5(5(3#2(6/x3$\
h_2$1$jU#7.v5$di1$1$jU$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1(5(5(3$hj1#6(1(6/
Nat.log_eq_of_pow_le_of_lt_pow 1 i4&ql8#5#7#0(3/
Nat.log_eq_zero_iff 2 q7$Y1.b6$r1.k2.g2(2$pH.g2.k2(2!j7(4/l2$cB.d1.n1.d1$mM,g1H,m1H&gb2#3#1(2(3^.\
n1&y3,X1H;a9H(2^(4/
Nat.log_monotone 1 m3&dP.o1.~1!g3(3/
Nat.log_of_lt 4 W3&y3,o3C$jdB(2/Z2,_3F&y3,o3E;q4D(2^/v4,r7D$dL,_6C$j8,MH&Xh2#B#C#8#A#1#6(6(2(2^/r\
2,r7D$dL$F$1$a9$1$1$lB$1$1$t2$1$1$1,nAH#5#8(6,WBC(4(3,MH(3$j8,MH&Xh2#B#C#8#A#1#6(6(2(2^/
Nat.lt_add_of_pos_left 1 ~1&sZ3#2#1#0(3/
Nat.lt_add_one_iff 1 h1$tx3#1#0(2/
Nat.lt_div_mul_add 2 t3$x1.w2.w1!l3!s3(4/0&rl8#2.l1#1!t3(4/
Nat.lt_find_iff 2 j3$Xt1#0#1(2/G$i3.Q.d1!s3(3/
Nat.lt_floor_add_one 1 v4$jh3#4#3.Y2(3/
Nat.lt_iff_add_one_le 1 h2$wJ.Z1.A!a2(3/
Nat.lt_iff_le_and_ne 1 x1$khC$1$lQ#1#0(4/
Nat.lt_log2_self 2 j3&ki1.w1$Wb9(2/A&az1.z1!k3(2/
Nat.lt_mul_div_succ 2 q3$x1.s2.x1!i3!p3(4/0&Yv2#1.l1#2!q3(4/
Nat.lt_of_add_lt_add_left 1 u2.M&ra3#1#3#2#0(4^/
Nat.lt_of_add_lt_add_right._f 1 o3&np3#4#2#3#0(4/
Nat.lt_of_div_eq_zero 1 w3$x1.p1.a3!s3#1(4/
Nat.lt_of_mul_lt_mul_left 1 n5$c6$V$1$o4$E$1$1$1.C.f5#5(6$E$1$1$1.C.f5#4(6(4.s1$hdB.f5#5#4!k5(4#0\
(4/
Nat.lt_of_mul_lt_mul_right 1 g2&t_6#2#3#1#0(4/
Nat.lt_of_pow_dvd_right 2 j3!i3/J$oa1#5#2(2/
Nat.lt_one_iff 1 a2$i3.O.T!_1(3/
Nat.lt_or_eq_of_le 1 X1$kiC$1$lQ#2#1#0(5/
Nat.lt_or_gt_of_ne 1 z1$jI$1$g5#2#1#0(5/
Nat.lt_pred_iff 1 y2$mt1$1$1$g5$g5.B#1#0.F$mc9#0#1(2(9/
Nat.lt_sub_iff_add_lt' 1 x1$ce6$1#2#0#1$g5$tY2$XW2$sc3(8/
Nat.lt_sub_of_add_lt 1 h2&bz1#3#2#1#0(4/
Nat.lt_trichotomy 1 w2$be6$1$g5#1#0(4/
Nat.map_div_right_divisors 1 nG$Y1,uCF,tCF$cJ,qCF,tCF$x6$1#8,oCF$_a5#8#6#5#1#2(5(4(3#0(4/
Nat.map_swap_divisorsAntidiagonal 2 v6!u6/1$em7.6.N.M!w6(4/
Nat.maxPowDvdDiv._proof_4 3 l3$p4.d2$bh2#1!k3(2(2/S$p4.i2$Y1.i2.g2$eq2.g2(1!k3(4(2/X1$p4.z4!f5(2/
Nat.maxPowDvdDiv.go._unary._proof_1 1 Y2!r1/
Nat.maxPowDvdDiv.go._unary._proof_2 1 W2!p1/
Nat.maxPowDvdDiv.go._unary._proof_3 1 lK$1$1$Q$V$1$o4,CI#0(4$i7$1#1,OI(3(2$F$1$k1$1$1$1,a1J#2#1(6\
,OJ(3$a5$Xa8$c~3$1$1$Q$V$1$o4,CL#0(4$i7$1#4,OL(3(2^(2$1,w1K$c~3$1$1$Q$V$1$o4,CL#0(4$i7$1#4,OL(3(2\
^(2$pt9$1$1$Q$V$1$o4,CM#0(4$i7$1#5,OM(3(2^$c~3$1$1$Q$V$1$o4,CM#0(4$i7$1#5,OM(3(2^(2$1^#0$1$Q$V$1$\
o4,CM#0(4$i7$1#5,OM(3(2$t2$1$1$1,l2N#6#1(6^^(5^$aj5$1$1$Q$V$1$o4,CL#0(4$i7$1#4,OL(3(2^$E$1$1$1,Z3\
K#2#2(6$kb9#3#2#1(3(4$aj5$1$1$Q$V$1$o4,CL#0(4$i7$1#4,OL(3(2^#2#1(4(6&~f2$t2$1$1$1,l2K$t2$1$1$1,l2\
K#3#2(6#2(6$t2$1$1$1,l2K#3$E$1$1$1,Z3K#2#2(6(6$t2$1$1$1,l2K#3#2(6$fZ9#3#2#2(3$iZ9$t2$1$1$1,l2K#3#\
2(6#2$va5#2#3$sa9#2#3$Wy3#3$yE$V$1$o4,CK#2(4$i7$1#3,OK(3#1(3(2$wp1#2#3#0(3(4$tc3,OK#2$tD$V$1$o4,C\
K#2(4$i7$1#3,OK(3#1(3(3(4$tD$V$1$o4,CK#2(4$i7$1#3,OK(3#1(3(4(5(2^^^^/
Nat.maxPowDvdDiv.go._unary.eq_def 2 wG!d3/f3!ZK/
Nat.maxPowDvdDiv.go._unary.induct_unfolding 2 dQ!cQ/N!_Q/
Nat.maxPowDvdDiv.go.eq_1 1 v4!q4/
Nat.maxPowDvdDiv.go_spec 8 XC$bh2#C!WC(2/h3&Zh2#A(1/a1&Yh2.pE.dD.v9.vE#D.p9!fG!kF!pF(9/f1$wp1#D#9\
#7(3/8&ah2.p9#D#9.dD!_H(5/z1$p4.WA$kA.~9!~J(2(2/b5$p4.nM$kA.mM!cP(2(2/z2$p4.lQ$kA.kQ!aS(2(2/
Nat.maxPowDvdDiv.match_1.congr_eq_1 1 y2$~a9#5#4#3#2#1#0(6/
Nat.maxPowDvdDiv_base_pow 2 ~4&op3.b2#0!o4(3/4$zZ1$1$1.i2.o2!~4!Z5(6/
Nat.maxPowDvdDiv_base_pow_mul 1 a7&fY4.h6.h2#3.Z3.r1!w6$lk1$1$hA#4.b2#0(5(7/
Nat.maxPowDvdDiv_of_not_dvd 4 a3$x1.d2$s5$_a1.d2#0(2$sZ9#4(1(4/_5$p4.p7$hj1#2(1(2/w1$Y7.h9.k9&t3#\
6#0(2.w9$j8,a1H&i~1#4#0(2(2^(4/z2$Y7$V$1$o4.~3.ZC(4.hC&wy4#7#1(2.tC$j8,a1H&i~1#5#0(2(2^(4/
Nat.maxPowDvdDiv_of_pow_mul_eq 7 g9$zZ1$1$1.Y5.r5#1!f9(6/_8$x1.gF$s5$_a1.gF#0(2$cl2#7(1(4/o3$Y1.X\
K.WL!oL!xL(4/0$x1.XK.fJ!vK!yL(4/l1!iN/5$x1.bM.XM!uM!oN(4/w3$_b9$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3#9._\
N(6#6.bO!~O!jR(5/
Nat.maxPowDvdDiv_one_right 3 ~2!s2/v1$kA.y3!q4(2/6!w4/
Nat.maxPowDvdDiv_zero_right 1 u3$q6.g3$qF.j2$_6$1.G(2(2(2/
Nat.measurable_floor 1 XA#0/
Nat.mem_divisors 4 l8$uk7$1.x4$WP$cf2(4/0!l8/i1$q6.k9$qF.j9$_6$1.C(2(2(2/r4$p4.bE#0(2/
Nat.mem_divisorsAntidiagonal 7 o9$rB.u5.j8.z5.m8.X6.f6.i6!Z9(8/tB$Y1$Q$F$1$E$1$1$1.b1#8#7(6#A(3.t\
J(2.tJ$cJ$F$1$E$1$1$1.b1#8#7(6#A(3.tJ$x6$1#A$E$1$1$1.b1#8#7(6$_a5#A#8#7#5#2(5(4(3!cL(4/e5$yz2$1$s\
C#5#4#0(5/4$p4.rO!pQ(2/t1!pQ/8$p4.aN!nS(2/N$Yi2$1$sC#5#4#0(5/
Nat.mem_divisors_prime_pow 3 w6$sW1#3#1!u6(3/0$bN.g5!w6(2/7!y6/
Nat.mem_primeFactors 1 z3$lb9#1#0(2/
Nat.mem_primeFactorsList' 3 u5$q6.g5$qF.f5$_6$1.h1(2(2(2/X4$_j3#1(1/4.k8$j8,h1H&i~1#2#0(2(2^/
Nat.mem_properDivisors 2 x7&g3/h4$i3.f1.v1!WC(3/
Nat.minFacAux._proof_1 2 _3$ic3.d2.w1#1(3/9&bX1.n2.j2.h2!d4!_3(5/
Nat.minFacAux.eq_def 2 o8&o2$cZ1$1$V$1$o4.z4.s4(4$oZ1.z4.s4(2$V$1$o4.z4.s4(4,z4H^$R$V$1$o4.z4.s4(\
4(1$cZ1$1$dQ$S$mW1$1$kb1,v3H#2(4(2$_t2,v3H,z4H(2$dQ$S$mW1$1$kb1,v3H#2(4(2,v3I^$R$dQ$S$mW1$1$kb1,v\
3H#2(4(2(1$vc3,z4I.h5(2^(5^(5$1#0$cZ1$1$dQ$S$V$1$o4,z4H$E$1$1$1,PH$dQ$1#0(2#0(6(4(2$oZ1,z4H$E$1$1\
$1,PH$dQ$1#0(2$dQ$1#0(2(6(2$dQ$S$V$1$o4,z4H$E$1$1$1,PH$dQ$1#0(2#0(6(4(2,z4I^$R$dQ$S$V$1$o4,z4H$E$\
1$1$1,PH$dQ$1#0(2#0(6(4(2(1$cZ1$1$dQ$S$mW1$1$kb1$dQ$1#1(2#3(4(2$_t2$dQ$1#1(2,z4I(2$dQ$S$mW1$1$kb1\
$dQ$1#1(2#3(4(2$dQ$1#2(2^$R$dQ$S$mW1$1$kb1$dQ$1#1(2#3(4(2(1$vc3,z4J$M$1$1$1,u1J$dQ$1#2(2,X2J(6(2^\
(5^(5=$1.v3$u5$1$V$1$o4,z4H$E$1$1$1,PH#0#0(6(4$oZ1,z4H$E$1$1$1,PH#0#0(6(2,z4H$u5$1$mW1$1$kb1#0,z4\
H(4$_t2#0,z4H(2#0$vc3,z4H$M$1$1$1,u1H#0,X2H(6(2(5(5=!l8!p7(5/e6&4$1#0$cZ1$1$V$1$o4#2$E$1$1$1,PH#0\
#0(6(4$oZ1#2$E$1$1$1,PH#0#0(6(2$V$1$o4#2$E$1$1$1,PH#0#0(6(4#3^$R$V$1$o4#2$E$1$1$1,PH#0#0(6(4(1$cZ\
1$1$mW1$1$kb1#1#3(4$_t2#1#3(2$mW1$1$kb1#1#3(4#2^$R$mW1$1$kb1#1#3(4(1$vc3#4$M$1$1$1,u1J#2,X2J(6(2^\
(5^(5=(1/
Nat.minFac_le_of_dvd 1 r3&s3#3.W2#1$nb5(4/
Nat.minFac_lemma 1 e3&WT.P(1/
Nat.minFac_pos 1 b2&uu7.r1.Y1$nb5!y1(4/
Nat.minSqFacAux._unary._proof_2 2 v4$ic3._2.n1#1(3/5&bX1.i3.e3.Y3#0!v4(5/
Nat.minSqFacAux._unary._proof_3 2 c4$ic3.l2.b1#1(3/5&bX1.v2.r2.p2#0!c4(5/
Nat.minSqFacAux._unary._proof_4 1 h2$ob9#2#1#0(3/
Nat.minSqFacAux._unary.eq_def 4 g6$pb5#5#4#2(3/b2.e4/i5$pb5.cA.ZA#1(3/sD!pR/
Nat.minSqFacAux.eq_1 1 a5!~4/
Nat.minSqFacAux_has_prop._unary 7 ~W1!bV/e1&hn1#D#0(2/p7&rh4#J#D#A(3/X4$j8.F&sh4#Q#K#0#H(4(2/y4$i\
c3.qn1.k1#J(3/5&bX1.Yo1._n1.un1#0!xo1(5/Y6$xb5#I#L#I#1#0(5/
Nat.minSqFacProp_div 7 n6!m6/M!d7/B$c6.h7.t6!n7#3(4/I$nZ9#A.N#B!c8(4/5$k2.a5.h5!x5!i8(4/l4$xb5.yA\
#D#C#A#1(5/d2$mZ9.zD#H#G#E(4/
Nat.minSqFac_has_prop 1 qB&zE/
Nat.min_comm 3 j3&2.W1#2.T!c3!r2(5/t1&2.W1.w3.T!_4!f4(5/N&2.W1#1.T!v5!l5(5/
Nat.min_le_right 1 Z3&w3.D#0$ot1$1$g5#1#0(4(3/
Nat.min_zero 1 g3$pb9#0.G$_p1#0(1(3/
Nat.modEq_iff_dvd 3 X8$bx4.K.Y1(2/0$i5.o5.o6.Z1!X7!X8(5/3$i5.s1.u2.Z1!e3!b8(5/
Nat.modEq_zero_iff_dvd 1 u3$ta5#1#0(2/
Nat.mod_add_mod_eq 3 i5&cz1.l3.n2.p2._2!a5!d4(6/w5$Zl2.W8.u1.Z8$_p1.W8(1$x6$1$k1$1$1$1.K$d1$1$1$1\
.dD.W8.u1(6.u1(6$d1$1$1$1.dD.W8.u1(6$rb9$d1$1$1$1.dD.W8.u1(6(1(4(5/z4&dz1.wC.iD.gD#3.qC.sC!aE!_F!\
gF(9/
Nat.mod_eq_mod_iff 1 eC&Zv2#3#1.~9.v4#2#0(6/
Nat.mod_eq_zero_of_dvd 1 r3&y3.Y2!k3(2/
Nat.mod_le 2 k2&pF.Z1#2!e2(3/f2&pF.l3#3!p4(3/
Nat.mod_mod 1 Y2&Y1.I.G!v1(3/
Nat.mod_mod_of_dvd 1 a7&t2.l5._4!z6(3/
Nat.mod_mul 2 p5&oe5.w2.r1#2.d1!i5(5/2&ne5._2.d1#2.w2.S.r1!r4!w3!p5(9/
Nat.mod_mul_right_div_self 4 W5$lZ9.z2(1/y2&2._6.Z6.y6!u7!r7(5/s6&fY6.hC.YD.X6!mD!kE(5/2&2.b6.s8.\
X6!wA!sE(5/
Nat.mul_add_div._f 3 z4&vu7.e3.v2!p4(3/WA&xu7.Z7#1.x7._9.w9.v2!i8!nA!aD!pC(A/1&wu7.k5#1.v2!~E(4/
Nat.mul_add_mod' 1 e3&Y1.o1.g1!X3(3/
Nat.mul_add_mod_of_lt 1 Y3&c1.k1.p1#1!f2!w2(5/
Nat.mul_add_mod_self_left 1 b3$sb9#2#1#0(3/
Nat.mul_div_cancel 1 c4&rz9._2.a2#3!i3!a4(5/
Nat.mul_div_cancel' 1 y3&nj1.X3#3.f2#2#0!u3(6/
Nat.mul_div_cancel_left 1 a3$xb9#2#1#0(3/
Nat.mul_div_eq_iff_dvd 1 d6$cB.d1.c2.d1$wp1#1#2&bh2#1,a1H#2,z1H#0;c3H(6(3^.c2&ch2#1,a1H,z1H#2;c3H\
$rb5#1#2#0(3(6^(4/
Nat.mul_div_le 3 Z3&av2#2.Y2(2/v1$hx3#3#1(2/0&bv2.n1#1#3!z4(4/
Nat.mul_div_left 1 a3$vb9#2#1#0(3/
Nat.mul_div_mul_left 1 k3&eo1.o1.g1.j1!l2!j3(5/
Nat.mul_divisors_filter_prime_pow 3 WK$p4.lI$yb5#5#4#2#1(4(2/h2$p4.ZM#2(2/W1$p4.aN#1(2/
Nat.mul_dvd_mul 1 n7&xy4#8#6#9#3#7#1!_3(7/
Nat.mul_dvd_mul_iff_left 1 w3$xkC$1$jU$dy4$1$aY1$1$p6$1$y5$1$jU(2(2(2$u2$1$p6$1$y5$1$jU(2(2(2$Yu2\
(4#3#2#1$nQ#3#0(2(7/
Nat.mul_dvd_of_dvd_div 1 q5&ml6#5#6#1#4!o5(5/
Nat.mul_eq_left 1 i2$ae2$1$1.R$_lC$1$cV$u2$1$sC(2$dy4$1$cV$u2$1$sC(2$Yu2(4#2#0(6#1.X1#2!W2(8/
Nat.mul_le_mul_right 1 a2&iq5#1#3#2!u1(4/
Nat.mul_le_of_le_div 3 f3&yu7#4#2#3#0(4/i1$oa1#4#0(2/6$x1.n3.w1!t4#1(4/
Nat.mul_le_pow 3 q2&yu7#1,p1F#3#0(4/h3&ka8#5.X4#2#0(4/x1&la8.q6#6.u6#3!l7!x7(6/
Nat.mul_left_cancel 1 n4$vZ9#3#2#4#1#0(5/
Nat.mul_left_cancel_iff 1 b2&xC#2#1#4#0(4/
Nat.mul_left_comm 1 h3&Yd9#2#1#0(3/
Nat.mul_lt_mul'' 1 o1$oa1#2$xc3#4#2#0(3(2/
Nat.mul_lt_mul_left 5 o7$cB,~2F,Y3F,~2F&sz9#4#7#6#0#1(5^,Y3F&tz9#7#6#4#0#1(5^(4/s3&uz9#3#9(2/V&uz\
9#3#8(2/m3&vz9#5#B(2/E&vz9#5#A(2/
Nat.mul_lt_mul_of_lt_of_lt 1 S$~b9#5#4#3#2#1#0(6/
Nat.mul_lt_mul_of_pos_right 1 o2&pp3#2#4#3!c2(4/
Nat.mul_lt_mul_right 1 Y4$olC$1$cV$u2$1$sC(2$WP#3#2#1$gk2$1$ZM$lQ$yp1(4$qt2$1$sC$lQ$rt2$1$aY1$1$s\
C(2$u2$1$sC(2$g5$gk2$1$ZM$lQ$yp1(4(5(4#0(A/
Nat.mul_mod_left 1 x2$rb5#0.P$ix3#0#1(2(3/
Nat.mul_mul_mul_comm 1 n3&Zf4#3#2#1#0(4/
Nat.mul_ne_zero_iff 2 Y4!x3/1!Z4/
Nat.mul_pow 1 XE&kF$a1$1$1$1.F,TF#0(6.c1$a1$1$1$1.F#1#0(6$Xc2$1$vY2#2#1#0(5(4/
Nat.mul_right_cancel 1 n2&qa3#4#3#2#0(4/
Nat.mul_right_comm 1 h3&ma8#2#1#0(3/
Nat.mul_right_inj 1 V$oa1#3#0(2/
Nat.mul_self_lt_mul_self_iff 1 u2$mt1$1$1$g5$g5.M.I#0#1$Yc9#0#1(2(9/
Nat.mul_sub_div 8 s2&fz1#4#3#2#1#0(5/0&ez1#4#2!s2(3/n4&gz1.W4#3.t4.c4!l5!e7(6/a3&jz1#4#3#2#1(4/0$\
Y1.f9.n9!WA!kA(4/0$dy3.t7$ay3.v3#2!lA(3(2/u1&iz1.t7#3.tA.p7.u7!ZB!dC!mA(8/1&hz1.c4.p7.W4#3!r8!fC(\
6/
Nat.mul_two 1 X3&dh2#0(1/
Nat.multiplicity_choose_aux 3 j8$Xl2#4#6#2(3/c3$sX9#4.y6$a1$1$1$1.f9#7#1(6$sW1#7#1;bBA(3(4/g3&gY4\
$w1$1$1$e8.i1$1$M$1$1$1,rCH$t2$1$1$1,r1H#3$a1$1$1$1,d2H#6#0(6(6$t2$1$1$1,r1H.d3$a1$1$1$1,d2H#6#0(\
6(6(6^(5.l4.o4$w1$1$1$__2$1$af2(2.i1$1$u5$1$~1$1$l6$a1$1$1$1,d2H#6#0(6$M$1$1$1,u2H$k1$1$1$1,s3H#3\
$a1$1$1$1,d2H#6#0(6(6$k1$1$1$1,s3H.d3$a1$1$1$1,d2H#6#0(6(6(6(4$nV$a1$1$1$1,d2H#6#0(6$M$1$1$1,u2H$\
k1$1$1$1,s3H#3$a1$1$1$1,d2H#6#0(6(6$k1$1$1$1,s3H.d3$a1$1$1$1,d2H#6#0(6(6(6(2$m1$1%1$uA$1$zL$1$yM$\
1$af2(2(2(2(3$m1$1%0$i2$1$xm1$1$lW1$1$pO$1$~J$1$yM$1$af2(2(2(2(2(2(2(3(5^(5._4.eD.c5.l2!bE!lE!uD!\
s8!tB(D/
Nat.ne_iff_lt_or_gt 1 r1$kmC$1$g5#1#0(4/
Nat.ne_zero_of_lt 1 p3.W1$j8,PH&bo2#2#3#0#1(4(2^/
Nat.ne_zero_of_mem_divisorsAntidiagonal 1 _3$Xc9._2.W3(2/
Nat.norm_cast_le._f 2 t8&oY4$nu2#5.zG$e2#5%0$f2#5$oV#5$wS#5$xS#5$no3#5$nX4#5.s6(2(2(2(2(2(2(3(3.z\
3.~3.W3!t6!g6!a8(7/i8&fh7.bA.g3.W3.m9!XH!yD(6/
Nat.not_dvd_divMaxPow 3 h3$p4.z2#0(2/5$Y1.X2.W2$cJ.z1.W2#1(3#0(4/X2$kA.Z1!l5(2/
Nat.not_ofNat_le_one 1 p4$Xg4#7.Y2.t2.i2$fc9#7#6#5#4#3#2#1#0(8(5/
Nat.ofBits_lt_two_pow 1 e6&re5._2.d4.d5.j3.g3!j5!c6!y5!p5(9/
Nat.ofDigits_monotone 1 c4!m3/
Nat.ofDigits_one 1 b4&zu7.m3.y1#2#0(4/
Nat.ofDigits_singleton 1 h3&sl8#0#1.c2!X3(4/
Nat.ofNat_pos' 1 w4$~x3#1!v4(2/
Nat.one_and_eq_mod_two 5 wC$cq2$1$yI.W7(3/g1$q6.WA$fO._9!~D(2(2/f3$q6.t5$fO.r5!gH(2(2/e2$iP.v9.y9\
#1(3/B$r3.WA!zJ(2/
Nat.one_ascFactorial._f 2 l5&ta3.y1#1.Q.O!c5!x3(6/0&sa3.w1#1.O.y1!c3!l5(6/
Nat.one_div_cast_pos 1 l6$WdA#5#4(2/
Nat.one_le_cast 1 t5!m5/
Nat.one_le_pow 1 X3&u3.a2.f1!s2!W3(4/
Nat.one_le_two_pow 1 Y3$Yc5#0.U$Zp9(3/
Nat.one_lt_cast 1 v5$phC#6$1.W2$WP.r2.j2#0.X3$tY9#6#5#4#3#2#1#0(7$dc9#6#5#4#3#2#1#0(7(A/
Nat.one_lt_pow_iff 4 h3$i3.p1.r1!~2(3/b1$i3.m3.o3!d4(3/e2&wz9#0(1/7$nT.b5.d5$Zc5#3.Y5#2!w6(4!w6(4/
Nat.one_lt_two_pow 1 o5&eh2.g1.X2!X5$kW1$1$hA.d1#1(4(4/
Nat.one_mod_eq_zero_iff 3 f4$nT.k3.m3$_6$1.S(2$_6$1.K(2(4/e2$ac5#0(1/g1$ZR.g2.X5$aX1!y7(4/
Nat.one_ne_zero 1 f1$aX1/
Nat.one_pow 1 Z4$c6$jX9.a1.Q(2.S$dZ9.Q(1$nX9.a1.N#0!c1(4(4/
Nat.ordProj_dvd 5 n5$gq2$1$jU#1$di1$1$jU$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1(5(5(3.j2!m5(6/s2!d8\
/d2&se5.Z9.g7.l7.j7!~9!ZA!u9(7/g2#0/l1$dv3$1$hA#2.~1$k2$cv3$1$hA.~1(3$F$1.~1$m1$1%1$q8%1(1(3(3$Yk\
3.~1(1!ZD(4(5/
Nat.padicValNat_def 7 u5$q6.b3$qF.n3#0(2(2/u9$pe4$1$hA(2/4$kA.zD!oF(2/X4&wy1.fH.xI!rJ(3/s1&YT$a1$\
1$1$1$_C$1$1$mD$1$kD$1$wN$1$jU(2(2(2(3.kI.zI(6$a1$1$1$1.n7.kI.xI(6$kW1$1$hA.kI.xI(4(3/I$kA.kH!_L(\
2/y5$x1$r1.~N$mW1$1$kb1#4.oM(4(2.WO$fz2$mW1$1$kb1#4.oM(4.~N!_R(3!ZR(4/
Nat.pair_unpair 4 X8&c1.b4.j4#3!W6!W8(5/h3&_u7#3#2!iB(3/1$_c3.o9#2#2!kB(4/m3&~u7#3.kD#4.tB.xC#2!x\
E!wD(8/
Nat.perm_primeFactorsList_mul 3 W5&ij2.X2#2.~1#3!u4!b4(6/0&xa4.x1.~1.X2#3#2!l3!W5(7/q1$x1.Y6.v5!o\
6#0(4/
Nat.pos_of_lt_add_left 1 X2.K&Zd9#2#1#0(3^/
Nat.pos_of_mul_pos_left 1 x2$pc3#2#0(2/
Nat.pos_of_mul_pos_right 1 d3$pc3#3#0(2/
Nat.pow_add 1 W9&kF$a1$1$1$1.F#2$M$1$1$1.Q#1#0(6(6.W2$a1$1$1$1.F#2#0(6$lk1$1$hA#2#1#0(5(4/
Nat.pow_add' 1 m3&gj1.W1.j1.h1$lk1$1$hA#2#1#0(5(4/
Nat.pow_div 2 p4&XT.Z2.r1.o1!i4(4/0$Y1.a2.o2!o3!p4(4/
Nat.pow_dvd_iff_le_padicValNat 4 m7$p4$mW1$1$tg6$1$dh1$1$hA(2(2.t5#5(4$cl2#5(1(2/0!m7/N$jYB.u3(1/\
v2$nQ#6#0(2/
Nat.pow_dvd_pow_iff 1 x5!q5/
Nat.pow_eq_zero._f 2 g4$q6.y3$qF.x3$_6$1.T(2(2(2/v5$i5.X6.e7.o5!w7!ZA(5/
Nat.pow_gcd_pow 2 WJ&aT.xG.j9!hI(3/4&cD.e9.fA.jC.j9!_B!lE!ZJ(7/
Nat.pow_le_of_le_log 2 q4$oc3#4!p4(2/d1$~s1#3#2(2/
Nat.pow_le_pow_iff_left 1 p3$irC$1$jU$g5$wa3$1$jz1(2#3#2#1$~y4$1$ZM$lQ$or5$1$Xu2$lQ$lz1$kz1(5(4$_\
p1#3(1$_p1#2(1#0(B/
Nat.pow_le_pow_iff_right 1 c7$jrC$1$jU$lQ#3#1#2$wa3$1$jz1(2$ma9#0(9/
Nat.pow_le_pow_right._f 1 k6&kz1.r5,Z6E#A#0(4/
Nat.pow_left_inj 1 f4$krC$1$jU$g5$wa3$1$jz1(2#3#2#1$~y4$1$ZM$lQ$or5$1$Xu2$lQ$lz1$kz1(5(4$_p1#3(1$\
_p1#2(1#0(B/
Nat.pow_left_injective 1 u4$ic9#1#0#5#4(4/
Nat.pow_lt_pow_left 1 u6&fo4#7#6#4(3/
Nat.pow_lt_pow_of_lt 2 t7&yy4.j4.w4.y4.d4!p5!s7(6/Q&zy4#6#7#2#1(4/
Nat.pow_lt_pow_right 1 o1$jc9#4#3#2#1#0(5/
Nat.pow_lt_pow_succ 2 k4$Wc9.B#2.V#0!j4(5/1&gY6.i1.V#2!o3!k4(5/
Nat.pow_minFac 1 j4&Y1.h2.j2!X4(3/
Nat.pow_mod 3 _6$sb5#4#2(2/7&Xy2.f4.m4._4.m3!s4!v5!r5(7/c1&Xy2.i7.m7._4.m3!r7!v5!e8(7/
Nat.pow_mul 1 c8&Y1$a1$1$1$1.F#2$E$1$1$1.Q#1#0(6(6$a1$1$1$1.F.s1#0(6$qo1$1$hA#2#1#0(5(3/
Nat.pow_mul' 1 c3&o2.f1.a1.W1!d2!b3(5/
Nat.pow_one 1 z1&bT#0(1/
Nat.pow_padicValNat_mul_divMaxPow 1 v2&vc5.d1.Z1#0!n2(4/
Nat.pow_sub_mul_pow 1 _3&na8.Z2.r1.m1.o1!z3$lk1$1$hA#3.l1#2(5(6/
Nat.pow_succ_factorization_not_dvd 3 rB!cB/d1$qo2.~3.f2$gl2(3/p2!mF/
Nat.pow_two 1 b3&Wo4#0(1/
Nat.primeFactorsList.eq_3 1 j2!e2/
Nat.primeFactorsList.eq_def 1 ~6!s6/
Nat.primeFactorsList_one 1 k1$nc9/
Nat.primeFactorsList_prime 1 jA!aA/
Nat.primeFactorsList_unique 2 t5!s5/J&q3.h2#3.j2#1!f6(5/
Nat.prime_def 2 b8!a8/r2&Wv7#5#4#0(3/
Nat.prime_def_le_sqrt 2 w8&gj1#B#8#3#2(4/5&oa8#B#8#3#2#6(5/
Nat.prime_def_lt 1 j4$mb5#2#4!i4(3/
Nat.prime_def_lt' 1 n4&ax8#4!l4(2/
Nat.prime_def_minFac 1 s3$x1,i2F.Z1$oc9.X1#1$ob5#1!Z2(2#0(4$nb9#1(1(4/
Nat.prime_iff_prime_int 6 ~3$jm1#1$nQ#1!_3(2(2/W7$Y1.bA.oA!xA#0(4/0$x1.bA.dA!kA!WB(4/1$x1.x8.Z8!e\
9!YB(4/2$Y1.e5.q6$hi1.c5.o6.W3!~6(4!bB(4/0$x1.e5.X3$hi1.c5._2.W3!d6(4!cB(4/
Nat.prime_of_mem_primeFactorsList 2 sB.qA$j8,z1H&fh2#8#0(2(2^/O$bc5#6(1/
Nat.prod_pow_dvd_of_le_factorization 1 ~A$x1.s4.n2!ZA!_A(4/
Nat.prod_pow_factorization_choose 7 z6!y6/f6&y3.xA!YD(2/0$qF.yB!dD(2/0$Y1.h9.aB$XH.g9.ZB!rB(3!eD(\
4/4$Y1.Y8.f8!r8!jD(4/w2&~Y3.aF#2!wF(3/5&o2.c3.t2.q2!_5!kG(5/
Nat.prod_primeFactorsList 7 b5$c6$Z2.i2.d2(2.j2$_w5.i2.d2(2$x1$F$1$E$1$1$1.h9.g2.D(6.D(3$Z2.i2.d2\
(2$yb9.D.g2(2$_6$1.D(2(4(4/Z1$p4.m5$aX1(2/x3$uZ9.Z9.o9.D!YA#0(5/u1.iA$j8,DH&u_6#7#0(2(2^/X1&v_6#6\
#3#0(3/Z3$bc5#5(1/R&w_6.o9.p9#5.jE!uG!cG(6/
Nat.range_of_succ 1 y6!r6/
Nat.recOnPrimePow._proof_1 2 X7&cv2.k2.w2#0!y6(4/0$lX6$1$1$oT^#1.O.x2!X7(6/
Nat.recOnPrimePow._proof_3 1 _5$Y1.n2.W3$XH.m2.~2!x3(3!z5(4/
Nat.recOnPrimePow._proof_5 2 y8&ug1#0(1/g2$p4.g9$rc9.d1._1!kA!sA(4(2/
Nat.replicate_subperm_primeFactorsList_iff 4 o5$dv3$1$hA#1.c2$k2$cv3$1$hA.c2(3$F$1.c2.f6(3$Yk3.c2\
(1!f4(4(5/iK!_P/8$Y1.fO.yO!gP!dQ(4/2$Y1.uH.YJ$dk8$1.sH.uG.XJ!ZN(5!gQ(4/
Nat.shiftLeft_eq._f 1 X6&in9.Z3#2.n1.p3!t3!v5(6/
Nat.shiftRight_eq_div_pow._f 1 m6&c1.o3.v3.r3!r4!l6(5/
Nat.shiftRight_succ_inside._f 2 m5&t2.X3.d4!f5(3/1&c1.~2.b3.X3!X4!n5(5/
Nat.sqrt.iter.eq_def 2 o5&Y1$1.Y3$cZ1$1$V$1$o4#0,x2H(4$oZ1#0,x2H(2$V$1$o4#0,x2H(4$cc5,z2I#1(2^$R$\
V$1$o4#0,x2H(4(1,x2I^(5=$1.v3$cZ1$1$dQ$S$V$1$o4#0#1(4(2$oZ1#0,x2H(2$dQ$S$V$1$o4#0#1(4(2$cc5,z2I#1\
(2^$R$dQ$S$V$1$o4#0#1(4(2(1,x2I^(5=!m5(3/u3&4.W2(1/
Nat.sqrt_le' 1 i2&x_6.L#0!h2(3/
Nat.sqrt_le_add 1 n2&hh7#0.R!l2(3/
Nat.sqrt_lt 1 k3$mt1$1$1$g5$g5#0.9.P#1$ya9#0#1(2(9/
Nat.squarefree_mul 2 g3$ldB$1$qc3$Yu2#2#1$c_A$1$qc3$la9(3(6/g1$i3.O.U!j4(3/
Nat.strongRec_eq 2 g3!b3/4!g3/
Nat.sub_add_eq 1 i3$x6$1$d1$1$1$1.B.d1#0(6$d1$1$1$1.B#2$M$1$1$1.M#1#0(6(6$by3#2#1#0(3(4/
Nat.sub_add_eq_max 3 ~3$dc5#2#1#0(3/S&qp3.m1#1.d1!s2!~3(5/d1&rp3.m1#2.d1#1!f5!_5(6/
Nat.sub_eq_of_eq_add 1 q2&Y1.c1#1!j2(3/
Nat.sub_eq_sub_min 1 l4&~k4.Y2.h1!d4!t3(4/
Nat.sub_le_iff_le_add' 1 e3$~h6$1$WP$tY2$XW2$sc3#2#1#0(8/
Nat.sub_le_of_le_add 2 n3&dP.v1#3!h3(3/i3&nl6.g5#3.g4#5!z5!y6(6/
Nat.sub_le_sub_left 1 j3&v3.h2.b2.d2!b3!i3(5/
Nat.sub_le_succ_sub 1 o5$ec5#1.y3;~1F#0(4/
Nat.sub_lt_iff_lt_add' 1 Z2$mt1$1$1$g5$g5#1.Q.f1#3$za9#2#3#1#0(4(9/
Nat.sub_lt_left_of_lt_add 1 k3&bx8$d1$1$1$1.Y1$M$1$1$1.L#4$m1$1%1$q8%1(1(3(6#5(6.w2#3.Y2#0!g3!q2(\
7/
Nat.sub_lt_right_of_lt_add 1 w1&ad9#3#2#4#0(4/
Nat.sub_lt_sub_iff_right 1 h2$mt1$1$1$g5$g5.T.Q#2#3$uc9#1#3#2#0(4(9/
Nat.sub_lt_sub_left._f 2 Y4&pj1.f1#4.v2.x2!W4!t3$dI.r2.W2(2(7/_1&qj1.v2.f1.o4.i1!t3!n5!~5(7/
Nat.sub_lt_sub_right._f 3 n4&gh2#3#4.j2.n1#2#1$zY2.c2#3(2$dI#4#3(2(8/h1&n2.p2._4#1(3/~2&qj1.X7.l1\
.c7.n1!t7!h8!x8(7/
Nat.sub_mod_eq_zero_of_mod_eq 1 d9&y3.z7!W9(2/
Nat.sub_mul_div_of_le 2 j9&4.W7(1/y3&va3#7#3#8._A#1!_B(6/
Nat.sub_one_add_one 1 r2$Wd9$Yy3#1%0(2#0(2/
Nat.sub_one_sub_lt_of_lt 1 W3&~f2.j1.U#1!e2!~2(5/
Nat.sub_right_comm 1 s3&r3.N.d2.J.b1!t2!W2!q3(7/
Nat.sub_sub_right 1 h5&2.z2.W4.W3!m4!g5(5/
Nat.sub_sub_self 1 y1$el2#2.N#1!x1(4/
Nat.subtype_card 1 g3&uE.p1.f1.b1!o2!Y3(5/
Nat.succ_div_of_dvd 10 iC$r3.i8$wX9#3#7#0.O(4(2/c1$fy3#7#3(2/r3$c6$F$1$XG#A(1.l1(3$s5$po2#A(1#0(4\
/Y8&jh7$t2$1$1$1.W2#9.WG(6.kM#3!aP!wN(5/1&c1.hK#3.mK!dM!jP(5/v2&kh7#B#7#1#0(4/B&ih7.w7.g9.c9.hA.y\
7!ZA!sD!oC!oS(9/K&lh7#7#3#0(3/j1&mh7.fU#8#2!qU(4/0$c6$F$1,nLF.l1(3$s5$po2#8(1!tU(4/
Nat.succ_div_of_mod_ne_zero 1 v3$dX1.y2.Y3!r3#0(4/
Nat.succ_div_of_not_dvd 1 p4&~k4.b3.Y3!h4!y3(4/
Nat.succ_mul_centralBinom_succ 1 XU&rj1.v1#0.b2.n2.q1.u3.x3!oR!w4!x5!yQ(B/
Nat.sum_div_divisors 5 v6$am5#4#1#2(3/s5#3/1$ya5#4#7!mC(3/X1#1/1$ya5#2#7!qD(3/
Nat.sum_divisorsAntidiagonal 1 k6!d6/
Nat.sum_divisors_prime_pow 2 s6!Z6/8!s6/
Nat.sum_totient 1 _B&_y4.X7#1.g5.Z1$w1$1$1$e8.W1$1$fs3$1$mj2$1$1$F$1$kx3#3#0(2#1(3^$1$yI$kx3#3#0(\
2#1(2^,W7H(4(2^(5!Y8!~5;xBF!cA(9/
Nat.testBit_add 1 iA!hA/
Nat.testBit_bit_succ 2 n5&4.a2(1/H!w5/
Nat.testBit_bit_zero 1 e4!~3/
Nat.testBit_bitwise 5 lJ$r3.eD#4(2/~C$r3.eR#0(2/bQ!nw1/C$iP.lu1.ou1!rw1(3/XD&zE/
Nat.testBit_eq_decide_div_mod_eq 1 ZB$iP.u4.x4!rA(3/
Nat.testBit_lt_two_pow 1 b2$~p3$aD$fO$aD$_6$y1$aD(2(2(2/
Nat.testBit_mod_two_pow 5 lE$q6.kD$fO.iD!fE(2(2/m3$r3._6#1(2/Y2&aQ#5.g7.v6#0!YK(5/c1#5.eI#0#4#3(4\
/e4$YX1.lB.sL#0(3/
Nat.testBit_ofBits_lt 2 hD$ux3.kA.v5,ZIF(3/P!yD/
Nat.testBit_succ 1 u5$Yd9#1#0(2/
Nat.testBit_two_pow 6 x7$kZ9.S$m~1#1(1(2/p1$iP.Z3.c3#0(3/w3$kv2#4#3#1(3/e1!oE/t3$Zy3.mF!fI(2/c2&4\
$a1$1$1$1.H.P$M$1$1$1.XH$d1$1$1$1.jF.mF$M$1$1$1.XH.m2._1(6(6$M$1$1$1.XH.m2._1(6(6(6(1/
Nat.testBit_two_pow_add_eq 3 eA$iP.x7._7!v9(3/t2!yC/Y1$iP.Y8.b8#1(3/
Nat.testBit_two_pow_mul_add 5 r5$rB$y1.~2$Y5.Z3$kd1.c3.q3!a5(8/u1$ay3#2#4#1(3/q9$vb5.mA$m~1#3(1.q\
A#6(4/s3$xc6$y1$kd1.mB.yB(4/v7!jS/
Nat.testBit_two_pow_self 2 x2$cq2$1$yI#0(3/8!y2/
Nat.testBit_two_pow_sub_one 5 W6!~5/0!W6/cG&zE/~3!dQ/0!eQ/
Nat.testBit_xor 1 _2!r2/
Nat.testBit_zero 1 p8$iP.W2.a2#1(3/
Nat.totient_div_of_dvd 3 _5!w5/oE!mK/sA$yZB$1._P.kM!hU#6#1#0!XV(8/
Nat.totient_eq_zero 3 f6&jq5.y4.a4.s3!X6!i5!t4(6/o5$Xt1#0#2(2/l1$_j3#1(1/
Nat.two_mul_sq_add_one_le_two_pow_two_mul 3 W4&tl8/r5$ic5.f2(1/D&ul8#2.m5.h5#0!YA!w9(6/
Nat.two_pow_pos 1 i1$yp3#0(1/
Nat.unpair_pair 7 X5&sp3#2#1#0(3/a3&cZ1.b6#2#0(3/S$zZ1$1$1.m6.f5!i8#0(6/n2&Y1.lA#2!kB(3/o3&tp3.zE\
#3.bD#0!ZF(5/f2$zZ1$1$1$lB$1$1.yF.vF(4.fC!lH!dH(6/Y1$zZ1$1$1$lB$1$1.vF.wH(4.iC!dH!qI(6/
Nat.xor_div_two_pow 1 N$YY9.9#2#1#0$dl4$aD(1(5/
Nat.xor_mod_two_pow 1 N$ZY9.9#2#1#0$dl4$aD(1(5/
Nat.xor_one_of_even 5 o9$qw1#2(1/W5$cq2$1$yI.r6(3/E$r3.hA!xE(2/y2$r3.h5!wH(2/M&jn9.X6#2.g4.x7.ZH.\
cH.w7.v7!kI!X8!hH!WI!y9!p9!ZF(F/
Nat.xor_xor_cancel_right 1 s3$r3.Y1!k3(2/
Nat.xor_zero 1 i3$r3.a1!a3(2/
Nat.zero_and 2 u7$q6.p1$fO.n1!o7(2(2/8&wS.V.Y5.w1!v5!v7!v6(6/
Nat.zero_div 1 o3$oL.L.I$hZ9.I#0(2$_p1.L(1(4/
Nat.zero_lt_of_lt 1 S$oa1#1$xc3#2#1#0(3(2/
Nat.zero_lt_of_lt._f 1 r2&tG#3#1#0(3/
Nat.zero_lt_sub_of_lt 1 m9&sd3#2#1$d1$1$1$1.S#1#2(6#0$dI#1#2(2(5/
Nat.zero_min 1 a2&y3.H!x1(2/
Nat.zero_pow 1 w4$fd9#1#0(2/
Nat.zero_pow_of_pos 1 d5&z3/
Nat.zero_shiftRight._f 1 ~3!x3/
Nat.zero_testBit 1 ~3$Zd9.C#0$Yd3#0(1(3/
Nat.zero_union_range_succ 3 o7$p4.j3$ya2$1.M.T(3(2/q2$_j3#1(1/b1$p4.X9$_w2$1$1$XG#1(4(2/
Ne.lt_top 1 Y2$ZC$~f2#0(1$~Z2#1$WS#1$_R#1#0(2(2(2#2$ih1#3#0$Wj3#3$Wj5#3$WS#3$_R#3#2(2(2#1(3(2(3$l\
d9$tS#4(1$yf2#4#3(2$zZ2#4$WS#4$_R#4#3(2(2#2(3#1#0(5^^^^^/
NeZero.of_injective 1 c4$Y1.Z2$oS#9#3.h2(3$~iC#9#8#A#7#6#5#4#2#1#3(A!a4(4/
NoZeroDivisors.of_faithfulSMul 4 _5$~sB#6#5#4#3#2(5/8!_5/n4$psB#8#7#6#5#4#1#0(7/6$p4.b8!vA(2/
NonUnitalNonAssocRing.int_isScalarTower 2 z6!q6/Z5!wB/
NonUnitalNonAssocSemiring.nat_isScalarTower 2 eD$jl2#6#5.f9#3#2(5/7!eD/
NonUnitalRingHom.comp 1 r4$dYB#9#7$j4#9$f4#9$x5#9$b6#9$qy3#9#6(2(2(2(2(2$fp3#7$oW2#7$br1#7$ax1#7$\
ry3#7#4(2(2(2(2(2$fo6#9#7$f4#9$x5#9$b6#9$qy3#9#6(2(2(2(2$oW2#7$br1#7$ax1#7$ry3#7#4(2(2(2(2$~m6#9#\
8#7$f4#9$x5#9$b6#9$qy3#9#6(2(2(2(2$nW2#8$bx1#8$Xk6#8$ne9#8#5(2(2(2(2$oW2#7$br1#7$ax1#7$ry3#7#4(2(\
2(2(2$ue9#8#7#5#4#3(5$te9#9#8#6#5#2(5(8(5(5/
NonUnitalSeminormedRing.isBoundedSMul 4 v7&tj1.g3.t6.z4.j3.X5!x6!p7!u7(8/w1&sW6.g8.i8.X5.o2.x4.g3\
.j3!o9!_5!f9!v7(B/c2&vj1.XA.lB.kA._9.iA!pB!vB!dB(8/h1&sW6.ZC.iA.dC.y9.fA._9.XA!bD!zA!~C!xB(B/
NonUnitalSeminormedRing.isBoundedSMulOpposite 4 iA&tj1.b4.b9.y6.e4.p6!h9!cA!hA(8/m2&sj1.jB.p6.nB.\
h3.z5.b4.e4!xC!v7!oC!iA(B/z2&vj1.mD.dF.wD.eD.zD!hF!vF!xE(8/v1&uj1.cD.uD.iG.kG.zD.eD.mD!iE!pH!jH!x\
F(B/
NonUnitalSeminormedRing.toContinuousMul 1 oZ1&hh2.vJ.zJ.YK.o9!uX1!wY1(6/
Nonneg.conditionallyCompleteLinearOrderBot._proof_1 1 h7$xuC#4.Z4.X4.i6#1#0(6/
Nonneg.divisionSemiring._proof_1 1 w1$ij1#3.X1.j1!u1(4/
Nonneg.divisionSemiring._proof_10 1 ~1$Xd5#3#2#1#0(4/
Nonneg.divisionSemiring._proof_11 1 d2$ij1#3.b1.n1!b2(4/
Nonneg.divisionSemiring._proof_7 1 j2$ij1#3.f1.v1!h2(4/
Nonneg.divisionSemiring._proof_8 1 v1$Xd5#3#2#1#0(4/
Nonneg.divisionSemiring._proof_9 1 o4$ij1#5.z1.k1!m4(4/
Nonneg.floorSemiring._proof_3 1 q6#0/
Nonneg.instArchimedean 1 cD!z9/
Nonneg.instModule._proof_1 1 S$ij1#3#2#1#0(4/
Nonneg.linearOrderedCommMonoidWithZero._proof_2 1 w1$ij1#3.X1.j1!u1(4/
Nonneg.linearOrderedCommMonoidWithZero._proof_4 2 p2$Zd5#3#2#1#0(4/5$ad5#3#2#1#0(4/
Nonneg.linearOrderedCommMonoidWithZero._proof_5 2 b4$Zd5#3#2#1#0(4/5$ad5#3#2#1#0(4/
Nonneg.orderedSub 1 qQ$i3.XL.aM!xP(3/
Nonneg.semifield._proof_11 1 ~1$ij1#3.c1.o1!z1(4/
Nonneg.toNonneg_le 1 d7!c7/
NontriviallyNormedField.cobounded_neBot 1 b1$ol2#1.J(2/
NormMulClass.toNoZeroDivisors 1 zA$kf1$0$g1$nW4(3/
NormOneClass.nontrivial 1 n5$F$0.Z2.b2(3$ZF$0$v4,p2H&bd9,Z2H,b2H#0;o3H;v3H(5(4^/
NormedAddGroup.toENormedAddMonoid._proof_1 1 q3!h3/
NormedAddGroup.toENormedAddMonoid._proof_4 1 p4$r3.b2$k2.b2.h3$kY7.j1.Z2(2!n4(4(2/
NormedAddGroup.toENormedAddMonoid._proof_5 1 Z5$r3.b2$x1$F$S.i1.a2(3.b2$eV.i1.a2(2!y4(4(2/
NormedAddGroup.to_isIsometricVAdd_right 1 e7;p6D/
NormedDivisionRing.induced._proof_9 1 k8$wf9#8#5.~5.X6(4/
NormedDivisionRing.toNormSMulClass 5 WF&an1.YA$W9#8$rq1#8.xE(2$Y3#8%0$u3#8$iM#8$kJ#8$lJ#8$rL#8$~_\
1#8.xE(2(2(2(2(2(2(3(3.aA!gE!yE(5/C&t_4.vB.YA.aA.y9!jD!WF!fD(7/h7&pp5.wH.fH.y9.YA!~K$kn3#8.xE#2(3\
(6/~7&ra8.fH$G$0$t4$0$l5$0$m5$0$d6$0.kR(2(2(2(2.YA(3.YA.y9!gP!oT(6/0&qa8.YA.aA.wH.fH.y9!iK!vM!vU(\
8/
NormedDivisionRing.to_continuousInv₀ 2 ZC$XY6#3.r9#1(3/f5$eXC$0._C$e1!eF.g4$6$k2$V$0$zE.aG$W9#3$t\
f9#3.w7(2#1(3(4.r8!mF#0(4(7/
NormedDivisionRing.to_normOneClass 3 z7$ou2#1#0.d2.d2(4/u2&e~5.e2(1/1&xz9.z5.e2!z7!tA(4/
NormedField.exists_lt_norm 1 h8&xl1#4$a1$0$1$0.z2$W9#6.p3#3(3#1(6.X6#0!d8(5/
NormedField.exists_norm_lt 2 fC$x1.q7.b6!a8!eC(4/1$x1.l4.a5!r5!gC(4/
NormedField.exists_norm_lt_one 1 s1&8/
NormedField.instCompletableTopField 6 f2$Xj3#1.V!r1(3/vH$xC$0$~9(2/_R&X4#H#G.eg1.fg1.nf1.jg1$Xr1#\
H.Wj1.eg1#1(4(7/e1#0/K&W4#H#G.lf1.jg1.nf1.eg1!jn1!Ym1(8/Z4!Zs1/
NormedField.nhdsNE_neBot 3 z2!y2/q2!n5/hF&dT.YC.pG.kI#5!cH!ZJ!yK(7/
NormedField.toNormedCommRing._proof_1 1 g2$uc1#3#2#1#0(4/
NormedField.toValued._proof_8 3 zf2!yf2/j2$vv5#E.le2.ed1._e2.ff2(5/aR!ld3/
NormedSpace.cobounded_neBot 2 ~4!_4/0$gh7#4.b1!~4(3/
NormedSpace.exists_lt_norm 4 s9$roC#A#9.X7.s7#6#1#3(7/Y5$Y1.hE.zD!qE#2(4/6$x1.sA.kB!wE#0(4/0&gt3.\
Z8.p8.r8#4!s9!WF(6/
NormedSpace.induced._proof_1 2 WC$cg9#C#A#9#6#5#1.x5(7/0&ex1.z5.W7.Y7.y8!WC!jB(6/
NormedSpace.isVonNBounded_iff 1 oD&8/
NormedSpace.isVonNBounded_iff' 2 l8!e8/0$i5.b4.k5.b5!_6!l8(5/
NormedSpace.isVonNBounded_of_isBounded 1 XL$Y1.o8._B!fD!WL(4/
NormedSpace.restrictScalars._proof_1 1 w6&g5.x3.l4.c4!p6(4/
NormedSpace.restrictScalars._proof_2 1 c8$bg9#8#7#5#3#2.Y6#0(7/
NumberField.ComplexEmbedding.involutive_conjugate 1 y2!p2/
NumberField.Embeddings.card 1 r9&o2.b8.g3.i2!j9!b7(5/
NumberField.Embeddings.instNonemptyRingHom 3 u3!t3/g4$hc4$h1#6$c5#5.s4(5/7$pY1#6#5(2/
NumberField.HeightOneSpectrum.absNorm_ne_zero 1 _3$le2.c3!z3(2/
NumberField.HeightOneSpectrum.one_lt_absNorm 4 g8$Y1.o6.i7!x7!f8(4/0$oa1.b5!g8(2/e2&n_2.w9#1(2/3$\
x1.d5.a4!Y6!tA(4/
NumberField.InfinitePlace.card_filter_mk_eq 12 uC!tC/X2!tE/0!wE/D$Yt4.d1.s1.t3!WF.w1.W4.d2.d2!eF(\
9/e9$uU.cF.yH$Y5.YI$kd1.gI.mI!WO(8/H$uU.cF.aL$Y5.dL$kd1.fL.mI!zO(8/y6&tc1.sU!yV(2/2&tR.dS._R!vS!Z\
W1(4/f3$x1.zY1.fY1$XH.YS.~T!kU(3#0(4/1$mz1.z2.~O.Z3!lZ1(4/0!mZ1/A&ih2.wM.lP.Z4.cG.qI.jL.k2.f2!lQ!\
bH!fM!wK!cP!sZ1!gF(F/
NumberField.InfinitePlace.comap._proof_3 1 y5$_y3#6#5#4#3#1(5/
NumberField.InfinitePlace.embedding_mk_eq 3 g6$h7.n4.q4.o1!Z6(4/0$x1.r4.w3!e5!g6(4/1$Y1.y1.X2$hi1\
.r1.~1.x1!o3(4!i6(4/
NumberField.InfinitePlace.embedding_mk_eq_of_isReal 1 g3!f3/
NumberField.InfinitePlace.instFunLikeReal._proof_1 1 a7$_i6#4$0.t3$g1$e1._4.W5#0(8/
NumberField.InfinitePlace.isNontrivial 3 sB$iH/W2&c9.XA!sD(2/p1$jW1$0.e9.oC.t6!WD$Y1$i7$0$X1$0$cL\
$0.cB(2#1(3$m1$0%1$uA$0$zL$0.cB(2(2(3(3$i7$1#1.L(3$qa5$0.cB!sB#1(4!gF(4(6/
NumberField.InfinitePlace.mk_eq_iff 12 Xf2$mw2#9$3.nD.P#7#3.fa2(7/t1$on5#9$3.nD.P#7(5/W2$mw2#9$3.\
nD.P#6#3.fa2(7/4$on5#9$3.nD.P#6(5/nB&lz1,ia2F,na2F.cA,aEF.gA,lEF#0;wY2F;yj2F;zh2F(A/c4&mz1.hE.aE.\
lE!ty2(4/h5&nz1.sU.iZ1.iz2#0!hW3(5/pA$mw2#C$3.be3.P#9#4#2(7/S$mw2#C$3.be3.P#A#4#2(7/5&oz1.xi3.dh3\
.we3.re3.te3.oe3#0!ug3!ui3!rj3(A/l2$mw2#C$3.be3.P.mg3#4#2(7/5&pz1.Xm3.dh3.ok3.te3.re3.og3#0!ol3!u\
i3!hm3(A/
NumberField.InfinitePlace.mult_pos 1 p5$k6$Q.Y1$F$1.m1.g1(3(2$Q.s4$F$1.m1.l1(3(2.n1$Zk1$1.Y1.b1.g\
1.l1(5$Q.Y1$F$1.m1.g1(3(2&xS,m1H#0<1Q(2^$Q.s4$F$1.m1.l1(3(2&wa3,m1H#0<1Q(2^(6/
NumberField.InfinitePlace.one_le_of_lt_one 6 eG$sG/q2$cZ2#6#5#4(3/8&qd1.y8.i7!_A!bJ(4/yE$qoA$2#A.\
n6.sV.wW1(5/s9$F$1.YZ1.Yd1(3$k6$Q,gd1H$F$1,sd1H,md1H(3(2$Q,tg1H$F$1,sd1H,rd1H(3(2$s5$Zk1$1,gd1H,i\
d1H,md1H,rd1H(5$Q,gd1H$F$1,sd1H,md1H(3(2$j8,Yd1I&hc1,YZ1I,sd1I#1#0<1Q;ee1I(5(2^$Q,tg1H$F$1,sd1H,r\
d1H(3(2$j8,Yd1I&iY4,YZ1I,sd1I#1#0<1Q;ee1I(5(2^(6^/Q&hY4.eP.ZM.lQ!xP!WS!pi1(6/
NumberField.InfinitePlace.prod_eq_abs_norm 6 XQ$Zn1.pL#4.v7.xL.cO.jP!_P#1(8/7&S.fO.rK!YQ(3/gA&S.m\
W1._V!ka1(3/u7&Wz4.pb1.bg1.gb1.iI!Xh1!pf1!ci1(7/r6&Xd2.p4.ol1._i1!pm1!Yo1(5/p1&~y4.lH.zG.y9.dT.p4\
.a2!XJ!rq1!hQ!ap1!li1(B/
NumberField.RingOfIntegers.coe_injective 1 y1$pY1#1#0(2/
NumberField.RingOfIntegers.isIntegral 1 mM$cs6$2.j4$xD,v5F,y5F$kg9#2#1(2#0(7/
NumberField.RingOfIntegers.ker_algebraMap_eq_bot 2 hH$k2$wr2#6$W~6.yF.g9.g9#7^.aG.fH.yC(6.qE(3$wr\
2.g9.yC.fF(3$~fB#6#4.yC(3#1(4/H$sZ8#6#4(2/
NumberField.RingOfIntegers.mapRingHom._proof_1 3 iE$aX4.d4#4._4.h3.hE(5/e1$ow2#4#3.h3.q3#0(5/d2$x\
_1.t7#3.i8.q3.yH(5/
NumberField.RingOfIntegers.mapRingHom._proof_2 3 tF$jW6.j4#6.Y5.n3.hB#1#0(7/V$bo1#6#5.o3.x3#2.kB.\
nB(7/s1$eo3#5.~7.q8.w3(4/
NumberField.RingOfIntegers.mapRingHom._proof_4 3 eG$Wh3.j4#6.e5.o3.uB#1#0(7/c1$on2#6#5.o3.x3#2.wB\
.zB(7/p1$io1.b8#5.~8.x3(4/
NumberField.canonicalEmbedding.integralBasis_repr_apply 1 nu2&sa8.uO.q8.dV.ZC!zU!zV!lu2(7/
NumberField.canonicalEmbedding.latticeBasis._proof_1 1 a9$cZ2#3#2#1(3/
NumberField.canonicalEmbedding.latticeBasis._proof_3 1 c1$cZ2#2#1#0(3/
NumberField.canonicalEmbedding.latticeBasis._proof_5 6 l7$cZ2#3#2#1(3/t1$ng9#3#2#1(3/~2$mg9#3#2#1\
(3/wB$bS/oE$wk4$h1$3$c5.zO$ar2.b2(6/H$x1.dM.kM$ng6$3.hL.~J.vL$di1$3.hL$jh1$3$fx1$3$gx1$3$dO(2(2!n\
N(3(3!YO(6!cd1(4/
NumberField.canonicalEmbedding.latticeBasis._proof_6 2 WJ!~I/b3$gu2$3.kJ.cL#0(4/
NumberField.canonicalEmbedding.latticeBasis_apply 1 vQ&jh2#3#2.z6.r8$b4.Z5#3.c5.i5.m5.nP(6$o_6.eA\
.b2.hA.oA.mJ.kP(6$b4.uL.X3.f4.ZN.ZL#0(6.u4!oQ!cQ!_O!pN!vM(D/
NumberField.canonicalEmbedding.mem_rat_span_latticeBasis 2 j8$cZ2#3#2#1(3/gD$io1#3.Y1.R.w6(4/
NumberField.canonicalEmbedding_eq_basisMatrix_mulVec 2 iG$rl2#4#3#2(3/xe1$Zn1.~C.yC.lO.pO.hR.ou1!\
bv1#1(8/
NumberField.coe_discr 1 d3$cZ2#2#1#0(3/
NumberField.det_of_basisMatrix_non_zero 4 xC$bS/v2$rl2#3#2#1(3/qF$wk4$h1$3$c5.sD$ar2.n3(6/H$x1.~A\
.dB$ng6$3.ZA.x7.nA$di1$3.ZA$jh1$3$fx1$3$gx1$3$dO(2(2!gC(3(3!xC(6!xV(4/
NumberField.discr_eq_basisMatrix_det_sq 1 ~8$rl2#3#2#1(3/
NumberField.discr_ne_zero 2 o2!n2/z2$cZ2#2#1#0(3/
NumberField.equivReindex._proof_2 1 c1$cZ2#2#1#0(3/
NumberField.exists_conjugate_one_le_norm 1 eE&eT.lD.hD#0!aE(4/
NumberField.house.basis_repr_norm_le_const_mul_house 3 WU$zI.ZR.hT(2/e2&iS.WV.iV.zU!WW1$ZU$3$uS$3\
$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.yU(3(5/v6&Xv7.jF.cb1$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.qY1(\
2(2(2(3.uF.lZ1(6.vF.bH.ZI.qK.cK.~9!kb1!nc1!hc1!iW1!uX1!bU(F/
NumberField.instCommRingRingOfIntegers._aux_1 1 l4$kt5#1$xs1#1.p2(2.k4(3/
NumberField.instCommRingRingOfIntegers._aux_13 1 i4$it5#1$xs1#1.n2(2.h4(3/
NumberField.instCommRingRingOfIntegers._aux_15 1 f6$ht5#3$xs1#3.p2(2.W3.d5.f5$Xx2$pi3#3$xs1#3.p2(\
2(2#3.j2.W3#1(5$Xx2$pi3#3$xs1#3.p2(2(2#3.j2.W3#0(5(7/
NumberField.instCommRingRingOfIntegers._aux_3 1 i6$ft5#3$xs1#3.p2(2.W3.g5.i5$Xx2$pi3#3$xs1#3.p2(2\
(2#3.j2.W3#1(5$Xx2$pi3#3$xs1#3.p2(2(2#3.j2.W3#0(5(7/
NumberField.instCommRingRingOfIntegers._aux_36 1 g4$htA.M#3.T.L$qi3#3.L(2(5/
NumberField.instNontrivialRingOfIntegers._proof_1 1 h2$pY1#1#0(2/
NumberField.of_module_finite 1 Y4$_y3#6#4#5#3.X4(5/
OAI.Combinatorics.WeakComposition.expect_more 4 zY1&xp3.ZQ.cO.WQ.zN.i7.k7.hE!tY1!oX1#0(A/G&wp3.hE\
.p9.i7.k7.tB!zY1(6/1&vp3.i7.hE$G$0$P.p9(3.k7$G$0$P.tB(3!lZ1(6/2&up3.g7.uE$G$0$P.p9(3.i7.k7._7!gB!\
oZ1(8/
OAI.Combinatorics.WeakComposition.expect_mul_harmonic_le 6 k3$la1$0$g1$e1$6(4/pG$Zu2#5#4(2/vB&kY4\
.uU.YU._R.ZT.iQ._P.hK.bN.eK$l4$E$0$0$0.E.iL$G$0$P.lK(3(6(1#0!rU!ZV!bR!vS!~T!dP(H/x3&lL$G$0$P.lK(3\
.rI$Y1$V$0.fG$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.xK(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.xK(2(2(2(2.l\
K(3(4$V$0.fG$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.xK(2(2(2(2(2(3.lK(4$p5$0.xK$e1.rZ1.lK(5#2(4$cA$0$g1$\
e1$v5#5(5(4/E&mY4.eK.hK.lX1.rI$G$0$P.lK(3$l4$M$0$0$0.d1$E$0$0$0.E.rI$G$0$P.lK(3(6.t5(6(1!nY1!vZ1(\
8/7&jY4.tD.e5$G$0$P.g5(3.cD.fD.xB,tX1D.v9.i9.w4$l4$M$0$0$0.d1$E$0$0$0.E.e5$G$0$P.g5(3(6.t5(6(1!jE\
!sC!oA!s8!ha1(G/
OAI.Combinatorics.WeakComposition.expect_mul_log_le 11 X2$tQ/k6$tQ/k9&J$X1$0.bQ.kD(3$_P$0.nG(2(2/\
F&jo4.fE$X1$0.bQ.kD(3.hE!nH!~H(5/x1&jo4.fE$X1$0.bQ.kD(3.lE!nH!~H(5/E&an1.fE$X1$0.bQ.kD(3$tj1!nH$_\
P$0.nG(2(5/O&io4.fE$tj1.hE.lE!wK!lI!hK(7/w6&L.fE$cA$0$g1$e1$v5.eE(5(2/1&ko4.fE.hE.lE$tj1!lS(5/t6&\
ho4.bT.Y5$G$0$P.a5(3$l4$M$0$0$0.k5$E$0$0$0.p2.Y5$G$0$P.a5(3(6.v5(6(1.~U$tj1!aZ1!oX1(8/2&go4.bX1$t\
j1.iV.pT.zY1.Y5$G$0$P.a5(3$l4$M$0$0$0.k5$E$0$0$0.p2.Y5$G$0$P.a5(3(6.v5(6(1.y3!sW1!jU!eZ1!rS(D/
OAI.Combinatorics.WeakComposition.expect_sq 15 iE&J$X1$0.cS.a2(3$_P$0.fD(2(2/2&Zz4.kA$_P$0.fD(2(2\
/Z2&pA.kA$G$0$P.mA(3$_P$0.fD(2(3/c5&az4.kA$G$0$P.yA(3!iE(3/I&Yz4.iA.kA$G$0$P.mA(3$G$0$P.yA(3!vC!p\
G!lE!wL(8/w7&dz4.mT.rR.i7!~T!uT(5/7&cz4.i7.rR!eU(3/rD&iI.~N.sg1.mT$G$0$P.XO(3!~h1!~T(6/T&hz4.~N.s\
g1.mT$G$0$P.jO(3!~h1!~T(6/aV&lY4.XO.wP#3$cA$0$g1$e1$v5#1(5(4/fb1&iz4$G$0$P.jO(3$G$0$P.XO(3$G$0$t4\
$0.Xw1(2.iO(3.wP.XO$G$0$P.yP(3$yS$0.qs1.XO.iO(4$_5$0.qB.yP!gi2(4$_5$0.qB.jO$mA$0$v4.jO.H&Xz4.XO#3\
(2(5(4$_5$0.qB.iO$mA$0$v4.iO.H&pg3.XO#3(2(5(4(A/0&gz4.~N$G$0$P.XO(3.wP$G$0$P.jO(3$G$0$P.yP(3!ci1!\
aj1!pn3(8/0&fz4.bP.wP$G$0$P.XO(3$G$0$P.jO(3$G$0$P.yP(3.~N#0!qn3(8/1&ez4.bP.wP$G$0$P.XO(3.cV$G$0$P\
.yP(3.~N$G$0$P.jO(3.fb1!sn3!vd1(A/4&bz4.zN.bP.rV$G$0$P.yP(3.~N$G$0$P.XO(3$G$0$P.jO(3!oU!xn3(9/
OAI.Combinatorics.WeakComposition.expect_sq_le 20 jC$od3$0.p3$4$6(4/q4&z5.O$G$0$P.v6(3(2/u3&pg3.v\
6#0(2/0$F$0.fB.H(3$ZF$0$v4,HH&ue5,v6H#0#1(3(4^/u3!qO/h2&ve5.O$G$0$P.r8(3(2/h4!iV/a4!nZ1/X4!pd1/u2\
!ig1/X3&we5.O$G$0$P.v6(3(2/k1$bS/x1!vm1/Q$F$0.fB.pn1(3$ZF$0$v4,HH&ue5,v6H#0#1(3(4^/z1!op1/O$xC$0$\
~9(2/P&8/e7&lL.f9.v6#1$cA$0$g1$e1$v5#3(5(4/q4&xe5.O.v6;ly1F(3/1&te5.X6.O$G$0$P.v6(3$G$0$P.r8(3!t9\
!bX2(6/
OAI.Combinatorics.WeakComposition.expect_step 7 g7$iH/~3&lY4.W6.z5#1$cA$0$g1$e1$v5#6(5(4/jQ#0/B&x\
O.la1.~X1!wb1(3/J&jY6.iX1.xX1.WY1!cc1(4/b3&iY6.eV.sd1.mN.pN.uN._Q.gU.fN.mV.rD.iN!nf1!sR!YV!Yf1!yc\
1!zP(H/8&hY6.dL.nJ.r9.aD.z5.W6.p8$G$0$P.X6(3.b9!yL!xE$_5$0$z9$0.y6(2.X6!hB(4!qK!Xg1(E/
OAI.Combinatorics.WeakComposition.expect_val 9 XB&J$X1$0.fH.a2(3$_P$0.i9(2(2/K&pA.t7$G$0$P.v7(3$_\
P$0.i9(2(3/D&ol6.r7.t7$G$0$P.v7(3!s8!XB!sB(6/z6&rl6.jI.wG.j6!yI.rI(5/7&ql6.j6.wG!YJ(3/xQ&L.qO$cA$\
0$g1$e1$v5#1(5(2/j6&tl6.aF.xD$G$0$P.cF(3$G$0$P.xD(3$_5$0.y9.cF$mA$0$v4.cF.H&lY4.xD.aF#3!ck1(4(5(4\
$_5$0.y9.xD!kd1(4(6/3&sl6.tE.aF$G$0$P.xD(3$G$0$P.cF(3.vD.jI.YF._J#0!qq1!jP!ZM!yI!lO(E/0&pl6.tD.tE\
.jK$G$0$P.cF(3.vD$G$0$P.xD(3!iJ!uq1(8/
OAI.Combinatorics.WeakComposition.expect_zero 1 j8&b7.Y5.y4.w4!i8!x7(5/
OAI.Combinatorics.WeakComposition.harmonic_sub_le 12 rC&ut5.i7.l7.o8!iB!eC(5/fB&dt4.iN.kM.kN.sN.z\
N(5/~1&qf4$vC$0.sJ$m1$h1%1$ga2%1(1(3(3$vC$0.sJ$X1$h1$lq1#0(3(3.sK.YP!zP!uP.hP(7/7&qh7.vM.qO$vC$0.\
sJ.zM(3.XC.jI._K.kH!xO!iO!YO!WQ(B/c5$F$0.mH.H(3$ZF$0$v4,HH&zj5,kHH#0$cA$0$g1$e1$v5#1(5(3(4^/8&ph7\
.kH.ZT.jI.XC!lV!dQ(6/Y7&ht4.Yc1.eb1.gb1.Wc1.kN!sc1.ec1.zN(8/b2&it4$vC$0.sJ$m1$h1%1$ga2%1(1(3(3$vC\
$0.sJ$X1$h1$lq1#1(3(3.ia1$vC$0.sJ$X1$h1$lq1#6(3(3.ka1.be1.od1!zP!te1!we1!ke1!wd1(C/6&gt4.lb1.ed1$\
vC$0.sJ.pb1(3.ga1.oZ1.oa1.aD!hd1!Wd1!zc1!Xf1(B/o8&sh7.zF.~F$G$0$P.WG(3$G$0$P.na1(3$_5$0.bS.WG$mA$\
0$v4.WG.H&lY4.~F.zF#3$cA$0$g1$e1$v5#1(5(4(5(4$Y1$V$0.X1$m1$0%0$i2$0$u2$0.tS(2(2(3$G$0$t4$0$l5$0$m\
5$0$d6$0.bS(2(2(2(2.na1(3(4$V$0.X1$m1$0%0$i2$0$u2$0.tS(2(2(3.na1(4$p5$0.bS$e1.nj1.na1(5&jt4.ka1.i\
a1#3$cA$0$g1$e1$v5#1(5(4(4$Y1$V$0.X1$m1$0%0$i2$0$u2$0.tS(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.bS(2(2(2(2\
.WG(3(4$V$0.X1$m1$0%0$i2$0$u2$0.tS(2(2(3.WG(4$p5$0.bS$e1.nj1.WG(5&lY4.~F.zF#3$cA$0$g1$e1$v5#1(5(4\
(4$_5$0.bS.na1$mA$0$v4.na1.H&jt4.ka1.ia1#3$cA$0$g1$e1$v5#1(5(4(5(4(8/2&rh7.ga1.aD.cF.oa1$G$0$P.WG\
(3#0!wn1(7/4&oh7.gE.cF.xF$G$0$P.WG(3.XD.aD!wV!Xo1(8/
OAI.Combinatorics.WeakComposition.le 1 Z5&~S.p4(1/
OAI.Combinatorics.WeakComposition.more_injective 1 k4$ar1$1$pl1(2/
OAI.Combinatorics.WeakComposition.more_range 1 ZK&cx8.jD#7.pE$w1.a8$1$e8.c9.a8$M$1$1$1,nDH#3#0(1$\
o_1,a8H,fJH,hJH,jJH#7,NH#0(7(6^(5.oC#0!xJ!nJ!WJ(9/
OAI.Combinatorics.WeakComposition.sum_more 1 iB&oA.d6.f6!zA(3/
OAI.Combinatorics.WeakComposition.sum_val 1 _4$iH/
OAI.Combinatorics.WeakComposition.sum_val_add_one 1 o8&yz9.k4.j2$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.n\
3(2(2(2(3#2.e2(6.l2.n4.Z6.h2!i5!v7!h6!x4!p7(C/
OAI.NumberTheory.ABC.Witt.W.cast_p_pow 1 ZD&xa3#6#5.~4.~5.a9!wB!WA!wC(8/
OAI.NumberTheory.ABC.Witt.W.final._proof_2 3 fT$XO.y3.m2.xL._L.jM.wO.mN(7/X1$pq2.y3.y3.yM.yM(4/A&\
ye5#7#6#5#4#3.nN.vD.xO.jH.iR.mK!tO!dR!fT!pU(F/
OAI.NumberTheory.ABC.Witt.W.ghost_dvd 2 gT$qp4#5.r1.zQ.e2.kE!fT(6/2!iT/
OAI.NumberTheory.ABC.Witt.W.ghost_map 3 oJ$gB#A#9.tF.s8#3.hH.tH(7/o1$cM#A#9.sF.r8#3.bH.gH(7/S$cM#\
A#9.sF.r8#3.nH.sH(7/
OAI.NumberTheory.ABC.Witt.W.ghost_op._proof_1 2 hA$kF.g3#3.x3.Y4(4/_4$gB.g3#3.x3.Y4.f4.XC#0(7/
OAI.NumberTheory.ABC.Witt.W.late_teich 1 nF&wj1#7#6#5#3.tC.iD.a7.a6!lF!YF!kE(B/
OAI.NumberTheory.ABC.Witt.W.map_final 2 uF$bZ1#9#8.jC.YC.cC#1.YE(7/l2$gH#A#9.mG.v9#3(5/
OAI.NumberTheory.ABC.Witt.W.map_teich 1 tE$~k3#A#9.fA.ZB.dB#1.XD(7/
OAI.NumberTheory.ABC.Witt.W.mul_op._proof_1 1 j4$fW2.f1.d1.u1.Y2(4/
OAI.NumberTheory.ABC.Witt.W.ofDesc._proof_1 2 _8$aX4.~1.Z2.k2.x2.m3(5/z2$ow2.~1#6.k2.~3#1(5/
OAI.NumberTheory.ABC.Witt.W.ofDesc._proof_2 4 bM$Xh3.zD.qC.fE.rE.eF#3#1(7/c3$bo1.zD#C.fE.hJ#7#3#1\
(7/j2&vl8#C#9.qJ._N.oJ.yN!oR!vQ(8/1&ya2#C#9.cK.vM.nP._Q.oJ.qJ!fN!iP!wR(B/
OAI.NumberTheory.ABC.Witt.W.ofDesc._proof_3 2 b9$un5.~1.Z2.k2.x2.m3(5/o2$pw2.~1#6.k2.~3#1(5/
OAI.NumberTheory.ABC.Witt.W.ofDesc._proof_4 3 kN$Wh3.nE.eD.zE.fF.yF#3#1(7/Z3$on2.nE#C.zE.jK#7#3#1\
(7/l2&cd9#C#9.uK.aS.sK.tQ.gL.YO!uS!~R!oO!oQ(C/
OAI.NumberTheory.ABC.Witt.W.shape._proof_2 1 a1$sW1#3.Z1!U(3/
OAI.NumberTheory.ABC.Witt.W.slot_p_pow 1 zH$cM.mA._7.yA.l8.rB.~B#4(7/
OAI.NumberTheory.ABC.Witt.W.slot_teich_mul 1 vI$za1.z6.d2.f7.r7.e8.ZF#1(7/
OAI.NumberTheory.ABC.Witt.W.slot_zero 1 i6$qn2.h2.Q.v2.y2.n3(5/
OAI.NumberTheory.ABC.Witt.W.teich._proof_1 1 m8$qn2.g2.H.x2.x1.h3(5/
OAI.NumberTheory.ABC.Witt.W.teich_dvd_of_reduction 2 jI&xj1#9#8#7.~G!cI(5/l9&yj1#C#B.cP.lQ#2#0(1.\
kP!iK!vR(8/
OAI.NumberTheory.ABC.Witt.W.trunc_op._proof_2 1 _5$gB.Y1.b1.u1.Z2.x3.y5#0(7/
OAI.NumberTheory.Beal.Angle.exists_angle 32 q8&a4#4#3(2/W1$xC$0$~9(2/J$ro1$0$iI$e1#4!t6#3(6/N&b4/\
2&Z4#1#4#0!ZB(4/t4&c4#5#3(2/m9&e4#6#0(2/4&d4#3#6#2!jP(4/U&g4#7#1#6(3/M&f4#4#7#0!nQ(4/i1&h4#8#7(2/\
v2&i4#6#9#1#3(4/u2&j4#A#7#9#2(4/X5&k4.tc1#B.la1!Xd1!ic1(5/gA&l4#O.qm1#F!nn1(4/w2&m4#U#R#K#L(4/w5&\
n4#S#V.nq1#K#E(5/C&o4#W1#T.jw1#B#L(5/a2&p4/V&q4#U#S(2/r2&r4#X1#U(2/m1&s4#X1#U#N(3/H&t4#U.m_1#S#1(\
4/b1&u4#U.~Y2#0#S(4/w1&v4#U.ka2#6(3/M&w4.na2.pa2#4(3/y7&z4#U(1/4&y4#U#X1.md2$G$0$P.yd2(3.ia2$G$0$\
P.Ze2(3#T!xe2!jk2!wi2(A/y2&W5#X1#U.~Y2.j_1#C#I(6/h2&X5#Y1#V.ln2.nn2#0(5/T&Y5.YZ2#X1#U.m_1#A#G(6/n\
1&Z5.uq2.wq2#Y1.if2#0(5/
OAI.NumberTheory.Beal.Angle.leaf._proof_10 1 x2$vu2#0.c2!t2(3/
OAI.NumberTheory.Beal.Angle.leaf._proof_5 1 cV&Yv7.r1;zUF(2/
OAI.NumberTheory.Beal.Angle.leaf._proof_8 1 ua1&ta8.d3.g3.y1!bL#0!sa1(6/
OAI.NumberTheory.Beal.Angle.leaf_len_ge 4 w2&A.U$G$0$P.X1(3!s2$Y1$V$0.pA$m1$0%0$i2$0$u2$0$p6$0$y5\
$0$o6$0.N(2(2(2(2(2(3$G$0.dL.X1(3(4$V$0.pA$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.N(2(2(2(2(2(3.X1(4$p5$\
0.N$e1.n2.X1(5!v2(4(4/zP$vu2#1.Z9!rS(3/C&dd9.U.j6.X1.k1.i1!s2;uSF!c8!o9(9/0$Y1.z4.e4!m5!bT(4/
OAI.NumberTheory.Beal.Angle.leaf_len_le 6 eV&Yv7.m1;~UF(2/Y4&_W7.Z8;bZ1F(2/gX1&nn9.wV!bZ1;yY2F(3/\
0&mn9.wV$G$0$P.nc1(3$_5$0.vI.nc1$mA$0$v4.nc1.F#1(5(4$Y1$V$0.g3.Wh1$G$0.zI.nc1(3(4$V$0.g3.Wh1.nc1(\
4$p5$0.vI$e1.uh1.nc1(5#1(4!sa2(5/5&ln9.rZ1$l4$E$0$0$0.pN.lb1$G$0$P.pc1(3(6(1$l4$E$0$0$0.pN.gX1$G$\
0$P.nc1(3(6(1.wV$G$0.zI.nc1(3$l4$E$0$0$0.je1$E$0$0$0.pN.gX1$G$0$P.nc1(3(6$E$0$0$0.pN.lb1$G$0$P.pc\
1(3(6(6(1!mj1!bn1!hi1!ta2(A/3&kn9.pZ1$l4$E$0$0$0.pN.ha1$G$0$P.ka1(3(6(1.rZ1.wV!fb1!Wb2(6/
OAI.NumberTheory.Beal.Angle.leaf_width_crude 4 lD&sz1.Z4.q9!b9!cD(4/1&rz1.Y2.q9.Z4!uA!lD(5/0$Y1.n\
8.y7!c9!nD(4/0&qz1$G$0$P.b3(3$G$0$P.Y2(3$G$0$P.Z4(3$Y1$V$0$l2$0.u4(2.i5$G$0$t4$0.~2(2.b3(3(4$V$0$\
l2$0.u4(2.i5.b3(4$p5$0.m2$e1.l6.b3(5!y6(4!oD(5/
OAI.NumberTheory.Beal.Angle.leaf_width_sub 17 fC&kh2.c3#0(2/s6&lh2$G$0$P.wE(3.vE#0(3/v1$F$0.dJ.F(\
3$ZF$0$v4,FH&nh2,vEH#0#4(3(4^/1&mh2.vE$G$0$P.dJ(3$_5$0.e9.dJ!wK(4(3/y2&oh2$G$0$P._K(3.qH#0(3/hM&q\
h2$G$0$P._K(3.qH$G$0$P.rH(3$G$0$P.ZU(3$G$0$P.zS(3$G$0$P.qP(3$G$0$P.yO(3#0#1!xa1!uZ1(B/1&ph2$G$0$P\
.~S(3$G$0.i9.zS(3$G$0$P.yO(3$G$0$P.bU(3$G$0.i9.ZU(3$G$0$P.qP(3$G$0$P.rH(3.qH$G$0$P._K(3$yS$0.lV.z\
S.yO(4$yS$0.lV.ZU.qP(4!bk1(C/v2&uh2.qH$G$0$P.rH(3#4$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$\
0.i9.rH(3(4$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3.rH(4$p5$0.e9$e1._l1.rH(5#2(4(4/1&th2$G$0$P.yO\
(3$G$0$P.rH(3.qH$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$0.i9.yO(3(4$V$0$l2$0.f5(2$m1$0%0$i2\
$0$u2$0.pD(2(2(3.yO(4$p5$0.e9$e1._l1.yO(5#6(4!Xn1(5/J&uh2.qH$G$0$P._K(3#4$Y1$V$0$l2$0.f5(2$m1$0%0\
$i2$0$u2$0.pD(2(2(3$G$0.i9._K(3(4$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3._K(4$p5$0.e9$e1._l1._K(\
5&a4.qH#4(2(4(4/1&th2$G$0$P.qP(3$G$0$P._K(3.qH$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$0.i9.\
qP(3(4$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3.qP(4$p5$0.e9$e1._l1.qP(5#5(4!tn1(5/x3&xh2.qH$G$0$P\
.rH(3$_5$0.e9.rH$mA$0$v4.rH.F#2(5(4#3$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$0.i9.rH(3(4$V$\
0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3.rH(4$p5$0.e9$e1._l1.rH(5#2(4(5/3&wh2.qH$G$0$P.rH(3#4!rr1(4/\
3&vh2$G$0$P.yO(3$G$0$P.rH(3.qH$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$0.i9.yO(3(4$V$0$l2$0.\
f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3.yO(4$p5$0.e9$e1._l1.yO(5#6(4!vr1(5/a1&zh2.qH#4(2/V&_h2.qH$G$0$P._K\
(3#4$_5$0.e9._K$mA$0$v4._K.F&a4.qH#4(2(5(4$Y1$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3$G$0.i9._K(3\
(4$V$0$l2$0.f5(2$m1$0%0$i2$0$u2$0.pD(2(2(3._K(4$p5$0.e9$e1._l1._K(5&a4.qH#4(2(4(5/b5$Y7.qk1.tk1&r\
h2$G$0$P.rH(3.qH$G$0$P.yO(3$G$0$P._K(3$G$0$P.qP(3!Zn1!vn1(7&sh2$G$0$P.rH(3.qH$G$0$P.yO(3$G$0$P._K\
(3$G$0$P.qP(3!zr1!ju1(7(4/
OAI.NumberTheory.Beal.Angle.mem_leaf_of_double 2 xN&a5.f4.k4#1!hN!wN(5/Y1&c5.f4.z5#1!xO!cO(5/
OAI.NumberTheory.Beal.ArchApprox.approximate 14 XC$rl2#7#6#5(3/sP&ze5._L.nF.rO.vN!tb1!ea1!~Z1(7/p\
I&~e5.Yq1.rr1.as1.cs1!it1(5/i1.kf1/h6$kF$3$3.q2.q2(4/q1$gB$3$3.q2.q2.a3.as1.~y1(7/h1$l_2$3$_c2$vW\
3.rr1(4/K&y9.oW2.wW2.cs1!cZ2(4/c1$l_2$3$_c2$vW3.xj1(4/a1&_e5$kZ1.oJ$3$qO.ih1.oJ$E$3$3$3,iCH$dF,rJ\
H,oJH,XVH,bVH#5#0(6$dF,lLH#A.hj1.mj1#1$de1#A#9$b4,lTH,oJH,qTH,wTH,_TH#0(6(3(6(6^(5.xj1$q2.WY2$3.v\
2.bY2.a3$q2.WY2$3.v2.bY2.a3.xj1(6(6.Yx1.rw1.Yv1.wm1$kZ1.oJ$3.el1.ih1.oJ$t2$3$3$3,rk1H$M$3$3$3,co1\
H$E$3$3$3,gm1H$dF,rJH,oJH,XVH,bVH#5#0(6$dF,lLH#A.hj1.mj1#1$de1#A#9$b4,lTH,oJH,qTH,wTH,_TH#0(6(3(6\
(6$E$3$3$3,gm1H$q2,s2H$3,v2H,~2H,a3H$dF,rJH,oJH,XVH,bVH#5#0(6(6$dF,lLH#A.hj1.mj1#1$de1#A#9$b4,lTH\
,oJH,qTH,wTH,_TH#0(6(3(6(6(6,rn1H(6^(5.my1.vj1!vv1!Yb2!Wb2!ac2!mv1!tu1!fW2!~Z2!lu1(J/oB$qt5.br1$3\
.ci2.T(4/xE$tA$3$bR(2/x9&Wf5.~c3.Xe3.ee3.pe1!~f3(5/s5&Xf5.jh3$G$0$P#0(3.qh3(3/
OAI.NumberTheory.Beal.Asymptotic.Near.lower 2 i8$bH$0$0$0.M$g1$g1$x2.b2.f2.j2.w1(B/a4$Y1.f9.W9!WA\
!mC(4/
OAI.NumberTheory.Beal.Asymptotic.Tracks.le 5 a3$vF/s1$jn1$0$x2$e1$wT(4/j4$sl1/I&W8#1#0(2/bB&dx8#C\
#5#B!~K(4/
OAI.NumberTheory.Beal.Asymptotic.Tracks.smul 1 i6&A#1$G$0$P#4(3#0$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$\
i2$0$u2$0$p6$0$y5$0$o6$0.X2(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.X2(2(2(2(2#4(3(4$V$0$l2$0$W4$0$e1\
(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.X2(2(2(2(2(2(3#4(4$p5$0.X2$e1.d6#4(5#2(4(4/
OAI.NumberTheory.Beal.Asymptotic.const_abs 1 x8$fo2$0$0$0.B$g1$g1$x2.a1.e1.i1.P(B/
OAI.NumberTheory.Beal.Asymptotic.const_eq_zero 1 n7$fo2$0$0$0.C$g1$g1$x2.b1.f1.j1.Q(B/
OAI.NumberTheory.Beal.Asymptotic.const_inj 1 b4$j~1$0.w2$cd2$0.W4(2(3/
OAI.NumberTheory.Beal.Asymptotic.const_nonneg 2 dA$fo2$0$0$0.C$g1$g1$x2.p2.t2.x2.h2(B/d1!eB/
OAI.NumberTheory.Beal.Asymptotic.const_pos 2 dA$fo2$0$0$0.C$g1$g1$x2.p2.t2.x2.h2(B/d1!eB/
OAI.NumberTheory.Beal.Asymptotic.const_st 1 nG!eG/
OAI.NumberTheory.Beal.Asymptotic.const_st_of_nonneg 1 _A$fo2$0$0$0.v3$g1$g1$x2.p5.l3.t5.X3(B/
OAI.NumberTheory.Beal.Asymptotic.exists_eq_const 6 pM!oM/t3&8/i2!tS/k8$Y7.mX1.pX1&v~4#B.lX1#1(3&t\
h7.lX1#A#0(3(4/8$Y1.rH.XI!tI!lb1(4/q4$dr2$0$gg2.ac1$mR.xe1._e1(6/
OAI.NumberTheory.Beal.Asymptotic.instIsStrictOrderedModuleReal 6 hB$iW2.~4.W6(2/u1!mC/u1$c6.xB.W8\
!lC!yE(4/u4!gJ/c5&kD#2#1#0(3/3$c6.qK.dK!zK!WP(4/
OAI.NumberTheory.Beal.Asymptotic.le_of_forall_le_add_const 3 xG&mY5.jA#2(2/i4!dL/qE&W8#1#0(2/
OAI.NumberTheory.Beal.Asymptotic.mk_congr 1 _7&on9.y6._6#0(3/
OAI.NumberTheory.Beal.Asymptotic.mk_const_mul 1 z4$o_4$0.M.Q$g1.Y1.f1.q1.u1.v4#1#0(B/
OAI.NumberTheory.Beal.Asymptotic.mk_eq_const 1 _A!tA/
OAI.NumberTheory.Beal.Asymptotic.mk_eq_zero 1 o9$fo2$0$0$0.D$g1$g1$x2.j1.t1.y1.R(B/
OAI.NumberTheory.Beal.Asymptotic.mk_sub 1 c5$rs5$0$0.B.F$g1$g1.c1.j1.u1.y1.S(B/
OAI.NumberTheory.Beal.Asymptotic.mk_sum 2 s6$WY3.A.l5.Z3$dr7#4.b1#2.e1#1#0(6(4/t2$rs5$0$0.A.H$g1$\
g1.f1.m1.x1.~1.V(B/
OAI.NumberTheory.Beal.Asymptotic.outer_const 1 _C!rC/
OAI.NumberTheory.Beal.Asymptotic.pack_const 1 xE$gX2.O.g8.eD!qE(4/
OAI.NumberTheory.Beal.Asymptotic.pack_const_const 1 wD!nD/
OAI.NumberTheory.Beal.Asymptotic.pack_le 2 bJ$Zl6.x8._H(2/s1$ehC.x8.xE.bB.mH.XI.g9!eJ#2!wK(9/
OAI.NumberTheory.Beal.Asymptotic.pack_sub 1 a6$uqA$0$0.L.X1$g1$g1._1.b2.q2.u2.l1(B/
OAI.NumberTheory.Beal.Asymptotic.st_const 1 Y6$rh8$0$0$0.C.j1.j1.n1.~1.P.T.e2.X1!X6(D/
OAI.NumberTheory.Beal.Band.covers 1 hA&c9#9#7(2/
OAI.NumberTheory.Beal.Band.integral_inv 1 gH&ex8.n1.gB.dC.g8.oC.u6!zE!YC!lD!bB(A/
OAI.NumberTheory.Beal.Band.integral_lid 4 nC&ed9.k4$f8$0$yD#5$M$0$0$0.R#4.r7(6(4#4#3$G$0$t4$0$l5$\
0$m5$0$d6$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2(2#1(3.y4#5!n6!l7!u8(A/y2&zw2.k4#5.y4!aD!dF(5/wG&gd9.ZK#2\
.tV.sG.nP.nG#3#4!fV!YW1!iS(B/3&fd9.gR.nP#3#4.WK.yG.~H.uU.nG#2.sG!oR!qQ!iJ!uN!fW1(G/
OAI.NumberTheory.Beal.Band.scale_one 1 p1&8/
OAI.NumberTheory.Beal.Band.width_pos 1 r6&kY6$G$0$P.b2(3$G$0$P.X2(3!q6(3/
OAI.NumberTheory.Beal.Band.width_scale 4 ~7&ul6$G$0$P.m6(3.g3.e3$yS$0.t2#1.d3(4(4/N&ul6$G$0$P.Y8(\
3.g3.l3$yS$0.t2#1.k3(4(4/o1&jc3$G$0$P.d3(3$G$0$P.k3(3(2/E&gn2.g1$G$0$P#1(3.v4._4!jA(5/
OAI.NumberTheory.Beal.Band.window_lid 2 l5$tA$0$W7(2/g6$oz1#5#4#3#2#1#0(6/
OAI.NumberTheory.Beal.BoseSlice.descent 1 wA!vA/
OAI.NumberTheory.Beal.BoseSlice.lower 20 Y9$tmB$0$x2.b6#8(4/l4!nD/y1$cS$0$WV(2/m3$xC$0$~9(2/7!dJ/\
W7!eQ/w6&an1.WU.iY1$jA$E$0$0$0.i2.hU$G$0$P#B(3(6(1!yW1.WX1(5/E&Yb3.WU$jA$E$0$0$0.i2.hU$G$0$P#B(3(\
6(1$jA$E$0$0$0.i2.nU$E$0$0$0.i2#9$G$0$P#B(3(6(6(1!aX1$qh1$E$0$0$0.i2.nU$E$0$0$0.i2#9$G$0$P#B(3(6(\
6(1(5/m2$_T,qZ1F;Ya1F#3(3/G$k2$V$0$l2$0.rA(2.~U$X1$0.oo1.~T(3(4.uX1$sU$0$g1$e1$v5$fB.~T(6!qa1(4/v\
9!kk1/u2&ab3#C.tc1.db1#A._a1#B!cn1(7/5&Zb3$l4$jA$E$0$0$0.i2.Xb1$G$0$P#C(3(6(1(1._a1#B$G$0$P#C(3$l\
4$E$0$0$0.mb1.wa1$jA$E$0$0$0.i2.Xb1$G$0$P#C(3(6(1(6(1.tc1.db1#A!qe1!ud1!fn1(B/0$x1$~1$0$hE.Xd1.hb\
1(4$~1$0$hE.bb1.ib1(4$oW4.bb1.hb1!lc1(3!kn1(4/Z5&Xb3$X1$0.oo1.uM(3.qo1.so1.iq1.nr1$jA$E$0$0$0.i2.\
_5$E$0$0$0.i2#6$G$0$P#8(3(6(6(1!fs1!vr1!ks1(9/B&Wb3$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.no1(2(2(2(3.wM\
$jA$E$0$0$0.i2._5$E$0$0$0.i2#6$G$0$P#8(3(6(6(1(6.jr1$jA$E$0$0$0.i2._5$E$0$0$0.i2#6$G$0$P#8(3(6(6(\
1$w1.xM$0$x2.XN.xM$jA$E$0$0$0,i2H,_5H$E$0$0$0,i2H#7$G$0$P#9(3(6(6(1^(5$c7$1$0$0.xp1.~p1$jA$E$0$0$\
0.i2._5$E$0$0$0.i2#6$G$0$P#8(3(6(6(1(6._5.qK$w1.xM$0$x2.XN.xM$E$0$0$0,i2H$X1$0$p2$na1$_g9#A#1#0(3\
(1(3$jA$E$0$0$0,i2H$w2$0$wB$E$0$0$0,i2H$X1$0$p2$y6,wMH#0(2(3#8(6(3$G$0$P#9(3(6(1(6^(5!br1!fq1!~q1\
!ps1!rn1(D/3&~a3$a1$0$1$0.yJ$E$0$0$0.i2$w1.rF$0$x2.ZG.rF$jA$E$0$0$0,i2H$w2$0$wB$E$0$0$0,i2H$X1$0$\
p2$y6#A#0(2(3#8(6(3$G$0$P#9(3(6(1^(5$G$0$P$jA$E$0$0$0.i2#6$G$0$P#8(3(6(1(3(6#0(6$a1$0$1$0.yJ$w1.r\
F$0$x2.ZG.rF$jA$E$0$0$0,i2H$w2$0$wB$E$0$0$0,i2H$X1$0$p2$y6#A#0(2(3#8(6(3$G$0$P#9(3(6(1^(5#0(6$G$0\
$P$a1$0$1$0.nL$jA$E$0$0$0.i2#6$G$0$P#8(3(6(1#0(6(3._5.qK!pM!Yt1(7/3$Y1._D.uD!~G!ct1(4/1&_a3$l4$w1\
.o7$0$x2.w7.o7$jA$E$0$0$0,i2H$w2$0$wB$E$0$0$0,i2H$X1$0$p2$y6#9#0(2(3#7(6(3$G$0$P#8(3(6(1^(5(1#7#5\
!et1(4/1&za3.v4._4#7$l4$w1$1$0$x2.h5$1$jA$E$0$0$0,i2H$w2$0$wB$E$0$0$0,i2H$X1$0$p2#0(3#7(6(3$G$0$P\
#8(3(6(1^(5(1#5!j7!gt1(7/
OAI.NumberTheory.Beal.BoseSlice.rescue_slice 2 ~8$_T.hB;z8F#D(3/uR&ZK.oY1.ZX1.WX1.dY1!ja1!kY1!da1\
(7/
OAI.NumberTheory.Beal.BoseSlice.sum_val 1 o2$gj2.i1.e2#1!n2(4/
OAI.NumberTheory.Beal.Calibration.Act.idleVol._proof_1 2 e4!a4/5$Wc4.w1(1/
OAI.NumberTheory.Beal.Calibration.Act.idleVol._proof_3 8 tL$ap2.aA#4.nA.zH.rL(5/T$gH#4$3._H.Q#1(5\
/v2$iK.aA#4.eK._H.sL(5/R$iK#4$3._H.Q#1(5/a6!gW1/z1&~z9.lS$s8$3$eg1$3.eX1(2$m1$3%0$i2$3$eG$3$Z8$3$\
a8$3$kP$3$Xa1$3.eX1(2(2(2(2(2(2(3(3.sS!oW1!fX1(5/D&_z9.lS.sS!kY1(3/q3&zz9.xQ.k7.~G!ub1!WZ1(5/
OAI.NumberTheory.Beal.Calibration.Act.idle_pred 1 gC&l5.t5(1/
OAI.NumberTheory.Beal.Calibration.Act.mix_h_mem 4 c7&g8.Y5!r6(2/z1&lo4.v7#5#0(3/P&mo4#6.l9#5#3#4#\
0(6/lK&no4#N.aU#M#K#H(5/
OAI.NumberTheory.Beal.Calibration.Act.mix_h_sum 2 uI&kz4.YF.tF$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.dG(\
2(2(2(3.oG#2(6$X1$0.~C.oG(3#2.ZD!~F!dI!XI!sI(A/b5&jz4.y7.x9.YA.k2.X5.f5.k7.f3#2.ZD#1!zA!z6!i9!mM!\
iL(G/
OAI.NumberTheory.Beal.Calibration.Act.pure_h_sum 1 jF&kz4._B.pC$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.g6\
(2(2(2(3.dD#1(6$X1$0.t5.dD(3#1.x5!xC!yE!sE!hF(A/
OAI.NumberTheory.Beal.Calibration.GS.eventually_mix 2 lN&pn9#3.sD.XE#0(4/lC$yL$0.~Y1#7$uj1.c4!oZ1\
#2.uX1(8/
OAI.NumberTheory.Beal.Calibration.GS.exists_neg 3 zS&W_9#I(1/_1&tA#H#I#F(3/W2&W_9#H(1/
OAI.NumberTheory.Beal.Calibration.GS.exists_pure 5 sA&zj1.x7.v2#3#2.X3!hA(6/d8&f2#9(1/w1&f2#8(1/x\
O&~j1.Ze1.qV.xV.be1#6#7!~d1#0!Yf1(9/1&_j1.tR.WT.jT#7.~V#6.gb1.~R!tU!iX1!ha1!rj1(C/
OAI.NumberTheory.Beal.Calibration.State.Regular.avg_width_le 2 x6$iH/R$iH/
OAI.NumberTheory.Beal.Calibration.State.Regular.fee_new_le 14 r6$uY1#8#7(2/p3$uf1#D#C#B#A#9#8#7#6\
(8/zC$xC$0$~9(2/X4$iH/x1$vr1#8$0#7$x2.hR#2#0(7/b6$uY1#8#7(2/cG&mT$q2.r7.t6.u7._7$dK#D#C#B.g5.s6$X\
8.W5.X9.r6.W5$X8$y1$y1$w6#F#E#B$c4#F#E#B,W5I,f5I#1(6(4^$bD$y1$x9$w6#F#E#B$c4#F#E#B,W5I,f5I#1(6(4$\
ZB#F#E#B$c4#F#E#B,W5I,f5I#1(6(4(2^(4^(4(6.sc1(6$w1#8$0$x2.sO#8$q2,r7H,t6H,u7H,_7H$dK#E#D#C,g5H,s6\
H$X8,W5H,X9H,r6H,W5H$X8$y1$y1$w6#G#F#C$c4#G#F#C,W5J,f5J#1(6(4^$bD$y1$x9$w6#G#F#C$c4#G#F#C,W5J,f5J\
#1(6(4$ZB#G#F#C$c4#G#F#C,W5J,f5J#1(6(4(2^(4^(4(6$w1.~Z1,jZ1H,qZ1H.za1.~Z1$wc1#F#E#B,W5I,f5I#D,gZ1\
I$lB#A$eB#1$fd1$bJ$bJ$fd1$pa1,Z6I$mZ2#F#E#D#C#0(5(3(3(4$kZ2#F#E,aCI#0.dc1(5.nc1(A^(5(6^(5$w1#8$0$\
x2.sO#8$w1.~Z1$0$x2.za1.~Z1$q2,r7I,t6I,u7I,_7I$dK#F#E#D,g5I,s6I$X8,W5I,X9I,r6I,W5I$X8$y1$y1$w6#H#\
G#D$c4#H#G#D,W5K,f5K#1(6(4^$bD$y1$x9$w6#H#G#D$c4#H#G#D,W5K,f5K#1(6(4$ZB#H#G#D$c4#H#G#D,W5K,f5K#1(\
6(4(2^(4^(4(6$wc1#F#E#B,W5I,f5I#D,gZ1I$lB#A$eB#1$fd1$bJ$bJ$fd1$pa1,Z6I$mZ2#F#E#D#C#0(5(3(3(4$kZ2#\
F#E,aCI#0.dc1(5.nc1(A(6^(5^(5.o4!tl1!mp1(6/YY1&b3.gc2.kb2$w1.wm1$0.wf1.ip1.wm1$E$0$0$0,ag1H,ig1H$\
q2,rh1H,Yh1H,uh1H,zh1H$dK#G#F#E,qg1H,Xh1H$X8,q8H,ei1H,Wh1H,q8H$X8$y1$y1$w6#I#H#E$c4#I#H#E,q8J,y8J\
#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,q8J,y8J#1(6(4$ZB#I#H#E$c4#I#H#E,q8J,y8J#1(6(4(2^(4^(4(6$wc1#G#\
F#C,q8H,y8H#E,fb1H$lB#B$eB#2$fd1$bJ$bJ$fd1$pa1,Z6H$mZ2#G#F#E#D#0(5(3(3(4$kZ2#G#F,zb1H#0,dc1H(5,nc\
1H(A(6(6^(5!Yd2!qr2(5/1&eb3.ba2.tY2.ld1.nd1.ne1.uu1#2$w1.wm1$0.wf1.ip1.wm1$E$0$0$0,ag1H,ig1H$q2,r\
h1H,Yh1H,uh1H,zh1H$dK#G#F#E,qg1H,Xh1H$X8,q8H,ei1H,Wh1H,q8H$X8$y1$y1$w6#I#H#E$c4#I#H#E,q8J,y8J#1(6\
(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,q8J,y8J#1(6(4$ZB#I#H#E$c4#I#H#E,q8J,y8J#1(6(4(2^(4^(4(6$wc1#G#F#C,\
q8H,y8H#E,fb1H$lB#B$eB#2$fd1$bJ$bJ$fd1$pa1,Z6H$mZ2#G#F#E#D#0(5(3(3(4$kZ2#G#F,zb1H#0,dc1H(5,nc1H(A\
(6(6^(5!Yb2!sr2(A/2&db3$w1.wm1$0.wf1.ip1.wm1$E$0$0$0,ag1H,ig1H$q2,rh1H,Yh1H,uh1H,zh1H$dK#G#F#E,qg\
1H,Xh1H$X8,q8H,ei1H,Wh1H,q8H$X8$y1$y1$w6#I#H#E$c4#I#H#E,q8J,y8J#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E\
,q8J,y8J#1(6(4$ZB#I#H#E$c4#I#H#E,q8J,y8J#1(6(4(2^(4^(4(6$wc1#G#F#C,q8H,y8H#E,fb1H$lB#B$eB#2$fd1$b\
J$bJ$fd1$pa1,Z6H$mZ2#G#F#E#D#0(5(3(3(4$kZ2#G#F,zb1H#0,dc1H(5,nc1H(A(6(6^(5.fe1.ld1.nd1.ne1.uu1#2!\
vr2(8/3&cb3.o4$w1#8$0.wf1.sO#8$w1.~Z1$0$x2.za1.~Z1$q2,r7I,t6I,u7I,_7I$dK#F#E#D,g5I,s6I$X8,W5I,X9I\
,r6I,W5I$X8$y1$y1$w6#H#G#D$c4#H#G#D,W5K,f5K#1(6(4^$bD$y1$x9$w6#H#G#D$c4#H#G#D,W5K,f5K#1(6(4$ZB#H#\
G#D$c4#H#G#D,W5K,f5K#1(6(4(2^(4^(4(6$wc1#F#E#B,W5I,f5I#D,gZ1I$lB#A$eB#1$fd1$bJ$bJ$fd1$pa1,Z6I$mZ2\
#F#E#D#C#0(5(3(3(4$kZ2#F#E,aCI#0.dc1(5.nc1(A(6^(5^(5$w1#8$0.wf1.sO#8$E$0$0$0,ag1H,o4H$w1.~Z1$0$x2\
.za1.~Z1$q2,r7I,t6I,u7I,_7I$dK#F#E#D,g5I,s6I$X8,W5I,X9I,r6I,W5I$X8$y1$y1$w6#H#G#D$c4#H#G#D,W5K,f5\
K#1(6(4^$bD$y1$x9$w6#H#G#D$c4#H#G#D,W5K,f5K#1(6(4$ZB#H#G#D$c4#H#G#D,W5K,f5K#1(6(4(2^(4^(4(6$wc1#F\
#E#B,W5I,f5I#D,gZ1I$lB#A$eB#1$fd1$bJ$bJ$fd1$pa1,Z6I$mZ2#F#E#D#C#0(5(3(3(4$kZ2#F#E,aCI#0.dc1(5.nc1\
(A(6^(5(6^(5$w1#8$0.wf1.sO#8$w1.~Z1$0,wf1H.za1.~Z1$E$0$0$0,ag1I,o4I$q2,r7I,t6I,u7I,_7I$dK#F#E#D,g\
5I,s6I$X8,W5I,X9I,r6I,W5I$X8$y1$y1$w6#H#G#D$c4#H#G#D,W5K,f5K#1(6(4^$bD$y1$x9$w6#H#G#D$c4#H#G#D,W5\
K,f5K#1(6(4$ZB#H#G#D$c4#H#G#D,W5K,f5K#1(6(4(2^(4^(4(6$wc1#F#E#B,W5I,f5I#D,gZ1I$lB#A$eB#1$fd1$bJ$b\
J$fd1$pa1,Z6I$mZ2#F#E#D#C#0(5(3(3(4$kZ2#F#E,aCI#0.dc1(5.nc1(A(6(6^(5^(5$q2.r7.t6.u7._7$dK#D#C#B.g\
5.s6$X8.W5.X9.r6.W5$X8$y1$y1$w6#F#E#B$c4#F#E#B,W5I,f5I#1(6(4^$bD$y1$x9$w6#F#E#B$c4#F#E#B,W5I,f5I#\
1(6(4$ZB#F#E#B$c4#F#E#B,W5I,f5I#1(6(4(2^(4^(4(6.sc1(6.vX1!wp1!jt1!op1!zr2(A/2&bb3.vX1.WB.WY1.o4$q\
2.r7.t6.u7._7$dK#D#C#B.g5.s6$X8.W5.X9.r6.W5$X8$y1$y1$w6#F#E#B$c4#F#E#B,W5I,f5I#1(6(4^$bD$y1$x9$w6\
#F#E#B$c4#F#E#B,W5I,f5I#1(6(4$ZB#F#E#B$c4#F#E#B,W5I,f5I#1(6(4(2^(4^(4(6.qA(6.eC.iV!oY1!~r2!dX1(A/\
4$Y1.YM.oL!vN!bs2(4/0!cs2/
OAI.NumberTheory.Beal.Calibration.State.Regular.fee_old_le 18 s4$Xq1#6#5(2/p3$uf1#B#A#9#8#7#6#5#4\
(8/kH$sG/d2$Xq1#6#5(2/we1&_2$q2.~u1.lu1.Yv1.dv1$dK#F#E#D.ye1.ku1$X8.gL.ov1.ju1.gL$X8$y1$y1$w6#H#G\
#D$c4#H#G#D,gLI,oLI#1(6(4^$bD$y1$x9$w6#H#G#D$c4#H#G#D,gLI,oLI#1(6(4$ZB#H#G#D$c4#H#G#D,gLI,oLI#1(6\
(4(2^(4^(4(6.yy1(6$w1.hw1$0$x2.pw1.hw1$q2,~u1H,lu1H,Yv1H,dv1H$dK#G#F#E,ye1H,ku1H$X8,gLH,ov1H,ju1H\
,gLH$X8$y1$y1$w6#I#H#E$c4#I#H#E,gLJ,oLJ#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,gLJ,oLJ#1(6(4$ZB#I#H#E$\
c4#I#H#E,gLJ,oLJ#1(6(4(2^(4^(4(6$w1$eB,gf1H,qf1H,_UH$eB$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#3#0(4$aK\
,wVI,fh1H#1(3,ph1H(A^(5(6^(5$w1.hw1$0$x2.pw1.hw1$w1$eB$0$x2,_UH$eB$q2,~u1I,lu1I,Yv1I,dv1I$dK#H#G#\
F,ye1I,ku1I$X8,gLI,ov1I,ju1I,gLI$X8$y1$y1$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4^$bD$y1$x9$w6#J#I#F$c4#J\
#I#F,gLK,oLK#1(6(4$ZB#J#I#F$c4#J#I#F,gLK,oLK#1(6(4(2^(4^(4(6$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#3#0\
(4$aK,wVI,fh1H#1(3,ph1H(A(6^(5^(5!xW2!xa2(5/4&mT$q2.Yb1.oa1.bb1.gb1$dK#D#C#B.ZU.na1$X8.r6.rb1.ma1\
.r6$X8$y1$y1$w6#F#E#B$c4#F#E#B,r6I,z6I#1(6(4^$bD$y1$x9$w6#F#E#B$c4#F#E#B,r6I,z6I#1(6(4$ZB#F#E#B$c\
4#F#E#B,r6I,z6I#1(6(4(2^(4^(4(6.wh1(6$w1#8$0$x2.Wd1#8$q2,Yb1H,oa1H,bb1H,gb1H$dK#E#D#C,ZUH,na1H$X8\
,r6H,rb1H,ma1H,r6H$X8$y1$y1$w6#G#F#C$c4#G#F#C,r6J,z6J#1(6(4^$bD$y1$x9$w6#G#F#C$c4#G#F#C,r6J,z6J#1\
(6(4$ZB#G#F#C$c4#G#F#C,r6J,z6J#1(6(4(2^(4^(4(6$w1$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3,nUH,xUH$w9$e\
j1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$vt2,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3(2$ej1,qSH.ed1$qV#E#D#C#B#A#9\
#7#0(8(3$w1$eB,nUI,xUI,_UI$eB$wc1#G#F#C,r6J,z6J#E,kUJ$lB#B$eB#2#0(4$aK,qSJ,qSJ$v6$ut2,qSK,ed1J#0$\
qV#H#G#F#E#D#C#A#3(8(4(1^#1(3,dX1I(A^(5^(5(6^(5$w1#8$0$x2.Wd1#8$w1$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0\
(8(3$0$x2$w9$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$vt2,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3(2$ej1,qSH.ed1$\
qV#E#D#C#B#A#9#7#0(8(3$w1$eB$0$x2,_UI$eB$q2,Yb1J,oa1J,bb1J,gb1J$dK#G#F#E,ZUJ,na1J$X8,r6J,rb1J,ma1\
J,r6J$X8$y1$y1$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4$ZB#I#H#E\
$c4#I#H#E,r6L,z6L#1(6(4(2^(4^(4(6$wc1#G#F#C,r6J,z6J#E,kUJ$lB#B$eB#2#0(4$aK,qSJ,qSJ$v6$ut2,qSK,ed1\
J#0$qV#H#G#F#E#D#C#A#3(8(4(1^#1(3,dX1I(A(6^(5^(5^(5.fa1!ft1!~a2(6/a5&_T.sb2$w1.hw1$0.wj1.pw1.hw1$\
w1$eB$0$x2,_UH$eB$q2,~u1I,lu1I,Yv1I,dv1I$dK#H#G#F,ye1I,ku1I$X8,gLI,ov1I,ju1I,gLI$X8$y1$y1$w6#J#I#\
F$c4#J#I#F,gLK,oLK#1(6(4^$bD$y1$x9$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4$ZB#J#I#F$c4#J#I#F,gLK,oLK#1(6(\
4(2^(4^(4(6$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#3#0(4$aK,wVI,fh1H#1(3,ph1H(A(6^(5^(5$w1.hw1$0.wj1.pw\
1.hw1$E$0$0$0,dk1H,sb2H$w1$eB$0$x2,_UH$eB$q2,~u1I,lu1I,Yv1I,dv1I$dK#H#G#F,ye1I,ku1I$X8,gLI,ov1I,j\
u1I,gLI$X8$y1$y1$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4^$bD$y1$x9$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4$ZB#J#I\
#F$c4#J#I#F,gLK,oLK#1(6(4(2^(4^(4(6$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#3#0(4$aK,wVI,fh1H#1(3,ph1H(A\
(6^(5(6^(5$w1.hw1$0.wj1.pw1.hw1$w1$eB$0,wj1H,_UH$eB$E$0$0$0,dk1I,sb2I$q2,~u1I,lu1I,Yv1I,dv1I$dK#H\
#G#F,ye1I,ku1I$X8,gLI,ov1I,ju1I,gLI$X8$y1$y1$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4^$bD$y1$x9$w6#J#I#F$c\
4#J#I#F,gLK,oLK#1(6(4$ZB#J#I#F$c4#J#I#F,gLK,oLK#1(6(4(2^(4^(4(6$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#\
3#0(4$aK,wVI,fh1H#1(3,ph1H(A(6(6^(5^(5!qc2!bg2(6/cL&Wq3.ux2.Zz2$G$0$P.w_2(3#1!b~2(5/y7&Xq3/_1&~p3\
$G$0$P$E$0$0$0.a2.w_2$G$0$P.ux2(3(6(3.ux2$G$0$P.w_2(3.Zz2$G$0$P.fz2(3!va3!j~2!ne3(8/e1&Yq3.sz2.e_\
2.wz2$nZ2#D$f8$0$jK$0$t9$0$nK$0$~K$0$4(2(2(2(2.yB.g_2(4!hg3$eM$0$4.yB.g_2(4(8/a1&Zq3.ux2.Zz2!rh3(\
3/S&aX1.~s2.Xt2#0$cA$0$g1$e1$v5#G(5(4/t7!dq3/2&_p3$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.nj3(2(2(2(3.fi2\
.vj3(6.gi2.YA.Zi2.bi2#2.il3.yk3.yh2$G$0$P.ki2(3._i2$w1.hw1$0.wj1.pw1.hw1$w1$eB$0,wj1H,_UH$eB$E$0$\
0$0,dk1I,sb2I$q2,~u1I,lu1I,Yv1I,dv1I$dK#H#G#F,ye1I,ku1I$X8,gLI,ov1I,ju1I,gLI$X8$y1$y1$w6#J#I#F$c4\
#J#I#F,gLK,oLK#1(6(4^$bD$y1$x9$w6#J#I#F$c4#J#I#F,gLK,oLK#1(6(4$ZB#J#I#F$c4#J#I#F,gLK,oLK#1(6(4(2^\
(4^(4(6$wc1#H#G#D,gLI,oLI#F,df1I$lB#C$eB#3#0(4$aK,wVI,fh1H#1(3,ph1H(A(6(6^(5^(5!gn3!mm3!dn3!gm3!i\
q3!zi3(I/3&cb3.fa1$w1#8$0.wj1.Wd1#8$w1$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$0$x2$w9$ej1,qSH.ed1$qV#\
E#D#C#B#A#9#7#0(8(3$vt2,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3(2$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$w1$eB\
$0$x2,_UI$eB$q2,Yb1J,oa1J,bb1J,gb1J$dK#G#F#E,ZUJ,na1J$X8,r6J,rb1J,ma1J,r6J$X8$y1$y1$w6#I#H#E$c4#I\
#H#E,r6L,z6L#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4$ZB#I#H#E$c4#I#H#E,r6L,z6L#1(6(4(2^(4\
^(4(6$wc1#G#F#C,r6J,z6J#E,kUJ$lB#B$eB#2#0(4$aK,qSJ,qSJ$v6$ut2,qSK,ed1J#0$qV#H#G#F#E#D#C#A#3(8(4(1\
^#1(3,dX1I(A(6^(5^(5^(5$w1#8$0.wj1.Wd1#8$E$0$0$0,dk1H,fa1H$w1$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$\
0$x2$w9$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$vt2,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3(2$ej1,qSH.ed1$qV#E#\
D#C#B#A#9#7#0(8(3$w1$eB$0$x2,_UI$eB$q2,Yb1J,oa1J,bb1J,gb1J$dK#G#F#E,ZUJ,na1J$X8,r6J,rb1J,ma1J,r6J\
$X8$y1$y1$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4$ZB#I#H#E$c4#I\
#H#E,r6L,z6L#1(6(4(2^(4^(4(6$wc1#G#F#C,r6J,z6J#E,kUJ$lB#B$eB#2#0(4$aK,qSJ,qSJ$v6$ut2,qSK,ed1J#0$q\
V#H#G#F#E#D#C#A#3(8(4(1^#1(3,dX1I(A(6^(5^(5(6^(5$w1#8$0.wj1.Wd1#8$w1$ej1,qSH.ed1$qV#E#D#C#B#A#9#7\
#0(8(3$0,wj1H$w9$ej1,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3$vt2,qSH.ed1$qV#E#D#C#B#A#9#7#0(8(3(2$ej1,qSH.\
ed1$qV#E#D#C#B#A#9#7#0(8(3$w1$eB$0,wj1I,_UI$eB$E$0$0$0,dk1J,fa1J$q2,Yb1J,oa1J,bb1J,gb1J$dK#G#F#E,\
ZUJ,na1J$X8,r6J,rb1J,ma1J,r6J$X8$y1$y1$w6#I#H#E$c4#I#H#E,r6L,z6L#1(6(4^$bD$y1$x9$w6#I#H#E$c4#I#H#\
E,r6L,z6L#1(6(4$ZB#I#H#E$c4#I#H#E,r6L,z6L#1(6(4(2^(4^(4(6$wc1#G#F#C,r6J,z6J#E,kUJ$lB#B$eB#2#0(4$a\
K,qSJ,qSJ$v6$ut2,qSK,ed1J#0$qV#H#G#F#E#D#C#A#3(8(4(1^#1(3,dX1I(A(6(6^(5^(5^(5$q2.Yb1.oa1.bb1.gb1$\
dK#D#C#B.ZU.na1$X8.r6.rb1.ma1.r6$X8$y1$y1$w6#F#E#B$c4#F#E#B,r6I,z6I#1(6(4^$bD$y1$x9$w6#F#E#B$c4#F\
#E#B,r6I,z6I#1(6(4$ZB#F#E#B$c4#F#E#B,r6I,z6I#1(6(4(2^(4^(4(6.wh1(6$w1#8$0$x2.Wd1#8$E$0$0$0,a2H,iY\
1H$E$0$0$0,iOH$X1$0$p2$cz1,qSH$qV#E#D#C#B#A#9#7#0(8(2(3$E$0$0$0,a2H,YAH$E$0$0$0,a2H$E$0$0$0,a2H,u\
AH$E$0$0$0,a2H,YBH$G$0$P,yY1H(3(6(6,iZ1H(6(6(6(6^(5!fb2!fg2!Xb2!oq3(A/4&zp3$w1#6$0$x2.iH#6$E$0$0$\
0,a2H.pQ$E$0$0$0,iOH$X1$0$p2$cz1.sH$qV#C#B#A#9#8#7#5#0(8(2(3$E$0$0$0,a2H,YAH$E$0$0$0,a2H$E$0$0$0,\
a2H,uAH$E$0$0$0,a2H,YBH$G$0$P,lBH(3(6(6,vCH(6(6(6(6^(5.X9$sH#6$0$x2._Q.iH#6$E$0$0$0,iOH$X1$0$p2$c\
z1.sH$qV#C#B#A#9#8#7#5#0(8(2(3$E$0$0$0,a2H,YAH$E$0$0$0,a2H$E$0$0$0,a2H,uAH$E$0$0$0,a2H,YBH$G$0$P,\
lBH(3(6(6,vCH(6(6(6^(6.l2$q2.s5.u4.v5.~5$dK#B#A#9.d3.t4$X8.z2.Y7.s4.z2$X8$y1$y1$w6#D#C#9$c4#D#C#9\
,z2I,c3I#1(6(4^$bD$y1$x9$w6#D#C#9$c4#D#C#9,z2I,c3I#1(6(4$ZB#D#C#9$c4#D#C#9,z2I,c3I#1(6(4(2^(4^(4(\
6.r8(6.aI.YA$G$0$P.lB(3.vC!rR!sq3!~P(C/1$Y1.tE.YE!kG!vq3(4/
OAI.NumberTheory.Beal.Calibration.State.Regular.h_le 3 w5$sG/R$sG/e6$aM.zA.dB!_C(3/
OAI.NumberTheory.Beal.Calibration.State.Regular.sum_rebate 14 rM$iH/W5$iH/zL&b5$G$0$P.uh1(3.em1$Y\
1$V$0.il1.Wm1$G$0$t4$0$l5$0$m5$0$d6$0.wl1(2(2(2(2.uh1(3(4$V$0.il1.Wm1.uh1(4$p5$0.wl1$e1.bn1.uh1(5\
!pn1(4!gn1(4/a9$Y1.Zw1.Ww1!qw1#2(4/2&W~6#E.~u1.Yv1$l4$E$0$0$0.y3.bv1$G$0$P.lu1(3(6(1#A!vw1(6/Y3$Y\
1.kz1.hz1!wz1#1(4/B&X~6.nq1.Yt1.ly1.~w1#D$l4$E$0$0$0.y3.bv1$G$0$P.lu1(3(6(1#3#9!~z1(9/1&~_6#8.nq1\
#C.vq1.op1!_t1!i_1(7/8&p8.od1.uc1.pW1!fe1!r_1(5/1&np6.jb1.vX1#2.pW1!kc1!t_1(6/1&mp2.aW1.pW1.eV#2!\
nX1!v_1(6/5&__6.cH#0.iL.wN.uE.j6!xM!ZP!z_1!uK(A/i1&z_6.j6#0.uE!W~1(4/1&y_6.y5.~5#4.j6#0.c7!~8!kW2\
(8/
OAI.NumberTheory.Beal.Calibration.State.Regular.top_pos 1 g3&d5.p1.u2!k2!e3(4/
OAI.NumberTheory.Beal.Calibration.State.archive.eq_1 1 W3$uY1#2#1(2/
OAI.NumberTheory.Beal.Calibration.State.archivePlus.eq_1 1 Z3$tZ1#4#3(2/
OAI.NumberTheory.Beal.Calibration.State.ask._proof_1 1 k1$Xq1#1#0(2/
OAI.NumberTheory.Beal.Calibration.State.ask.eq_1 1 s3$Xq1#5#4(2/
OAI.NumberTheory.Beal.Calibration.State.cost._proof_1 1 i4$uf1#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.Calibration.State.cost._proof_2 1 u2$mv1#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Calibration.State.denom_pos 2 _5$pE$0$g1$e1$v5$fB#5(6/9$pE$0$g1$e1$v5$fB.y2\
(6/
OAI.NumberTheory.Beal.Calibration.State.eventually_fee 1 Ym3&fx8.dP$q2.jQ.wP.mQ.rQ$dK#I#H#G.oP.vP\
$X8.c5.lR._6.c5$X8$y1$y1$w6#K#J#9$c4#K#J#9,c5I,nPI#1(6(4^$bD$y1$x9$w6#K#J#9$c4#K#J#9,c5I,nPI#1(6(\
4$ZB#K#J#9$c4#K#J#9,c5I,nPI#1(6(4(2^(4^(4(6.jp2(6$G$0$P.dT(3.k~2$q2.jQ.wP.mQ.rQ$dK#I#H#G.oP.vP$X8\
.c5.lR._6.c5$X8$y1$y1$w6#K#J#9$c4#K#J#9,c5I,nPI#1(6(4^$bD$y1$x9$w6#K#J#9$c4#K#J#9,c5I,nPI#1(6(4$Z\
B#K#J#9$c4#K#J#9,c5I,nPI#1(6(4(2^(4^(4(6.tp2(6.YU.x~2.pU.tU$nZ2#2.fU.oo2!WX3!lX3!sj3(G/
OAI.NumberTheory.Beal.Calibration.State.fee_archivePlus 5 d3$tZ1#4#3(2/p3$ge1#9#8#7#6#5#4#3#2(8/z\
A$eO.f3$0.~3.b4.y6.bE.X9(7/S$eO.f3$0.~3.b4.y6.p7.aE(7/j4&bK$q2.d4.f3.g4.m4$dK#9#8#7.u1.e3$X8.j1.p\
5.d3.j1$X8$y1$y1$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4^$bD$y1$x9$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4$ZB#B#A\
#7$c4#B#A#7,j1I,t1I#1(6(4(2^(4^(4(6.aE(6$q2.d4.f3.g4.m4$dK#9#8#7.u1.e3$X8.j1.p5.d3.j1$X8$y1$y1$w6\
#B#A#7$c4#B#A#7,j1I,t1I#1(6(4^$bD$y1$x9$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4$ZB#B#A#7$c4#B#A#7,j1I,t1I\
#1(6(4(2^(4^(4(6.X9(6$q2.d4.f3.g4.m4$dK#9#8#7.u1.e3$X8.j1.p5.d3.j1$X8$y1$y1$w6#B#A#7$c4#B#A#7,j1I\
,t1I#1(6(4^$bD$y1$x9$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4$ZB#B#A#7$c4#B#A#7,j1I,t1I#1(6(4(2^(4^(4(6.gI\
(6$q2.d4.f3.g4.m4$dK#9#8#7.u1.e3$X8.j1.p5.d3.j1$X8$y1$y1$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4^$bD$y1$x\
9$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4$ZB#B#A#7$c4#B#A#7,j1I,t1I#1(6(4(2^(4^(4(6.p7(6$q2.d4.f3.g4.m4$d\
K#9#8#7.u1.e3$X8.j1.p5.d3.j1$X8$y1$y1$w6#B#A#7$c4#B#A#7,j1I,t1I#1(6(4^$bD$y1$x9$w6#B#A#7$c4#B#A#7\
,j1I,t1I#1(6(4$ZB#B#A#7$c4#B#A#7,j1I,t1I#1(6(4(2^(4^(4(6.dE(6!eK!hL!sI!vH(9/
OAI.NumberTheory.Beal.Calibration.State.fee_neutralTest 4 c3$tZ1#3#2(2/p3$ge1#8#7#6#5#4#3#2#1(8/c\
8$eO.e3$0._3.a4.x6.n7.n8(7/p2&X_9$q2.c4.e3.f4.l4$dK#8#7#6.t1.d3$X8.j1.o5.c3.j1$X8$y1$y1$w6#A#9#6$\
c4#A#9#6,j1I,s1I#1(6(4^$bD$y1$x9$w6#A#9#6$c4#A#9#6,j1I,s1I#1(6(4$ZB#A#9#6$c4#A#9#6,j1I,s1I#1(6(4(\
2^(4^(4(6.n8(6$q2.c4.e3.f4.l4$dK#8#7#6.t1.d3$X8.j1.o5.c3.j1$X8$y1$y1$w6#A#9#6$c4#A#9#6,j1I,s1I#1(\
6(4^$bD$y1$x9$w6#A#9#6$c4#A#9#6,j1I,s1I#1(6(4$ZB#A#9#6$c4#A#9#6,j1I,s1I#1(6(4(2^(4^(4(6.o8(6$q2.c\
4.e3.f4.l4$dK#8#7#6.t1.d3$X8.j1.o5.c3.j1$X8$y1$y1$w6#A#9#6$c4#A#9#6,j1I,s1I#1(6(4^$bD$y1$x9$w6#A#\
9#6$c4#A#9#6,j1I,s1I#1(6(4$ZB#A#9#6$c4#A#9#6,j1I,s1I#1(6(4(2^(4^(4(6.n7(6!lG!XF(5/
OAI.NumberTheory.Beal.Calibration.State.flagTaps_eq 3 e3$uY1#5#4(2/Zl1$da1.cj1.fj1$ms4.xn1(1$0.nl\
1.pl1(6/G$_WA.Xm1#C.nl1(3/
OAI.NumberTheory.Beal.Calibration.State.flagTest.eq_1 1 d3$uY1#5#4(2/
OAI.NumberTheory.Beal.Calibration.State.h_nonneg 2 f5$sG/R$sG/
OAI.NumberTheory.Beal.Calibration.State.lockTest.eq_1 1 Y3$uY1#3#2(2/
OAI.NumberTheory.Beal.Calibration.State.marks.eq_1 1 W3$uY1#2#0(2/
OAI.NumberTheory.Beal.Calibration.State.mixTest.eq_1 1 d3$uY1#5#4(2/
OAI.NumberTheory.Beal.Calibration.State.neutralTest.eq_1 1 Y3$uY1#3#2(2/
OAI.NumberTheory.Beal.Calibration.State.neutralTest_add 7 b3$tZ1#5#4(2/ey1$qj2$bJ$bJ.gZ1.wM.wM.nZ\
1.l_1(7/0!k~1/X3$qj2$pa1.p2.gZ1.fJ._2.nZ1.ZY2(7/0!nY2/3!oY2/~F$k2$F.d3.dE$M.d3.d3.d3.YE.o6.rB(6(3\
.nI$_rB.d3.XE$ce4.d3.XE$w_8.s3(1$v_8.s3(1(4.o6.cE.rB(6!ro2(4/
OAI.NumberTheory.Beal.Calibration.State.newMarks.eq_1 1 W3$vd3#2#0(2/
OAI.NumberTheory.Beal.Calibration.State.newMarks_eq_sum 2 X3$vd3#2#1(2/Y1$vd3#2#1(2/
OAI.NumberTheory.Beal.Calibration.State.oldMarks.eq_1 1 W3$Xq1#2#0(2/
OAI.NumberTheory.Beal.Calibration.State.packet_taps_eq 2 d3$Xq1#5#4(2/a3$Xq1#5#4(2/
OAI.NumberTheory.Beal.Calibration.State.pureTest.eq_1 1 Z3$tZ1#4#3(2/
OAI.NumberTheory.Beal.Calibration.State.reserve.eq_1 1 d3$uY1#5#3(2/
OAI.NumberTheory.Beal.Calibration.State.resp_mix 1 jF&Yk1#C#B.bC.~8.YC!rE!fE(7/
OAI.NumberTheory.Beal.Calibration.State.resp_xOnly 2 cD&wq1#B#A.bA.z5!kC(5/b1&Yk1#B#A.hA.Y6.eA!bE\
!vD(7/
OAI.NumberTheory.Beal.Calibration.State.row_eq_resp 1 qT&dv2#F#E.vM.~M.vN(5/
OAI.NumberTheory.Beal.Calibration.State.sees_reserve 4 h6$tZ1#B#A(2/c2$ge1#G#F#E#D#C#B#A#9(8/H$tl\
1#G#F#E#D#C#B#9(7/kT!oc1/
OAI.NumberTheory.Beal.Calibration.State.sees_taps 4 f6$Xq1#9#8(2/c2$uf1#E#D#C#B#A#9#8#7(8/H$mv1#E\
#D#C#B#A#9#7(7/pV!re1/
OAI.NumberTheory.Beal.Calibration.State.signals._proof_1 1 k1$uY1#1#0(2/
OAI.NumberTheory.Beal.Calibration.State.sum_j_denom 5 i4$sG/eA&bv7$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0\
.u5(2(2(2(3#6.pB(6.sB._7.oB.wA.qB!pE!sD!jE(9/w1$x6$0.XF.s4$ch9#8#7#6#5#4#3#2#1#0(9(4/f1&av7._7.hF\
.oB(3/A&Zv7.z2.k8.d3.r4.XF.p6!u8!mG!zH!uE(A/
OAI.NumberTheory.Beal.Calibration.State.swapZ._proof_1 3 _5$zZ1.z1.z1.v4._4!v5!z5(6/5!_5/8!a6/
OAI.NumberTheory.Beal.Calibration.State.swapZ_isIso 2 a3$tZ1#2#1(2/r9$Y1.o3.b5!z5!vC(4/
OAI.NumberTheory.Beal.Calibration.State.taps.eq_1 1 a3$uY1#3#1(2/
OAI.NumberTheory.Beal.Calibration.Sweep.PrimeOK.hi 2 rB&po4.c1(1/E&oo4.d1.p2.p8.h2.t1!u5$_5$0.s6.\
d1!X8(4!b9$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0.v6(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.s6(2(2(2(2.d\
1(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0.v6(2(2(3.d1(4$p5$0.s6$e1$oU$0$zD$0$g1(2$e1$pU$0$aY1$0\
$zD$0$g1(2(2$u2$0$zD$0$g1(2(2$4.q5(5(4.d1(5!u5(4!WC!r3(B/
OAI.NumberTheory.Beal.Calibration.Sweep.prime_exists 21 k2$su2#3#2#1(3/n5&lY6/c6$la1$0._D$e1$6(4/\
d1&gn1/x2&xb2/1$kZ6$0.bD$v4$mR.oC.Y3!iI(7/s9&y8/1$tN$0$iI$e1.cC!bP$oH!aS#1(8/4$x1.WQ.aQ!dS#0(4/0&\
mY6.lK.xN!hS(3/ha1&nY6.ya3#1#4;h~1F(4/_E&oY6#3.eX2#1;il2F(4/WC$bS/5&pY6$ZZ9$0$g1.XT.cE.f_2(5#8#N.\
xv2#4#9#0!wx2(8/l6&rY6#E.dX3#B#C(4/l1&qY6.gz2#E.dX3.nc1!z_2!kY3!wZ3(7/fL&sY6.Wi1.cd3#H#0!ye3(5/i5\
$tw1#T#S#R#4(4/g5$tN$0$iI$e1#H!bP$oH!_Z4.aY4(8/1&uY6#P#H#J!Wa4(4/l4&tY6.Wc4.xY4.cz3.uy3#P.k~3!mc4\
!le4!w_3!Ya4!pX4(B/
OAI.NumberTheory.Beal.Calibration.SweepData.OnBoth._proof_1 2 x3$gs1#A#9#8#7#6#5#4#3(8/B$kv1#7#6#\
4(3/
OAI.NumberTheory.Beal.Calibration.SweepData.OnNoise._proof_1 1 d1$kv1#5#4#3(3/
OAI.NumberTheory.Beal.Calibration.SweepData.OnPacket._proof_1 1 v2$x9.o1$ZB#B#A#8.n1(4(2/
OAI.NumberTheory.Beal.Calibration.SweepData.Tags.dither 2 ~K$~T.z3.kI.lE.f5.p4!XK!vK.zE(8/pL$mo3.\
_O.pe1.jP!ng1(4/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.base_le_top 2 b6&Y_9/2&hx8.Y2.l2.u3.v1!h3!c6!x4\
(7/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.level_le 2 zO$Wt1#F.tO(2/D$cN.fF.YI.mG!YP.nK(5/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.markers_eq 2 WT$xs3#D.~K#2#3.rN.XP.YO#1(8/S$xs3\
#D.kM#2#3.vM.hP.YO#1(8/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.mix_norm 5 pB&Y~6.v5.p6!jB!t7(4/A&Z~6.sB.p6!yB(\
3/u8$XO#J$3.kC.g2#5.pF.YG(7/nG&b~6._U.tX1!db1!Yb1(4/3&a~6.cL._U.tX1.lW1.uU.YR!fY1!dX1!wW1!hW1!fb1\
(B/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.slot_disjoint 1 _8!z8/
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.slot_injective 1 qB!pB/
OAI.NumberTheory.Beal.Calibration.SweepData.dither_testPrice 9 ~I&gT#3.uB.dA.oA._A.hB#1(7/j1&lL.d\
9.u8#0$cA$0$g1$e1$v5#I(5(4/w1$pE$0$g1$e1$v5$fB.i9(6/7&hT.u8.d9.j9!jK!kM(5/N$sG/lF$sG/s4&iT.yO.rZ1\
.cQ.wZ1#5$G$0$P.d9(3!pg1!eh1(8/jE&lL.aE._D!xv1$cA$0$g1$e1$v5.zD(5(4/f3&jT$sH#H$0$x2.gN.kN.wo1(6#6\
.ip1.mq1.rE.fF.rF.zF.iE.tC.wZ1.dV$sH#H$0$x2.gN.kN.ym1(6._D.aE.mn1.vl1.vU.rZ1#5$G$0$P.d9(3!eq1!zs1\
!ay1!ur1!qo1!gm1!Xl1!_v1(T/
OAI.NumberTheory.Beal.Calibration.SweepData.mem_labels 1 z5$hy5#5#2.g4.n4#0(5/
OAI.NumberTheory.Beal.Calibration.SweepData.noiseBound 10 kW1!jW1/lH$wb1.wn1.yn1.vg1(3/_9&vY6$c7$\
1$0$0$Y9$1$0$wI$0$sI$0$~J$0._k1(2(2(2(3#L.cl1(6.Xl1.sj1#0$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0._k1(2(2(\
2(3#L.gj1(6.Wi1.fj1.sp1.fp1$c7$1$0$0.ew1#L$M$0$0$0.ck1.gj1.cl1(6(6.hh1!wx1!tx1!cv1!fx1!Wx1!~u1(H/\
tA$bH$0$0$0.gz1$g1$g1$x2.oz1.sz1.wz1.bz1(B/l5,xn2F/J$lv1#R#Q#P#O#N#M#I(7/N$zd5#S#R#Q#D(4/zM&wY6.x\
~2.v~2!sW3!pW3(4/a7$Y7.gf3.jf3&xY6.eg3.ef3#1!og3(4&yY6.zg3#C.ef3#9#0(5(4/l4&zY6.ek3#D.bk3#B(4/
OAI.NumberTheory.Beal.Calibration.SweepData.noisy._proof_1 2 v3$gs1#8#7#6#5#4#3#2#1(8/B$kv1#5#4#2\
(3/
OAI.NumberTheory.Beal.Calibration.SweepData.prime_unramified 1 XH$WD$1$t9$1$YD(2(2/
OAI.NumberTheory.Beal.Calibration.SweepData.raw._proof_1 1 x2$gs1#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.Calibration.SweepData.raw._proof_2 1 i2$lv1#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Calibration.SweepData.span._proof_2 1 c3&q4.N!b3(2/
OAI.NumberTheory.Beal.Calibration.SweepData.tags._proof_1 1 t2$x9.m1$ZB#9#8#6.l1(4(2/
OAI.NumberTheory.Beal.Calibration.SweepData.tags_valid 7 uO$gs1#Q#P#O#N#M#L#K#H(8/H$lv1#Q#P#O#N#M\
#L#H(7/kA$zw3.vD.hU(2/l7&kq5._d1.kc1#4!eh1!bf1(5/gS&mq5.qc2.WX2.w~1.kW2.zy1#1!Yd2!~c2(8/D&lq5.w~1\
.kW2.zy1#1.WX2!qd2(6/I$sw5.iv1.iv1,iv1H$~1,iv1I,Wa2I#1#0(4^^$mz4.iv1.vv1(2(3/
OAI.NumberTheory.Beal.Calibration.SweepData.tile._proof_3 1 e2$su2#2#1#0(3/
OAI.NumberTheory.Beal.Calibration.SweepUpper._proof_1 1 x2$gs1#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.Calibration.SweepUpper._proof_2 1 i2$lv1#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Calibration.Taper.Aux.radical 3 uA&X3$q2.x5#6._5.b6.h6$n8#6$kc2#6$u9#6$a3#6\
$s2#6#5(2(2(2(2.h2(3(6.n6!tA!gA(4/0$x1.x6.b4!j7!uA(4/0$x1.b4.j2$XH.a4.i2!Y5(3!vA(4/
OAI.NumberTheory.Beal.Calibration.Taper._proof_3 1 k1$bh9#1#0(2/
OAI.NumberTheory.Beal.Calibration.Taper.exists_aux 2 cI$me2.f1._1#5$c3#5#4(2.cG$ql2#5#4#3(3$tu2#5\
#4(2.mB$a_2.f1$eo1.f1.W2(2.mB$kf1.f1.W2!_G(3#0(5(9/XH$aM#8#6#4(3/
OAI.NumberTheory.Beal.Calibration.Taper.has_crop 3 pE!oE/~L$Y1._Q.aY1$ek1.wQ.YY1.zQ!WZ1(4!oa1(4/0\
$Y1.xN._Q!qR!pa1(4/
OAI.NumberTheory.Beal.Calibration.Taper.has_piece_of_unit 2 ee1!de1/y6$gB.dR.hR.rR.~R.oS#9.rS(7/
OAI.NumberTheory.Beal.Calibration.Taper.last_rebate 4 gK$gt4#D.uH.xH#1#7#0$x8.gI$zy2#D#9#1(3(2(7/\
j9$h7.cP.oS.oO$dm7#C.lP.oO#6!lT(5(4/g5$q6.nX1$es2#C.lP#6.oO(4(2/3$kA.dX1!ZZ1(2/
OAI.NumberTheory.Beal.Calibration.Taper.radical_of_unramified 11 e7$su2#A#9#8(3/zG$gH.uA.vA.~E.YF\
.zH(5/6!cO/sL$gW1.oX1.iY1.ce1.pe1(4/s9$gB.oX1.iY1.ce1.pe1#4.ip1.br1(7/v2!lw1/Y7$pn8.~O.wV.vU(3/w2\
$bj8.~O.wV.vU(3/tB$kF$2.hY1.y7.me1(4/eF!p~2/iY1$fW2.cn1$2$dB.ln1(4/
OAI.NumberTheory.Beal.Calibration.Taper.ramp_account 7 ZG!yF/qD&am1#A.cJ#8$eM$0$4.aJ.G(4(4/p1&rq5\
#A.hK#8#6(4/r2&qq5#A.YI.hK#G.cJ.dI#B.mI.XJ#7!zW1!XU!fW1!jV!vT(F/cD&pq5#6.y7.db1.og1#C$G$0$P.m7(3#\
7$G$0$P#C(3.oh1#3!uk1(B/2&oq5.lf1.m7#0#6.y7.db1.u7#7#3!ih1!hl1(B/5&nq5.zY1.cd1.eZ1.wY1#6.y7.di1.m\
7.u7#7#3.Y6!he1!ca1!jc1!kl1!iY1(H/
OAI.NumberTheory.Beal.Calibration.Taper.ramp_nonneg 1 oC&ua8.Z3#3$G$0$P.d4(3.j4.d4!c5!lC!YC(8/
OAI.NumberTheory.Beal.Calibration.Taper.realizesProfile_signal 3 XH.XC/iF,~c1E/E,ed1E/
OAI.NumberTheory.Beal.Calibration.Taper.rebate_le 4 mC$mh9#H#G#F(3/nU&rn9.ne1#6.Zf1.be1.ge1.Wf1!m\
g1$cA$0$g1$e1$v5.ae1(5.jg1(9/Z1&qn9.x6.nE.d8.~M#4.eN$f8$0$fY2$0$4(2.XN.p2(4$f8$0$fY2$0$4(2.gN.p2(\
4.h8.jQ!Xi1!kU!tS(D/4$Y1.zF.kL!WM!gi1(4/
OAI.NumberTheory.Beal.Calibration.Taper.reserve_ub 7 jB$Xq1#J#I(2/c2$uf1#O#N#M#L#K#J#I#H(8/H$mv1#\
O#N#M#L#K#J#H(7/dv1$x8$r1.by1.by1(2$WH.by1(1(2/iw1$x8$r1.is3.is3(2$WH.is3(1(2/h4!cc4/Wk1$bH$0$0$0\
.oZ5$g1$g1$x2.uZ5.XK.yZ5.lJ(B/
OAI.NumberTheory.Beal.Calibration.Taper.thermal 7 sD$Xq1#M#L(2/c1$uf1#R#Q#P#O#N#M#L#K(8/G$mv1#R#Q\
#P#O#N#M#K(7/wl1$Xo3.ef1.pf1.gx1.nx1!__1.ix1(6/C$ld6.ef1.pf1.nx1.ix1.ut1!q~1(6/rD&tz1._s1.fs1.Ze1\
.we1.ap1!ci2(6/0$Y1.wW2.eZ2!wZ2!ij2(4/
OAI.NumberTheory.Beal.Calibration.Taper.tint._proof_3 1 i4$kh9#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.Calibration.Taper.tint._proof_4 1 u2$lh9#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Calibration.Taper.tintWin._proof_1 1 k1$vd3#1#0(2/
OAI.NumberTheory.Beal.Calibration.Taper.tops 5 rA&vl6.v1!v4(2/s4&wl6.hC.pB#1#0(4/Y1&xl6.pB#5.hC#0\
#3(5/Z4&~l6#5.pB.hC#3!YK#1(6/a1$Y7.uC.zC&yl6.pB.hC!iF(3$Y7.xC.nC&zl6.pB.hC#5!lG(4&_l6.hC#5.pB!yI!\
pK(5(4(4/
OAI.NumberTheory.Beal.Calibration.Taper.tops_feed 4 pA&d~6.u6.m3.w4#6$G$0$P.h3(3.a9(6/3&c~6.Y2#6$\
G$0.iS.h3(3.y5.y1.m3._1.w4!n6!q4!s5!qA(C/_7$la1$0.iI$e1$6(4/pC&e~6.sM.dN.kM!dO!mQ(5/
OAI.NumberTheory.Beal.Calibration.Taper.tops_wrap 2 pK&vh7.u8.~9.ZB.p8$G$0$P.p8(3#7#0$_5$0.vH.p8!\
~I(4(8/4&uh7.g7#7$G$0$P.p8(3.u8.l7.ZB.i7.~9!v9!uB!zA!pK(C/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.active_const 2 sF&J._D$_P$0.rC(2(2/q1&kT#0.z7.q9.z2.\
w4!eA!YH!o8(8/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.card_slots_le 2 r7$yl3$1$l6.t1.l7(4/9&cv7.p1.w3.n5.t\
1!v4!Y7!z7(7/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.mean_slope 4 rT&g5.YP.eR$G$0$P.pP(3!mT(4/1&a_9.nN.nS\
$G$0$P.pP(3.ZO.wS!gS!ZR!rT(8/t5&b_9._V.wV$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.pU(2(2(2(3.ZN.nN(6.aN.nN\
.YU!YY1!aZ1!xX1!_Y1(A/3&Z_9$sH#8$0.kA.i3.m3#8$E$0$0$0,bAH,hAH$X1$0$p2$cz1.e7$yl2#C#B#A#9#8#6#5#4#\
0(9(2(3(6^(6#1.t7$sH#8$0.g8.i3.m3#8$d1$0$0$0,c8H$w1,mLH$0$x2,xLH,mLH$Ye5#D#C#B#A#9#6#0#1(8^(5$E$0\
$0$0,m4H,hAH$X1$0$p2$cz1.e7$yl2#C#B#A#9#8#6#5#4#0(9(2(3(6(6^(6.nM._3.s5.X6!XK!gJ!XJ!nZ1(C/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.of_mem_slots 1 sH!jH/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.pred_erase 6 s6$sG/bD$sG/WF$x6$0.kR$E$0$0$0.n4.qN.uN\
(6$oh9#G#F#E#D#C#A#9#8#1.qN(A(4/f6&ZX3.Ye1.bd1!Yf1!_e1(4/j3&cq3#9.kd1#8#A#7!_g1(6/F&aq3.u3.m8#4#5\
#3.q7.tD.e4!yA!lF!Yj1(B/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.pred_tensor 2 sa1&ro4.sX1.vX1.rU$w1#E$0.eQ.wC#E$E$0$\
0$0,dIH,WVH$yu2#J#I#H#F#D#9#7#5#0(9(6^(5.WV.ZV$w1#E$0.eQ.wC#E$E$0$0$0,dIH,uUH$xu2#J#I#H#F#D#7#0(7\
(6^(5.uU.zU.qZ1$w1#E$0.fJ.wC#E$M$0$0$0,uRH$M$0$0$0,k4H,nUH$wd3#J#I#H#F#D#9#7#5#3#0(A(6$M$0$0$0,k4\
H$E$0$0$0,i1H,uUH$xu2#J#I#H#F#D#7#0(7(6$E$0$0$0,i1H,WVH$yu2#J#I#H#F#D#9#7#5#0(9(6(6(6^(5.lU.nU.qS\
!~X1!oa1!ka1!~Z1!cX1!gZ1!_W1(L/eA&qo4.YQ.c5$sH#D$0.fJ.b8.m6#D$E$0$0$0,nJH,pd1H$wd3#H#G#F#E#C#8#6#\
4#1#0(A(6^(6.s1.x9$sH#D$0.fJ.b8.m6#D$E$0$0$0,nJH$xu2#H#G#F#E#C#6#0(7,Ze1H(6^(6.n7.w7$sH#D$0.fJ.b8\
.m6#D$E$0$0$0,nJH$yu2#H#G#F#E#C#8#6#4#0(9,_d1H(6^(6.z6.e7$sH#D$0.fJ.b8.m6#D$M$0$0$0,aPH$E$0$0$0,k\
PH,pd1H$wd3#H#G#F#E#C#8#6#4#1#0(A(6,~b1H(6^(6$sH#D$0.fJ.b8.m6#D$M$0$0$0,aPH$E$0$0$0,dIH$yu2#H#G#F\
#E#C#8#6#4#0(9,_d1H(6$E$0$0$0,dIH$xu2#H#G#F#E#C#6#0(7,Ze1H(6(6^(6.xF.sJ.cL$sH#D$0.fJ.b8.m6#D$M$0$\
0$0,aPH$M$0$0$0,uRH$E$0$0$0,kPH,pd1H$wd3#H#G#F#E#C#8#6#4#1#0(A(6,~b1H(6$M$0$0$0,uRH$E$0$0$0,dIH$y\
u2#H#G#F#E#C#8#6#4#0(9,_d1H(6$E$0$0$0,dIH$xu2#H#G#F#E#C#6#0(7,Ze1H(6(6(6^(6.mA!kd1!pf1!Wh1!sg1!jb\
1!nb1!zK!nO!Yb1!va1!XH(T/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.row_tensor 8 ll1&wh7.WS.xS.sT.pB.bD!XU!qh1!jl1(8/o3&\
pA.dn1#1!~o1(3/t2&xh7.an1.~m1.dn1#1!ro1!go1!Yp1(7/d5&yh7.an1#3#7#2.~m1#1.dn1!vs1!ms1!Zt1(A/e9#2.u\
Z2.zZ2.ba2.da2.ga2(5/l4&_h7.be2#5.ld2.qd2(4/A#2.wb2.zb2.Yc2.dc2.bc2(5/l1&zh7$w1#C$0.fW2.WV#C$E$0$\
0$0,Ww1H$u5$0$t5#F,j8H,q8H$Wq1#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5,m7H(5$kc1#F#9,m7H$Wq1#I#H,y8H#F$mb\
1#I#H#G#F#D#7#0(7(5(4$E$0$0$0,c4H,y9H$ul2$dm2#I#H,y8H$vl2#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5(4(1(6,m\
BH(5,bBH(6^(5.X~1.bB$w1#B$0.fW2.c8#B$E$0$0$0,Ww1H$u5$0$t5#E,yBH,XCH$Wq1#I#H,y8H#E$mb1#I#H#G#E#C#6\
#0(7(5,x7H(5$kc1#E#8,x7H$Wq1#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7(5(4$E$0$0$0,c4H,y9H$ul2$dm2#I#H,y8H$vl\
2#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7(5(4(1(6,mBH(5,wCH(6^(5.g~1.wC$w1#C$0.YW2.WV#C$d1$0$0$0,jt1H$u5$0$\
t5#F,j8H,q8H$Wq1#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5,m7H(5$kc1#F#9,m7H$Wq1#I#H,y8H#F$mb1#I#H#G#F#D#7#\
0(7(5(4$E$0$0$0,c4H$E$0$0$0,c4H,y9H$ul2$dm2#I#H,y8H$vl2#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5(4(1(6$d1$\
0$0$0,qAH#3$xd5#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7,m7H(6(6(6,mBH(5$E$0$0$0,c4H$u5$0$t5#F,j8H,q8H$Wq1#I\
#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5,m7H(5$kc1#F#9,m7H$Wq1#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5(4$E$0$0$0,c4\
H,y9H$ul2$dm2#I#H,y8H$vl2#I#H,y8H#F$mb1#I#H#G#F#D#7#0(7(5(4(1(6,mBH(5,bBH(6(6^(5.k_1$w1#B$0.YW2.c\
8#B$d1$0$0$0,jt1H$u5$0$t5#E,yBH,XCH$Wq1#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7(5,x7H(5$kc1#E#8,x7H$Wq1#I#H\
,y8H#E$mb1#I#H#G#E#C#6#0(7(5(4$E$0$0$0,c4H$E$0$0$0,c4H,y9H$ul2$dm2#I#H,y8H$vl2#I#H,y8H#E$mb1#I#H#\
G#E#C#6#0(7(5(4(1(6$d1$0$0$0,qAH#3$xd5#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7,x7H(6(6(6,mBH(5$E$0$0$0,c4H$\
u5$0$t5#E,yBH,XCH$Wq1#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7(5,x7H(5$kc1#E#8,x7H$Wq1#I#H,y8H#E$mb1#I#H#G#E\
#C#6#0(7(5(4$E$0$0$0,c4H,y9H$ul2$dm2#I#H,y8H$vl2#I#H,y8H#E$mb1#I#H#G#E#C#6#0(7(5(4(1(6,mBH(5,wCH(\
6(6^(5.v_1.lz1.Y_1.jy1.ry1!Yb2!yf2!sa2!nf2!ka2!gf2(K/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.sound_root 4 bL$ap2.m7#7.uG.sH.ZL(5/T$gH#7$3.tH.k2#2\
(5/s2$iK.m7#7.sJ.tH.aL(5/R$iK#7$3.tH.k2#2(5/
OAI.NumberTheory.Beal.Calibration.Tree.Frame.sound_tensor 25 gC$Y1.u5.b6!z6!fC(4/X6$We5#I#H#G#F#D\
#B#9#7#5#3#1(B/D$We5#I#H#G#E#C#A#8#6#4#3#0(B/0&_f7.rG.yG!iI!wI(4/B&hd9.rG.yG!xI(3/mQ$Y7.kh1.oh1&t\
l4.hh1.cd1._c1#1(4&mb8.rd1.mh1.md1#0(4(4/jB$Y7.hs1.ms1&h3.ds1._c1.cd1#3(4&ew7.md1.js1.rd1#2(4(4/b\
3$Y7.ix1.mx1&hy4.fx1.~q1.rq1.zq1#1#4(6&ar1.kr1.kx1.fr1.nr1#0#3(6(4/fL$r~1.le2#O.kk2.xf2.Zl2.xj2.W\
k2(7/V$gB#O$3.yf2.~C#9.cl2.fl2(7/eI&zs1.cX3.hX3(2/6&kd9.ha3.eX3.jX3.pW3.vW3.ZX3!ab3!Ya3!Wb3(9/v7$\
zI._h3.ai3(2/U&jd9.uh3.~h3.bi3.sj3.zj3!Zj3(6/J&zs1.aw2.iw2(2/dC&ti3.yt3.st3.vw3(3/B&pg5.em3.kw2.c\
w2.ml3!xs3.bx3!os3!_w3(8/1&id9.ik3.cw2.kw2.js2.ml3.em3.eo3.t_2.dy2._v2._r2!tk3!qk3!up3!ob3!hr3!dx\
3!bk3!fb3(J/iA&P.da4.na4!rb4(3/n1$Xe5#F#E#D#C#A#8#6#4#2#0(A/y2$Xe5#H#G#F#D#B#9#7#5#3#2(A/0&P.ve4.\
af4!bg4(3/C&ld9.bX4.wd4.YX4.eY4.ge4.~~3$w1#C$0$x2.W~3#C$c7$1$0$0,q_3H,w_3H$Ye5#G#F#E#D#B#5#1#0(8(\
6^(5.sY4.~W4.e~3!zd4!mY4!lg4!gc4!lX4!fd4!vb4!fg4(I/l2&P.gi4.ni4!Yj4(3/q1&md9.Xh4.vj4._g4.th4.~~3$\
w1#C$0$x2.W~3#C$c7$1$0$0,q_3H,w_3H$ph9#G#F#E#D#B#5#0(7(6^(5.e~3.xg4!yj4!wh4!lg4!lj4!ch4!cj4(E/
OAI.NumberTheory.Beal.Calibration.Tree.Move.count 6 ni1&to4$w1$eB$1$e8.p2$eB$u5$1$F$eB#0,wNH(3$Ya\
C$bJ$bJ$hs1$hs1#0,wNH(6,b9H,jOH(5^(5.kO.iN!ai1!mi1!wh1(6/s1$p4.wI#0(2/6&so4.vK.rK.gJ.eJ.nI!xi1!fk\
1!qj1!qi1(9/r4$q6.wI#0(2/5&uo4.zk1.gJ.nI!oo1!cp1!jo1(6/4&c1.X5.h9.v6!ZB!lp1(5/
OAI.NumberTheory.Beal.Calibration.Tree.Move.pure._proof_1 3 fR$uX1.cG,iPF.cN.fN.oJ(5/c1&wl8#C#B$w\
1$bJ.pB.XD.eJ$bJ,gKH^(5$w1$bJ.pB.XD.eJ$bJ$u5,pBH$F$bJ#0#3(3$hs1#0#3(2$G,rBH,yBH,YFH,s9H$YZ1$bJ$bJ\
#0(3(5,gKH(5^(5.WN.kI.mJ.uJ.bF!ZM!sR!ZK!ZS!zL!iR(F/l1$Ym3$bJ$bJ#4#2(4/
OAI.NumberTheory.Beal.Calibration.Tree.Move.slots 3 eX1$p4.qV#3(2/O$ik1.ZB.qV.tV._P._V!eX1(6/ZL$q\
6.qV#3(2/
OAI.NumberTheory.Beal.Calibration.Tree.Move.sound 19 xI&un9.fB.fD.tE!gI(4/M&tn9.aF.zF(2/c8&hk2.jK\
.~F.dF!gR.tR(5/1&sn9.hJ.dF$jA$E$0$0$0.h4.c5.ah1(6(1.sC.jK.wL.zE.kB!sJ!pJ!~O!vR!jQ!bJ(E/WD&yn9.md1\
.Ze1.hU.gd1.kc1!oe1!he1!td1!wc1(9/t1&xn9.Yg1.iU.ag1.ng1$fR$0%2.dU.a5(4(5/7&wn9.Yg1.iU.ag1.sb1.lf1\
.vU!ng1!uf1!qg1!fg1(A/1&vn9$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.cb1(2(2(2(3.rb1.wU(6.jf1.vU.sY1.sa1.iU\
!bf1!_a1!yg1!~e1(A/Z1$~g9#7#6.gZ1,cRF.pZ1#0(6/r6&zn9.ch1.hh1.on1.vX1.yX1.gl1.XX1.bX1.hm1.nW1.vW1.\
bo1.nX1.qX1.sr1.ki1.pi1.Wo1.kX1.am1._V!Yi1!po1!Yn1!zm1!ko1!Xk1!fo1!rm1!ql1!sn1!uj1(W1/s1&XI$w1$eB\
$0$x2.v6$eB$M$0$0$0,eTH,YY1H$Wh9,XW1H#0(2(6^(5.Wp1.vi1.hS!kq1!hq1(6/Q&wn9.Yg1.iU.ag1.sb1.lf1.vU!n\
g1!uf1!qg1!fg1(A/1&vn9$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.cb1(2(2(2(3.rb1.YY1(6.jf1.vU.Wp1.vq1.iU!dr1\
!yq1!gr1!br1(A/E&dk1.gl1.XX1.bX1.on1.vX1.yX1.hm1.nW1.vW1.bo1.nX1.qX1.sr1.ki1.pi1.Wo1.kX1.am1._V!Y\
n1!po1!zm1!ko1!Xk1!fo1!rm1!sn1!ql1(S/WM!uh2/5$Wc4.ff2(1/_7$p4.Wp2#0(2/a2$q6.Wp2#0(2/H$Xh9#7#6#5$e\
B.w2.b3.zw1.uv1.Zx1!vz1!m_1!wi2!wi2!ts2(E/
OAI.NumberTheory.Beal.Calibration.Tree.Move.sum_row 2 pd1&d_9.~S.pU.fP.aV(4/hC&c_9.e9.vP.p6.g7.x7\
.hL.nR.~D.hG.~A!ZR!uO!bS!td1!_p1(F/
OAI.NumberTheory.Beal.Calibration.Tree.Move.sum_slope 6 wQ&bk1.i9.XF.mP.uP.lN.a8!dP!tQ!WQ(9/xB&dk\
1.dZ1.iT.mT.nb1.aU.dU.ga1.yS.aT.ac1.yT.~T.YX1.jX1.oX1.~b1.vT.Za1.hS!Xb1!oc1!ya1!jc1!zX1!ec1!qa1!r\
b1!nZ1(S/h2&J.pd1$_P$0.oU(2(2/x4&ck1.nh1.iT.mT.yi1.aU.dU.Zi1.yS.aT.hj1.yT.~T.t6.tg1.vg1.fj1.rV.Xi\
1.hV.n6!pi1!vj1!ki1!qj1!_g1!lj1!ei1!Wj1!sh1(T/D&ak1.a8.gd1.cd1.l8.n6.i9.hE.dN.nd1.XF.t6.hV.yS.aT.\
iT.mT.rV.yT.~T.aU.dU!lf1!Zg1!vO!cf1!wQ!_j1!tc1(S/1&Zk1.i9.rA.x4.n6.t6.l8!vD!jk1(8/
OAI.NumberTheory.Beal.Calibration.Tree.Move.test._proof_1 1 k1$Xq1#1#0(2/
OAI.NumberTheory.Beal.Calibration.Tree.Move.test.eq_1 1 e3$uY1#4#3(2/
OAI.NumberTheory.Beal.Calibration.Tree.Run.Valid.child 8 kL$wb1.oE.nG.mJ(3/8&nT.WG.nG.iG.hJ.lJ.aG\
!YJ!lK!rL(9/kI$au2.id1#G.e5!Ye1(4/aY1&oT.Xe2.ka2(2/u8$sG/Q$sG/W4&pT.ng2$jA$E$0$0$0.~D,kJA.ka2(6(1\
.Xi2.ib2.wb2!oi2!~t2(7/3&i9.Yb2.ib2.wb2.ma2!cd2!Zu2(6/
OAI.NumberTheory.Beal.Calibration.Tree.Run.bare_exact 4 Zm1$sG/ZV$pE$0$g1$e1$v5$fB.~s1(6/t4&Wi2.W\
t1.o_1.gt1.n_1.jt1.xe2.w_1.Zt1.nY2.bd1.Wg2.ut1.gu1.pv1!yp2#1!jl2!bj2!kd2!hi2(K/2&~h2.or1.Wt1.pv1.\
ws1.gt1.nY2.ut1.gu1.ke2.w_1.Zs1.ls1.Zt1.jt1!Y_1!ta2!_X2!~p2(I/
OAI.NumberTheory.Beal.Calibration.Tree.Run.denom_pos 1 o7$pE$0$g1$e1$v5$fB.t2(6/
OAI.NumberTheory.Beal.Calibration.Tree.Run.idle_lower 3 rY3&h5.la2.yw2$w1$eB$0$x2.n4$eB$nI#K#J#G$\
xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$X8#C#C$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2\
(7#1(6(4|^,ti1H#C$X8$y1$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4^$bD$y1$x9$w6#M#\
L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4$ZB#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(\
7#1(6(4(2^(4^(4$xE#C#C$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4|^#C$xE$y1$y1$w6#\
M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4^$y1$zN#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,b\
Z1J#2(7#1(6(4^(3^(3$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6$M$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,\
wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,\
wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,\
wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$p8$oh1#K#J$xY1#K#J,wEH#C$hF#K\
#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$ac3$v7$se3#K#J$xY1#K#J,wEH\
#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$0(2(1(2$M$oh1#K#J$x\
Y1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$x\
Y1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$x\
Y1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$p8$oh1#K#\
J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$ac3$v7\
$se3#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4\
$0(2(1(2$Zf5#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7#I#9,qu2H,xn1H(9$ge3#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1\
H#0(7#9,Yh1H,_u2H,x9H(9(6$ge3#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7#9,Yh1H.up2,bGH(9(6(8^(5$G$0$P.~d\
1(3$w1$eB$0.gv2.n4$eB$E$0$0$0,_5H$nI#K#J#G$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$X8#C#C$y1$w6#\
M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4|^,ti1H#C$X8$y1$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#\
M#L,wEJ#E$eB,bZ1J#2(7#1(6(4^$bD$y1$x9$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4$ZB#M\
#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4(2^(4^(4$xE#C#C$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M\
#L,wEJ#E$eB,bZ1J#2(7#1(6(4|^#C$xE$y1$y1$w6#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4^$y\
1$zN#M#L,wEJ$c4#M#L,wEJ#E$hF#M#L,wEJ#E$eB,bZ1J#2(7#1(6(4^(3^(3$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H\
#0(7,ti1H(6$M$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H\
#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H\
#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H\
#0(7,ti1H(6(4$p8$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH#C$eB,b\
Z1H#0(7,ti1H(6(4$ac3$v7$se3#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$hF#K#J,wEH\
#C$eB,bZ1H#0(7,ti1H(6(4$0(2(1(2$M$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$\
hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$\
hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH#C$\
hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$p8$oh1#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#K#J,wEH\
#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$ac3$v7$se3#K#J$xY1#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7(5$yY1#\
K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7,ti1H(6(4$0(2(1(2$Zf5#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7#I#9,qu\
2H,xn1H(9$ge3#K#J,wEH#C$hF#K#J,wEH#C$eB,bZ1H#0(7#9,Yh1H,_u2H,x9H(9(6$ge3#K#J,wEH#C$hF#K#J,wEH#C$e\
B,bZ1H#0(7#9,Yh1H.up2,bGH(9(6(8$G$0$P,~d1H(3(6^(5.zO.dl2!pX3!mw2!oY3!Xv2(B/1&f5.y~1.la2.r_1$G$0$P\
.~d1(3.ba2.zO!nk2!We2!sY3(9/A&e5.iT.zO._D.ZE.i5.pG.Z9.wG.eG.bb1.ob1.lU.rQ.sW1.hA.rd1$G$0$P.~d1(3.\
pW1#0!rJ!hc1!jW1!XT!qX1!Zf1!WX1!yU!yY3(S/
OAI.NumberTheory.Beal.Calibration.Tree.Run.ix_step 5 h3&qT/l2&z6/i5$k2.g8$Q.aA$~1$1.XA.u6.d8(4(2$\
gk3$1$WP.h6.d8.u6(5!dB(4/0!eB/0!fB/
OAI.NumberTheory.Beal.Calibration.Tree.Run.price._proof_1 1 l5$ih9#E#D#C,e2E#6#5#3,b3E(8/
OAI.NumberTheory.Beal.Calibration.Tree.Run.price._proof_2 1 Z5$jh9#E#D#C,e2E#6#5,b3E(7/
OAI.NumberTheory.Beal.Calibration.Tree.Run.upper_exact 2 p~1&eq3.mP.qI.jB.zA.cE.ZI!ms1$cA$0$g1$e1\
$v5.yA(5;my1F(9/2&dq3.c9.zA.cE.ZI.qI._9.gA.jB!eH!YN!p~1(B/
OAI.NumberTheory.Beal.Calibration.Tree.Run.valid_root 5 zN&pA.uI._I$_P$0.jM(2(3/H&nY4$Y6$0$t8$W5.\
sJ(4.uI._I.pI!WM!zN!oL(7/s1&oY4$Y6$0$t8$W5.sJ(4.~O.uI.XP!WM!sP!~P(7/v8&pA.uI.uR$_P$0.jM(2(3/2&oA.\
uI.uR!WZ1(3/
OAI.NumberTheory.Beal.Calibration.Tree.Run.width_add 2 ZC&mz4.s3.W5.Z3.d3.q3.i9(6/1&lz4.q2.q3.h8.\
d3.g2.u8.Z3!m7!n6!ZC(A/
OAI.NumberTheory.Beal.Calibration.Tree.calibration_of_selection 9 z7&dv7#8#9.z6#6!s7(5/r1&lb6.t8#\
A!n9(3/h6&fv7/t3&gv7#2!hI(2/_m1$sW1#3.tY1!qa2(3/mo4&hv7/I&iv7#R#O(2/z2$bS/mN&jv7/
OAI.NumberTheory.Beal.Calibration.Tree.mgf_tail 3 uK&~n9.a6#1#0.fG(4/G&_n9.k7.u6.y6.a6.i6.o9!p8!W\
B!dL(9/mH&Wo9.eW1.mU.mV.bX1.jL.ZM.WM.mM.pU._U!tW1!qc1!rN!cV!XW1!bb1!fU(H/
OAI.NumberTheory.Beal.Calibration.Tree.selection 1 k8$tm9#C#B#A,W8C#6#4#3#1#0(9/
OAI.NumberTheory.Beal.Calibration.Tree.shift_eq 1 Z8&uz1.x5.f2!w7(3/
OAI.NumberTheory.Beal.Calibration.calibrate 2 c5$jm9#C#B#A#6#7#2#3.n4.l3#1#0(B/X2$qh9#B#A#9#3.a4!\
W6,p6B!d7(8/
OAI.NumberTheory.Beal.Calibration.cipherFlag_det 5 uL$pw4$2$~r1.M._3.pF(5/6&qz4#4#3.gI!uL(4/1&pz4\
#4#3.qG.tF!~H!WM(6/2&oz4#4#3.a9.z8!YM!pC(6/0&nz4#4#3.z6.z8.a9!mA!aM(7/
OAI.NumberTheory.Beal.Calibration.cipher_det 2 _D&f~6#3#2.h8.o8!tB!lC(6/0&nz4#3#2.Z6.h8.o8!_9!_D(\
7/
OAI.NumberTheory.Beal.Calibration.cipher_unit 1 k5$Y1.g2.t2!m3!j5(4/
OAI.NumberTheory.Beal.Calibration.sum_currentSlots 1 qK!hK/
OAI.NumberTheory.Beal.Calibration.sweepUpper 12 l5&e_9/kU$pE$0$g1$e1$v5$fB#A(6/A$pE$0$g1$e1$v5$fB\
.eX1(6/u4.zo1/cJ$vF/gW1.ia2/mC$fh9#U#T#S#F#E#D#C#B#9#8#N.eX3.mX3!ja3.uX3#J#7#G.gY3.wY3!jc3!zc3!ne\
3#K(O/gA&h_9.wo3.jo3.lo3#0!ap3(5/X1&Zd1.pk3(1/Yb1!qv4/hb1&g_9.Wj3.wj3.Wk3.ek3.pk3.wk3.ll3.xl3.am3\
.hm3.km3.qm3$G$0$t4$0$l5$0$m5$0$d6$0.~n1(2(2(2(2.Zi3(3.xm3$nI#V#U.hf3.nf3$X8#F.tf3.wf3#F$X8$y1$y1\
$w6#X1#W1#I$c4#X1#W1#I#H,qd2I#1(6(4^$bD$y1$x9$w6#X1#W1#I$c4#X1#W1#I#H,qd2I#1(6(4$ZB#X1#W1#I$c4#X1\
#W1#I#H,qd2I#1(6(4(2^(4^(4$xE#F.tf3#F$xE$y1$y1$w6#X1#W1#I$c4#X1#W1#I#H,qd2I#1(6(4^$y1$zN#X1#W1#I$\
c4#X1#W1#I#H,qd2I#1(6(4^(3^(3.mh3.vh3(8$G$0$P.fi3(3.ri3!~_5!te5(J/V&f_9,ms2D.Yq1.fq1.rW1.aX1.fX1!\
WW6(7/
OAI.NumberTheory.Beal.Calibration.taper 2 df4&ff1.xb4.sb4!te4!wd4(4/la1&ek1.cf5$G$0$P.mX5(3.xd5#5\
$G$0$P.wY5(3.ZZ5$q2.nZ5.XW5.qZ5.vZ5$dK#e1#d1#c1.dz4._~4$X8.si4._z4.b_4.si4$X8$y1$y1$w6#g1#f1#M$c4\
#g1#f1#M,si4I,wi4I#1(6(4^$bD$y1$x9$w6#g1#f1#M$c4#g1#f1#M,si4I,wi4I#1(6(4$ZB#g1#f1#M$c4#g1#f1#M,si\
4I,wi4I#1(6(4(2^(4^(4(6.mW5(6.lh5.if5.y~2.ZW3.vd5.yf5#D.Zg5!ki5(G/
OAI.NumberTheory.Beal.Cone.Body.Encodes.add_right 1 hB$rb2.o7.k9#7.g9.v7!aB#1#4(8/
OAI.NumberTheory.Beal.Cone.Body.Encodes.pair 1 wI$rb2.eD.tH#C.sD.lD!pI#5.bF(8/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.add_left 1 m7&_Y6$pZ1#C#5$cT.m1.m1.m1.v1.c7.t3(6(3$pZ1#C#\
5$cT.m1.m1.m1.v1.c7.y3(6(3#8.k2.z2!l7!y5!w6(8/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.comap 1 X6&_Y6.e3.j3#8.e2.u2!W6!y4!p5(8/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.cost 2 f8$tA$0$W7(2/X4&~h7.x4.n5#7#0.f5!eC(6/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.mono 1 X4&j5#9#8.c2.q2#6!Y3(6/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.sandwich 1 ~3&rT#3(1/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.stage 3 n6$ae5#7#9.s2#5(4/R$ae5#7#9.s2#4(4/N&kv7.X3.c3#3.\
x3.~3!a8!p6!l7(8/
OAI.NumberTheory.Beal.Cone.Body.FrameLE.trans 1 Z8&ZZ6.p6.v2#8.g2#9!w7!z6(7/
OAI.NumberTheory.Beal.Cone.Body.Gen.change 1 Z6$k2.u1.s2!g3!Y6(4/
OAI.NumberTheory.Beal.Cone.Body.Gen.eq_iff 1 z6!s6/
OAI.NumberTheory.Beal.Cone.Body.encodes_pi 2 nH$hr7#B.YD#2#3.tD.lE.aE#1(8/Z3$rb2.YD.ZI#C.mD.fD!~I\
!lK.cF(8/
OAI.NumberTheory.Beal.Cone.Body.frameLE_context_sum 1 tC&va8.b8.u8!iC(3/
OAI.NumberTheory.Beal.Cone.Body.frameLE_of_le 2 Z7$mh2.u1.f2.t2.W2$qe1.u1.Y6(2!k6!Y7#1(8/1&Ym6.h2\
.v2!a7(3/
OAI.NumberTheory.Beal.Cone.Body.gen_sum 1 ~J$nT.mF.bH$kf3$D.dF.iF#2#1(5$kf3$D.yF._F#2.YH(5(4/
OAI.NumberTheory.Beal.Cone.Body.shift_zero 1 _8!t8/
OAI.NumberTheory.Beal.Cone.Body.slide_power_scl 6 rC$zS.i9.o9.ZA.pA.rA(5/U&bx4.bD.aB.WC.cB!mD!jD(\
6/b3&nB.ZB.dF.cB$_5$0.pE.ZB$mA$0$v4.ZB$m1$0%0$i2$0$WI(2(3!sG(5(4!vG$Y1$V$0$l2$0.WE(2$m1$0%0$i2$0$\
u2$0.sE(2(2(3.dF(4$V$0$l2$0.WE(2$m1$0%0$i2$0$u2$0.sE(2(2(3.ZB(4$p5$0.pE$e1.nG.ZB(5!sG(4(6/0&mB.tA\
.WC.cB.aB!rC!qD!wG(7/aF$sA.ZK.oK(2/d5&nd9.fS.rQ.tR#C#F#E.iQ.cQ.~P!_W1!cX1!za1!cZ1!wW1(E/
OAI.NumberTheory.Beal.Cone.Body.slide_sum 5 XC$We2#B.i8#3#4.l8#8.u7#2(8/2$We2#B.i8#3#4.l8#7.u7#2(\
8/2$We2#B.i8#3#4.l8#6.u7#2(8/Y2$al1#B.u7#4#3(4/a2$ui1#D.eF#5#1#6#0(6/
OAI.NumberTheory.Beal.Cone.Body.stage_convex 2 oG$Y7.zC.WD&L#6#4(2&qK#6#1(2(4/J&pK.qA#6.~A.ZB#B#9\
.wA!pG(8/
OAI.NumberTheory.Beal.Cone.Body.tap_const 1 t7;y6D/
OAI.NumberTheory.Beal.Cone.Body.taps_eq_sum 2 v5!m5/t9$bg1.b7.vC.zC.v8.WD.y8!sE#0(8/
OAI.NumberTheory.Beal.Cone.Body.view_bot 1 rE$p4.kC!kE(2/
OAI.NumberTheory.Beal.Cone.Body.view_join 1 Y8!v7/
OAI.NumberTheory.Beal.Cone.Body.view_sup 10 lA$i3.b4.o4!~9(3/hN$wh2.iR.kR.gX1.iU#2.iU#0$_6.kR.iU(\
2(8/t1$rB.YP.bW1.kU.iW1.mU.vU.WV!~Y1(8/x1$p4._a1#0(2/3&Zi2#B.aa1.iV!mb1(4/B&Yi2#B.aa1.iV!pb1(4/x4\
$p4.jc1#0(2/C&ai2#C.oc1.jf1!yg1!Yh1(5/V&bi2#C.oc1.jf1!zh1!Zi1(5/l2$cN.YP.uP.aa1!lk1.iV(5/
OAI.NumberTheory.Beal.Cone.Body.wire_power 2 fG$sh9#D#C.~8.r8.j1.b9!dG$mg5#6.Z9#4(3(8/fI$sA.xN.iO\
(2/
OAI.NumberTheory.Beal.Cone.Costs.drift_tap 1 bB&pY4$kh1#2#6#4$vc1#6#6#2#4$m1$D%0$i2$D$eG$D$Z8$D$a\
8$D$r9$D$q9$D$X6.W2.f2$0|.q2(3(2(2(2(2(2(2(3.~2(6#1(5$kh1#2#6#4$pn1#2#6$vc1#6#6#2#4$m1$D%0$i2$D$e\
G$D$Z8$D$a8$D$r9$D$q9$D$X6.W2.f2$0|.q2(3(2(2(2(2(2(2(3.~2(6#0(4#1(5.r3.y3!eA!aB!c9(7/
OAI.NumberTheory.Beal.Cone.Env.IsIso.symm 1 a5$Y1.y1$r1.x1.S(2$pH.S.x1(2$i3.x1.S!_4(3(4/
OAI.NumberTheory.Beal.Cone.Env.pi._proof_2 1 u6!l6/
OAI.NumberTheory.Beal.Cone.Env.prod_rel._simp_1 1 ~1$umB#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Cone.Fam.Sim.trans 1 tr2&cj2#R#P.zl2.rm2.oY2!rq2(6/
OAI.NumberTheory.Beal.Cone.Fam.init_basis 1 Z6$zl2#5#4(2/
OAI.NumberTheory.Beal.Cone.Fam.sim_iff 1 g4.v7/
OAI.NumberTheory.Beal.Cone.Fam.sim_pull 5 t5$zl2#A#8(2/nE#3#1#0(2/iA$bZ1.lN#D.d8.iP.zN.yO.bP(7/t1\
&cj2#D#B.dP.yQ.iN!sU(6/h2&qY4#B#9.jD.mJ$w1.lD#B.tD.wD.lD$u5#C$F,lDH#0,lJH(3$s4$F,lDH#0,lJH(3(1$ce\
5#C#B#8#2#0(5,vLH(5^(5.wL.bH!fK!bY1!oY1!yX1(B/
OAI.NumberTheory.Beal.Cone.Fam.total_batch_encode 3 sI$Wt1.nC.mI(2/xC$cN#H.bL.mS!lU.sS(5/g9!Xe1/
OAI.NumberTheory.Beal.Cone.Fam.total_batch_map 6 sG$is1.v1#6$qY3.n1.u1;jCF;XEF(4(3/yH$is1.v1#6$qY\
3.n1.u1;jCF,XEF(4(3/x7$kF#B#5.o4.~3(4/v2$gW1#D#7.z8.Y9(4/x2$bZ1#F#9.tL.fk1.hk1.lk1.pa1(7/k3$gH#G#\
A.um1.zm1#7(5/
OAI.NumberTheory.Beal.Cone.Fam.total_batch_ne 1 YV$cN#E.bM._R!WU.cS(5/
OAI.NumberTheory.Beal.Cone.Fam.total_view_tmul_encode 3 vI$xX2#C.tH.wH;oIE#1#0(6/E$rB#B.ZG.jG.bG.\
lG.X6.i6!_I(8/o2!oL/
OAI.NumberTheory.Beal.Cone.Fam.total_view_tmul_map 3 ZT$kF#A#5.n3.y2(4/t1$bZ1#C#7.lB.zI.~I.bJ.eN(\
7/j1$gH#D#8.mF.jE#5(5/
OAI.NumberTheory.Beal.Cone.Leg.Closed.subalgebra._proof_2 2 qC$ee5#2#1#0.c5(4/J!qC/
OAI.NumberTheory.Beal.Cone.Leg.Closed.subalgebra._proof_4 2 wC$ee5#2#1#0.vC(4/J!wC/
OAI.NumberTheory.Beal.Cone.Leg.Gen.add 2 a8!Z8/lF!pN/
OAI.NumberTheory.Beal.Cone.Leg.Gen.le 3 xE$Y1.cC.eE!sE#0(4/0$Y1.rC.cC!YD!xE(4/1!zE/
OAI.NumberTheory.Beal.Cone.Leg.Gen.mem 1 lA$nX5#4.z1.P.k5.q3.u5#2#0(8/
OAI.NumberTheory.Beal.Cone.Leg.Gen.rescale 2 iJ$nX5#7.kA.h7.vA.dB._B.gG#0(8/5$WZ4.l4.n4.e5.u5.r6.\
b8.~7!xE!nJ(9/
OAI.NumberTheory.Beal.Cone.Leg.atSite_add 1 bA$kv1#7.s9.ZA(3/
OAI.NumberTheory.Beal.Cone.Leg.closed_tap 1 eH$xK.fB,~BF.gF.aB.jF.lF!vG!dH(8/
OAI.NumberTheory.Beal.Cone.Leg.gen_series 2 XH!WH/qB$WZ4.d7.r3.~7.e8.b9.vB.kB!YM!rS(9/
OAI.NumberTheory.Beal.Cone.Leg.gen_series_card 2 t5$p4.y4#0(2/0&J.w4#0(2/
OAI.NumberTheory.Beal.Cone.Leg.gen_sum 1 h7!g7/
OAI.NumberTheory.Beal.Cone.Leg.gen_tap 2 bC!aC/X8$WZ4.l1.o1.n2.X3.W4.w6.k6!lC!cK(9/
OAI.NumberTheory.Beal.Cone.Leg.gen_zero 2 w6!v6/_9!uG/
OAI.NumberTheory.Beal.Cone.Leg.power_add_le 1 m9$Wi9#6#5.x3#4#3!a9!l9(7/
OAI.NumberTheory.Beal.Cone.Leg.prod_mem_sum 4 WY1#2/l6$rk3#9.xO#4#3.je1(5/i8$ui1#B.ul1#5#1#6#0(6/\
0$p4.gc1#2#1!zm1(2(2/
OAI.NumberTheory.Beal.Cone.Leg.space_sum 1 rO#1/
OAI.NumberTheory.Beal.Cone.Leg.tapSpace._proof_1 1 oB$rE.r3,i9E.h8.n3.s9.~1!XB!nB(8/
OAI.NumberTheory.Beal.Cone.Leg.tapSpace_ind 2 m8$p4.j6$si3.e1.p5.y5(3(2/d1$p4.r8$bZ4.e1.p5.y5(3(2/
OAI.NumberTheory.Beal.Cone.Leg.tapSpace_span 4 _C!zC/O$Y1.W8.p8!i9!sD(4/zn1$rB.ZY1.gz1.wz1.iz1.zz\
1.sc1.~c1!h~1(8/_5$zl2.We1.ve1(2/
OAI.NumberTheory.Beal.Cone.PriceAt.int._proof_1 2 l5$xM#6$0.x2$g1$e1.h3#3#2(8/r1&e9.e4.q4.s4!l5!a\
7(5/
OAI.NumberTheory.Beal.Cone.PriceAt.int._proof_2 1 t3$sA#2#1(2/
OAI.NumberTheory.Beal.Cone.PriceAt.int._proof_4 2 b3$ho3#2$0.Q$g1$e1.k1(6/C&cB._1!b3(2/
OAI.NumberTheory.Beal.Cone.PriceModel.av_scl 3 q6$sA.h2.n2(2/w4$uQ.iA.hB#0.h2.i5.t9(6/E.s9/
OAI.NumberTheory.Beal.Cone.PriceModel.pow_mem 1 gS&xl8.sJ#3.uJ#1!hR(5/
OAI.NumberTheory.Beal.Cone.PriceModel.scl_mem_int 1 c8$i3.d1.t1!_7(3/
OAI.NumberTheory.Beal.Cone.PriceModel.scl_ne_zero 1 _3&XC.a2.c3!y3.p3(4/
OAI.NumberTheory.Beal.Cone.PriceModel.shrink 1 WU$sA.fE.oE(2/
OAI.NumberTheory.Beal.Cone.Proof.Holds.add 1 z5$k2.i1.z1!n2!y5(4/
OAI.NumberTheory.Beal.Cone.Proof.Holds.comap 1 n5$k2.W1._1!o2!m5(4/
OAI.NumberTheory.Beal.Cone.Proof.Holds.left 1 z5$k2.d1.u1!i2!y5(4/
OAI.NumberTheory.Beal.Cone.Proof.Holds.mono 1 _2$mh2.d1#2#3.s1$qe1.d1.i1(2!n2#0#4(8/
OAI.NumberTheory.Beal.Cone.Proof.Holds.power 1 o5$k2.X1.~1!p2!n5(4/
OAI.NumberTheory.Beal.Cone.Proof.Holds.shift 1 Z5$k2.U.y1!m2!Y5(4/
OAI.NumberTheory.Beal.Cone.Proof.Holds.swap 2 _E!zE/Y1!WG/
OAI.NumberTheory.Beal.Cone.Proof.concentration 4 ve2$mo1.tb2.le2#4.YZ2.re2.ue2(6/~A$hX1$0$x2$v4$w\
T(4/nN&gv2.df3.Yc3.de3.kl2#U$G$0$P.wl2(3!jg3!gh3(8/p5&fv2.d~2.dc3.ez2#S$G$0$P._z1(3.xz1$w1#Y1$0.Z\
f3.uz1#Y1$E$0$0$0,~e3H$E$0$0$0,b2H,ez2H$E$0$0$0,b2H,mz1H$G$0$P,_z1H(3(6(6#2#0(1(6^(5.cz2!Yd3!wi3!\
kh3!ob3(C/
OAI.NumberTheory.Beal.Cone.Proof.cost_mono 1 W9$rb2.s6#8#7._6$qe1.s6.d8(2!v8#3.g7(8/
OAI.NumberTheory.Beal.Cone.Proof.cost_pi 2 rG$yu4#9.bC$0#8.iC$x2$h~1#9.bC(2$E$0$0$0,uCH$lM$mI$D,~\
CH,sEH,tFH$ei9$nb1,q2H,uBH#0(3(1(5(1$l4$X1$0$p2$na1$qZ1,q2H,uBH#0(3(1(3(1(6^(7/v8$tA$0$W7(2/
OAI.NumberTheory.Beal.Cone.Proof.cost_prod 1 Wy1&Zf5.pq1.bm1._o1#2.Xm1.yo1#0(7/
OAI.NumberTheory.Beal.Cone.Proof.cost_shift 4 lF&_~4$lj1.aE$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6._6.d\
7$0|.n7(3(2(2(2(2(2#5(3(2.kE.nE!dF(4/A&uP$w1.y8$0.yA.c9.y8$w2$0,uAH$E$0$0$0,oBH$lj1$nb1#A#3#0(3#4\
(2$l4$X1$0$p2$na1$qZ1#A#3#0(3(1(3(1(6(3^(5.tB$w1.y8$0$x2.c9.y8$E$0$0$0,l9H$lj1$nb1#A#3#0(3$w2$D$j\
B$D$Z8$D$a8$D$r9$D$q9$D$X6,_6H,d7H$0|,n7H(3(2(2(2(2(2#4(3(2$l4$X1$0$p2$na1$qZ1#A#3#0(3(1(3(1(6^(5\
!vF!oF(5/n7&WZ6$di9#A#3$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6._6.d7$0|.n7(3(2(2(2(2(2#4(3(3.rG$kh1#B#A\
#9$pn1#B#A.xG$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6._6.d7$0|.n7(3(2(2(2(2(2#4(3(4.mG(5.zG.nG#0#1!aM(8/\
3&~Y6._3.b4.t3.w3!b5!lN(6/
OAI.NumberTheory.Beal.Cone.Proof.cost_slide 1 oF&Wm6.lC#C.xC.WD#0.rC!kE(7/
OAI.NumberTheory.Beal.Cone.Proof.cost_tap_zero 4 uA&pA$lj1.y9$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$\
D$X6.k2.t2$0|.X3(3(2(2(2(2(2(2(3(2.bA!rA(3/5&oA$lj1.y9$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.k2\
.t2$0|.X3(3(2(2(2(2(2(2(3(2.bA!uA(3/9&0$w1._6$0$x2.d7._6,u5H^(5$w1._6$0$x2.d7._6$E$0$0$0,m7H$lj1$\
nb1#7#2#0(3$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,k2H,t2H$0|,X3H(3(2(2(2(2(2(2(3(2$l4$X1$0$p2$n\
a1$qZ1#7#2#0(3(1(3(1(6^(5!dB!XB(4/9&J$kh1#3#6#5$vc1#6#6#3#5$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$\
X6.k2.t2$0|.X3(3(2(2(2(2(2(2(3.~4(6.Z4(5!fB(2/
OAI.NumberTheory.Beal.Cone.Proof.cost_taps 2 cY1&Xi7$pZ1#6#9$dZ2#6#9#8$zu2#9#9#6#8$jT$D.E.Y8$m1$D\
%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.n6.w6$0|.x8(3(2(2(2(2(2(2(3(4.sH(6#5#1(6(3$w1.nM$0$x2.uM.nM$E\
$0$0$0,Y3H$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(5^^(2$jT$\
D,EH,Y8H$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,n6H,w6H$0|,x8H(3(2(2(2(2(2(2(3(4$rn1$nb1#A#6#0(3\
#2(2(4(1$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6^(5$w1.nM$0.nU.uM.nM$d1$0$0$0,jUH$E$0$0$0,wUH$lM$lN,EH\
$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(5^^(2#5$rn1$nb1#A#6#0(3#2(2(\
4(1$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6$E$0$0$0,wUH$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$\
m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(5^^(2$jT$D,EH,Y8H$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,n6H,w6H$\
0|,x8H(3(2(2(2(2(2(2(3(4$rn1$nb1#A#6#0(3#2(2(4(1$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6(6^(5$w1.nM$0$\
x2.uM.nM$E$0$0$0,Y3H$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0\
(5^^(2#5$rn1$nb1#A#6#0(3#2(2(4(1$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6^(5$w1.nM$0$x2.uM.nM$E$0$0$0,Y\
3H$d1$0$0$0,t5H$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(5^^(\
2#5$rn1$nb1#A#6#0(3#2(2(4(1$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(\
6^^#1#0(5^^(2$jT$D,EH,Y8H$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,n6H,w6H$0|,x8H(3(2(2(2(2(2(2(3(\
4$rn1$nb1#A#6#0(3#2(2(4(1(6$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6^(5!wT!xX1!pX1(8/3&Wi7._N$w1.nM$0$x\
2.uM.nM$E$0$0$0,Y3H$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(\
5^^(2#5$rn1$nb1#A#6#0(3#2(2(4(1$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6^(5$pZ1#6#9$dZ2#6#9#8$vc1#9#9#6\
#8$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.n6.w6$0|.x8(3(2(2(2(2(2(2(3.sH(6#5#1(6(3#1.ZO.nN$w1.nM\
$0$x2.uM.nM$E$0$0$0,Y3H$d1$0$0$0,t5H$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8,w6L,x6L,Z7L\
,c7L#1#0(6^^#1#0(5^^(2#5$rn1$nb1#A#6#0(3#2(2(4(1$lM$lN,EH$nN$D$D$D$v8,n6J,w6J$0|,w6J$0|,w6K$0|$m8\
,w6L,x6L,Z7L,c7L#1#0(6^^#1#0(5^^(2$jT$D,EH,Y8H$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,n6H,w6H$0|\
,x8H(3(2(2(2(2(2(2(3(4$rn1$nb1#A#6#0(3#2(2(4(1(6$l4$X1$0$p2$na1$qZ1#A#6#0(3(1(3(1(6^(5!fQ!rR!dP!d\
Y1(B/
OAI.NumberTheory.Beal.Cone.Proof.cost_taps_eq 2 Zf1&m5.rZ1.wZ1.zZ1.WP!Yf1(5/6&k5.xH._H!ff1(3/
OAI.NumberTheory.Beal.Cone.Proof.cost_taps_le 2 vG$Y1.oE$r1.nE.YE(2$pH.YE.nE(2$Wr5#N#M#J#1#0(5(4/\
yO&sT.ZS.kS!zU!rf1(4/
OAI.NumberTheory.Beal.Cone.Proof.deficit 2 jI$x9.yF$bs2.eF#4(2(2/xI&sq5.WS._J.iM#8.hL.WM.eN#C#A!h\
T!db1(B/
OAI.NumberTheory.Beal.Cone.Proof.drift_mix 3 _C&xa8$lj1.dA$c7$0$D$D$Y9$0$D$WE.l1$0.u1$0|.z2(4(3#5\
#3(6(2#5.uA$lj1.dA$c7$0$D$D$Y9$0$D$WE.l1$0.u1$0|.z2(4(3#4#2(6(2#4._A$lj1.dA$M$D$D$D$p8$D$yF$D$zF$\
D$dH$D$sD$D$X6.l1.u1$0|.Y2(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE.l1$0.u1$0|.z2(4(3#5#3(6$c7$0$D$D$Y9$0$D\
$WE.l1$0.u1$0|.z2(4(3#4#2(6(6(2.qA!rC!vC!eC(B/b1&wa8$lj1.dA$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.l\
1.u1$0|.Y2(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE.l1$0.u1$0|.z2(4(3#5#3(6$c7$0$D$D$Y9$0$D$WE.l1$0.u1$0|.z\
2(4(3#4#2(6(6(2.qA#5.uA#4._A!_C(7/B&XI$w1._4$0$x2.d5._4$M$0$0$0,s4H$E$0$0$0,j5H#4$E$0$0$0,j5H$lj1\
$nb1#6,z4H#0(3#2(2$l4$X1$0$p2$na1$qZ1#6,z4H#0(3(1(3(1(6(6$E$0$0$0,j5H#3$E$0$0$0,j5H$lj1$nb1#6,z4H\
#0(3#1(2$l4$X1$0$p2$na1$qZ1#6,z4H#0(3(1(3(1(6(6(6^(5.h6.p6$w1._4$0$x2.d5._4$E$0$0$0,v3H$lj1$nb1#6\
,z4H#0(3$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6,l1H,u1H$0|,Y2H(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE,l1H$0,\
u1H$0|,z2H(4(3#4#2(6$c7$0$D$D$Y9$0$D$WE,l1H$0,u1H$0|,z2H(4(3#3#1(6(6(2$l4$X1$0$p2$na1$qZ1#6,z4H#0\
(3(1(3(1(6^(5!lE!dE(6/
OAI.NumberTheory.Beal.Cone.Proof.exists_frame 1 fZ1&yl8#C.vK.YC$w1.YD.uB.cD.vL.YD$u5,uBH$F,YDH,wI\
H#0(3$s4$F,YDH,wIH#0(3(1$~h9,uBH#C,cDH,mJH$lB,gGH,sIH#0#1(4(5,ZNH(5^(5.aN.rF!bL!qY1!XZ1!gY1(A/
OAI.NumberTheory.Beal.Cone.Proof.frame_contract 3 x9!w9/fA$_h9.uB#H#D#E(4/jJ$Yi9.gG.iG$Zi9#J(1(3/
OAI.NumberTheory.Beal.Cone.Proof.frame_shift 1 aH&Xo9$pZ1#D#6$cT.e5.e5.e5.l5$pn1#D#6#2$w2$D$jB$D$\
Z8$D$a8$D$r9$D$q9$D$X6.y2.b3$0|.l3(3(2(2(2(2(2#7(3(4.h6(6(3$pZ1#D#6$cT.e5.e5.e5.l5$pn1#D#6#2$w2$D\
$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.y2.b3$0|.l3(3(2(2(2(2(2#7(3(4.o6(6(3#9.y5.l6.Z6.s6$pZ1#D#6$pn1#D#6$c\
T.e5.e5.e5.l5$pn1#D#6#2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.y2.b3$0|.l3(3(2(2(2(2(2#7(3(4.o6(6#7(4(3\
$pZ1#D#6$pn1#D#6$cT.e5.e5.e5.l5$pn1#D#6#2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.y2.b3$0|.l3(3(2(2(2(2(\
2#7(3(4.h6(6#7(4(3#0!f8!W9!bG!zG!kE!wD(G/
OAI.NumberTheory.Beal.Cone.Proof.frame_sum 6 pG&va8.YC.oC!eG(3/d7$We2#A.iB#3#4.lB#8.XK#2(8/2$We2#\
A.iB#3#4.lB#7.XK#2(8/O$oy1#A$0#3#4$x2#6.XK#2(8/x1$al1#A.XK#4#3(4/X2$ui1#C.kR#5#1#6#0(6/
OAI.NumberTheory.Beal.Cone.Proof.free_rear 3 zA$mh2.z4.r5._6.b5$qe1.z4.~7(2!e8!yA#B(8/fC&di2$lM$l\
N.fH$nN$D$D$D$v8,~HI,eII$0|,eII$0|,eIJ$0|$m8,eIK,fIK,nIK,qIK#1#0(6^^#1#0(5^^(2.ZJ.tE(4(1.eJ.wJ.nG\
!qM(5/v2&ci2.yE._E$lM$lN.fH$nN$D$D$D$v8,~HI,eII$0|,eII$0|,eIJ$0|$m8,eIK,fIK,nIK,qIK#1#0(6^^#1#0(5\
^^(2.ZJ.tE(4(1.eJ.wJ!~P!dN(7/
OAI.NumberTheory.Beal.Cone.Proof.kraft 5 n9&p8.n6.r3.f4!z6!m9(5/hQ&rz4$w1.aP$0$x2.nP.aP#2#0(1^(5.\
jE._K.aM.vJ.vI.bB#0!sO!vZ1!lK!fN(C/1&6.d4.bB.ZK.jE!xH!zZ1$_5$0$z9$0$pA$0.tF(2(2.d4$mA$0$v4.d4.Y9!\
xH(5(4$cA$0$g1$e1$v5.v9(5(8/1&ye1.dB.d4.pD.bB!cE!Wa1(6/0$Y1.rA$~1$0$hE.w9.dB(4$oW4.w9.qA!hD(3!Xa1\
(4/
OAI.NumberTheory.Beal.Cone.Proof.leg_discount 1 ZR&af5#D.sI#8.rG.iI!vL.wP(7/
OAI.NumberTheory.Beal.Cone.Proof.mem_tail 2 ~9&XZ6#0(1/9!WA/
OAI.NumberTheory.Beal.Cone.Proof.monochromatic 1 ax1&g~6.Xr1.cr1.hl1#F.kY1.rl1!_w1!cu1(8/
OAI.NumberTheory.Beal.Cone.Proof.ord_backed_taps 2 gE$_r2#B.e9.iD.nC.pC(5/kJ&YN._T.fV.nS$w1.Z6$0$\
x2._8.Z6$E$0$0$0,yRH$lM$lN,DH$nN$D$D$D$v8,i1J,r1J$0|,r1J$0|,r1K$0|$m8,r1L,s1L,_1L,X2L#1#0(6^^#1#0\
(5^^(2#6$rn1$nb1#B#7#0(3#5(2(4(1$l4$X1$0$p2$na1$qZ1#B#7#0(3(1(3(1(6^(5!gW1!XV!tX1(7/
OAI.NumberTheory.Beal.Cone.Proof.ord_batch_le 1 zA$x9.m2$bs2.b1#2(2(2/
OAI.NumberTheory.Beal.Cone.Proof.ord_injection 2 eG!dG/nS&lv7#F.xe1.Xg1.vf1!kh1!oi1(6/
OAI.NumberTheory.Beal.Cone.Proof.ord_mono 1 W3!~2/
OAI.NumberTheory.Beal.Cone.Proof.ord_power 1 v8&iZ4$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0._5(2(2(2(3#0.t\
1(6.q1.t1.Y4.h7.t2!j8!p7!~4!d8(A/
OAI.NumberTheory.Beal.Cone.Proof.ord_prod 1 mL&Yo9#D.rF.YH.mB.sC.nC!dL!YI!oG(9/
OAI.NumberTheory.Beal.Cone.Proof.ord_taps 2 XH$rB.y8.hG.kG.mG.oG.u9.dA$wb2.~8.a9#2(3(8/k2!lJ/
OAI.NumberTheory.Beal.Cone.Proof.ord_taps_image 1 o5$Y1.g3$r1.f3.w2(2$pH.w2.f3(2$Wr5#D#C#8#1#0(5(\
4/
OAI.NumberTheory.Beal.Cone.Proof.ord_taps_le 4 z2$nQ.c2!y2(2/ZC&iv2$lM$lN.G$nN$D$D$D$v8,g6I,l6I$0\
|,l6I$0|,l6J$0|$m8,l6K,m6K,u6K,x6K#1#0(6^^#1#0(5^^(2#9.s8(4(1.Y9.d9.aD!eE(5/R&hv2.w8.y8$lM$lN.G$n\
N$D$D$D$v8,g6I,l6I$0|,l6I$0|,l6J$0|$m8,l6K,m6K,u6K,x6K#1#0(6^^#1#0(5^^(2#9.s8(4(1.Y9.d9.aD!rB!XF(\
8/wK&jv2.~S.sT$lM$mI$D.G$ZJ$D$D$D$v8,g6I,l6I$0|,l6I$0|,l6J$0|$m8,l6K,m6K,u6K,x6K#1#0(6^^#1#0(5^^(\
2#4$lN.G$nN$D$D$D$v8,g6I,l6I$0|,l6I$0|,l6J$0|$m8,l6K,m6K,u6K,x6K#1#0(6^^#1#0(5^^(2#E#3(4(5(1$lM$l\
N.G$nN$D$D$D$v8,g6I,l6I$0|,l6I$0|,l6J$0|$m8,l6K,m6K,u6K,x6K#1#0(6^^#1#0(5^^(2#E#3(4(1.WL.pK.xK#0#\
1(9/
OAI.NumberTheory.Beal.Cone.Proof.price_add_sum 2 WL&ZZ6.xJ.m9.YD.XG.~C#0!XK(7/2&YZ6.t9.~C.YD.jA.m\
9!mE!YL(7/
OAI.NumberTheory.Beal.Cone.Proof.price_free_sum 2 n6&Ym6.w5.y5!m6(3/3&Xm6$gs2#3$0$x2.c2#3,c4H^(5.\
i2.t2!o4!q6(5/
OAI.NumberTheory.Beal.Cone.Proof.sep_sim_view 1 ZD$_gC.nA.tA#6$cT.nA.nA.nA$_e1.nA$uh9#A#9(2(2#6.z\
A(6.zA#1!XD(7/
OAI.NumberTheory.Beal.Cone.Proof.stage_iso 3 oB$_r2#E#D#6#1#0(5/XA&nv7$pZ1#E#C$dZ2#E#C#9$vc1#C#C#\
E#9$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.Z3.i3$0|.t3(3(2(2(2(2(2(2(3.~4(6#6#4(6(3#4.~E$pZ1#E#D\
$dZ2#E#D#B$bz3#E#C#D$vc1#C#C#E#9$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.Z3.i3$0|.t3(3(2(2(2(2(2(\
2(3.~4(6.WA(5#7#4(6(3.yE!iL!tK(7/4&mv7.iC.yE#4.~E$pZ1#E#D$dZ2#E#D#B$vc1#D#D#E#B$m1$D%0$i2$D$eG$D$\
Z8$D$a8$D$r9$D$q9$D$X6.Z3.i3$0|.t3(3(2(2(2(2(2(2(3.e6(6#7#4(6(3.nD.ZD.cC!dG!vI!rH!nE!rL(D/
OAI.NumberTheory.Beal.Cone.Proof.tendsto_cost 1 YO&wz1.aM.cM.fM!XO!kN(5/
OAI.NumberTheory.Beal.Cone.Proof.total_ne_zero 4 sG!rG/d4$_y2.x9.zG.hH.pF!zK(5/vC$rB.WO.wV.yV.YW1\
.aW1.zO.iP!kX1(8/m1$sA.~D.iE(2/
OAI.NumberTheory.Beal.Cone.Proof.val_le_of_sim 2 Z5$zl2.~1.~3(2/hK$gW1.iM.l6.~N.YO(4/
OAI.NumberTheory.Beal.Cone.Proof.width_mono 1 nB&rY4.U.X6$oE$0$0$W7.x1$WA$jX1$0$rS$kH$D$D$D$D$v8,\
~2J,e3J$0|,e3J$0|,e3K$0|$m8,e3L,f3L,n3L,q3L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,~2\
I,e3I$0|,q4I(3(2(2(2(2(2#0(3^#3(5#0(2^(7.S.d2$oE$0$0$W7.x1$WA$jX1$0$rS$kH$D$D$D$D$v8,~2J,e3J$0|,e\
3J$0|,e3K$0|$m8,e3L,f3L,n3L,q3L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,~2I,e3I$0|,q4I\
(3(2(2(2(2(2#0(3^#4(5#0(2^(7!W7!v5!nA!kB(A/
OAI.NumberTheory.Beal.Cone.Proof.width_tail_sub 6 gC$qI.R.R,l8H^$uq5$0#0(2(3/L$p4.h4$uq5$0#0(2(2/\
i2$p4$V$0$l2$0$W4$0$e1(2(2.c4.g7(4$hn2(2/g7$tA$0$W7(2/jF&wo4$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$\
D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#8$kH$D$D$D$D$v8,t1J,W2J$0|,W\
2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^,\
yIH(5(4#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L\
,i2L#1#0(6^^#1#0(5^^(2#7$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^\
^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^,yIH(5(4#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$\
nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2$kH$D$D$D$D$v8,t1J,W2J$0\
|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,\
j3I(3(2(2(2(2(2#0(3^#8(5$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^\
^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,\
X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^,yI\
H(5(5(4#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L\
,i2L#1#0(6^^#1#0(5^^(2$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$\
D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^#7(5$kH$D$D$D$D$v8,t1J,W2J$0|,W\
2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^$\
kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r\
9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^,yIH(5(5(4#0(2^(7(4/5&vo4$lM$lN.2$nN$D$D$D$v8,t1I,W2I$\
0|,W2I$0|,W2J$0|$m8,W2K,X2K,f2K,i2K#1#0(6^^#1#0(5^^(2#6.uP(4(1$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$\
D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#7,uPH(4#0(2^(7$oE$0$0$W7.q\
H$WA$jX1$0$rS$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB\
$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K\
$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#7,uPH(4(5#0(2^(7$lM$lN.2$nN$D$D$D$v8,t1I,W2I$0|,W2I$0|,W\
2J$0|$m8,W2K,X2K,f2K,i2K#1#0(6^^#1#0(5^^(2#7.uP(4(1$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1\
J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#8,uPH(4#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$\
rS$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$\
D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,\
X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#8,uPH(4(5#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1J,W2J\
$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2#8$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m\
8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^,yIH(5(4#0(2^(7\
$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1\
#0(5^^(2#7$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y\
9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^,yIH(5(4#0(2^(7$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1\
J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^(2$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0\
|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(\
2#0(3^#8(5$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y\
9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#\
0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^,yIH(5(5(4#0(2^(7\
$oE$0$0$W7.qH$WA$jX1$0$rS$lN,2H$nN$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1\
#0(5^^(2$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8\
$D$a8$D$r9$D$q9$D$X6,t1I,W2I$0|,j3I(3(2(2(2(2(2#0(3^#7(5$kH$D$D$D$D$v8,t1J,W2J$0|,W2J$0|,W2K$0|$m\
8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$c7$0$D$D$Y9$0$D$WE,t1I$0,W2I$0|,pII(4(3#2#0(6^$kH$D$D$D$D$v8,\
t1J,W2J$0|,W2J$0|,W2K$0|$m8,W2L,X2L,f2L,i2L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,t1\
I,W2I$0|,j3I(3(2(2(2(2(2#0(3^,yIH(5(5(4#0(2^(7!XU!sS!gc1(D/
OAI.NumberTheory.Beal.Cone.Proof.width_tail_union 2 na1&_2$rS$lN.s1$nN$D$D$D$v8,i2I,r2I$0|,r2I$0|\
,r2J$0|$m8,r2K,s2K,_2K,X3K#1#0(6^^#1#0(5^^(2$kH$D$D$D$D$v8,i2I,r2I$0|,r2I$0|,r2J$0|$m8,r2K,s2K,_2\
K,X3K#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,i2H,r2H$0|,x6H(3(2(2(2(2(2#0(3^.w5(5$kH$\
D$D$D$D$v8,i2I,r2I$0|,r2I$0|,r2J$0|$m8,r2K,s2K,_2K,X3K#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D\
$q9$D$X6,i2H,r2H$0|,x6H(3(2(2(2(2(2#0(3^.y5(5(4#0(2$f8$0$yD$rS$kH$D$D$D$D$v8,i2I,r2I$0|,r2I$0|,r2\
J$0|$m8,r2K,s2K,_2K,X3K#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,i2H,r2H$0|,x6H(3(2(2(2\
(2(2#0(3^.w5(5#0(2$rS$kH$D$D$D$D$v8,i2I,r2I$0|,r2I$0|,r2J$0|$m8,r2K,s2K,_2K,X3K#1#0(6^^#1#0(5^^$D\
$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,i2H,r2H$0|,x6H(3(2(2(2(2(2#0(3^.y5(5#0(2(4$rS$kH$D$D$D$D$v8,i2I\
,r2I$0|,r2I$0|,r2J$0|$m8,r2K,s2K,_2K,X3K#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,i2H,r\
2H$0|,x6H(3(2(2(2(2(2#0(3^.w5(5#0(2!rS!ma1(5/6&sz4.q4.e8$oE$0$0$W7.n5$WA$jX1$0$rS$kH$D$D$D$D$v8,i\
2J,r2J$0|,r2J$0|,r2K$0|$m8,r2L,s2L,_2L,X3L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,i2I\
,r2I$0|,x6I(3(2(2(2(2(2#0(3^,k4H(5#0(2^(7$lM$lN.s1$nN$D$D$D$v8,i2I,r2I$0|,r2I$0|,r2J$0|$m8,r2K,s2\
K,_2K,X3K#1#0(6^^#1#0(5^^(2.k4.m4(4(1$oE$0$0$W7.n5$WA$jX1$0$rS$lN,s1H$nN$D$D$D$v8,i2J,r2J$0|,r2J$\
0|,r2K$0|$m8,r2L,s2L,_2L,X3L#1#0(6^^#1#0(5^^(2,k4H,m4H(4#0(2^(7$oE$0$0$W7.n5$WA$jX1$0$rS$kH$D$D$D\
$D$v8,i2J,r2J$0|,r2J$0|,r2K$0|$m8,r2L,s2L,_2L,X3L#1#0(6^^#1#0(5^^$D$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D\
$X6,i2I,r2I$0|,x6I(3(2(2(2(2(2#0(3^$lN,s1H$nN$D$D$D$v8,i2J,r2J$0|,r2J$0|,r2K$0|$m8,r2L,s2L,_2L,X3\
L#1#0(6^^#1#0(5^^(2,k4H,m4H(4(5#0(2^(7!i9!W8!eQ!ra1(A/
OAI.NumberTheory.Beal.Cone.Proof.wire 3 _I&aZ6$q2.oC.l8.rC.xC.zC.Z9(6.WE$G$0$P.gF(3$G$0$P.aE(3!eG\
!mG!zI(7/a2&vk1#L$t2.dB.dB.dB.kJ.fK.pJ(6.qJ!wK(4/~3&bZ6#J.Z9.Y9.W9!yO(5/
OAI.NumberTheory.Beal.Cone.Rows.backs_has 2 w6&XZ6#0(1/9!x6/
OAI.NumberTheory.Beal.Cone.Rows.view_backs 1 jL!aL/
OAI.NumberTheory.Beal.Cone.Sector.Bisect.pair 3 yC$qI.W7.W7,XCH^$qF.~6$_6$qz1#3(2(2(3/c3$qI.XE.XE\
,mFH^$qF.WE$_6$qz1#2(2(2(3/e8$e~B$qz1.nJ#3(3/
OAI.NumberTheory.Beal.Cone.Sector.Partition.split_off 2 qJ$ujA$qz1$0$jY4.2$qz1.N.aF(4.dA#3#5!mJ#0\
(8/e3$vF/
OAI.NumberTheory.Beal.Cone.Sector.Partition.sum 1 vK!oK/
OAI.NumberTheory.Beal.Cone.Sector.Split.eq_sup 1 n3&~2.j1.j2.m2!l3.u2(5/
OAI.NumberTheory.Beal.Cone.Sector.Split.left_le 1 i3&ov7.z1.W2.b1.Z1!Y3!f3!s2(7/
OAI.NumberTheory.Beal.Cone.Sector.Split.right_le 1 b3&gx8.r1.Z2.T.V!t2!h2!Y3(7/
OAI.NumberTheory.Beal.Cone.Sector.instInhabited._proof_1 1 b1&8/
OAI.NumberTheory.Beal.Cone.Sector.instSemilatticeSup._proof_2 1 Y2$ie5#1#0(2/
OAI.NumberTheory.Beal.Cone.Sector.instSemilatticeSup._proof_3 2 l6$p4.e4$mXA.q2.Q.T!q5!e6(5(2/s1$\
p4.W7$lXA.b1.d1.x2!y7!X8(5(2/
OAI.NumberTheory.Beal.Cone.Sector.instSemilatticeSup._proof_4 1 Y2$ie5#1#0(2/
OAI.NumberTheory.Beal.Cone.Sector.mass_add 4 rD&tY4.Y5.Z7.g5#0!nD(5/r1&uY4.Y5.Z7.6#0!YF(5/r5&vY4.\
6$G$0$P.W7(3.g5$G$0$P.l5(3.Z7$G$0$P.e7(3(6/7&sY4.b1.6$G$0$P.W7(3.Z7$G$0$P.e7(3.Z1.Y5$G$0$P.d5(3.g\
5$G$0$P.l5(3.O._1$G$0$P.b3(3.e3$G$0$P.j3(3!i8!t6!z4!aL(J/
OAI.NumberTheory.Beal.Cone.Sector.mass_le_sub 5 XB&ZO.l6.j6!~A(3/x4&z4#3(1/2&df5.hE!_F(2/0&cf5.t6\
!WG(2/1&bf5.h6.j6.l6$G$0$P.w6(3#0!YG(6/
OAI.NumberTheory.Beal.Cone.Sector.mass_mvt 5 tB&cZ6#0(1/xh3&dZ6$G$0$P._B(3$G$0$P.WC(3._B#1$G$0$P.\
mF(3$hk1$0.W~2._B.d6(4#0$ZO$0._Z4._B(3$hk1$0.W~2._B.x5(4(9/2$xt3$0.7$0$YS.T.b1!X4.W6.YE$_6$0$0|.Y\
E(2.XC.nF!pt3#1#1.ck3(G/b1&hb1#1(1/fJ&eZ6.x_3.z_3$G$0$P.qY4(3.~_3$G$0$P.xY4(3$G$0$P.YX4(3$G$0$P.Z\
g4(3$G$0$P.ZX4(3!qZ4!rg4!vc4!Xi4(C/
OAI.NumberTheory.Beal.Cone.Sector.mass_pos 4 gB&kD.r6.p6!fB(3/i7&hb1#4(1/2$pn3$0$iI$e1._C!nC!uI.z\
3(7/1&am6.sC.uC$G$0$P.XD(3#0$Y1$V$0$l2$0.p9(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.sB(2(2(2(2(2(3$G$0$\
t4$0$l5$0$m5$0$d6$0.sB(2(2(2(2.XD(3(4$V$0$l2$0.p9(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.sB(2(2(2(2(2(\
3.XD(4$p5$0.sB$e1.pC.XD(5&Zm6._C!wI(2(4(5/
"

end ShortFLT.Calc
