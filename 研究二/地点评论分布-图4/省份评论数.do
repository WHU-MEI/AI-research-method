spmap 评论数 using china_coord.dta, ///
id(id) fcolor(Blues)

spmap 评论数 using "china_coord.dta", ///
    id(id) ///
    fcolor(Blues) ///
    clmethod(custom) ///
    clbreaks(0 500 1500 3000 5000 8000 12000 17000) ///
    ocolor(white ..) ///
    title("各省评论数量分布") ///
    label(data("label_coord.dta") ///
          x(labelx) y(labely) ///
          label(评论数) size(*0.6)) ///
    legend(on)

	
spmap 评论数 using "china_coord.dta", ///
    id(id) fcolor(Blues) clmethod(custom) ///
    clbreaks(0 500 1500 3000 5000 8000 17000) ///
    ocolor(white ..) ///
    label(评论数) size(*0.7)) ///
    title("各省评论数量分布（含数值）") ///
    label(data("label_coord.dta") ///
          x(labelx) y(labely) ///
          label(保有量) size(*0.6)) ///
    legend(on)


	
spmap 保有量 using "china_coord.dta", ///
    id(id) ///
    fcolor(Blues) ///
    clmethod(custom) ///
    clbreaks(0 50000 100000 200000 300000 500000 1000000 1500000) ///
    ocolor(white ..) ///
    title("各省新能源汽车保有量（截止至2024年12月）") ///
    label(data("label_coord.dta") ///
          x(labelx) y(labely) ///
          label(保有量) size(*0.6)) ///
    legend(on)

* 第一步：读取地图坐标文件
use "china_coord.dta", clear

* 第二步：生成每个省的中心点坐标
collapse (mean) _X _Y, by(_ID)
rename _X labelx
rename _Y labely

* 第三步：将坐标与评论数合并
merge 1:1 id using "china_merged.dta", nogen

* 第四步：保存为 label_coord.dta
save "label_coord.dta", replace
