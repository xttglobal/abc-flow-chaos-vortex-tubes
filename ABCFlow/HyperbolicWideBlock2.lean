/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock1
import ABCFlow.HyperbolicHalf.Step8
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state6 : Doubleton 2 := {HyperbolicHalf.state6 with
  parameters := wideParameters
  remainderBox := ![⟨(-69580116843 : ℚ) / 1152921504606846976, (69580116843 : ℚ) / 1152921504606846976⟩, ⟨(-70803618115 : ℚ) / 1152921504606846976, (70803618115 : ℚ) / 1152921504606846976⟩, ⟨(-63648245961 : ℚ) / 1152921504606846976, (63648245961 : ℚ) / 1152921504606846976⟩]}
def step5 : DoubletonEndpoint 2 := {HyperbolicHalf.step5 with
  input := state5
  output := state6}
theorem step5_valid : step5.Valid := by
  refine ⟨HyperbolicHalf.step5_accepted.2.1.1,?_,
    HyperbolicHalf.step5_accepted.2.1.2.2.1,
    HyperbolicHalf.step5_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step5_accepted : step5.Accepted :=
  ⟨HyperbolicHalf.step5_accepted.1,step5_valid,HyperbolicHalf.step5_accepted.2.2⟩
def tangent5 : DoubletonTangent 2 where
  step := step5
  inputBox := ![⟨(-104015857711624721 : ℚ) / 1152921504606846976, (-25826012255800843 : ℚ) / 288230376151711744⟩, ⟨(1322192118499772673 : ℚ) / 1152921504606846976, (661448669437321583 : ℚ) / 576460752303423488⟩, ⟨(-1120977021271670145 : ℚ) / 1152921504606846976, (-1120323362576065185 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(-39893474883956645 : ℚ) / 576460752303423488, (-19725233836648975 : ℚ) / 288230376151711744⟩, ⟨(1379815269869864537 : ℚ) / 1152921504606846976, (690358428969310867 : ℚ) / 576460752303423488⟩, ⟨(-549113169544921209 : ℚ) / 576460752303423488, (-548707929520270165 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer5
  offsetRadius := (561345136346549 : ℚ) / 1152921504606846976
  inputRadius := (893601260067356073 : ℚ) / 576460752303423488
theorem tangent5_valid : tangent5.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer5_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube5 : JetChecker.Box := ![⟨(267083972717249249452911 : ℚ) / 302231454903657293676544, (136679641258200410984951 : ℚ) / 151115727451828646838272⟩, ⟨(578431997942894171348871 : ℚ) / 302231454903657293676544, (1217556319741063014752747 : ℚ) / 604462909807314587353088⟩, ⟨(824158086026332986059689 : ℚ) / 1208925819614629174706176, (473655788189791221851993 : ℚ) / 604462909807314587353088⟩]
def sin5 : Fin 3 → ScaledInterval := ![⟨14107723099215268826, 14654311098789659918⟩, ⟨15370493720596534997, 18663529278783335865⟩, ⟨11118355625275979633, 13525903750181793994⟩]
def cos5 : Fin 3 → ScaledInterval := ![⟨11356308831385370827, 11746248638055428342⟩, ⟨-8421346531377915136, -5699101281879078060⟩, ⟨12943465188916590886, 14447440393878931968⟩]
def winding5 : Fin 3 → ℤ := ![0, 0, 0]
def reflect5 : Fin 3 → Bool := ![false, true, false]
def field5 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin5 i).toRational 18446744073709551616)
  (fun i => (cos5 i).toRational 18446744073709551616)
theorem sin5_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube5 i) (winding5 i) (reflect5 i)).Included
      ((sin5 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube5 i) (winding5 i)
    (reflect5 i) (sin5 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos5_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube5 i) (winding5 i) (reflect5 i)).Included
      ((cos5 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube5 i) (winding5 i)
    (reflect5 i) (cos5 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed5 {ξ : Fin 2 → ℝ} {x : Space} (hx : state5.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step5.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step5 step5_accepted
    tangent5_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube5 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin5_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding5 i) (reflect5 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos5_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding5 i) (reflect5 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field5 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field5).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state7 : Doubleton 2 := {HyperbolicHalf.state7 with
  parameters := wideParameters
  remainderBox := ![⟨(-42431956507 : ℚ) / 576460752303423488, (42431956507 : ℚ) / 576460752303423488⟩, ⟨(-21961707955 : ℚ) / 288230376151711744, (21961707955 : ℚ) / 288230376151711744⟩, ⟨(-19115511249 : ℚ) / 288230376151711744, (19115511249 : ℚ) / 288230376151711744⟩]}
def step6 : DoubletonEndpoint 2 := {HyperbolicHalf.step6 with
  input := state6
  output := state7}
theorem step6_valid : step6.Valid := by
  refine ⟨HyperbolicHalf.step6_accepted.2.1.1,?_,
    HyperbolicHalf.step6_accepted.2.1.2.2.1,
    HyperbolicHalf.step6_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step6_accepted : step6.Accepted :=
  ⟨HyperbolicHalf.step6_accepted.1,step6_valid,HyperbolicHalf.step6_accepted.2.2⟩
def tangent6 : DoubletonTangent 2 where
  step := step6
  inputBox := ![⟨(-39893474883956645 : ℚ) / 576460752303423488, (-19725233836648975 : ℚ) / 288230376151711744⟩, ⟨(1379815269869864537 : ℚ) / 1152921504606846976, (690358428969310867 : ℚ) / 576460752303423488⟩, ⟨(-549113169544921209 : ℚ) / 576460752303423488, (-548707929520270165 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(-37607700842206173 : ℚ) / 1152921504606846976, (-9131757916751221 : ℚ) / 288230376151711744⟩, ⟨(179216767919094859 : ℚ) / 144115188075855872, (717426393396887899 : ℚ) / 576460752303423488⟩, ⟨(-1066525181518381987 : ℚ) / 1152921504606846976, (-532775750219141825 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer6
  offsetRadius := (289745268690577 : ℚ) / 576460752303423488
  inputRadius := (1845101790332209341 : ℚ) / 1152921504606846976
theorem tangent6_valid : tangent6.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer6_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube6 : JetChecker.Box := ![⟨(544896863550779740992123 : ℚ) / 604462909807314587353088, (1113841641493430341720107 : ℚ) / 1208925819614629174706176⟩, ⟨(151783597510653702757913 : ℚ) / 75557863725914323419136, (2546148163838899552419615 : ℚ) / 1208925819614629174706176⟩, ⟨(235239849279457837038945 : ℚ) / 302231454903657293676544, (1060610616061612230951621 : ℚ) / 1208925819614629174706176⟩]
def sin6 : Fin 3 → ScaledInterval := ![⟨14313814664695917288, 14844012245129118524⟩, ⟨14806682098848709170, 17764454850792982769⟩, ⟨12324307037001660231, 14813197524521527078⟩]
def cos6 : Fin 3 → ScaledInterval := ![⟨11109269434602052778, 11491968486138170663⟩, ⟨-9792613502513147387, -7442016523541511064⟩, ⟨11618131087007668386, 13308856978825322177⟩]
def winding6 : Fin 3 → ℤ := ![0, 0, 0]
def reflect6 : Fin 3 → Bool := ![false, true, false]
def field6 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin6 i).toRational 18446744073709551616)
  (fun i => (cos6 i).toRational 18446744073709551616)
theorem sin6_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube6 i) (winding6 i) (reflect6 i)).Included
      ((sin6 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube6 i) (winding6 i)
    (reflect6 i) (sin6 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos6_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube6 i) (winding6 i) (reflect6 i)).Included
      ((cos6 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube6 i) (winding6 i)
    (reflect6 i) (cos6 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed6 {ξ : Fin 2 → ℝ} {x : Space} (hx : state6.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step6.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step6 step6_accepted
    tangent6_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube6 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin6_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding6 i) (reflect6 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos6_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding6 i) (reflect6 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field6 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field6).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state8 : Doubleton 2 := {HyperbolicHalf.state8 with
  parameters := wideParameters
  remainderBox := ![⟨(-101763976419 : ℚ) / 1152921504606846976, (101763976419 : ℚ) / 1152921504606846976⟩, ⟨(-6628562513 : ℚ) / 72057594037927936, (6628562513 : ℚ) / 72057594037927936⟩, ⟨(-89501185005 : ℚ) / 1152921504606846976, (89501185005 : ℚ) / 1152921504606846976⟩]}
def step7 : DoubletonEndpoint 2 := {HyperbolicHalf.step7 with
  input := state7
  output := state8}
theorem step7_valid : step7.Valid := by
  refine ⟨HyperbolicHalf.step7_accepted.2.1.1,?_,
    HyperbolicHalf.step7_accepted.2.1.2.2.1,
    HyperbolicHalf.step7_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step7_accepted : step7.Accepted :=
  ⟨HyperbolicHalf.step7_accepted.1,step7_valid,HyperbolicHalf.step7_accepted.2.2⟩
def tangent7 : DoubletonTangent 2 where
  step := step7
  inputBox := ![⟨(-37607700842206173 : ℚ) / 1152921504606846976, (-9131757916751221 : ℚ) / 288230376151711744⟩, ⟨(179216767919094859 : ℚ) / 144115188075855872, (717426393396887899 : ℚ) / 576460752303423488⟩, ⟨(-1066525181518381987 : ℚ) / 1152921504606846976, (-532775750219141825 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1228997095696449 : ℚ) / 72057594037927936, (10479938681804359 : ℚ) / 576460752303423488⟩, ⟨(1477436154445676953 : ℚ) / 1152921504606846976, (184848341500124923 : ℚ) / 144115188075855872⟩, ⟨(-512842071034711921 : ℚ) / 576460752303423488, (-1024544372505642793 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer7
  offsetRadius := (598766836247475 : ℚ) / 1152921504606846976
  inputRadius := (953315390174864385 : ℚ) / 576460752303423488
theorem tangent7_valid : tangent7.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer7_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube7 : JetChecker.Box := ![⟨(138748779950157704929401 : ℚ) / 151115727451828646838272, (1132834670222850464759779 : ℚ) / 1208925819614629174706176⟩, ⟨(634788922487545257163015 : ℚ) / 302231454903657293676544, (2652564351339215622853665 : ℚ) / 1208925819614629174706176⟩, ⟨(1053782655265548263243683 : ℚ) / 1208925819614629174706176, (1169444861196301416393221 : ℚ) / 1208925819614629174706176⟩]
def sin7 : Fin 3 → ScaledInterval := ![⟨14505415890240916183, 15015037718663736280⟩, ⟨14118910370411749333, 16778701264681617086⟩, ⟨13370945421518759701, 15936948626950038673⟩]
def cos7 : Fin 3 → ScaledInterval := ![⟨10877018316000924468, 11248776204401145164⟩, ⟨-11053009829300794008, -9033669869580156123⟩, ⟨10238847903331624401, 12100902321411842752⟩]
def winding7 : Fin 3 → ℤ := ![0, 0, 0]
def reflect7 : Fin 3 → Bool := ![false, true, false]
def field7 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin7 i).toRational 18446744073709551616)
  (fun i => (cos7 i).toRational 18446744073709551616)
theorem sin7_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube7 i) (winding7 i) (reflect7 i)).Included
      ((sin7 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube7 i) (winding7 i)
    (reflect7 i) (sin7 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos7_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube7 i) (winding7 i) (reflect7 i)).Included
      ((cos7 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube7 i) (winding7 i)
    (reflect7 i) (cos7 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed7 {ξ : Fin 2 → ℝ} {x : Space} (hx : state7.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step7.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step7 step7_accepted
    tangent7_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube7 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin7_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding7 i) (reflect7 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos7_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding7 i) (reflect7 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field7 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field7).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state9 : Doubleton 2 := {HyperbolicHalf.state9 with
  parameters := wideParameters
  remainderBox := ![⟨(-14999788909 : ℚ) / 144115188075855872, (14999788909 : ℚ) / 144115188075855872⟩, ⟨(-15586925727 : ℚ) / 144115188075855872, (15586925727 : ℚ) / 144115188075855872⟩, ⟨(-12807928189 : ℚ) / 144115188075855872, (12807928189 : ℚ) / 144115188075855872⟩]}
def step8 : DoubletonEndpoint 2 := {HyperbolicHalf.step8 with
  input := state8
  output := state9}
theorem step8_valid : step8.Valid := by
  refine ⟨HyperbolicHalf.step8_accepted.2.1.1,?_,
    HyperbolicHalf.step8_accepted.2.1.2.2.1,
    HyperbolicHalf.step8_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step8_accepted : step8.Accepted :=
  ⟨HyperbolicHalf.step8_accepted.1,step8_valid,HyperbolicHalf.step8_accepted.2.2⟩
def tangent8 : DoubletonTangent 2 where
  step := step8
  inputBox := ![⟨(1228997095696449 : ℚ) / 72057594037927936, (10479938681804359 : ℚ) / 576460752303423488⟩, ⟨(1477436154445676953 : ℚ) / 1152921504606846976, (184848341500124923 : ℚ) / 144115188075855872⟩, ⟨(-512842071034711921 : ℚ) / 576460752303423488, (-1024544372505642793 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(21729483802573395 : ℚ) / 288230376151711744, (88446126527545699 : ℚ) / 1152921504606846976⟩, ⟨(188148153858443427 : ℚ) / 144115188075855872, (753386609121846187 : ℚ) / 576460752303423488⟩, ⟨(-976676710141924613 : ℚ) / 1152921504606846976, (-975371809773153497 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer8
  offsetRadius := (309258953005827 : ℚ) / 576460752303423488
  inputRadius := (492425787521716993 : ℚ) / 288230376151711744
theorem tangent8_valid : tangent8.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer8_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube8 : JetChecker.Box := ![⟨(35275065837018724180061 : ℚ) / 37778931862957161709568, (1150320758544851085464307 : ℚ) / 1208925819614629174706176⟩, ⟨(2645259741834162421183649 : ℚ) / 1208925819614629174706176, (1377075276345255134538537 : ℚ) / 604462909807314587353088⟩, ⟨(72640536237375060275151 : ℚ) / 75557863725914323419136, (318386655381902760248107 : ℚ) / 302231454903657293676544⟩]
def sin8 : Fin 3 → ScaledInterval := ![⟨14682035704393011937, 15167392172136997554⟩, ⟨13333226398848053057, 15729665003052044177⟩, ⟨14261224295391899210, 16897611616803797876⟩]
def cos8 : Fin 3 → ScaledInterval := ![⟨10661411495773050215, 11018840190771727077⟩, ⟨-12195866076519257138, -10469503002639385008⟩, ⟨8832899628947033556, 10848927431798984866⟩]
def winding8 : Fin 3 → ℤ := ![0, 0, 0]
def reflect8 : Fin 3 → Bool := ![false, true, false]
def field8 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin8 i).toRational 18446744073709551616)
  (fun i => (cos8 i).toRational 18446744073709551616)
theorem sin8_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube8 i) (winding8 i) (reflect8 i)).Included
      ((sin8 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube8 i) (winding8 i)
    (reflect8 i) (sin8 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos8_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube8 i) (winding8 i) (reflect8 i)).Included
      ((cos8 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube8 i) (winding8 i)
    (reflect8 i) (cos8 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed8 {ξ : Fin 2 → ℝ} {x : Space} (hx : state8.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step8.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step8 step8_accepted
    tangent8_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube8 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin8_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding8 i) (reflect8 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos8_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding8 i) (reflect8 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field8 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field8).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
