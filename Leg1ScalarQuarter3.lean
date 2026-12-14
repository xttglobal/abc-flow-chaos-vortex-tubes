/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg1ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg1ScalarQuarter3
open Set N0Return Leg1ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-26502399664675837/1099511627776 : ℚ), (-159041082093214405/549755813888 : ℚ), (-293715635025603145/1099511627776 : ℚ)], ![⟨(-41099621289/1099511627776 : ℚ), (41099621277/1099511627776 : ℚ)⟩, ⟨(-160431727821/549755813888 : ℚ), (160431727837/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-23624408015829823/1099511627776 : ℚ), (-86957205294453867/274877906944 : ℚ), (-182099568336638015/549755813888 : ℚ)], ![⟨(-41338201089/1099511627776 : ℚ), (41338201077/1099511627776 : ℚ)⟩, ⟨(-322651846697/1099511627776 : ℚ), (161325923365/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-21057608433983915/1099511627776 : ℚ), (-379621998868823717/1099511627776 : ℚ), (-219280552554220019/549755813888 : ℚ)], ![⟨(-10425305751/274877906944 : ℚ), (41701222991/1099511627776 : ℚ)⟩, ⟨(-325305696139/1099511627776 : ℚ), (81326424043/274877906944 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-4694199672936945/274877906944 : ℚ), (-412776523227978729/1099511627776 : ℚ), (-512664547719583291/1099511627776 : ℚ)], ![⟨(-5280436735/137438953472 : ℚ), (42243493867/1099511627776 : ℚ)⟩, ⟨(-164599604379/549755813888 : ℚ), (329199208791/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-16768353684941963/1099511627776 : ℚ), (-446331319234511179/1099511627776 : ℚ), (-145214024122483157/274877906944 : ℚ)], ![⟨(-43035845511/1099511627776 : ℚ), (21517922749/549755813888 : ℚ)⟩, ⟨(-83705835403/274877906944 : ℚ), (334823341645/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-7513013836534605/549755813888 : ℚ), (-233843984682686329/549755813888 : ℚ), (-636505371847360877/1099511627776 : ℚ)], ![⟨(-44160718719/1099511627776 : ℚ), (44160718705/1099511627776 : ℚ)⟩, ⟨(-342770869411/1099511627776 : ℚ), (85692717361/274877906944 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-6773927292335625/549755813888 : ℚ), (-492531588431125543/1099511627776 : ℚ), (-673438870391590555/1099511627776 : ℚ)], ![⟨(-45720879251/1099511627776 : ℚ), (45720879237/1099511627776 : ℚ)⟩, ⟨(-353658966195/1099511627776 : ℚ), (88414741557/274877906944 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-3083480528525775/274877906944 : ℚ), (-261088221291462043/549755813888 : ℚ), (-344212948218180203/549755813888 : ℚ)], ![⟨(-11963753871/274877906944 : ℚ), (23927507735/549755813888 : ℚ)⟩, ⟨(-184056596405/549755813888 : ℚ), (368113192843/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-5692461131187843/549755813888 : ℚ), (-278626334351413561/549755813888 : ℚ), (-684188970212311009/1099511627776 : ℚ)], ![⟨(-50695366921/1099511627776 : ℚ), (50695366907/1099511627776 : ℚ)⟩, ⟨(-24159883481/68719476736 : ℚ), (24159883483/68719476736 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-5350702791761467/549755813888 : ℚ), (-579039572337048411/1099511627776 : ℚ), (-335640399356218019/549755813888 : ℚ)], ![⟨(-6780671101/137438953472 : ℚ), (27122684397/549755813888 : ℚ)⟩, ⟨(-408615898843/1099511627776 : ℚ), (408615898875/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-5141816576058455/549755813888 : ℚ), (-593569167625597793/1099511627776 : ℚ), (-83308558355252749/137438953472 : ℚ)], ![⟨(-58346533737/1099511627776 : ℚ), (58346533723/1099511627776 : ℚ)⟩, ⟨(-27063675773/68719476736 : ℚ), (433018812399/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-10131870881046913/1099511627776 : ℚ), (-302448168292290345/549755813888 : ℚ), (-343281990390992953/549755813888 : ℚ)], ![⟨(-15657869841/274877906944 : ℚ), (62631479349/1099511627776 : ℚ)⟩, ⟨(-457557886757/1099511627776 : ℚ), (114389471697/274877906944 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-1280867157232379/137438953472 : ℚ), (-307299716221230625/549755813888 : ℚ), (-740249446465332603/1099511627776 : ℚ)], ![⟨(-33494387769/549755813888 : ℚ), (66988775523/1099511627776 : ℚ)⟩, ⟨(-481744160587/1099511627776 : ℚ), (240872080309/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-2657702638894955/274877906944 : ℚ), (-624730002341686821/1099511627776 : ℚ), (-823312031130967585/1099511627776 : ℚ)], ![⟨(-71543547299/1099511627776 : ℚ), (71543547285/1099511627776 : ℚ)⟩, ⟨(-506409733985/1099511627776 : ℚ), (3956326047/8589934592 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-5643558967690309/549755813888 : ℚ), (-558128799102503023/1099511627776 : ℚ), (-460443835010579001/549755813888 : ℚ)], ![⟨(-38259802347/549755813888 : ℚ), (76519604681/1099511627776 : ℚ)⟩, ⟨(-532869231399/1099511627776 : ℚ), (266434615715/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-3055337602204665/274877906944 : ℚ), (-489240646296952481/1099511627776 : ℚ), (-1014871498760278751/1099511627776 : ℚ)], ![⟨(-81511858397/1099511627776 : ℚ), (5094491149/68719476736 : ℚ)⟩, ⟨(-559087346071/1099511627776 : ℚ), (279543673051/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-13440661521001145/1099511627776 : ℚ), (-444647179676146587/1099511627776 : ℚ), (-540152199889521705/549755813888 : ℚ)], ![⟨(-43017550015/549755813888 : ℚ), (43017550009/549755813888 : ℚ)⟩, ⟨(-291332665521/549755813888 : ℚ), (582665331073/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-14953107622442335/1099511627776 : ℚ), (-415288299606553945/1099511627776 : ℚ), (-1010032145555869423/1099511627776 : ℚ)], ![⟨(-89819304117/1099511627776 : ℚ), (44909652053/549755813888 : ℚ)⟩, ⟨(-301161286803/549755813888 : ℚ), (602322573637/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-16766171333774305/1099511627776 : ℚ), (-198059097361495243/549755813888 : ℚ), (-232189769544134467/274877906944 : ℚ)], ![⟨(-46400684863/549755813888 : ℚ), (92801369715/1099511627776 : ℚ)⟩, ⟨(-617807957945/1099511627776 : ℚ), (77225994747/137438953472 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-18884379798307049/1099511627776 : ℚ), (-96025064200086573/274877906944 : ℚ), (-838065369671401079/1099511627776 : ℚ)], ![⟨(-23763382933/274877906944 : ℚ), (95053531721/1099511627776 : ℚ)⟩, ⟨(-78690976585/137438953472 : ℚ), (629527812711/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-21305800246130097/1099511627776 : ℚ), (-94320676089078197/274877906944 : ℚ), (-360664910863752759/549755813888 : ℚ)], ![⟨(-48353861505/549755813888 : ℚ), (96707722999/1099511627776 : ℚ)⟩, ⟨(-638170720247/1099511627776 : ℚ), (319085360139/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-24017203419331789/1099511627776 : ℚ), (-374330893399110353/1099511627776 : ℚ), (-299309233989079287/549755813888 : ℚ)], ![⟨(-97903909499/1099511627776 : ℚ), (6118994343/68719476736 : ℚ)⟩, ⟨(-644455699681/1099511627776 : ℚ), (2517405077/4294967296 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-26987796569098791/1099511627776 : ℚ), (-374282203284134057/1099511627776 : ℚ), (-481138370370660125/1099511627776 : ℚ)], ![⟨(-6172772617/68719476736 : ℚ), (24691090465/274877906944 : ℚ)⟩, ⟨(-649008198383/1099511627776 : ℚ), (324504099207/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-30161741273146237/1099511627776 : ℚ), (-376435378291954077/1099511627776 : ℚ), (-369678038282543657/1099511627776 : ℚ)], ![⟨(-99386407289/1099511627776 : ℚ), (24846601819/274877906944 : ℚ)⟩, ⟨(-163081633849/274877906944 : ℚ), (652326535427/1099511627776 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-16725151452126299/549755813888 : ℚ), (-380352998786445401/1099511627776 : ℚ), (-16519018414802091/68719476736 : ℚ)], ![⟨(-12480256057/137438953472 : ℚ), (99842048443/1099511627776 : ℚ)⟩, ⟨(-654780289489/1099511627776 : ℚ), (40923768095/68719476736 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-9181372995420541/274877906944 : ℚ), (-192996624041023941/549755813888 : ℚ), (-20555384455869351/137438953472 : ℚ)], ![⟨(-100182545677/1099511627776 : ℚ), (391338069/4294967296 : ℚ)⟩, ⟨(-656633624071/1099511627776 : ℚ), (328316812051/549755813888 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-19909155255291323/549755813888 : ℚ), (-394007542918336053/1099511627776 : ℚ), (-68932652938378267/1099511627776 : ℚ)], ![⟨(-50223492173/549755813888 : ℚ), (100446984333/1099511627776 : ℚ)⟩, ⟨(-82258967963/137438953472 : ℚ), (658071743735/1099511627776 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-21262820448600517/549755813888 : ℚ), (-406241184171659149/1099511627776 : ℚ), (11994401189805293/549755813888 : ℚ)], ![⟨(-100700949435/1099511627776 : ℚ), (50350474711/549755813888 : ℚ)⟩, ⟨(-41214950683/68719476736 : ℚ), (659439210959/1099511627776 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-5578664873425773/137438953472 : ℚ), (-13326767830589379/34359738368 : ℚ), (116781532338421249/1099511627776 : ℚ)], ![⟨(-100963917097/1099511627776 : ℚ), (25240979271/274877906944 : ℚ)⟩, ⟨(-165215000255/274877906944 : ℚ), (660860001051/1099511627776 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-22963909764960495/549755813888 : ℚ), (-115326480918545969/274877906944 : ℚ), (212813008187525849/1099511627776 : ℚ)], ![⟨(-25312439515/274877906944 : ℚ), (101249758047/1099511627776 : ℚ)⟩, ⟨(-662408439103/1099511627776 : ℚ), (331204219567/549755813888 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(-46275172974008639/1099511627776 : ℚ), (-124393463832908077/274877906944 : ℚ), (316730073144982091/1099511627776 : ℚ)], ![⟨(-101571088661/1099511627776 : ℚ), (12696386081/137438953472 : ℚ)⟩, ⟨(-664151906497/1099511627776 : ℚ), (20754747079/34359738368 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(-45615635439928757/1099511627776 : ℚ), (-224355279610556163/549755813888 : ℚ), (181716277981607737/549755813888 : ℚ)], ![⟨(-25484099935/274877906944 : ℚ), (101936399727/1099511627776 : ℚ)⟩, ⟨(-666134690671/1099511627776 : ℚ), (333067345351/549755813888 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(-44000737699772801/1099511627776 : ℚ), (-430971637804308307/1099511627776 : ℚ), (399836628266569203/1099511627776 : ℚ)], ![⟨(-51188603655/549755813888 : ℚ), (102377207297/1099511627776 : ℚ)⟩, ⟨(-334372282545/549755813888 : ℚ), (668744565121/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(-41580788592054605/1099511627776 : ℚ), (-217461317304255663/549755813888 : ℚ), (219778811558184821/549755813888 : ℚ)], ![⟨(-102974287297/1099511627776 : ℚ), (25743571821/274877906944 : ℚ)⟩, ⟨(-672302319987/1099511627776 : ℚ), (672302320017/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(-19286806642060145/549755813888 : ℚ), (-113489624357182885/274877906944 : ℚ), (15178922118504023/34359738368 : ℚ)], ![⟨(-51895568811/549755813888 : ℚ), (103791137609/1099511627776 : ℚ)⟩, ⟨(-677198274643/1099511627776 : ℚ), (677198274673/1099511627776 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(-35222566030547073/1099511627776 : ℚ), (-483128526823537455/1099511627776 : ℚ), (540891962459223439/1099511627776 : ℚ)], ![⟨(-104909411505/1099511627776 : ℚ), (26227352873/274877906944 : ℚ)⟩, ⟨(-683938973155/1099511627776 : ℚ), (683938973185/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(-15879019570621497/549755813888 : ℚ), (-259375946111590089/549755813888 : ℚ), (75927685736576639/137438953472 : ℚ)], ![⟨(-106446740317/1099511627776 : ℚ), (106446740305/1099511627776 : ℚ)⟩, ⟨(-693242078115/1099511627776 : ℚ), (346621039073/549755813888 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(-7092968931955505/274877906944 : ℚ), (-558290763566512525/1099511627776 : ℚ), (343844862343530261/549755813888 : ℚ)], ![⟨(-13571925123/137438953472 : ℚ), (108575400971/1099511627776 : ℚ)⟩, ⟨(-88267553845/137438953472 : ℚ), (706140430791/1099511627776 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(-12603416605135327/549755813888 : ℚ), (-600284657521737913/1099511627776 : ℚ), (784199293295415817/1099511627776 : ℚ)], ![⟨(-111517146811/1099511627776 : ℚ), (55758573399/549755813888 : ℚ)⟩, ⟨(-723989159775/1099511627776 : ℚ), (723989159807/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(-5589483301542473/274877906944 : ℚ), (-644303126082885349/1099511627776 : ℚ), (899710196936629997/1099511627776 : ℚ)], ![⟨(-115558865075/1099511627776 : ℚ), (57779432531/549755813888 : ℚ)⟩, ⟨(-748538336167/1099511627776 : ℚ), (748538336199/1099511627776 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(-19880649446127023/1099511627776 : ℚ), (-345467540827038317/549755813888 : ℚ), (1037562927284907461/1099511627776 : ℚ)], ![⟨(-30259021989/274877906944 : ℚ), (121036087943/1099511627776 : ℚ)⟩, ⟨(-390915820723/549755813888 : ℚ), (781831641477/1099511627776 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(-4642838088480789/274877906944 : ℚ), (-360573903204886209/549755813888 : ℚ), (283496066143690179/274877906944 : ℚ)], ![⟨(-124371283673/1099511627776 : ℚ), (31092820915/274877906944 : ℚ)⟩, ⟨(-802180955973/1099511627776 : ℚ), (802180956003/1099511627776 : ℚ)⟩]⟩
def certs41 : List QuadraticTangentStepCertificate := []
def slices41 : List ScalarTangentTrace.Slice := []
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := rfl
theorem integration_checked41 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state127 certs41 = true := rfl
def certs40 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step126 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step126 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step126 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state126 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step126_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step125 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step125 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step125 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state125 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step125_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step124 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step124 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step124 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state124 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step124_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step123 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step123 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step123 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state123 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step123_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step122 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step122 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step122 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state122 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step122_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step121 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step121 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step121 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state121 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step121_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step120 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step120 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step120 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state120 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step120_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step119 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step119 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step119 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state119 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step119_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step118 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step118 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step118 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state118 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step118_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step117 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step117 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step117 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state117 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step117_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step116 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step116 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step116 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state116 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step116_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step115 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step115 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step115 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state115 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step115_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step114 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step114 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step114 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state114 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step114_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step113 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step113 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step113 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state113 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step113_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step112 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step112 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step112 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state112 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step112_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step111 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step111 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step111 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state111 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step111_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step110 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step110 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step110 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state110 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step110_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step109 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step109 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step109 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state109 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step109_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step108 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step108 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step108 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state108 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step108_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step107 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step107 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step107 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state107 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step107_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step106 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step106 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step106 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state106 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step106_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step105 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step105 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step105 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state105 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step105_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step104 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step104 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step104 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state104 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step104_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step103 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step103 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step103 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state103 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step103_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step102 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step102 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step102 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state102 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step102_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step101 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step101 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step101 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state101 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step101_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step100 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step100 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step100 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state100 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step100_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step99 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step99 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step99 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state99 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step99_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step98 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step98 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step98 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state98 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step98_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step97 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step97 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step97 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state97 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step97_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step96 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step96 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step96 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state96 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step96_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step95 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step95 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step95 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state95 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step95_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step94 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step94 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step94 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state94 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step94_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step93 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step93 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step93 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state93 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step93_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step92 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step92 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step92 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state92 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step92_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step91 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step91 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step91 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state91 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step91_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step90 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step90 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step90 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state90 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step90_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step89 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step89 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step89 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state89 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step89_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step88 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step88 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step88 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state88 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step88_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step87 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step87 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step87 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state87 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step87_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step86 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step86 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step86 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state86 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step86_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q3.state86.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q3.state86 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q3.state86.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg1ProjectedModels.before 3).take 86
theorem split_before : earlyTrace ++ certs0 = Leg1ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg1ProjectedModels.initial 3) earlyTrace = N0ReturnTangent.Q3.state86 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q3.state86 certs0 = (Leg1ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg1ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice41.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg1ProjectedModels.step 3).input (terminal 3 0)
      (slice41.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 1 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg1ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg1ProjectedModels.before_checked 3) 86)
    (Leg1ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q3.state86 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10823181606431/1099511627776 : ℚ), (5957741632241/549755813888 : ℚ)⟩, ⟨(380873966433/274877906944 : ℚ), (6001984308181/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice41.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow1.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg1ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg1ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg1ScalarQuarter3
