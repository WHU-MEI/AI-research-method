twoway (line 评论数量 月份, lwidth(medthick) lcolor(blue)) ///
, ///
title("每月评论数量变化趋势", size(medium)) ///
ytitle("评论数量", size(small)) ///
xtitle("时间", size(small)) ///
ylabel(, angle(0) labsize(small)) ///
xlabel(, format(%tm) angle(45) labsize(small)) ///
graphregion(color(white)) ///
plotregion(style(none)) ///
legend(off)

twoway (line 评论数量 月份, lwidth(medthick) lcolor(blue)) ///
, ///
title("每月评论数量变化趋势", size(medium)) ///
ytitle("评论数量", size(small)) ///
xtitle("月份", size(small)) ///
ylabel(, angle(0) labsize(small)) ///
xlabel( ///
    `=tm(2020m1)'(3)`=tm(2023m1)', ///
    valuelabel angle(45) labsize(small) ///
    labformat(%tmCCYYNN) ///
) ///
graphregion(color(white)) ///
plotregion(style(none)) ///
legend(off)

twoway (line 销量 月份, lwidth(medthick) lcolor(blue)) ///
, ///
title("每月新能源汽车销量变化趋势", size(medium)) ///
ytitle("销量", size(small)) ///
xtitle("月份", size(small)) ///
ylabel(, angle(0) labsize(small)) ///
xlabel( ///
    `=tm(2020m1)' "2020.01" ///
    `=tm(2020m7)' "2020.07" ///
    `=tm(2021m1)' "2021.01" ///
    `=tm(2021m7)' "2021.07" ///
    `=tm(2022m1)' "2022.01" ///
    `=tm(2022m7)' "2022.07" ///
    `=tm(2023m1)' "2023.01" ///
    `=tm(2023m7)' "2023.07" ///
    `=tm(2024m1)' "2024.01" ///
    `=tm(2024m7)' "2024.07" ///
    `=tm(2025m1)' "2025.01" ///
    `=tm(2025m7)' "2025.07" ///
, angle(45) labsize(small)) ///
graphregion(color(white)) ///
plotregion(style(none)) ///
legend(off)

twoway (line 评论数量 月份, lwidth(medthick) lcolor(blue) ///
        mlabel(评论数量) mlabposition(12) mlabsize(small) mlabcolor(blue)) ///
, ///
title("每月评论数量变化趋势", size(medium)) ///
ytitle("评论数量", size(small)) ///
xtitle("月份", size(small)) ///
ylabel(, angle(0) labsize(small)) ///
xlabel( ///
    `=tm(2020m1)' "2020.01" ///
    `=tm(2020m7)' "2020.07" ///
    `=tm(2021m1)' "2021.01" ///
    `=tm(2021m7)' "2021.07" ///
    `=tm(2022m1)' "2022.01" ///
    `=tm(2022m7)' "2022.07" ///
    `=tm(2023m1)' "2023.01" ///
    `=tm(2023m7)' "2023.07" ///
    `=tm(2024m1)' "2024.01" ///
    `=tm(2024m7)' "2024.07" ///
    `=tm(2025m1)' "2025.01" ///
    `=tm(2025m7)' "2025.07" ///
, angle(45) labsize(small)) ///
graphregion(color(white)) ///
plotregion(style(none)) ///
legend(off)

gen 评论数量_z = (评论数量 - r(mean)) / r(sd)
gen 销量_z = (销量 - r(mean)) / r(sd)


twoway ///
(line 评论数量_z 月份, lcolor(blue)) ///
(line 销量_z 月份, lcolor(red)) ///
, ///
title("评论数量与销量趋势比较") ///
ytitle("评论数量（蓝）/ 销量（红）") ///
legend(label(1 "评论数量（标准化）") label(2 "销量（标准化）"))


twoway ///
(line 评论数量_z 月份, lwidth(medthick) lcolor(blue)) ///
(line 销量_z 月份, lwidth(medthick) lcolor(red)) ///
, ///
title("评论数量与销量趋势比较", size(medium)) ///
ytitle("评论数量/销量", size(small)) ///
xtitle("月份", size(small)) ///
ylabel(, angle(0) labsize(small)) ///
xlabel( ///
    `=tm(2020m1)' "2020.01" ///
    `=tm(2020m7)' "2020.07" ///
    `=tm(2021m1)' "2021.01" ///
    `=tm(2021m7)' "2021.07" ///
    `=tm(2022m1)' "2022.01" ///
    `=tm(2022m7)' "2022.07" ///
    `=tm(2023m1)' "2023.01" ///
    `=tm(2023m7)' "2023.07" ///
    `=tm(2024m1)' "2024.01" ///
    `=tm(2024m7)' "2024.07" ///
    `=tm(2025m1)' "2025.01" ///
    `=tm(2025m7)' "2025.07" ///
, angle(45) labsize(small)) ///
graphregion(color(white)) ///
plotregion(style(none)) ///
legend(label(1 "评论数量（标准化）") label(2 "销量（标准化）"))
