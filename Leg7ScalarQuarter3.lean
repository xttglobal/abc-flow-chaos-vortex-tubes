/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg7ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg7ScalarQuarter3
open Set Leg7 Leg7ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-23511191602923681/1099511627776 : ℚ), (-272419928914636049/1099511627776 : ℚ), (-254646003711770641/1099511627776 : ℚ)], ![⟨(-25279906091/549755813888 : ℚ), (25279906095/549755813888 : ℚ)⟩, ⟨(-388832254479/1099511627776 : ℚ), (194416127223/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-5238693856427867/274877906944 : ℚ), (-297495626840132907/1099511627776 : ℚ), (-316327405755124359/1099511627776 : ℚ)], ![⟨(-50863903143/1099511627776 : ℚ), (50863903151/1099511627776 : ℚ)⟩, ⟨(-97770718875/274877906944 : ℚ), (97770718867/274877906944 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-4668848989832453/274877906944 : ℚ), (-162144330122821471/549755813888 : ℚ), (-381681100748531043/1099511627776 : ℚ)], ![⟨(-51326528371/1099511627776 : ℚ), (51326528379/1099511627776 : ℚ)⟩, ⟨(-197211763121/549755813888 : ℚ), (197211763105/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-16649407355826513/1099511627776 : ℚ), (-352219647554798301/1099511627776 : ℚ), (-447202239742250295/1099511627776 : ℚ)], ![⟨(-52017814515/1099511627776 : ℚ), (52017814523/1099511627776 : ℚ)⟩, ⟨(-99831772735/274877906944 : ℚ), (99831772727/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-14863811108961683/1099511627776 : ℚ), (-380476558371832887/1099511627776 : ℚ), (-127009303902734979/274877906944 : ℚ)], ![⟨(-3314314337/68719476736 : ℚ), (53029029399/1099511627776 : ℚ)⟩, ⟨(-203208380875/549755813888 : ℚ), (203208380859/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-6656219448678391/549755813888 : ℚ), (-397795331847240579/1099511627776 : ℚ), (-558390766213019693/1099511627776 : ℚ)], ![⟨(-1702118955/34359738368 : ℚ), (54467806567/1099511627776 : ℚ)⟩, ⟨(-416451235057/1099511627776 : ℚ), (416451235025/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-5996570092831847/549755813888 : ℚ), (-417762114564553687/1099511627776 : ℚ), (-74085835213892863/137438953472 : ℚ)], ![⟨(-56465732975/1099511627776 : ℚ), (28232866491/549755813888 : ℚ)⟩, ⟨(-430233632203/1099511627776 : ℚ), (430233632171/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-681609692773007/68719476736 : ℚ), (-441643497415532765/1099511627776 : ℚ), (-4747303062941177/8589934592 : ℚ)], ![⟨(-29587084285/549755813888 : ℚ), (59174168577/1099511627776 : ℚ)⟩, ⟨(-28029678763/68719476736 : ℚ), (28029678761/68719476736 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-2512694298341933/274877906944 : ℚ), (-58742764957046723/137438953472 : ℚ), (-302483753554017029/549755813888 : ℚ)], ![⟨(-62787882057/1099511627776 : ℚ), (3924242629/68719476736 : ℚ)⟩, ⟨(-471840774241/1099511627776 : ℚ), (471840774209/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-1178580145001945/137438953472 : ℚ), (-122868980947256197/274877906944 : ℚ), (-593080536402767625/1099511627776 : ℚ)], ![⟨(-33662355487/549755813888 : ℚ), (16831177745/274877906944 : ℚ)⟩, ⟨(-124983495163/274877906944 : ℚ), (124983495155/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-9039545023331621/1099511627776 : ℚ), (-503170054900698825/1099511627776 : ℚ), (-73277591346413443/137438953472 : ℚ)], ![⟨(-4537289645/68719476736 : ℚ), (36298317163/549755813888 : ℚ)⟩, ⟨(-531208057127/1099511627776 : ℚ), (531208057095/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-8883675034622593/1099511627776 : ℚ), (-255966819591943549/549755813888 : ℚ), (-599369809252088331/1099511627776 : ℚ)], ![⟨(-78154743935/1099511627776 : ℚ), (39077371971/549755813888 : ℚ)⟩, ⟨(-70364593815/137438953472 : ℚ), (562916750487/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-4480834872061633/549755813888 : ℚ), (-519046639239457403/1099511627776 : ℚ), (-641110322888579963/1099511627776 : ℚ)], ![⟨(-83736260309/1099511627776 : ℚ), (20934065079/274877906944 : ℚ)⟩, ⟨(-296883459597/549755813888 : ℚ), (593766919161/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-9275153729584817/1099511627776 : ℚ), (-526178893636906959/1099511627776 : ℚ), (-354476473474588961/549755813888 : ℚ)], ![⟨(-89620074833/1099511627776 : ℚ), (11202509355/137438953472 : ℚ)⟩, ⟨(-625476744455/1099511627776 : ℚ), (312738372211/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-9827184629134761/1099511627776 : ℚ), (-244869095882122651/549755813888 : ℚ), (-790650214947161493/1099511627776 : ℚ)], ![⟨(-96006155875/1099511627776 : ℚ), (48003077941/549755813888 : ℚ)⟩, ⟨(-20601584487/34359738368 : ℚ), (659250703551/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-10622476292841647/1099511627776 : ℚ), (-425737459371571387/1099511627776 : ℚ), (-870371321377801205/1099511627776 : ℚ)], ![⟨(-25621486541/274877906944 : ℚ), (102485946171/1099511627776 : ℚ)⟩, ⟨(-693078828959/1099511627776 : ℚ), (346539414463/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-11667274165803069/1099511627776 : ℚ), (-96146906817003729/274877906944 : ℚ), (-935293786787766645/1099511627776 : ℚ)], ![⟨(-27103081555/274877906944 : ℚ), (108412326227/1099511627776 : ℚ)⟩, ⟨(-180943175137/274877906944 : ℚ), (723772700515/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-12968760548994215/1099511627776 : ℚ), (-357553768996418383/1099511627776 : ℚ), (-903265280142009927/1099511627776 : ℚ)], ![⟨(-113408529349/1099511627776 : ℚ), (28352132339/274877906944 : ℚ)⟩, ⟨(-374774532947/549755813888 : ℚ), (374774532931/549755813888 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-227091479422651/17179869184 : ℚ), (-339866556249076737/1099511627776 : ℚ), (-832906052025849215/1099511627776 : ℚ)], ![⟨(-117370081453/1099511627776 : ℚ), (29342520365/274877906944 : ℚ)⟩, ⟨(-769973983707/1099511627776 : ℚ), (769973983675/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-16367246908792043/1099511627776 : ℚ), (-328703718663369395/1099511627776 : ℚ), (-754720677219374125/1099511627776 : ℚ)], ![⟨(-120376955991/1099511627776 : ℚ), (60188477999/549755813888 : ℚ)⟩, ⟨(-785505065627/1099511627776 : ℚ), (785505065595/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-18468478268223231/1099511627776 : ℚ), (-322281470978141725/1099511627776 : ℚ), (-330126357358879015/549755813888 : ℚ)], ![⟨(-61297282349/549755813888 : ℚ), (122594564705/1099511627776 : ℚ)⟩, ⟨(-199250618981/274877906944 : ℚ), (199250618973/274877906944 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-10413937586751649/549755813888 : ℚ), (-79850534815139617/274877906944 : ℚ), (-276303468924387809/549755813888 : ℚ)], ![⟨(-124203794377/1099511627776 : ℚ), (7762737149/68719476736 : ℚ)⟩, ⟨(-402694962183/549755813888 : ℚ), (402694962167/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-23421226635953137/1099511627776 : ℚ), (-319216746016726837/1099511627776 : ℚ), (-112425236475285601/274877906944 : ℚ)], ![⟨(-125364967945/1099511627776 : ℚ), (7835310497/68719476736 : ℚ)⟩, ⟨(-811482005719/1099511627776 : ℚ), (811482005687/1099511627776 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-3275416471908803/137438953472 : ℚ), (-321110068218099967/1099511627776 : ℚ), (-352262499695803927/1099511627776 : ℚ)], ![⟨(-126206558991/1099511627776 : ℚ), (63103279499/549755813888 : ℚ)⟩, ⟨(-203982936425/274877906944 : ℚ), (203982936417/274877906944 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-14550524869649371/549755813888 : ℚ), (-324680806308637931/1099511627776 : ℚ), (-260427716257793699/1099511627776 : ℚ)], ![⟨(-126824803643/1099511627776 : ℚ), (63412401825/549755813888 : ℚ)⟩, ⟨(-819229625389/1099511627776 : ℚ), (819229625357/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-16003661687697107/549755813888 : ℚ), (-329825114059549249/1099511627776 : ℚ), (-86906600976907719/549755813888 : ℚ)], ![⟨(-63644298983/549755813888 : ℚ), (127288597973/1099511627776 : ℚ)⟩, ⟨(-410864083577/549755813888 : ℚ), (410864083561/549755813888 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-34778739219099431/1099511627776 : ℚ), (-336952767010511683/1099511627776 : ℚ), (-5723461678510885/68719476736 : ℚ)], ![⟨(-127646126877/1099511627776 : ℚ), (31911531721/274877906944 : ℚ)⟩, ⟨(-823675236279/1099511627776 : ℚ), (102959404531/137438953472 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-9310025930831571/274877906944 : ℚ), (-173685184845965215/549755813888 : ℚ), (-1552558441079147/137438953472 : ℚ)], ![⟨(-127980717943/1099511627776 : ℚ), (63990358975/549755813888 : ℚ)⟩, ⟨(-412728961379/549755813888 : ℚ), (825457922727/1099511627776 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-39199365535039791/1099511627776 : ℚ), (-363851011172378705/1099511627776 : ℚ), (65451297110194409/1099511627776 : ℚ)], ![⟨(-32081890827/274877906944 : ℚ), (128327563315/1099511627776 : ℚ)⟩, ⟨(-413655748335/549755813888 : ℚ), (827311496639/1099511627776 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-10118475296526021/274877906944 : ℚ), (-195696854565092157/549755813888 : ℚ), (144480802173059451/1099511627776 : ℚ)], ![⟨(-64352686763/549755813888 : ℚ), (32176343383/274877906944 : ℚ)⟩, ⟨(-829335257593/1099511627776 : ℚ), (414667628781/549755813888 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(-5115547108689229/137438953472 : ℚ), (-219123253570380789/549755813888 : ℚ), (227992844779445815/1099511627776 : ℚ)], ![⟨(-129131686329/1099511627776 : ℚ), (64565843167/549755813888 : ℚ)⟩, ⟨(-207905569135/274877906944 : ℚ), (831622276509/1099511627776 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(-2530426035165213/68719476736 : ℚ), (-211108585800481553/549755813888 : ℚ), (153092469412342371/549755813888 : ℚ)], ![⟨(-32404795251/274877906944 : ℚ), (129619181009/1099511627776 : ℚ)⟩, ⟨(-417119325645/549755813888 : ℚ), (834238651259/1099511627776 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(-19595469599614381/549755813888 : ℚ), (-399999161891216619/1099511627776 : ℚ), (42153718976623681/137438953472 : ℚ)], ![⟨(-65104300685/549755813888 : ℚ), (130208601375/1099511627776 : ℚ)⟩, ⟨(-837663173127/1099511627776 : ℚ), (837663173097/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(-4644566046829705/137438953472 : ℚ), (-399676372338518791/1099511627776 : ℚ), (369855538689199907/1099511627776 : ℚ)], ![⟨(-131005805095/1099511627776 : ℚ), (32751451275/274877906944 : ℚ)⟩, ⟨(-842321753693/1099511627776 : ℚ), (842321753663/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(-17284306027587263/549755813888 : ℚ), (-207225882209265327/549755813888 : ℚ), (407143195392390247/1099511627776 : ℚ)], ![⟨(-66048608239/549755813888 : ℚ), (132097216483/1099511627776 : ℚ)⟩, ⟨(-424366821267/549755813888 : ℚ), (106091705313/137438953472 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(-15820529119612807/549755813888 : ℚ), (-219667722073077235/549755813888 : ℚ), (451436113493053203/1099511627776 : ℚ)], ![⟨(-16699132669/137438953472 : ℚ), (33398265339/274877906944 : ℚ)⟩, ⟨(-428783657753/549755813888 : ℚ), (214391828869/274877906944 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(-3572664566602495/137438953472 : ℚ), (-470610179637172469/1099511627776 : ℚ), (63099323682356877/137438953472 : ℚ)], ![⟨(-135643748011/1099511627776 : ℚ), (135643748015/1099511627776 : ℚ)⟩, ⟨(-869734524731/1099511627776 : ℚ), (869734524701/1099511627776 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(-6391401428110193/274877906944 : ℚ), (-252827340786905351/549755813888 : ℚ), (569208842578357115/1099511627776 : ℚ)], ![⟨(-138481464779/1099511627776 : ℚ), (8655091549/68719476736 : ℚ)⟩, ⟨(-443297705169/549755813888 : ℚ), (221648852577/274877906944 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(-22727480328144681/1099511627776 : ℚ), (-271431855633839811/549755813888 : ℚ), (323350326064096509/549755813888 : ℚ)], ![⟨(-142399211253/1099511627776 : ℚ), (71199605629/549755813888 : ℚ)⟩, ⟨(-113738526891/137438953472 : ℚ), (454954107549/549755813888 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(-20157562306728665/1099511627776 : ℚ), (-581590739548842181/1099511627776 : ℚ), (739396985809432713/1099511627776 : ℚ)], ![⟨(-73891295911/549755813888 : ℚ), (147782591827/1099511627776 : ℚ)⟩, ⟨(-941981939281/1099511627776 : ℚ), (941981939251/1099511627776 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(-17910067749848303/1099511627776 : ℚ), (-622116065308361269/1099511627776 : ℚ), (13276555143267877/17179869184 : ℚ)], ![⟨(-155091577319/1099511627776 : ℚ), (155091577325/1099511627776 : ℚ)⟩, ⟨(-246391598005/274877906944 : ℚ), (492783195995/549755813888 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(-8203172498540141/549755813888 : ℚ), (-327772332061180645/549755813888 : ℚ), (474699626605615017/549755813888 : ℚ)], ![⟨(-161503938547/1099511627776 : ℚ), (161503938553/1099511627776 : ℚ)⟩, ⟨(-255972540821/274877906944 : ℚ), (1023890163255/1099511627776 : ℚ)⟩]⟩
def certs41 : List QuadraticTangentStepCertificate := []
def slices41 : List ScalarTangentTrace.Slice := []
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := rfl
theorem integration_checked41 : QuadraticTangentTrace.check Leg7Tangent.Q3.state128 certs41 = true := rfl
def certs40 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step127 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step127 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step127 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check Leg7Tangent.Q3.state127 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step127_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step126 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step126 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step126 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check Leg7Tangent.Q3.state126 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step126_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step125 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step125 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step125 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg7Tangent.Q3.state125 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step125_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step124 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step124 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step124 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg7Tangent.Q3.state124 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step124_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step123 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step123 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step123 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg7Tangent.Q3.state123 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step123_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step122 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step122 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step122 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg7Tangent.Q3.state122 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step122_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step121 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step121 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step121 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg7Tangent.Q3.state121 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step121_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step120 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step120 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step120 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg7Tangent.Q3.state120 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step120_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step119 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step119 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step119 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg7Tangent.Q3.state119 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step119_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step118 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step118 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step118 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg7Tangent.Q3.state118 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step118_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step117 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step117 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step117 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg7Tangent.Q3.state117 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step117_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step116 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step116 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step116 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg7Tangent.Q3.state116 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step116_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step115 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step115 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step115 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg7Tangent.Q3.state115 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step115_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step114 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step114 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step114 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg7Tangent.Q3.state114 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step114_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step113 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step113 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step113 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg7Tangent.Q3.state113 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step113_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step112 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step112 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step112 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg7Tangent.Q3.state112 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step112_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step111 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step111 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step111 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg7Tangent.Q3.state111 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step111_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step110 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step110 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step110 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg7Tangent.Q3.state110 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step110_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step109 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step109 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step109 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg7Tangent.Q3.state109 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step109_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step108 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step108 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step108 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg7Tangent.Q3.state108 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step108_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step107 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step107 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step107 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg7Tangent.Q3.state107 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step107_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step106 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step106 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step106 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg7Tangent.Q3.state106 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step106_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step105 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step105 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step105 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg7Tangent.Q3.state105 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step105_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step104 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step104 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step104 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg7Tangent.Q3.state104 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step104_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step103 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step103 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step103 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg7Tangent.Q3.state103 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step103_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step102 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step102 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step102 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg7Tangent.Q3.state102 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step102_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step101 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step101 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step101 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg7Tangent.Q3.state101 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step101_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step100 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step100 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step100 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg7Tangent.Q3.state100 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step100_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step99 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step99 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step99 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg7Tangent.Q3.state99 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step99_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step98 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step98 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step98 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg7Tangent.Q3.state98 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step98_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step97 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step97 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step97 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg7Tangent.Q3.state97 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step97_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step96 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step96 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step96 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg7Tangent.Q3.state96 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step96_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step95 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step95 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step95 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg7Tangent.Q3.state95 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step95_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step94 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step94 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step94 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg7Tangent.Q3.state94 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step94_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step93 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step93 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step93 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg7Tangent.Q3.state93 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step93_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step92 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step92 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step92 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg7Tangent.Q3.state92 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step92_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step91 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step91 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step91 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg7Tangent.Q3.state91 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step91_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step90 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step90 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step90 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg7Tangent.Q3.state90 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step90_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step89 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step89 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step89 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg7Tangent.Q3.state89 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step89_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step88 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step88 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step88 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg7Tangent.Q3.state88 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step88_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg7Tangent.Q3.step87 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q3.step87 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q3.step87 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg7Tangent.Q3.state87 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q3.step87_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg7Tangent.Q3.state87.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg7Tangent.Q3.state87 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg7Tangent.Q3.state87.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg7ProjectedModels.before 3).take 87
theorem split_before : earlyTrace ++ certs0 = Leg7ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg7ProjectedModels.initial 3) earlyTrace = Leg7Tangent.Q3.state87 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg7Tangent.Q3.state87 certs0 = (Leg7ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg7ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice41.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg7ProjectedModels.step 3).input (terminal 3 0)
      (slice41.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 6).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 6).chart v) (SectionLegWindow.sourceDirection 7 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg7ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg7ProjectedModels.before_checked 3) 87)
    (Leg7ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg7Tangent.Q3.state87 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10715082149635/1099511627776 : ℚ), (5965994767679/549755813888 : ℚ)⟩, ⟨(109957030519/68719476736 : ℚ), (6688040175299/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice41.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow7.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg7ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg7ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg7ScalarQuarter3
