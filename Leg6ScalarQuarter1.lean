/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg6ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg6ScalarQuarter1
open Set Leg6 Leg6ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(19444609342099745/1099511627776 : ℚ), (-338349851393002979/1099511627776 : ℚ), (260275814487973779/549755813888 : ℚ)], ![⟨(-90867095055/549755813888 : ℚ), (90867095093/549755813888 : ℚ)⟩, ⟨(-1310090291991/1099511627776 : ℚ), (1310090291907/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(17392402105890559/1099511627776 : ℚ), (-359361289906409101/1099511627776 : ℚ), (581974664301981731/1099511627776 : ℚ)], ![⟨(-186156001993/1099511627776 : ℚ), (46539000517/274877906944 : ℚ)⟩, ⟨(-666805372005/549755813888 : ℚ), (666805371963/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(15620292301081099/1099511627776 : ℚ), (-371166699381633947/1099511627776 : ℚ), (629360234252246063/1099511627776 : ℚ)], ![⟨(-48093284341/274877906944 : ℚ), (192373137439/1099511627776 : ℚ)⟩, ⟨(-1366242685231/1099511627776 : ℚ), (1366242685147/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(14128405170421279/1099511627776 : ℚ), (-96477179152965333/274877906944 : ℚ), (164311523403681503/274877906944 : ℚ)], ![⟨(-200838563649/1099511627776 : ℚ), (50209640931/274877906944 : ℚ)⟩, ⟨(-704985462795/549755813888 : ℚ), (704985462753/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(403693216909597/34359738368 : ℚ), (-403946645000036491/1099511627776 : ℚ), (331784691002680015/549755813888 : ℚ)], ![⟨(-105933006937/549755813888 : ℚ), (211866013949/1099511627776 : ℚ)⟩, ⟨(-366468863153/274877906944 : ℚ), (91617215783/68719476736 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(11991178209423291/1099511627776 : ℚ), (-212703917382865509/549755813888 : ℚ), (652338591863197615/1099511627776 : ℚ)], ![⟨(-112702810193/549755813888 : ℚ), (225405620461/1099511627776 : ℚ)⟩, ⟨(-383268542949/274877906944 : ℚ), (1533074171713/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(2837133360880983/274877906944 : ℚ), (-55042305316772373/137438953472 : ℚ), (317349385574735593/549755813888 : ℚ)], ![⟨(-120408609421/549755813888 : ℚ), (240817218917/1099511627776 : ℚ)⟩, ⟨(-1607829564149/1099511627776 : ℚ), (1607829564067/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(1373879264611749/137438953472 : ℚ), (-55653133300921667/137438953472 : ℚ), (313169927948269053/549755813888 : ℚ)], ![⟨(-128431280509/549755813888 : ℚ), (256862561093/1099511627776 : ℚ)⟩, ⟨(-420963291763/274877906944 : ℚ), (841926583485/549755813888 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(2729892426157031/274877906944 : ℚ), (-447451559436917385/1099511627776 : ℚ), (641058528138160885/1099511627776 : ℚ)], ![⟨(-136296002081/549755813888 : ℚ), (68148001059/274877906944 : ℚ)⟩, ⟨(-1755932632511/1099511627776 : ℚ), (1755932632429/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(11135808492241089/1099511627776 : ℚ), (-448218006627083313/1099511627776 : ℚ), (341878449599721553/549755813888 : ℚ)], ![⟨(-144330676379/549755813888 : ℚ), (2255166819/8589934592 : ℚ)⟩, ⟨(-1827319594417/1099511627776 : ℚ), (1827319594335/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(11642895432701737/1099511627776 : ℚ), (-448927657120915553/1099511627776 : ℚ), (747774968946190385/1099511627776 : ℚ)], ![⟨(-305157804343/1099511627776 : ℚ), (305157804417/1099511627776 : ℚ)⟩, ⟨(-949391304401/549755813888 : ℚ), (118673913045/68719476736 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(12446005166043861/1099511627776 : ℚ), (-27615242911711483/68719476736 : ℚ), (409253292649396541/549755813888 : ℚ)], ![⟨(-323025044715/1099511627776 : ℚ), (323025044789/1099511627776 : ℚ)⟩, ⟨(-1974734031015/1099511627776 : ℚ), (1974734030933/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(13552607577445557/1099511627776 : ℚ), (-382950867629982891/1099511627776 : ℚ), (880372366590615147/1099511627776 : ℚ)], ![⟨(-340284059299/1099511627776 : ℚ), (340284059373/1099511627776 : ℚ)⟩, ⟨(-511799613111/274877906944 : ℚ), (1023599226181/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(7486159634330659/549755813888 : ℚ), (-345352070991698285/1099511627776 : ℚ), (922489746392306097/1099511627776 : ℚ)], ![⟨(-177745594323/549755813888 : ℚ), (22218199295/68719476736 : ℚ)⟩, ⟨(-2110595030321/1099511627776 : ℚ), (2110595030239/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(16716215133708023/1099511627776 : ℚ), (-320824146533263331/1099511627776 : ℚ), (940665735922223647/1099511627776 : ℚ)], ![⟨(-367975682541/1099511627776 : ℚ), (45996960327/137438953472 : ℚ)⟩, ⟨(-270308691857/137438953472 : ℚ), (1081234767387/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(9397728000535237/549755813888 : ℚ), (-304962414215812569/1099511627776 : ℚ), (14126484487207017/17179869184 : ℚ)], ![⟨(-377706086683/1099511627776 : ℚ), (377706086759/1099511627776 : ℚ)⟩, ⟨(-2202884749481/1099511627776 : ℚ), (1101442374699/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(10609525434109561/549755813888 : ℚ), (-295214794430803621/1099511627776 : ℚ), (822428996086494499/1099511627776 : ℚ)], ![⟨(-385023571353/1099511627776 : ℚ), (192511785715/549755813888 : ℚ)⟩, ⟨(-2233331487161/1099511627776 : ℚ), (2233331487077/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(23990525744664117/1099511627776 : ℚ), (-290012578478272033/1099511627776 : ℚ), (184722299399278471/274877906944 : ℚ)], ![⟨(-390406301823/1099511627776 : ℚ), (97601575475/274877906944 : ℚ)⟩, ⟨(-2255802227189/1099511627776 : ℚ), (2255802227105/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(27103243485610809/1099511627776 : ℚ), (-72085696969696641/274877906944 : ℚ), (318237369645442505/549755813888 : ℚ)], ![⟨(-394323994277/1099511627776 : ℚ), (394323994355/1099511627776 : ℚ)⟩, ⟨(-2272229159041/1099511627776 : ℚ), (2272229158957/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(30534164020235759/1099511627776 : ℚ), (-72380491128828043/274877906944 : ℚ), (267153140749866943/549755813888 : ℚ)], ![⟨(-397172704457/1099511627776 : ℚ), (397172704535/1099511627776 : ℚ)⟩, ⟨(-2284235893125/1099511627776 : ℚ), (2284235893041/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(17118019889375249/549755813888 : ℚ), (-293076100831769067/1099511627776 : ℚ), (439148473296502501/1099511627776 : ℚ)], ![⟨(-399259486987/1099511627776 : ℚ), (49907435883/137438953472 : ℚ)⟩, ⟨(-1146541031839/549755813888 : ℚ), (1146541031797/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(9532131895433347/274877906944 : ℚ), (-18668236612173453/68719476736 : ℚ), (350971770460794783/1099511627776 : ℚ)], ![⟨(-400811277523/1099511627776 : ℚ), (400811277601/1099511627776 : ℚ)⟩, ⟨(-574925338227/274877906944 : ℚ), (287462669103/137438953472 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(657649755719943/17179869184 : ℚ), (-306235565648835941/1099511627776 : ℚ), (269462176899900659/1099511627776 : ℚ)], ![⟨(-100498631917/274877906944 : ℚ), (200997263873/549755813888 : ℚ)⟩, ⟨(-1152390822757/549755813888 : ℚ), (1152390822715/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(45949807585077057/1099511627776 : ℚ), (-315860195975188789/1099511627776 : ℚ), (12131782710301335/68719476736 : ℚ)], ![⟨(-402935559905/1099511627776 : ℚ), (402935559983/1099511627776 : ℚ)⟩, ⟨(-577212315343/274877906944 : ℚ), (288606157661/137438953472 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(49493770631153471/1099511627776 : ℚ), (-82057514104926093/274877906944 : ℚ), (124255270711348751/1099511627776 : ℚ)], ![⟨(-50479486751/137438953472 : ℚ), (201917947043/549755813888 : ℚ)⟩, ⟨(-289095970261/137438953472 : ℚ), (578191940501/274877906944 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(52473026482741665/1099511627776 : ℚ), (-172446678049985655/549755813888 : ℚ), (59108278816331035/1099511627776 : ℚ)], ![⟨(-202372575893/549755813888 : ℚ), (50593143983/137438953472 : ℚ)⟩, ⟨(-1158376347013/549755813888 : ℚ), (1158376346971/549755813888 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(27316967507368335/549755813888 : ℚ), (-368787897970118597/1099511627776 : ℚ), (-1154181660723647/549755813888 : ℚ)], ![⟨(-405717306179/1099511627776 : ℚ), (405717306257/1099511627776 : ℚ)⟩, ⟨(-2321043001025/1099511627776 : ℚ), (2321043000941/1099511627776 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(55758708392444215/1099511627776 : ℚ), (-404789631510342519/1099511627776 : ℚ), (-30620530146818171/549755813888 : ℚ)], ![⟨(-406827511119/1099511627776 : ℚ), (406827511197/1099511627776 : ℚ)⟩, ⟨(-2325948835167/1099511627776 : ℚ), (581487208771/274877906944 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(3481926639813197/68719476736 : ℚ), (-460172323917513257/1099511627776 : ℚ), (-59668967776295217/549755813888 : ℚ)], ![⟨(-408162234965/1099511627776 : ℚ), (408162235043/1099511627776 : ℚ)⟩, ⟨(-291489503639/137438953472 : ℚ), (2331916029029/1099511627776 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(54470011295050305/1099511627776 : ℚ), (-545020392437408081/1099511627776 : ℚ), (-89414229131439403/549755813888 : ℚ)], ![⟨(-409869488663/1099511627776 : ℚ), (409869488741/1099511627776 : ℚ)⟩, ⟨(-1169795617911/549755813888 : ℚ), (2339591235739/1099511627776 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(26071221027536133/549755813888 : ℚ), (-616876087939101785/1099511627776 : ℚ), (-60694703333253275/274877906944 : ℚ)], ![⟨(-412142612523/1099511627776 : ℚ), (412142612601/1099511627776 : ℚ)⟩, ⟨(-2349862979657/1099511627776 : ℚ), (1174931489787/549755813888 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(48940771998824507/1099511627776 : ℚ), (-155164163448724531/274877906944 : ℚ), (-157745219414758293/549755813888 : ℚ)], ![⟨(-103812594187/274877906944 : ℚ), (415250376827/1099511627776 : ℚ)⟩, ⟨(-590989715377/274877906944 : ℚ), (1181979430713/549755813888 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(45141296188430677/1099511627776 : ℚ), (-322280967438727015/549755813888 : ℚ), (-179816236659597723/549755813888 : ℚ)], ![⟨(-419532132391/1099511627776 : ℚ), (209766066235/549755813888 : ℚ)⟩, ⟨(-2383449155073/1099511627776 : ℚ), (2383449154991/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(641158513881573/17179869184 : ℚ), (-170019793690863237/274877906944 : ℚ), (-48927651608437497/137438953472 : ℚ)], ![⟨(-425431436665/1099511627776 : ℚ), (53178929593/137438953472 : ℚ)⟩, ⟨(-150650309053/68719476736 : ℚ), (1205202472383/549755813888 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(18441001480759915/549755813888 : ℚ), (-180285354467535873/274877906944 : ℚ), (-430457853582084217/1099511627776 : ℚ)], ![⟨(-433559889945/1099511627776 : ℚ), (433559890023/1099511627776 : ℚ)⟩, ⟨(-1223841564791/549755813888 : ℚ), (611920782375/274877906944 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(16447852433225693/549755813888 : ℚ), (-763657182713215323/1099511627776 : ℚ), (-239120303928787679/549755813888 : ℚ)], ![⟨(-444757529063/1099511627776 : ℚ), (444757529141/1099511627776 : ℚ)⟩, ⟨(-2499204106915/1099511627776 : ℚ), (2499204106833/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(3653360922422665/137438953472 : ℚ), (-402637405572526243/549755813888 : ℚ), (-267973996801297425/549755813888 : ℚ)], ![⟨(-460134013295/1099511627776 : ℚ), (460134013373/1099511627776 : ℚ)⟩, ⟨(-2570139154649/1099511627776 : ℚ), (321267394321/137438953472 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(25972888832909353/1099511627776 : ℚ), (-422589728532782469/549755813888 : ℚ), (-604335173298888755/1099511627776 : ℚ)], ![⟨(-120261778627/274877906944 : ℚ), (120261778647/274877906944 : ℚ)⟩, ⟨(-666700722561/274877906944 : ℚ), (2666802890163/1099511627776 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(11593978090435691/549755813888 : ℚ), (-883894338034327027/1099511627776 : ℚ), (-341821487688009543/549755813888 : ℚ)], ![⟨(-508945708973/1099511627776 : ℚ), (254472854527/549755813888 : ℚ)⟩, ⟨(-1397955287587/549755813888 : ℚ), (2795910575093/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(22900058361544389/1099511627776 : ℚ), (-444160217633746111/549755813888 : ℚ), (-346712263720480747/549755813888 : ℚ)], ![⟨(-255652585045/549755813888 : ℚ), (127826292543/274877906944 : ℚ)⟩, ⟨(-2806874883289/1099511627776 : ℚ), (2806874883209/1099511627776 : ℚ)⟩]⟩
def certs39 : List QuadraticTangentStepCertificate := []
def slices39 : List ScalarTangentTrace.Slice := []
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := rfl
theorem integration_checked39 : QuadraticTangentTrace.check Leg6Tangent.Q1.state189 certs39 = true := rfl
def certs38 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step188 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step188 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step188 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg6Tangent.Q1.state188 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step188_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step187 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step187 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step187 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg6Tangent.Q1.state187 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step187_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step186 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step186 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step186 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg6Tangent.Q1.state186 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step186_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step185 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step185 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step185 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg6Tangent.Q1.state185 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step185_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step184 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step184 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step184 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg6Tangent.Q1.state184 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step184_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step183 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step183 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step183 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg6Tangent.Q1.state183 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step183_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step182 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step182 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step182 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg6Tangent.Q1.state182 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step182_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step181 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step181 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step181 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg6Tangent.Q1.state181 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step181_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step180 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step180 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step180 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg6Tangent.Q1.state180 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step180_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step179 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step179 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step179 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg6Tangent.Q1.state179 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step179_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step178 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step178 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step178 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg6Tangent.Q1.state178 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step178_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step177 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step177 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step177 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg6Tangent.Q1.state177 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step177_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step176 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step176 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step176 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg6Tangent.Q1.state176 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step176_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step175 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step175 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step175 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg6Tangent.Q1.state175 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step175_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step174 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step174 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step174 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg6Tangent.Q1.state174 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step174_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step173 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step173 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step173 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg6Tangent.Q1.state173 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step173_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step172 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step172 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step172 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg6Tangent.Q1.state172 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step172_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step171 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step171 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step171 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg6Tangent.Q1.state171 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step171_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step170 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step170 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step170 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg6Tangent.Q1.state170 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step170_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step169 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step169 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step169 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg6Tangent.Q1.state169 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step169_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step168 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step168 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step168 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg6Tangent.Q1.state168 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step168_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step167 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step167 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step167 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg6Tangent.Q1.state167 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step167_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step166 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step166 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step166 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg6Tangent.Q1.state166 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step166_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step165 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step165 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step165 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg6Tangent.Q1.state165 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step165_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step164 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step164 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step164 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg6Tangent.Q1.state164 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step164_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step163 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step163 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step163 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg6Tangent.Q1.state163 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step163_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step162 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step162 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step162 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg6Tangent.Q1.state162 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step162_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step161 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step161 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step161 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg6Tangent.Q1.state161 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step161_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step160 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step160 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step160 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg6Tangent.Q1.state160 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step160_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step159 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step159 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step159 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg6Tangent.Q1.state159 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step159_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step158 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step158 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step158 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg6Tangent.Q1.state158 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step158_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step157 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step157 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step157 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg6Tangent.Q1.state157 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step157_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step156 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step156 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step156 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg6Tangent.Q1.state156 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step156_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step155 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step155 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step155 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg6Tangent.Q1.state155 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step155_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step154 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step154 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step154 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg6Tangent.Q1.state154 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step154_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step153 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step153 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step153 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg6Tangent.Q1.state153 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step153_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step152 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step152 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step152 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg6Tangent.Q1.state152 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step152_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step151 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step151 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step151 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg6Tangent.Q1.state151 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step151_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg6Tangent.Q1.step150 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q1.step150 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q1.step150 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg6Tangent.Q1.state150 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q1.step150_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg6Tangent.Q1.state150.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg6Tangent.Q1.state150 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg6Tangent.Q1.state150.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg6ProjectedModels.before 1).take 150
theorem split_before : earlyTrace ++ certs0 = Leg6ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg6ProjectedModels.initial 1) earlyTrace = Leg6Tangent.Q1.state150 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg6Tangent.Q1.state150 certs0 = (Leg6ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg6ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice39.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg6ProjectedModels.step 1).input (terminal 1 0)
      (slice39.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 5).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 5).chart v) (SectionLegWindow.sourceDirection 6 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg6ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg6ProjectedModels.before_checked 1) 150)
    (Leg6ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg6Tangent.Q1.state150 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-1276181097533/68719476736 : ℚ), (-9308046532253/549755813888 : ℚ)⟩, ⟨(-5853919261093/549755813888 : ℚ), (-6502986528645/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice39.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow6.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg6ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg6ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg6ScalarQuarter1
