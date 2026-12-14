/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock6
import ABCFlow.HyperbolicHalf.Step28
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state26 : Doubleton 2 := {HyperbolicHalf.state26 with
  parameters := wideParameters
  remainderBox := ![⟨(-1230670292053 : ℚ) / 1152921504606846976, (1230670292053 : ℚ) / 1152921504606846976⟩, ⟨(-581406038891 : ℚ) / 1152921504606846976, (581406038891 : ℚ) / 1152921504606846976⟩, ⟨(-265969260793 : ℚ) / 1152921504606846976, (265969260793 : ℚ) / 1152921504606846976⟩]}
def step25 : DoubletonEndpoint 2 := {HyperbolicHalf.step25 with
  input := state25
  output := state26}
theorem step25_valid : step25.Valid := by
  refine ⟨HyperbolicHalf.step25_accepted.2.1.1,?_,
    HyperbolicHalf.step25_accepted.2.1.2.2.1,
    HyperbolicHalf.step25_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step25_accepted : step25.Accepted :=
  ⟨HyperbolicHalf.step25_accepted.1,step25_valid,HyperbolicHalf.step25_accepted.2.2⟩
def tangent25 : DoubletonTangent 2 where
  step := step25
  inputBox := ![⟨(1891994943846049 : ℚ) / 2251799813685248, (982705084530105123 : ℚ) / 1152921504606846976⟩, ⟨(887050781031431883 : ℚ) / 576460752303423488, (890594349165292263 : ℚ) / 576460752303423488⟩, ⟨(-155338940246066751 : ℚ) / 576460752303423488, (-307381146755878087 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(491588938283044059 : ℚ) / 576460752303423488, (62428901794552521 : ℚ) / 72057594037927936⟩, ⟨(882753532185170827 : ℚ) / 576460752303423488, (886459510605492537 : ℚ) / 576460752303423488⟩, ⟨(-145822411775119717 : ℚ) / 576460752303423488, (-288252697357970137 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer25
  offsetRadius := (774070434973769 : ℚ) / 1152921504606846976
  inputRadius := (2471136587679732719 : ℚ) / 1152921504606846976
theorem tangent25_valid : tangent25.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer25_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube25 : JetChecker.Box := ![⟨(304512009919366238219341 : ℚ) / 302231454903657293676544, (306696427938813154456873 : ℚ) / 302231454903657293676544⟩, ⟨(3778096847514597070445749 : ℚ) / 1208925819614629174706176, (954923508084545152004989 : ℚ) / 302231454903657293676544⟩, ⟨(292415101678926044249155 : ℚ) / 151115727451828646838272, (1192326897347192379932589 : ℚ) / 604462909807314587353088⟩]
def sin25 : Fin 3 → ScaledInterval := ![⟨15528806561281169038, 15736301619001426955⟩, ⟨-331766190225581765, 302990694007623330⟩, ⟨16487316534847384704, 17727224510805374400⟩]
def cos25 : Fin 3 → ScaledInterval := ![⟨9713418930435247892, 9872410190012749828⟩, ⟨-18449468515295008631, -18443760873070067353⟩, ⟨-7406815941212575427, -6377821136856234959⟩]
def winding25 : Fin 3 → ℤ := ![0, 0, 0]
def reflect25 : Fin 3 → Bool := ![false, true, true]
def field25 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin25 i).toRational 18446744073709551616)
  (fun i => (cos25 i).toRational 18446744073709551616)
theorem sin25_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube25 i) (winding25 i) (reflect25 i)).Included
      ((sin25 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube25 i) (winding25 i)
    (reflect25 i) (sin25 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos25_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube25 i) (winding25 i) (reflect25 i)).Included
      ((cos25 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube25 i) (winding25 i)
    (reflect25 i) (cos25 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed25 {ξ : Fin 2 → ℝ} {x : Space} (hx : state25.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step25.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step25 step25_accepted
    tangent25_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube25 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin25_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding25 i) (reflect25 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos25_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding25 i) (reflect25 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field25 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field25).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state27 : Doubleton 2 := {HyperbolicHalf.state27 with
  parameters := wideParameters
  remainderBox := ![⟨(-21481279399 : ℚ) / 18014398509481984, (21481279399 : ℚ) / 18014398509481984⟩, ⟨(-75664455685 : ℚ) / 144115188075855872, (75664455685 : ℚ) / 144115188075855872⟩, ⟨(-136525592659 : ℚ) / 576460752303423488, (136525592659 : ℚ) / 576460752303423488⟩]}
def step26 : DoubletonEndpoint 2 := {HyperbolicHalf.step26 with
  input := state26
  output := state27}
theorem step26_valid : step26.Valid := by
  refine ⟨HyperbolicHalf.step26_accepted.2.1.1,?_,
    HyperbolicHalf.step26_accepted.2.1.2.2.1,
    HyperbolicHalf.step26_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step26_accepted : step26.Accepted :=
  ⟨HyperbolicHalf.step26_accepted.1,step26_valid,HyperbolicHalf.step26_accepted.2.2⟩
def tangent26 : DoubletonTangent 2 where
  step := step26
  inputBox := ![⟨(491588938283044059 : ℚ) / 576460752303423488, (62428901794552521 : ℚ) / 72057594037927936⟩, ⟨(882753532185170827 : ℚ) / 576460752303423488, (886459510605492537 : ℚ) / 576460752303423488⟩, ⟨(-145822411775119717 : ℚ) / 576460752303423488, (-288252697357970137 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(995664312925687859 : ℚ) / 1152921504606846976, (506593270259181119 : ℚ) / 576460752303423488⟩, ⟨(1753758160169742591 : ℚ) / 1152921504606846976, (1761475569427218501 : ℚ) / 1152921504606846976⟩, ⟨(-274052519001919141 : ℚ) / 1152921504606846976, (-270569627125944413 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer26
  offsetRadius := (772038137645953 : ℚ) / 1152921504606846976
  inputRadius := (1232647817946275579 : ℚ) / 576460752303423488
theorem tangent26_valid : tangent26.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer26_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube26 : JetChecker.Box := ![⟨(1211657962897836569279483 : ℚ) / 1208925819614629174706176, (1221302013279364037081415 : ℚ) / 1208925819614629174706176⟩, ⟨(1906973378334985271699121 : ℚ) / 604462909807314587353088, (3852974792088995132188247 : ℚ) / 1208925819614629174706176⟩, ⟨(2379463537041861939338699 : ℚ) / 1208925819614629174706176, (1211368810288083582269847 : ℚ) / 604462909807314587353088⟩]
def sin26 : Fin 3 → ScaledInterval := ![⟨15470171725503854571, 15698331797528518383⟩, ⟨-839566861285206485, -243763532489707186⟩, ⟨16299416110144844707, 17451839097373768854⟩]
def cos26 : Fin 3 → ScaledInterval := ![⟨9782371028220781941, 9956732317393740464⟩, ⟨-18445132939013530150, -18427638166564551520⟩, ⟨-7914450117929864269, -6969980563474264935⟩]
def winding26 : Fin 3 → ℤ := ![0, 0, 0]
def reflect26 : Fin 3 → Bool := ![false, true, true]
def field26 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin26 i).toRational 18446744073709551616)
  (fun i => (cos26 i).toRational 18446744073709551616)
theorem sin26_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube26 i) (winding26 i) (reflect26 i)).Included
      ((sin26 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube26 i) (winding26 i)
    (reflect26 i) (sin26 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos26_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube26 i) (winding26 i) (reflect26 i)).Included
      ((cos26 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube26 i) (winding26 i)
    (reflect26 i) (cos26 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed26 {ξ : Fin 2 → ℝ} {x : Space} (hx : state26.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step26.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step26 step26_accepted
    tangent26_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube26 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin26_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding26 i) (reflect26 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos26_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding26 i) (reflect26 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field26 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field26).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state28 : Doubleton 2 := {HyperbolicHalf.state28 with
  parameters := wideParameters
  remainderBox := ![⟨(-1531996196067 : ℚ) / 1152921504606846976, (1531996196067 : ℚ) / 1152921504606846976⟩, ⟨(-627567031877 : ℚ) / 1152921504606846976, (627567031877 : ℚ) / 1152921504606846976⟩, ⟨(-279753596589 : ℚ) / 1152921504606846976, (279753596589 : ℚ) / 1152921504606846976⟩]}
def step27 : DoubletonEndpoint 2 := {HyperbolicHalf.step27 with
  input := state27
  output := state28}
theorem step27_valid : step27.Valid := by
  refine ⟨HyperbolicHalf.step27_accepted.2.1.1,?_,
    HyperbolicHalf.step27_accepted.2.1.2.2.1,
    HyperbolicHalf.step27_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step27_accepted : step27.Accepted :=
  ⟨HyperbolicHalf.step27_accepted.1,step27_valid,HyperbolicHalf.step27_accepted.2.2⟩
def tangent27 : DoubletonTangent 2 where
  step := step27
  inputBox := ![⟨(995664312925687859 : ℚ) / 1152921504606846976, (506593270259181119 : ℚ) / 576460752303423488⟩, ⟨(1753758160169742591 : ℚ) / 1152921504606846976, (1761475569427218501 : ℚ) / 1152921504606846976⟩, ⟨(-274052519001919141 : ℚ) / 1152921504606846976, (-270569627125944413 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(251758143962968821 : ℚ) / 288230376151711744, (1026559140367239693 : ℚ) / 1152921504606846976⟩, ⟨(1739020009973300687 : ℚ) / 1152921504606846976, (873510907753672617 : ℚ) / 576460752303423488⟩, ⟨(-128875725714864591 : ℚ) / 576460752303423488, (-127091289246614589 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer27
  offsetRadius := (769480210193953 : ℚ) / 1152921504606846976
  inputRadius := (1228919921231773585 : ℚ) / 576460752303423488
theorem tangent27_valid : tangent27.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer27_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube27 : JetChecker.Box := ![⟨(602190008486050563894839 : ℚ) / 604462909807314587353088, (607450049257383416207259 : ℚ) / 604462909807314587353088⟩, ⟨(3847342068601894453501593 : ℚ) / 1208925819614629174706176, (3883910299018319146215783 : ℚ) / 1208925819614629174706176⟩, ⟨(302219816286804943070377 : ℚ) / 151115727451828646838272, (153698537110641268525789 : ℚ) / 75557863725914323419136⟩]
def sin27 : Fin 3 → ScaledInterval := ![⟨15404231993834160228, 15652045293636071107⟩, ⟨-1311402964288708444, -752520267359042540⟩, ⟨16100007690800025616, 17175580300289987601⟩]
def cos27 : Fin 3 → ScaledInterval := ![⟨9863154359196023798, 10051948980485526113⟩, ⟨-18431369368798119930, -18400116657699065879⟩, ⟨-8395442981427628474, -7525151852835416647⟩]
def winding27 : Fin 3 → ℤ := ![0, 0, 0]
def reflect27 : Fin 3 → Bool := ![false, true, true]
def field27 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin27 i).toRational 18446744073709551616)
  (fun i => (cos27 i).toRational 18446744073709551616)
theorem sin27_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube27 i) (winding27 i) (reflect27 i)).Included
      ((sin27 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube27 i) (winding27 i)
    (reflect27 i) (sin27 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos27_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube27 i) (winding27 i) (reflect27 i)).Included
      ((cos27 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube27 i) (winding27 i)
    (reflect27 i) (cos27 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed27 {ξ : Fin 2 → ℝ} {x : Space} (hx : state27.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step27.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step27 step27_accepted
    tangent27_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube27 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin27_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding27 i) (reflect27 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos27_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding27 i) (reflect27 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field27 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field27).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state29 : Doubleton 2 := {HyperbolicHalf.state29 with
  parameters := wideParameters
  remainderBox := ![⟨(-1703100530049 : ℚ) / 1152921504606846976, (1703100530049 : ℚ) / 1152921504606846976⟩, ⟨(-81005724299 : ℚ) / 144115188075855872, (81005724299 : ℚ) / 144115188075855872⟩, ⟨(-35759220433 : ℚ) / 144115188075855872, (35759220433 : ℚ) / 144115188075855872⟩]}
def step28 : DoubletonEndpoint 2 := {HyperbolicHalf.step28 with
  input := state28
  output := state29}
theorem step28_valid : step28.Valid := by
  refine ⟨HyperbolicHalf.step28_accepted.2.1.1,?_,
    HyperbolicHalf.step28_accepted.2.1.2.2.1,
    HyperbolicHalf.step28_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step28_accepted : step28.Accepted :=
  ⟨HyperbolicHalf.step28_accepted.1,step28_valid,HyperbolicHalf.step28_accepted.2.2⟩
def tangent28 : DoubletonTangent 2 where
  step := step28
  inputBox := ![⟨(251758143962968821 : ℚ) / 288230376151711744, (1026559140367239693 : ℚ) / 1152921504606846976⟩, ⟨(1739020009973300687 : ℚ) / 1152921504606846976, (873510907753672617 : ℚ) / 576460752303423488⟩, ⟨(-128875725714864591 : ℚ) / 576460752303423488, (-127091289246614589 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1018112280720181401 : ℚ) / 1152921504606846976, (1039820668128065743 : ℚ) / 1152921504606846976⟩, ⟨(13448696656884763 : ℚ) / 9007199254740992, (1729696861544642849 : ℚ) / 1152921504606846976⟩, ⟨(-30326756353718569 : ℚ) / 144115188075855872, (-238964011894805863 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer28
  offsetRadius := (766572744942653 : ℚ) / 1152921504606846976
  inputRadius := (2449335325406279087 : ℚ) / 1152921504606846976
theorem tangent28_valid : tangent28.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer28_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube28 : JetChecker.Box := ![⟨(1196234834198231215472499 : ℚ) / 1208925819614629174706176, (150951044639490372664543 : ℚ) / 151115727451828646838272⟩, ⟨(60599700884645765335883 : ℚ) / 18889465931478580854784, (3912586118257174444323565 : ℚ) / 1208925819614629174706176⟩, ⟨(2454403661941236236181135 : ℚ) / 1208925819614629174706176, (2494162238675215188097781 : ℚ) / 1208925819614629174706176⟩]
def sin28 : Fin 3 → ScaledInterval := ![⟨15330913478859576234, 15597533063951351118⟩, ⟨-1748266470704063535, -1224618696511752798⟩, ⟨15890799638809835528, 16898973175430337644⟩]
def cos28 : Fin 3 → ScaledInterval := ![⟨9955270193059840165, 10157674496252317199⟩, ⟨-18405982816893010143, -18363828547916378415⟩, ⟨-8852333730383249408, -8047141229042602569⟩]
def winding28 : Fin 3 → ℤ := ![0, 0, 0]
def reflect28 : Fin 3 → Bool := ![false, true, true]
def field28 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin28 i).toRational 18446744073709551616)
  (fun i => (cos28 i).toRational 18446744073709551616)
theorem sin28_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube28 i) (winding28 i) (reflect28 i)).Included
      ((sin28 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube28 i) (winding28 i)
    (reflect28 i) (sin28 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos28_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube28 i) (winding28 i) (reflect28 i)).Included
      ((cos28 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube28 i) (winding28 i)
    (reflect28 i) (cos28 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed28 {ξ : Fin 2 → ℝ} {x : Space} (hx : state28.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step28.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step28 step28_accepted
    tangent28_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube28 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin28_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding28 i) (reflect28 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos28_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding28 i) (reflect28 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field28 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field28).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
