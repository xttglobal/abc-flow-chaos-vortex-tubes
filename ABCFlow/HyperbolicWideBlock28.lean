/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock27
import ABCFlow.HyperbolicHalf.Step112
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state110 : Doubleton 2 := {HyperbolicHalf.state110 with
  parameters := wideParameters
  remainderBox := ![⟨(-77136014132369 : ℚ) / 1152921504606846976, (77136014132369 : ℚ) / 1152921504606846976⟩, ⟨(-30723471878917 : ℚ) / 576460752303423488, (30723471878917 : ℚ) / 576460752303423488⟩, ⟨(-2231858703931 : ℚ) / 288230376151711744, (2231858703931 : ℚ) / 288230376151711744⟩]}
def step109 : DoubletonEndpoint 2 := {HyperbolicHalf.step109 with
  input := state109
  output := state110}
theorem step109_valid : step109.Valid := by
  refine ⟨HyperbolicHalf.step109_accepted.2.1.1,?_,
    HyperbolicHalf.step109_accepted.2.1.2.2.1,
    HyperbolicHalf.step109_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step109_accepted : step109.Accepted :=
  ⟨HyperbolicHalf.step109_accepted.1,step109_valid,HyperbolicHalf.step109_accepted.2.2⟩
def tangent109 : DoubletonTangent 2 where
  step := step109
  inputBox := ![⟨(12368065795050771 : ℚ) / 4503599627370496, (517389846327727655 : ℚ) / 144115188075855872⟩, ⟨(64071555025724927 : ℚ) / 72057594037927936, (1759383253844714571 : ℚ) / 1152921504606846976⟩, ⟨(-115249555162071399 : ℚ) / 1152921504606846976, (12332709006076117 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(395241530038668235 : ℚ) / 144115188075855872, (4164094892766771751 : ℚ) / 1152921504606846976⟩, ⟨(278270005055967475 : ℚ) / 288230376151711744, (1914772994191380489 : ℚ) / 1152921504606846976⟩, ⟨(-6565137375570847 : ℚ) / 72057594037927936, (2982282761008051 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer109
  offsetRadius := (51986133019733 : ℚ) / 36028797018963968
  inputRadius := (5844085677291435071 : ℚ) / 1152921504606846976
theorem tangent109_valid : tangent109.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer109_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube109 : JetChecker.Box := ![⟨(-2762554589283988530123279 : ℚ) / 1208925819614629174706176, (-1373182211822218996313017 : ℚ) / 604462909807314587353088⟩, ⟨(400400523921845068185527 : ℚ) / 302231454903657293676544, (810997248176454497807847 : ℚ) / 604462909807314587353088⟩, ⟨(7149340099641811969448731 : ℚ) / 1208925819614629174706176, (7180862888063263342677673 : ℚ) / 1208925819614629174706176⟩]
def sin109 : Fin 3 → ScaledInterval := ![⟨-14189806564289542782, -13844875894311646563⟩, ⟨17612484579446127998, 18243681434310600215⟩, ⟨-6690686682719654192, -6178807714689384231⟩]
def cos109 : Fin 3 → ScaledInterval := ![⟨-12111242377833244302, -11870521905310035093⟩, ⟨4066153870817740294, 4615321012468991136⟩, ⟨17198838625625950146, 17373899682931445082⟩]
def winding109 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect109 : Fin 3 → Bool := ![true, false, false]
def field109 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin109 i).toRational 18446744073709551616)
  (fun i => (cos109 i).toRational 18446744073709551616)
theorem sin109_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube109 i) (winding109 i) (reflect109 i)).Included
      ((sin109 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube109 i) (winding109 i)
    (reflect109 i) (sin109 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos109_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube109 i) (winding109 i) (reflect109 i)).Included
      ((cos109 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube109 i) (winding109 i)
    (reflect109 i) (cos109 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed109 {ξ : Fin 2 → ℝ} {x : Space} (hx : state109.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step109.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step109 step109_accepted
    tangent109_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube109 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin109_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding109 i) (reflect109 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos109_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding109 i) (reflect109 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field109 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field109).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state111 : Doubleton 2 := {HyperbolicHalf.state111 with
  parameters := wideParameters
  remainderBox := ![⟨(-79571442950175 : ℚ) / 1152921504606846976, (79571442950175 : ℚ) / 1152921504606846976⟩, ⟨(-66784051578961 : ℚ) / 1152921504606846976, (66784051578961 : ℚ) / 1152921504606846976⟩, ⟨(-8202855252439 : ℚ) / 1152921504606846976, (8202855252439 : ℚ) / 1152921504606846976⟩]}
def step110 : DoubletonEndpoint 2 := {HyperbolicHalf.step110 with
  input := state110
  output := state111}
theorem step110_valid : step110.Valid := by
  refine ⟨HyperbolicHalf.step110_accepted.2.1.1,?_,
    HyperbolicHalf.step110_accepted.2.1.2.2.1,
    HyperbolicHalf.step110_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step110_accepted : step110.Accepted :=
  ⟨HyperbolicHalf.step110_accepted.1,step110_valid,HyperbolicHalf.step110_accepted.2.2⟩
def tangent110 : DoubletonTangent 2 where
  step := step110
  inputBox := ![⟨(395241530038668235 : ℚ) / 144115188075855872, (4164094892766771751 : ℚ) / 1152921504606846976⟩, ⟨(278270005055967475 : ℚ) / 288230376151711744, (1914772994191380489 : ℚ) / 1152921504606846976⟩, ⟨(-6565137375570847 : ℚ) / 72057594037927936, (2982282761008051 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3154543012628687641 : ℚ) / 1152921504606846976, (4188569441314946075 : ℚ) / 1152921504606846976⟩, ⟨(1204866453910889183 : ℚ) / 1152921504606846976, (1038159124967895341 : ℚ) / 576460752303423488⟩, ⟨(-95981777780538133 : ℚ) / 1152921504606846976, (11606395099956957 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer110
  offsetRadius := (1700193904528467 : ℚ) / 1152921504606846976
  inputRadius := (5984649508282299915 : ℚ) / 1152921504606846976
theorem tangent110_valid : tangent110.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer110_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube110 : JetChecker.Box := ![⟨(-2770593021608004370912913 : ℚ) / 1208925819614629174706176, (-1377444522448745392392443 : ℚ) / 604462909807314587353088⟩, ⟨(807460901855598119081707 : ℚ) / 604462909807314587353088, (409079565088916015312001 : ℚ) / 302231454903657293676544⟩, ⟨(7173597486873421542182827 : ℚ) / 1208925819614629174706176, (7205045136761501458762893 : ℚ) / 1208925819614629174706176⟩]
def sin110 : Fin 3 → ScaledInterval := ![⟨-14101380417694093735, -13768399780256546880⟩, ⟨17642020159799201370, 18310927147843317805⟩, ⟨-6340794659612635984, -5833532479641853031⟩]
def cos110 : Fin 3 → ScaledInterval := ![⟨-12202241871839572871, -11971036778496354014⟩, ⟨3843561944476639100, 4427378663799843769⟩, ⟨17329589629259609014, 17494037126414306146⟩]
def winding110 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect110 : Fin 3 → Bool := ![true, false, false]
def field110 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin110 i).toRational 18446744073709551616)
  (fun i => (cos110 i).toRational 18446744073709551616)
theorem sin110_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube110 i) (winding110 i) (reflect110 i)).Included
      ((sin110 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube110 i) (winding110 i)
    (reflect110 i) (sin110 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos110_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube110 i) (winding110 i) (reflect110 i)).Included
      ((cos110 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube110 i) (winding110 i)
    (reflect110 i) (cos110 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed110 {ξ : Fin 2 → ℝ} {x : Space} (hx : state110.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step110.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step110 step110_accepted
    tangent110_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube110 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin110_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding110 i) (reflect110 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos110_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding110 i) (reflect110 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field110 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field110).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state112 : Doubleton 2 := {HyperbolicHalf.state112 with
  parameters := wideParameters
  remainderBox := ![⟨(-1284688268057 : ℚ) / 18014398509481984, (1284688268057 : ℚ) / 18014398509481984⟩, ⟨(-72324677907981 : ℚ) / 1152921504606846976, (72324677907981 : ℚ) / 1152921504606846976⟩, ⟨(-1890915786479 : ℚ) / 288230376151711744, (1890915786479 : ℚ) / 288230376151711744⟩]}
def step111 : DoubletonEndpoint 2 := {HyperbolicHalf.step111 with
  input := state111
  output := state112}
theorem step111_valid : step111.Valid := by
  refine ⟨HyperbolicHalf.step111_accepted.2.1.1,?_,
    HyperbolicHalf.step111_accepted.2.1.2.2.1,
    HyperbolicHalf.step111_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step111_accepted : step111.Accepted :=
  ⟨HyperbolicHalf.step111_accepted.1,step111_valid,HyperbolicHalf.step111_accepted.2.2⟩
def tangent111 : DoubletonTangent 2 where
  step := step111
  inputBox := ![⟨(3154543012628687641 : ℚ) / 1152921504606846976, (4188569441314946075 : ℚ) / 1152921504606846976⟩, ⟨(1204866453910889183 : ℚ) / 1152921504606846976, (1038159124967895341 : ℚ) / 576460752303423488⟩, ⟨(-95981777780538133 : ℚ) / 1152921504606846976, (11606395099956957 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(392907282076799613 : ℚ) / 144115188075855872, (526492596563636049 : ℚ) / 144115188075855872⟩, ⟨(1300859642264292857 : ℚ) / 1152921504606846976, (2244743404349387601 : ℚ) / 1152921504606846976⟩, ⟨(-87959848057112545 : ℚ) / 1152921504606846976, (11360793697033417 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer111
  offsetRadius := (868904064811425 : ℚ) / 576460752303423488
  inputRadius := (6129962117900660459 : ℚ) / 1152921504606846976
theorem tangent111_valid : tangent111.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer111_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube111 : JetChecker.Box := ![⟨(-1389053027415392495595469 : ℚ) / 604462909807314587353088, (-2762826952280358172316335 : ℚ) / 1208925819614629174706176⟩, ⟨(1629090796261583001914857 : ℚ) / 1208925819614629174706176, (1651443167049548495610025 : ℚ) / 1208925819614629174706176⟩, ⟨(7197656594276164507069615 : ℚ) / 1208925819614629174706176, (7229068606001784573568301 : ℚ) / 1208925819614629174706176⟩]
def sin111 : Fin 3 → ScaledInterval := ![⟨-14018654110484474364, -13696113355134016761⟩, ⟨17672076135867093345, 18378309055096787017⟩, ⟨-5991484414184736491, -5487963721702779388⟩]
def cos111 : Fin 3 → ScaledInterval := ![⟨-12286896589911887052, -12064012596261299308⟩, ⟨3608155272704159633, 4226566787478304665⟩, ⟨17452309872278397451, 17606526584978101777⟩]
def winding111 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect111 : Fin 3 → Bool := ![true, false, false]
def field111 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin111 i).toRational 18446744073709551616)
  (fun i => (cos111 i).toRational 18446744073709551616)
theorem sin111_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube111 i) (winding111 i) (reflect111 i)).Included
      ((sin111 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube111 i) (winding111 i)
    (reflect111 i) (sin111 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos111_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube111 i) (winding111 i) (reflect111 i)).Included
      ((cos111 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube111 i) (winding111 i)
    (reflect111 i) (cos111 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed111 {ξ : Fin 2 → ℝ} {x : Space} (hx : state111.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step111.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step111 step111_accepted
    tangent111_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube111 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin111_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding111 i) (reflect111 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos111_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding111 i) (reflect111 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field111 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field111).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state113 : Doubleton 2 := {HyperbolicHalf.state113 with
  parameters := wideParameters
  remainderBox := ![⟨(-85101543399831 : ℚ) / 1152921504606846976, (85101543399831 : ℚ) / 1152921504606846976⟩, ⟨(-78097506611431 : ℚ) / 1152921504606846976, (78097506611431 : ℚ) / 1152921504606846976⟩, ⟨(-7001041943087 : ℚ) / 1152921504606846976, (7001041943087 : ℚ) / 1152921504606846976⟩]}
def step112 : DoubletonEndpoint 2 := {HyperbolicHalf.step112 with
  input := state112
  output := state113}
theorem step112_valid : step112.Valid := by
  refine ⟨HyperbolicHalf.step112_accepted.2.1.1,?_,
    HyperbolicHalf.step112_accepted.2.1.2.2.1,
    HyperbolicHalf.step112_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step112_accepted : step112.Accepted :=
  ⟨HyperbolicHalf.step112_accepted.1,step112_valid,HyperbolicHalf.step112_accepted.2.2⟩
def tangent112 : DoubletonTangent 2 where
  step := step112
  inputBox := ![⟨(392907282076799613 : ℚ) / 144115188075855872, (526492596563636049 : ℚ) / 144115188075855872⟩, ⟨(1300859642264292857 : ℚ) / 1152921504606846976, (2244743404349387601 : ℚ) / 1152921504606846976⟩, ⟨(-87959848057112545 : ℚ) / 1152921504606846976, (11360793697033417 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1563573039521576421 : ℚ) / 576460752303423488, (4233536135380046391 : ℚ) / 1152921504606846976⟩, ⟨(700714256649081975 : ℚ) / 576460752303423488, (2420792537330609899 : ℚ) / 1152921504606846976⟩, ⟨(-20216636150063247 : ℚ) / 288230376151711744, (349629580387175 : ℚ) / 36028797018963968⟩]
  transfer := HyperbolicHalf.transfer112
  offsetRadius := (888242088101271 : ℚ) / 576460752303423488
  inputRadius := (6280569634162567081 : ℚ) / 1152921504606846976
theorem tangent112_valid : tangent112.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer112_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube112 : JetChecker.Box := ![⟨(-2785143162819980951446501 : ℚ) / 1208925819614629174706176, (-346278914311156569958893 : ℚ) / 151115727451828646838272⟩, ⟨(1644056560824825377644923 : ℚ) / 1208925819614629174706176, (1667319598995572897466373 : ℚ) / 1208925819614629174706176⟩, ⟨(902693395234655132839129 : ℚ) / 151115727451828646838272, (7252957737070140556215855 : ℚ) / 1208925819614629174706176⟩]
def sin112 : Fin 3 → ScaledInterval := ![⟨-13941175017388448254, -13627680718595925976⟩, ⟨17701992225293258600, 18445268846567475021⟩, ⟨-5642497503129453845, -5141949095727048894⟩]
def cos112 : Fin 3 → ScaledInterval := ![⟨-12365841794620413869, -12150191505586847235⟩, ⟨3360587684648074265, 4013623314548022717⟩, ⟨17567267678100989398, 17711557072837564139⟩]
def winding112 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect112 : Fin 3 → Bool := ![true, false, false]
def field112 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin112 i).toRational 18446744073709551616)
  (fun i => (cos112 i).toRational 18446744073709551616)
theorem sin112_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube112 i) (winding112 i) (reflect112 i)).Included
      ((sin112 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube112 i) (winding112 i)
    (reflect112 i) (sin112 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos112_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube112 i) (winding112 i) (reflect112 i)).Included
      ((cos112 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube112 i) (winding112 i)
    (reflect112 i) (cos112 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed112 {ξ : Fin 2 → ℝ} {x : Space} (hx : state112.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step112.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step112 step112_accepted
    tangent112_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube112 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin112_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding112 i) (reflect112 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos112_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding112 i) (reflect112 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field112 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field112).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
