/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock8
import ABCFlow.HyperbolicHalf.Step36
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state34 : Doubleton 2 := {HyperbolicHalf.state34 with
  parameters := wideParameters
  remainderBox := ![⟨(-1401866591543 : ℚ) / 576460752303423488, (1401866591543 : ℚ) / 576460752303423488⟩, ⟨(-360896734477 : ℚ) / 576460752303423488, (360896734477 : ℚ) / 576460752303423488⟩, ⟨(-156302792057 : ℚ) / 576460752303423488, (156302792057 : ℚ) / 576460752303423488⟩]}
def step33 : DoubletonEndpoint 2 := {HyperbolicHalf.step33 with
  input := state33
  output := state34}
theorem step33_valid : step33.Valid := by
  refine ⟨HyperbolicHalf.step33_accepted.2.1.1,?_,
    HyperbolicHalf.step33_accepted.2.1.2.2.1,
    HyperbolicHalf.step33_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step33_accepted : step33.Accepted :=
  ⟨HyperbolicHalf.step33_accepted.1,step33_valid,HyperbolicHalf.step33_accepted.2.2⟩
def tangent33 : DoubletonTangent 2 where
  step := step33
  inputBox := ![⟨(537410398693468085 : ℚ) / 576460752303423488, (1107290120716929425 : ℚ) / 1152921504606846976⟩, ⟨(1625468961125498733 : ℚ) / 1152921504606846976, (817269019922052775 : ℚ) / 576460752303423488⟩, ⟨(-191718523768908825 : ℚ) / 1152921504606846976, (-93893876254370353 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1095625248331841405 : ℚ) / 1152921504606846976, (1131370821782603855 : ℚ) / 1152921504606846976⟩, ⟨(1595915647493686519 : ℚ) / 1152921504606846976, (802562461002689895 : ℚ) / 576460752303423488⟩, ⟨(-181017123202569013 : ℚ) / 1152921504606846976, (-88512410714999193 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer33
  offsetRadius := (376962394583837 : ℚ) / 576460752303423488
  inputRadius := (2413988821293861865 : ℚ) / 1152921504606846976
theorem tangent33_valid : tangent33.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer33_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube33 : JetChecker.Box := ![⟨(285672028204908465563095 : ℚ) / 302231454903657293676544, (289573528899123727162329 : ℚ) / 302231454903657293676544⟩, ⟨(4000768345692418014600819 : ℚ) / 1208925819614629174706176, (4024198589358741587696755 : ℚ) / 1208925819614629174706176⟩, ⟨(2619383973311904765139655 : ℚ) / 1208925819614629174706176, (2653615593194009262801615 : ℚ) / 1208925819614629174706176⟩]
def sin33 : Fin 3 → ScaledInterval := ![⟨14845212568227169817, 15199564085811973545⟩, ⟨-3437760083564797105, -3074593253375466421⟩, ⟨14726363914752727238, 15508902381293378295⟩]
def cos33 : Fin 3 → ScaledInterval := ![⟨10573749055468806621, 10836158907906752845⟩, ⟨-18188092545394113987, -18124314524228779960⟩, ⟨-10858805883930010825, -10276125535092557205⟩]
def winding33 : Fin 3 → ℤ := ![0, 0, 0]
def reflect33 : Fin 3 → Bool := ![false, true, true]
def field33 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin33 i).toRational 18446744073709551616)
  (fun i => (cos33 i).toRational 18446744073709551616)
theorem sin33_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube33 i) (winding33 i) (reflect33 i)).Included
      ((sin33 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube33 i) (winding33 i)
    (reflect33 i) (sin33 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos33_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube33 i) (winding33 i) (reflect33 i)).Included
      ((cos33 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube33 i) (winding33 i)
    (reflect33 i) (cos33 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed33 {ξ : Fin 2 → ℝ} {x : Space} (hx : state33.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step33.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step33 step33_accepted
    tangent33_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube33 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin33_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding33 i) (reflect33 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos33_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding33 i) (reflect33 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field33 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field33).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state35 : Doubleton 2 := {HyperbolicHalf.state35 with
  parameters := wideParameters
  remainderBox := ![⟨(-96308388005 : ℚ) / 36028797018963968, (96308388005 : ℚ) / 36028797018963968⟩, ⟨(-730867061155 : ℚ) / 1152921504606846976, (730867061155 : ℚ) / 1152921504606846976⟩, ⟨(-317193077169 : ℚ) / 1152921504606846976, (317193077169 : ℚ) / 1152921504606846976⟩]}
def step34 : DoubletonEndpoint 2 := {HyperbolicHalf.step34 with
  input := state34
  output := state35}
theorem step34_valid : step34.Valid := by
  refine ⟨HyperbolicHalf.step34_accepted.2.1.1,?_,
    HyperbolicHalf.step34_accepted.2.1.2.2.1,
    HyperbolicHalf.step34_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step34_accepted : step34.Accepted :=
  ⟨HyperbolicHalf.step34_accepted.1,step34_valid,HyperbolicHalf.step34_accepted.2.2⟩
def tangent34 : DoubletonTangent 2 where
  step := step34
  inputBox := ![⟨(1095625248331841405 : ℚ) / 1152921504606846976, (1131370821782603855 : ℚ) / 1152921504606846976⟩, ⟨(1595915647493686519 : ℚ) / 1152921504606846976, (802562461002689895 : ℚ) / 576460752303423488⟩, ⟨(-181017123202569013 : ℚ) / 1152921504606846976, (-88512410714999193 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(560196340018251105 : ℚ) / 576460752303423488, (1159686102092516667 : ℚ) / 1152921504606846976⟩, ⟨(195566752287517381 : ℚ) / 144115188075855872, (1573860336300566403 : ℚ) / 1152921504606846976⟩, ⟨(-170999217346225311 : ℚ) / 1152921504606846976, (-83473685827312847 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer34
  offsetRadius := (376724360461735 : ℚ) / 576460752303423488
  inputRadius := (301715824835708713 : ℚ) / 144115188075855872
theorem tangent34_valid : tangent34.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer34_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube34 : JetChecker.Box := ![⟨(1129339538288383437498901 : ℚ) / 1208925819614629174706176, (1145849304191155014944113 : ℚ) / 1208925819614629174706176⟩, ⟨(4019022027378688879837839 : ℚ) / 1208925819614629174706176, (2020214003275243747250165 : ℚ) / 604462909807314587353088⟩, ⟨(2649965119527389467296177 : ℚ) / 1208925819614629174706176, (1341810813092662723137289 : ℚ) / 604462909807314587353088⟩]
def sin34 : Fin 3 → ScaledInterval := ![⟨14721333089157686444, 15093265653734412906⟩, ⟨-3681132948527321377, -3348478129045853023⟩, ⟨14470524532279754412, 15225799419908194650⟩]
def cos34 : Fin 3 → ScaledInterval := ![⟨10727760504335924477, 11001383686589525647⟩, ⟨-18139562917355519338, -18076557137889838056⟩, ⟨-11219861056202970565, -10666072488024089567⟩]
def winding34 : Fin 3 → ℤ := ![0, 0, 0]
def reflect34 : Fin 3 → Bool := ![false, true, true]
def field34 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin34 i).toRational 18446744073709551616)
  (fun i => (cos34 i).toRational 18446744073709551616)
theorem sin34_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube34 i) (winding34 i) (reflect34 i)).Included
      ((sin34 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube34 i) (winding34 i)
    (reflect34 i) (sin34 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos34_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube34 i) (winding34 i) (reflect34 i)).Included
      ((cos34 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube34 i) (winding34 i)
    (reflect34 i) (cos34 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed34 {ξ : Fin 2 → ℝ} {x : Space} (hx : state34.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step34.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step34 step34_accepted
    tangent34_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube34 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin34_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding34 i) (reflect34 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos34_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding34 i) (reflect34 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field34 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field34).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state36 : Doubleton 2 := {HyperbolicHalf.state36 with
  parameters := wideParameters
  remainderBox := ![⟨(-422877135999 : ℚ) / 144115188075855872, (422877135999 : ℚ) / 144115188075855872⟩, ⟨(-738491756123 : ℚ) / 1152921504606846976, (738491756123 : ℚ) / 1152921504606846976⟩, ⟨(-80424385337 : ℚ) / 288230376151711744, (80424385337 : ℚ) / 288230376151711744⟩]}
def step35 : DoubletonEndpoint 2 := {HyperbolicHalf.step35 with
  input := state35
  output := state36}
theorem step35_valid : step35.Valid := by
  refine ⟨HyperbolicHalf.step35_accepted.2.1.1,?_,
    HyperbolicHalf.step35_accepted.2.1.2.2.1,
    HyperbolicHalf.step35_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step35_accepted : step35.Accepted :=
  ⟨HyperbolicHalf.step35_accepted.1,step35_valid,HyperbolicHalf.step35_accepted.2.2⟩
def tangent35 : DoubletonTangent 2 where
  step := step35
  inputBox := ![⟨(560196340018251105 : ℚ) / 576460752303423488, (1159686102092516667 : ℚ) / 1152921504606846976⟩, ⟨(195566752287517381 : ℚ) / 144115188075855872, (1573860336300566403 : ℚ) / 1152921504606846976⟩, ⟨(-170999217346225311 : ℚ) / 1152921504606846976, (-83473685827312847 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(574868722907013287 : ℚ) / 576460752303423488, (596436246709414871 : ℚ) / 576460752303423488⟩, ⟨(765772324910854691 : ℚ) / 576460752303423488, (385242413750741231 : ℚ) / 288230376151711744⟩, ⟨(-161613635944473343 : ℚ) / 1152921504606846976, (-157503201049540469 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer35
  offsetRadius := (754318504191435 : ℚ) / 1152921504606846976
  inputRadius := (1208924091157024091 : ℚ) / 576460752303423488
theorem tangent35_valid : tangent35.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer35_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube35 : JetChecker.Box := ![⟨(139380761273671798534375 : ℚ) / 151115727451828646838272, (283125388835040333582529 : ℚ) / 302231454903657293676544⟩, ⟨(4035258309910666101432883 : ℚ) / 1208925819614629174706176, (4054660462097675697575685 : ℚ) / 1208925819614629174706176⟩, ⟨(2680137589360624595030601 : ℚ) / 1208925819614629174706176, (2713392310117123178786145 : ℚ) / 1208925819614629174706176⟩]
def sin35 : Fin 3 → ScaledInterval := ![⟨14587104112468515822, 14977060126628642600⟩, ⟨-3893865525369223867, -3591607827063528363⟩, ⟨14205903182121546628, 14938823546371122001⟩]
def cos35 : Fin 3 → ScaledInterval := ![⟨10891840225213088368, 11176660399687583202⟩, ⟨-18092913598035625032, -18032001774466612941⟩, ⟨-11572127620337768074, -11043285396327160532⟩]
def winding35 : Fin 3 → ℤ := ![0, 0, 0]
def reflect35 : Fin 3 → Bool := ![false, true, true]
def field35 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin35 i).toRational 18446744073709551616)
  (fun i => (cos35 i).toRational 18446744073709551616)
theorem sin35_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube35 i) (winding35 i) (reflect35 i)).Included
      ((sin35 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube35 i) (winding35 i)
    (reflect35 i) (sin35 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos35_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube35 i) (winding35 i) (reflect35 i)).Included
      ((cos35 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube35 i) (winding35 i)
    (reflect35 i) (cos35 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed35 {ξ : Fin 2 → ℝ} {x : Space} (hx : state35.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step35.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step35 step35_accepted
    tangent35_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube35 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin35_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding35 i) (reflect35 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos35_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding35 i) (reflect35 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field35 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field35).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state37 : Doubleton 2 := {HyperbolicHalf.state37 with
  parameters := wideParameters
  remainderBox := ![⟨(-3709107813295 : ℚ) / 1152921504606846976, (3709107813295 : ℚ) / 1152921504606846976⟩, ⟨(-186462518939 : ℚ) / 288230376151711744, (186462518939 : ℚ) / 288230376151711744⟩, ⟨(-163107077313 : ℚ) / 576460752303423488, (163107077313 : ℚ) / 576460752303423488⟩]}
def step36 : DoubletonEndpoint 2 := {HyperbolicHalf.step36 with
  input := state36
  output := state37}
theorem step36_valid : step36.Valid := by
  refine ⟨HyperbolicHalf.step36_accepted.2.1.1,?_,
    HyperbolicHalf.step36_accepted.2.1.2.2.1,
    HyperbolicHalf.step36_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step36_accepted : step36.Accepted :=
  ⟨HyperbolicHalf.step36_accepted.1,step36_valid,HyperbolicHalf.step36_accepted.2.2⟩
def tangent36 : DoubletonTangent 2 where
  step := step36
  inputBox := ![⟨(574868722907013287 : ℚ) / 576460752303423488, (596436246709414871 : ℚ) / 576460752303423488⟩, ⟨(765772324910854691 : ℚ) / 576460752303423488, (385242413750741231 : ℚ) / 288230376151711744⟩, ⟨(-161613635944473343 : ℚ) / 1152921504606846976, (-157503201049540469 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1184255380031146785 : ℚ) / 1152921504606846976, (1231550468652854053 : ℚ) / 1152921504606846976⟩, ⟨(748585003217050881 : ℚ) / 576460752303423488, (753345235871583129 : ℚ) / 576460752303423488⟩, ⟨(-152814270954847001 : ℚ) / 1152921504606846976, (-74322488342985797 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer36
  offsetRadius := (189218255394189 : ℚ) / 288230376151711744
  inputRadius := (1213723652557391085 : ℚ) / 576460752303423488
theorem tangent36_valid : tangent36.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer36_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube36 : JetChecker.Box := ![⟨(274940335343837664074039 : ℚ) / 302231454903657293676544, (279553822130048969650633 : ℚ) / 302231454903657293676544⟩, ⟨(2024739121564497442675669 : ℚ) / 604462909807314587353088, (2033444466287470798939009 : ℚ) / 604462909807314587353088⟩, ⟨(169379249993324876767595 : ℚ) / 75557863725914323419136, (2743094938919444268239147 : ℚ) / 1208925819614629174706176⟩]
def sin36 : Fin 3 → ScaledInterval := ![⟨14441677689585152126, 14850288313388817954⟩, ⟨-4076038768725267382, -3804191619381111263⟩, ⟨13931505836608086264, 14646671927179973328⟩]
def cos36 : Fin 3 → ScaledInterval := ![⟨11066128767066992682, 11362221748641596023⟩, ⟨-18049364760096227978, -17991734827602632934⟩, ⟨-11917366173217404684, -11409941268341976492⟩]
def winding36 : Fin 3 → ℤ := ![0, 0, 0]
def reflect36 : Fin 3 → Bool := ![false, true, true]
def field36 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin36 i).toRational 18446744073709551616)
  (fun i => (cos36 i).toRational 18446744073709551616)
theorem sin36_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube36 i) (winding36 i) (reflect36 i)).Included
      ((sin36 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube36 i) (winding36 i)
    (reflect36 i) (sin36 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos36_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube36 i) (winding36 i) (reflect36 i)).Included
      ((cos36 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube36 i) (winding36 i)
    (reflect36 i) (cos36 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed36 {ξ : Fin 2 → ℝ} {x : Space} (hx : state36.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step36.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step36 step36_accepted
    tangent36_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube36 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin36_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding36 i) (reflect36 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos36_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding36 i) (reflect36 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field36 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field36).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
