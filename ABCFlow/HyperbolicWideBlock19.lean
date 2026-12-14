/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock18
import ABCFlow.HyperbolicHalf.Step76
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state74 : Doubleton 2 := {HyperbolicHalf.state74 with
  parameters := wideParameters
  remainderBox := ![⟨(-38042226958551 : ℚ) / 1152921504606846976, (38042226958551 : ℚ) / 1152921504606846976⟩, ⟨(-379098425573 : ℚ) / 72057594037927936, (379098425573 : ℚ) / 72057594037927936⟩, ⟨(-5415709377693 : ℚ) / 1152921504606846976, (5415709377693 : ℚ) / 1152921504606846976⟩]}
def step73 : DoubletonEndpoint 2 := {HyperbolicHalf.step73 with
  input := state73
  output := state74}
theorem step73_valid : step73.Valid := by
  refine ⟨HyperbolicHalf.step73_accepted.2.1.1,?_,
    HyperbolicHalf.step73_accepted.2.1.2.2.1,
    HyperbolicHalf.step73_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step73_accepted : step73.Accepted :=
  ⟨HyperbolicHalf.step73_accepted.1,step73_valid,HyperbolicHalf.step73_accepted.2.2⟩
def tangent73 : DoubletonTangent 2 where
  step := step73
  inputBox := ![⟨(3026156600996510655 : ℚ) / 576460752303423488, (6544534004203225769 : ℚ) / 1152921504606846976⟩, ⟨(477841369201822393 : ℚ) / 1152921504606846976, (551304463508676399 : ℚ) / 1152921504606846976⟩, ⟨(-75891223791506607 : ℚ) / 1152921504606846976, (-1610956013017489 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1480958550382400867 : ℚ) / 288230376151711744, (6410743241618909289 : ℚ) / 1152921504606846976⟩, ⟨(476438872058037859 : ℚ) / 1152921504606846976, (34695538341640227 : ℚ) / 72057594037927936⟩, ⟨(-40769098575633647 : ℚ) / 576460752303423488, (-5620961522664251 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer73
  offsetRadius := (3030481108907957 : ℚ) / 1152921504606846976
  inputRadius := (9872341596927251001 : ℚ) / 1152921504606846976
theorem tangent73_valid : tangent73.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer73_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube73 : JetChecker.Box := ![⟨(-1225271588326823505973769 : ℚ) / 1208925819614629174706176, (-137917016695861445325537 : ℚ) / 151115727451828646838272⟩, ⟨(304018967240888748578419 : ℚ) / 151115727451828646838272, (2533299072177523567271763 : ℚ) / 1208925819614629174706176⟩, ⟨(5246402067012743834890261 : ℚ) / 1208925819614629174706176, (5372032701142085339578113 : ℚ) / 1208925819614629174706176⟩]
def sin73 : Fin 3 → ScaledInterval := ![⟨-16521502884185451164, -13728052166522733498⟩, ⟨15047784832293020515, 17599003033391949058⟩, ⟨-19293546476881981813, -15671589343773427285⟩]
def cos73 : Fin 3 → ScaledInterval := ![⟨9477975899218867795, 11560917496558288017⟩, ⟨-9573227296515152819, -7542147637417455791⟩, ⟨-7343532933065212737, -4270995531459488609⟩]
def winding73 : Fin 3 → ℤ := ![0, 0, 0]
def reflect73 : Fin 3 → Bool := ![false, true, true]
def field73 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin73 i).toRational 18446744073709551616)
  (fun i => (cos73 i).toRational 18446744073709551616)
theorem sin73_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube73 i) (winding73 i) (reflect73 i)).Included
      ((sin73 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube73 i) (winding73 i)
    (reflect73 i) (sin73 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos73_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube73 i) (winding73 i) (reflect73 i)).Included
      ((cos73 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube73 i) (winding73 i)
    (reflect73 i) (cos73 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed73 {ξ : Fin 2 → ℝ} {x : Space} (hx : state73.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step73.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step73 step73_accepted
    tangent73_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube73 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin73_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding73 i) (reflect73 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos73_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding73 i) (reflect73 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field73 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field73).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state75 : Doubleton 2 := {HyperbolicHalf.state75 with
  parameters := wideParameters
  remainderBox := ![⟨(-37427646899007 : ℚ) / 1152921504606846976, (37427646899007 : ℚ) / 1152921504606846976⟩, ⟨(-6432059840543 : ℚ) / 1152921504606846976, (6432059840543 : ℚ) / 1152921504606846976⟩, ⟨(-1500020528901 : ℚ) / 288230376151711744, (1500020528901 : ℚ) / 288230376151711744⟩]}
def step74 : DoubletonEndpoint 2 := {HyperbolicHalf.step74 with
  input := state74
  output := state75}
theorem step74_valid : step74.Valid := by
  refine ⟨HyperbolicHalf.step74_accepted.2.1.1,?_,
    HyperbolicHalf.step74_accepted.2.1.2.2.1,
    HyperbolicHalf.step74_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step74_accepted : step74.Accepted :=
  ⟨HyperbolicHalf.step74_accepted.1,step74_valid,HyperbolicHalf.step74_accepted.2.2⟩
def tangent74 : DoubletonTangent 2 where
  step := step74
  inputBox := ![⟨(1480958550382400867 : ℚ) / 288230376151711744, (6410743241618909289 : ℚ) / 1152921504606846976⟩, ⟨(476438872058037859 : ℚ) / 1152921504606846976, (34695538341640227 : ℚ) / 72057594037927936⟩, ⟨(-40769098575633647 : ℚ) / 576460752303423488, (-5620961522664251 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5767987484327507875 : ℚ) / 1152921504606846976, (6247122180103537239 : ℚ) / 1152921504606846976⟩, ⟨(473337454082505409 : ℚ) / 1152921504606846976, (139201236352542487 : ℚ) / 288230376151711744⟩, ⟨(-87411347967888203 : ℚ) / 1152921504606846976, (-9509388475008235 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer74
  offsetRadius := (1476790805966987 : ℚ) / 576460752303423488
  inputRadius := (9628568814309570503 : ℚ) / 1152921504606846976
theorem tangent74_valid : tangent74.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer74_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube74 : JetChecker.Box := ![⟨(-1329277561054936899415313 : ℚ) / 1208925819614629174706176, (-302480491988257952818481 : ℚ) / 302231454903657293676544⟩, ⟨(2349214984170797883092509 : ℚ) / 1208925819614629174706176, (1223803859961667857834193 : ℚ) / 604462909807314587353088⟩, ⟨(2678150042389362568474285 : ℚ) / 604462909807314587353088, (5478915386348520731031787 : ℚ) / 1208925819614629174706176⟩]
def sin74 : Fin 3 → ScaledInterval := ![⟨-17444609213046804981, -14522127131297583953⟩, ⟨15568037527388532354, 18193681556723228704⟩, ⟨-19842662906478689943, -16024274792256000791⟩]
def cos74 : Fin 3 → ScaledInterval := ![⟨8021860541983099609, 10306889540675729811⟩, ⟨-8476594229020854700, -6322830500425845718⟩, ⟨-5882924774642789161, -2554773515222199781⟩]
def winding74 : Fin 3 → ℤ := ![0, 0, 0]
def reflect74 : Fin 3 → Bool := ![false, true, true]
def field74 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin74 i).toRational 18446744073709551616)
  (fun i => (cos74 i).toRational 18446744073709551616)
theorem sin74_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube74 i) (winding74 i) (reflect74 i)).Included
      ((sin74 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube74 i) (winding74 i)
    (reflect74 i) (sin74 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos74_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube74 i) (winding74 i) (reflect74 i)).Included
      ((cos74 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube74 i) (winding74 i)
    (reflect74 i) (cos74 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed74 {ξ : Fin 2 → ℝ} {x : Space} (hx : state74.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step74.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step74 step74_accepted
    tangent74_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube74 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin74_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding74 i) (reflect74 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos74_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding74 i) (reflect74 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field74 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field74).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state76 : Doubleton 2 := {HyperbolicHalf.state76 with
  parameters := wideParameters
  remainderBox := ![⟨(-36653991714581 : ℚ) / 1152921504606846976, (36653991714581 : ℚ) / 1152921504606846976⟩, ⟨(-6754506165051 : ℚ) / 1152921504606846976, (6754506165051 : ℚ) / 1152921504606846976⟩, ⟨(-3294384778205 : ℚ) / 576460752303423488, (3294384778205 : ℚ) / 576460752303423488⟩]}
def step75 : DoubletonEndpoint 2 := {HyperbolicHalf.step75 with
  input := state75
  output := state76}
theorem step75_valid : step75.Valid := by
  refine ⟨HyperbolicHalf.step75_accepted.2.1.1,?_,
    HyperbolicHalf.step75_accepted.2.1.2.2.1,
    HyperbolicHalf.step75_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step75_accepted : step75.Accepted :=
  ⟨HyperbolicHalf.step75_accepted.1,step75_valid,HyperbolicHalf.step75_accepted.2.2⟩
def tangent75 : DoubletonTangent 2 where
  step := step75
  inputBox := ![⟨(5767987484327507875 : ℚ) / 1152921504606846976, (6247122180103537239 : ℚ) / 1152921504606846976⟩, ⟨(473337454082505409 : ℚ) / 1152921504606846976, (139201236352542487 : ℚ) / 288230376151711744⟩, ⟨(-87411347967888203 : ℚ) / 1152921504606846976, (-9509388475008235 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2795372522871804477 : ℚ) / 576460752303423488, (1515017194627696133 : ℚ) / 288230376151711744⟩, ⟨(468499406956769815 : ℚ) / 1152921504606846976, (556174233977886193 : ℚ) / 1152921504606846976⟩, ⟨(-93291289770402059 : ℚ) / 1152921504606846976, (-3861985372094231 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer75
  offsetRadius := (2860808850004343 : ℚ) / 1152921504606846976
  inputRadius := (4666533819867168745 : ℚ) / 576460752303423488
theorem tangent75_valid : tangent75.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer75_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube75 : JetChecker.Box := ![⟨(-178714297174892749424051 : ℚ) / 151115727451828646838272, (-1313687691603339707575765 : ℚ) / 1208925819614629174706176⟩, ⟨(2269859686903381618129891 : ℚ) / 1208925819614629174706176, (295604114990363137604359 : ℚ) / 151115727451828646838272⟩, ⟨(5463010578717991451494895 : ℚ) / 1208925819614629174706176, (5581921571342796801245375 : ℚ) / 1208925819614629174706176⟩]
def sin75 : Fin 3 → ScaledInterval := ![⟨-18220020982590218193, -15181153148456989939⟩, ⟨15999947327717615534, 18679497129615614343⟩, ⟨-20231504521550182150, -16234333553381210839⟩]
def cos75 : Fin 3 → ScaledInterval := ![⟨6549245925437552056, 9018638606574392101⟩, ⟨-7379139919673514416, -5125521894254779941⟩, ⟨-4430277894899296284, -869023025424710288⟩]
def winding75 : Fin 3 → ℤ := ![0, 0, 0]
def reflect75 : Fin 3 → Bool := ![false, true, true]
def field75 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin75 i).toRational 18446744073709551616)
  (fun i => (cos75 i).toRational 18446744073709551616)
theorem sin75_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube75 i) (winding75 i) (reflect75 i)).Included
      ((sin75 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube75 i) (winding75 i)
    (reflect75 i) (sin75 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos75_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube75 i) (winding75 i) (reflect75 i)).Included
      ((cos75 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube75 i) (winding75 i)
    (reflect75 i) (cos75 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed75 {ξ : Fin 2 → ℝ} {x : Space} (hx : state75.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step75.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step75 step75_accepted
    tangent75_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube75 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin75_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding75 i) (reflect75 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos75_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding75 i) (reflect75 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field75 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field75).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state77 : Doubleton 2 := {HyperbolicHalf.state77 with
  parameters := wideParameters
  remainderBox := ![⟨(-35762719595587 : ℚ) / 1152921504606846976, (35762719595587 : ℚ) / 1152921504606846976⟩, ⟨(-905780231501 : ℚ) / 144115188075855872, (905780231501 : ℚ) / 144115188075855872⟩, ⟨(-7180133252425 : ℚ) / 1152921504606846976, (7180133252425 : ℚ) / 1152921504606846976⟩]}
def step76 : DoubletonEndpoint 2 := {HyperbolicHalf.step76 with
  input := state76
  output := state77}
theorem step76_valid : step76.Valid := by
  refine ⟨HyperbolicHalf.step76_accepted.2.1.1,?_,
    HyperbolicHalf.step76_accepted.2.1.2.2.1,
    HyperbolicHalf.step76_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step76_accepted : step76.Accepted :=
  ⟨HyperbolicHalf.step76_accepted.1,step76_valid,HyperbolicHalf.step76_accepted.2.2⟩
def tangent76 : DoubletonTangent 2 where
  step := step76
  inputBox := ![⟨(2795372522871804477 : ℚ) / 576460752303423488, (1515017194627696133 : ℚ) / 288230376151711744⟩, ⟨(468499406956769815 : ℚ) / 1152921504606846976, (556174233977886193 : ℚ) / 1152921504606846976⟩, ⟨(-93291289770402059 : ℚ) / 1152921504606846976, (-3861985372094231 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2699107266566391483 : ℚ) / 576460752303423488, (5718966244296839 : ℚ) / 1125899906842624⟩, ⟨(476475264564120595 : ℚ) / 1152921504606846976, (570555999205863847 : ℚ) / 1152921504606846976⟩, ⟨(-99216495793517633 : ℚ) / 1152921504606846976, (-2972908096529257 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer76
  offsetRadius := (2755344054908959 : ℚ) / 1152921504606846976
  inputRadius := (1124508464315906955 : ℚ) / 144115188075855872
theorem tangent76_valid : tangent76.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer76_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube76 : JetChecker.Box := ![⟨(-1526115326779612204171749 : ℚ) / 1208925819614629174706176, (-1414051971074283640414581 : ℚ) / 1208925819614629174706176⟩, ⟨(274310389322865091188041 : ℚ) / 151115727451828646838272, (1142740241048116993683079 : ℚ) / 604462909807314587353088⟩, ⟨(5566019992984584670809789 : ℚ) / 1208925819614629174706176, (5680663010108358285398491 : ℚ) / 1208925819614629174706176⟩]
def sin76 : Fin 3 → ScaledInterval := ![⟨-18848920865268945436, -15709904075635884547⟩, ⟨16349763521123103018, 19060616893526375178⟩, ⟨-20468804550342517033, -16314969311223484572⟩]
def cos76 : Fin 3 → ScaledInterval := ![⟨5085081290245986496, 7717076602084906552⟩, ⟨-6294998417787112527, -3966939882155800225⟩, ⟨-3004507825054085743, 762713317536823913⟩]
def winding76 : Fin 3 → ℤ := ![0, 0, 0]
def reflect76 : Fin 3 → Bool := ![false, true, true]
def field76 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin76 i).toRational 18446744073709551616)
  (fun i => (cos76 i).toRational 18446744073709551616)
theorem sin76_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube76 i) (winding76 i) (reflect76 i)).Included
      ((sin76 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube76 i) (winding76 i)
    (reflect76 i) (sin76 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos76_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube76 i) (winding76 i) (reflect76 i)).Included
      ((cos76 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube76 i) (winding76 i)
    (reflect76 i) (cos76 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed76 {ξ : Fin 2 → ℝ} {x : Space} (hx : state76.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step76.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step76 step76_accepted
    tangent76_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube76 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin76_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding76 i) (reflect76 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos76_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding76 i) (reflect76 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field76 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field76).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
