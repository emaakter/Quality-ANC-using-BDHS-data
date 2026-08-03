log using quality_anc.txt, text replace 

* BDHS 2014 data (Women questionnaire)

use "BDBR72FL.dta", clear

**** Weight ****
* v005 --> women's individual sample weight 
gen wt=v005/1000000


**** ANC components ****

* m42a --> during pregnancy: weighed
* m42c --> during pregnancy: blood pressure taken
* m42d --> during pregnancy: urine sample taken
* m42e --> during pregnancy: blood sample taken
* m43 --> told about pregnancy complications
* s413e --> during pregnancy: ultrasound

* m14 --> number of antenatal visits during pregnancy

* m2a --> prenatal: qualified doctor
* m2b --> prenatal: nurse/midwife/paramedic
* m2c --> prenatal: family welfare visitor
* m2d --> prenatal: community skilled birth attendant
* m2e --> prenatal: medical assistant/sub-assistant community medical officer (ma/sacmo)
******************************************************

* 4 or more ANC visit during pregnancy
recode m14 0/3=0 4/20=1 else=., gen(anc_visit_m14)
*tab v025 anc_visit_m14 [iw=wt], row //(same value as reported in BDHS 2014)


********* 4 or more ANC and at least one is from mtp *********
gen mtp=0
replace mtp=1 if (m2a ==1 | m2b==1 | m2c==1 | m2d==1 | m2e==1)
replace  mtp=. if (m2a ==.& m2b==.& m2c==.&m2d==.& m2e==.)
tab mtp [iw=wt]

gen mtp4=0
replace mtp4=1 if (mtp==1 & anc_visit_m14==1)
replace mtp4=. if (mtp==. & anc_visit_m14==.)
*replace  mtp4=. if (m2a ==.& m2b==.& m2c==.& m2d==.& m2e==.)
tab v024 mtp4 [iw=wt], row


**** Principle component analysis ****
*pca m42a m42c m42d m42e m43 s413e mtp4

*pca m42a m42c m42d m42e m43 s413e n_anc4_visit_1by_mtp
pca m42a m42c m42d m42e m43 s413e mtp4 
predict weight_qanc

drop if weight_qanc==.


xtile wqanc_n=weight_qanc, nq(3)

*tab qua_anc

tab wqanc_n
  
label var wqanc_n "Quality ANC index"
label define qanc_pca 1 "Lowest" 2 "Middle" 3 "Highest"
label values wqanc_n qanc_pca

************************************************

**** Explanatory variables ****

* v024 --> division
* v025 --> type of place of residence
* v190 --> wealth index
* v106 --> highest educational level
* v012 --> respondents current age
* bord --> birth order number
* v130 --> religion
* v157, v158, v159 --> media exposure
*******************************************

******* media exposure *******
gen media_exposure=0
replace media_exposure=1 if (v157==2 | v158==2 | v159==2)
replace media_exposure=. if (v157==. & v158==. & v159==.)

********** age category **********
recode v012 (15/19=1 15-19) (20/24=2 20-24) (25/29=3 25-29) (30/34=4 30-34) (35/39=5 35-39) (40/49=6 40-49), gen(age_cat)
recode v012 (15/19=1 15-19) (20/24=2 20-24) (25/29=3 25-29) (30/34=4 30-34) (35/49=5 35-49), gen(age_cat1)

*tab age_cat

********** birth order category **********
recode bord (1=1 1) (2/3=2 2-3) (4/5=3 4-5) (6/max=4 6+), gen(birth_order_cat)
*tab birth_order_cat

**** Exploratory analysis ****

********* bar gr **************

tab m42a [iw=wt]
tab m42c [iw=wt]
tab m42d [iw=wt]
tab m42e [iw=wt]
tab m43 [iw=wt]
tab s413e [iw=wt]
tab mtp4 [iw=wt]

gen re_all=0
replace re_all=1 if (m42a==1 & m42c==1 & m42d==1 & m42e==1 & m43==1 & s413e==1 & mtp4==1)
replace re_all=. if (m42a==. & m42c==. & m42d==. & m42e==. & m43==. & s413e==. & mtp4==.)


tab re_all [iw=wt]

************** % of components according to covariate ***************

tab v024 [iw=wt]
tab v025 [iw=wt]
tab v190 [iw=wt]
tab v106 [iw=wt]
tab age_cat1 [iw=wt]
tab birth_order_cat [iw=wt]
tab v130 [iw=wt]
tab media_exposure [iw=wt]

tab v024 m42a [iw=wt], row
tab v025 m42a [iw=wt], row
tab v190 m42a [iw=wt], row
tab v106 m42a [iw=wt], row
tab age_cat m42a [iw=wt], row
tab birth_order_cat m42a [iw=wt], row
tab v130 m42a [iw=wt], row
tab media_exposure m42a [iw=wt], row

tab v024 m42c [iw=wt], row
tab v025 m42c [iw=wt], row
tab v190 m42c [iw=wt], row
tab v106 m42c [iw=wt], row
tab age_cat m42c [iw=wt], row
tab birth_order_cat m42c [iw=wt], row
tab v130 m42c [iw=wt], row
tab media_exposure m42c [iw=wt], row

tab v024 m42d [iw=wt], row
tab v025 m42d [iw=wt], row
tab v190 m42d [iw=wt], row
tab v106 m42d [iw=wt], row
tab age_cat m42d [iw=wt], row
tab birth_order_cat m42d [iw=wt], row
tab v130 m42d [iw=wt], row
tab media_exposure m42d [iw=wt], row

tab v024 m42e [iw=wt], row
tab v025 m42e [iw=wt], row
tab v190 m42e [iw=wt], row
tab v106 m42e [iw=wt], row 
tab age_cat m42e [iw=wt], row
tab birth_order_cat m42e [iw=wt], row
tab v130 m42e [iw=wt], row
tab media_exposure m42e [iw=wt], row

tab v024 m43 [iw=wt], row
tab v025 m43 [iw=wt], row
tab v190 m43 [iw=wt], row
tab v106 m43 [iw=wt], row
tab age_cat m43 [iw=wt], row
tab birth_order_cat m43 [iw=wt], row
tab v130 m43 [iw=wt], row
tab media_exposure m43 [iw=wt], row

tab v024 s413e [iw=wt], row
tab v025 s413e [iw=wt], row
tab v190 s413e [iw=wt], row
tab v106 s413e [iw=wt], row
tab age_cat s413e [iw=wt], row
tab birth_order_cat s413e [iw=wt], row
tab v130 s413e [iw=wt], row
tab media_exposure s413e [iw=wt], row

tab v024 mtp4 [iw=wt], row
tab v025 mtp4 [iw=wt], row
tab v190 mtp4 [iw=wt], row
tab v106 mtp4 [iw=wt], row
tab age_cat mtp4 [iw=wt], row
tab birth_order_cat mtp4 [iw=wt], row
tab v130 mtp4 [iw=wt], row
tab media_exposure mtp4 [iw=wt], row

tab v024 re_all [iw=wt], row
tab v025 re_all [iw=wt], row
tab v190 re_all [iw=wt], row
tab v106 re_all [iw=wt], row
tab age_cat re_all [iw=wt], row
tab birth_order_cat re_all [iw=wt], row
tab v130 re_all [iw=wt], row
tab media_exposure re_all [iw=wt], row

**************************************

tab v024 wqanc_n [iw=wt], col
tab v025 wqanc_n [iw=wt], col
tab v190 wqanc_n [iw=wt], col
tab v106 wqanc_n [iw=wt], col
tab age_cat1 wqanc_n [iw=wt], col
tab birth_order_cat wqanc_n [iw=wt], col
tab v130 wqanc_n [iw=wt], col
tab media_exposure wqanc_n [iw=wt], col


************ quality of ANC according to covariate ***********

tab v024 wqanc_n [iw=wt], row
tab v025 wqanc_n [iw=wt], row
tab v190 wqanc_n [iw=wt], row
tab v106 wqanc_n [iw=wt], row
tab age_cat1 wqanc_n [iw=wt], row
tab birth_order_cat wqanc_n [iw=wt], row
tab v130 wqanc_n [iw=wt], row
tab media_exposure wqanc_n [iw=wt], row
 

**** Mulinomial logit model ****
* option 'rrr' gives relative risk ratio

mlogit wqanc_n ib3.v024 [iw=wt], base(2) rrr
mlogit wqanc_n i.v025 [iw=wt], base(2) rrr
mlogit wqanc_n ib5.v190 [iw=wt], base(2) rrr
mlogit wqanc_n ib3.v106 [iw=wt], base(2) rrr
mlogit wqanc_n i.age_cat1 [iw=wt], base(2) rrr
mlogit wqanc_n ib1.birth_order_cat [iw=wt], base(2) rrr
mlogit wqanc_n i.v130 [iw=wt], base(2) rrr
mlogit wqanc_n ib1.media_exposure [iw=wt], base(2) rrr

mlogit wqanc_n ib3.v024 i.v025 ib5.v190 ib3.v106 i.age_cat1 ib1.birth_order_cat i.v130 ib1.media_exposure [iw=wt], base(2) rrr


*************************************************



log close // close the log file

view quality_anc.txt // .txt file 

