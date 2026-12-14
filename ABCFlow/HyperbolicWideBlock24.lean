/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock23
import ABCFlow.HyperbolicHalf.Step96
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state94 : Doubleton 2 := {HyperbolicHalf.state94 with
  parameters := wideParameters
  remainderBox := ![⟨(-39904274707501 : ℚ) / 1152921504606846976, (39904274707501 : ℚ) / 1152921504606846976⟩, ⟨(-23865303415239 : ℚ) / 1152921504606846976, (23865303415239 : ℚ) / 1152921504606846976⟩, ⟨(-20672771524545 : ℚ) / 1152921504606846976, (20672771524545 : ℚ) / 1152921504606846976⟩]}
def step93 : DoubletonEndpoint 2 := {HyperbolicHalf.step93 with
  input := state93
  output := state94}
theorem step93_valid : step93.Valid := by
  refine ⟨HyperbolicHalf.step93_accepted.2.1.1,?_,
    HyperbolicHalf.step93_accepted.2.1.2.2.1,
    HyperbolicHalf.step93_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step93_accepted : step93.Accepted :=
  ⟨HyperbolicHalf.step93_accepted.1,step93_valid,HyperbolicHalf.step93_accepted.2.2⟩
def tangent93 : DoubletonTangent 2 where
  step := step93
  inputBox := ![⟨(3267897405807053569 : ℚ) / 1152921504606846976, (1875766609181393813 : ℚ) / 576460752303423488⟩, ⟨(884923875496349453 : ℚ) / 1152921504606846976, (588108421438808317 : ℚ) / 576460752303423488⟩, ⟨(-243405339067515897 : ℚ) / 1152921504606846976, (14657246835437281 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(405438322411519573 : ℚ) / 144115188075855872, (1879600712230875343 : ℚ) / 576460752303423488⟩, ⟨(439505741479957197 : ℚ) / 576460752303423488, (594790293842189829 : ℚ) / 576460752303423488⟩, ⟨(-253453318825249749 : ℚ) / 1152921504606846976, (983600768756773 : ℚ) / 72057594037927936⟩]
  transfer := HyperbolicHalf.transfer93
  offsetRadius := (1314213170039919 : ℚ) / 1152921504606846976
  inputRadius := (4395407901035123785 : ℚ) / 1152921504606846976
theorem tangent93_valid : tangent93.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer93_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube93 : JetChecker.Box := ![⟨(-2503365972073373805520689 : ℚ) / 1208925819614629174706176, (-2465572253148099692378217 : ℚ) / 1208925819614629174706176⟩, ⟨(774958163269148578341713 : ℚ) / 604462909807314587353088, (1568845452079288015514545 : ℚ) / 1208925819614629174706176⟩, ⟨(1670681610492854597081443 : ℚ) / 302231454903657293676544, (1681893963877838189638915 : ℚ) / 302231454903657293676544⟩]
def sin93 : Fin 3 → ScaledInterval := ![⟨-16799287565524065974, -15847356982885054721⟩, ⟨17440998516081771608, 18005343685876341065⟩, ⟨-12832184341112165407, -11953463838301454069⟩]
def cos93 : Fin 3 → ScaledInterval := ![⟨-8966362322113471350, -8209013286928402063⟩, ⟨4871363374137465156, 5356190973031594178⟩, ⟨13383972396586834441, 13935120448732946681⟩]
def winding93 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect93 : Fin 3 → Bool := ![true, false, false]
def field93 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin93 i).toRational 18446744073709551616)
  (fun i => (cos93 i).toRational 18446744073709551616)
theorem sin93_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube93 i) (winding93 i) (reflect93 i)).Included
      ((sin93 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube93 i) (winding93 i)
    (reflect93 i) (sin93 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos93_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube93 i) (winding93 i) (reflect93 i)).Included
      ((cos93 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube93 i) (winding93 i)
    (reflect93 i) (cos93 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed93 {ξ : Fin 2 → ℝ} {x : Space} (hx : state93.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step93.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step93 step93_accepted
    tangent93_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube93 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin93_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding93 i) (reflect93 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos93_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding93 i) (reflect93 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field93 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field93).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state95 : Doubleton 2 := {HyperbolicHalf.state95 with
  parameters := wideParameters
  remainderBox := ![⟨(-10659261371719 : ℚ) / 288230376151711744, (10659261371719 : ℚ) / 288230376151711744⟩, ⟨(-25470063166711 : ℚ) / 1152921504606846976, (25470063166711 : ℚ) / 1152921504606846976⟩, ⟨(-21357755689613 : ℚ) / 1152921504606846976, (21357755689613 : ℚ) / 1152921504606846976⟩]}
def step94 : DoubletonEndpoint 2 := {HyperbolicHalf.step94 with
  input := state94
  output := state95}
theorem step94_valid : step94.Valid := by
  refine ⟨HyperbolicHalf.step94_accepted.2.1.1,?_,
    HyperbolicHalf.step94_accepted.2.1.2.2.1,
    HyperbolicHalf.step94_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step94_accepted : step94.Accepted :=
  ⟨HyperbolicHalf.step94_accepted.1,step94_valid,HyperbolicHalf.step94_accepted.2.2⟩
def tangent94 : DoubletonTangent 2 where
  step := step94
  inputBox := ![⟨(405438322411519573 : ℚ) / 144115188075855872, (1879600712230875343 : ℚ) / 576460752303423488⟩, ⟨(439505741479957197 : ℚ) / 576460752303423488, (594790293842189829 : ℚ) / 576460752303423488⟩, ⟨(-253453318825249749 : ℚ) / 1152921504606846976, (983600768756773 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(1612395878755407451 : ℚ) / 576460752303423488, (236010248672916003 : ℚ) / 72057594037927936⟩, ⟨(868200653163885651 : ℚ) / 1152921504606846976, (74981126520947773 : ℚ) / 72057594037927936⟩, ⟨(-130714756059479923 : ℚ) / 576460752303423488, (1044540481475909 : ℚ) / 72057594037927936⟩]
  transfer := HyperbolicHalf.transfer94
  offsetRadius := (653340335687469 : ℚ) / 576460752303423488
  inputRadius := (2194864596721673819 : ℚ) / 576460752303423488
theorem tangent94_valid : tangent94.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer94_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube94 : JetChecker.Box := ![⟨(-632691143799424457406453 : ℚ) / 302231454903657293676544, (-623870531428013730978655 : ℚ) / 302231454903657293676544⟩, ⟨(385368477819503689971985 : ℚ) / 302231454903657293676544, (1557852221556949804849971 : ℚ) / 1208925819614629174706176⟩, ⟨(6720240068593283732717059 : ℚ) / 1208925819614629174706176, (6763123680971759586455889 : ℚ) / 1208925819614629174706176⟩]
def sin94 : Fin 3 → ScaledInterval := ![⟨-16551543629675265209, -15679380309152290679⟩, ⟨17439159267857011427, 17924097914852748087⟩, ⟨-12386977586383637474, -11562319606786369779⟩]
def cos94 : Fin 3 → ScaledInterval := ![⟨-9315356934395212913, -8629201872933389741⟩, ⟨5048326034782663624, 5463907480039749731⟩, ⟨13777022878742313050, 14278858857514784607⟩]
def winding94 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect94 : Fin 3 → Bool := ![true, false, false]
def field94 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin94 i).toRational 18446744073709551616)
  (fun i => (cos94 i).toRational 18446744073709551616)
theorem sin94_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube94 i) (winding94 i) (reflect94 i)).Included
      ((sin94 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube94 i) (winding94 i)
    (reflect94 i) (sin94 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos94_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube94 i) (winding94 i) (reflect94 i)).Included
      ((cos94 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube94 i) (winding94 i)
    (reflect94 i) (cos94 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed94 {ξ : Fin 2 → ℝ} {x : Space} (hx : state94.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step94.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step94 step94_accepted
    tangent94_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube94 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin94_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding94 i) (reflect94 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos94_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding94 i) (reflect94 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field94 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field94).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state96 : Doubleton 2 := {HyperbolicHalf.state96 with
  parameters := wideParameters
  remainderBox := ![⟨(-11395447439099 : ℚ) / 288230376151711744, (11395447439099 : ℚ) / 288230376151711744⟩, ⟨(-27172381815135 : ℚ) / 1152921504606846976, (27172381815135 : ℚ) / 1152921504606846976⟩, ⟨(-5451326241445 : ℚ) / 288230376151711744, (5451326241445 : ℚ) / 288230376151711744⟩]}
def step95 : DoubletonEndpoint 2 := {HyperbolicHalf.step95 with
  input := state95
  output := state96}
theorem step95_valid : step95.Valid := by
  refine ⟨HyperbolicHalf.step95_accepted.2.1.1,?_,
    HyperbolicHalf.step95_accepted.2.1.2.2.1,
    HyperbolicHalf.step95_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step95_accepted : step95.Accepted :=
  ⟨HyperbolicHalf.step95_accepted.1,step95_valid,HyperbolicHalf.step95_accepted.2.2⟩
def tangent95 : DoubletonTangent 2 where
  step := step95
  inputBox := ![⟨(1612395878755407451 : ℚ) / 576460752303423488, (236010248672916003 : ℚ) / 72057594037927936⟩, ⟨(868200653163885651 : ℚ) / 1152921504606846976, (74981126520947773 : ℚ) / 72057594037927936⟩, ⟨(-130714756059479923 : ℚ) / 576460752303423488, (1044540481475909 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(3209960839837147525 : ℚ) / 1152921504606846976, (3799768260477702561 : ℚ) / 1152921504606846976⟩, ⟨(426852017170951441 : ℚ) / 576460752303423488, (301852289812817423 : ℚ) / 288230376151711744⟩, ⟨(-266486438912286539 : ℚ) / 1152921504606846976, (17520736348378879 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer95
  offsetRadius := (163293816439683 : ℚ) / 144115188075855872
  inputRadius := (4408844165515834289 : ℚ) / 1152921504606846976
theorem tangent95_valid : tangent95.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer95_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube95 : JetChecker.Box := ![⟨(-2556062231364378384434027 : ℚ) / 1208925819614629174706176, (-1261538176855951682689729 : ℚ) / 604462909807314587353088⟩, ⟨(95951336369908097411441 : ℚ) / 75557863725914323419136, (774619283305739342623971 : ℚ) / 604462909807314587353088⟩, ⟨(844498438243616583980913 : ℚ) / 151115727451828646838272, (6797125194044973780155141 : ℚ) / 1208925819614629174706176⟩]
def sin95 : Fin 3 → ScaledInterval := ![⟨-16316336866140084978, -15514786185005392456⟩, ⟨17442661028429068440, 17855510222793093823⟩, ⟨-11953956933266050064, -11176436637288952399⟩]
def cos95 : Fin 3 → ScaledInterval := ![⟨-9634666817409756102, -9010862220445609138⟩, ⟨5188202977470426433, 5541327655753643496⟩, ⟨14138285755850121204, 14597064903076603841⟩]
def winding95 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect95 : Fin 3 → Bool := ![true, false, false]
def field95 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin95 i).toRational 18446744073709551616)
  (fun i => (cos95 i).toRational 18446744073709551616)
theorem sin95_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube95 i) (winding95 i) (reflect95 i)).Included
      ((sin95 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube95 i) (winding95 i)
    (reflect95 i) (sin95 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos95_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube95 i) (winding95 i) (reflect95 i)).Included
      ((cos95 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube95 i) (winding95 i)
    (reflect95 i) (cos95 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed95 {ξ : Fin 2 → ℝ} {x : Space} (hx : state95.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step95.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step95 step95_accepted
    tangent95_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube95 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin95_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding95 i) (reflect95 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos95_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding95 i) (reflect95 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field95 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field95).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state97 : Doubleton 2 := {HyperbolicHalf.state97 with
  parameters := wideParameters
  remainderBox := ![⟨(-12163321371817 : ℚ) / 288230376151711744, (12163321371817 : ℚ) / 288230376151711744⟩, ⟨(-28927238919883 : ℚ) / 1152921504606846976, (28927238919883 : ℚ) / 1152921504606846976⟩, ⟨(-21954110070747 : ℚ) / 1152921504606846976, (21954110070747 : ℚ) / 1152921504606846976⟩]}
def step96 : DoubletonEndpoint 2 := {HyperbolicHalf.step96 with
  input := state96
  output := state97}
theorem step96_valid : step96.Valid := by
  refine ⟨HyperbolicHalf.step96_accepted.2.1.1,?_,
    HyperbolicHalf.step96_accepted.2.1.2.2.1,
    HyperbolicHalf.step96_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step96_accepted : step96.Accepted :=
  ⟨HyperbolicHalf.step96_accepted.1,step96_valid,HyperbolicHalf.step96_accepted.2.2⟩
def tangent96 : DoubletonTangent 2 where
  step := step96
  inputBox := ![⟨(3209960839837147525 : ℚ) / 1152921504606846976, (3799768260477702561 : ℚ) / 1152921504606846976⟩, ⟨(426852017170951441 : ℚ) / 576460752303423488, (301852289812817423 : ℚ) / 288230376151711744⟩, ⟨(-266486438912286539 : ℚ) / 1152921504606846976, (17520736348378879 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1598848716440542285 : ℚ) / 576460752303423488, (3827590492635027731 : ℚ) / 1152921504606846976⟩, ⟨(817407733124745 : ℚ) / 1125899906842624, (303408045784485729 : ℚ) / 288230376151711744⟩, ⟨(-133942597861367087 : ℚ) / 576460752303423488, (18101613576985893 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer96
  offsetRadius := (656187628265629 : ℚ) / 576460752303423488
  inputRadius := (4449731209123463697 : ℚ) / 1152921504606846976
theorem tangent96_valid : tangent96.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer96_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube96 : JetChecker.Box := ![⟨(-322427525453501515363479 : ℚ) / 151115727451828646838272, (-2548530464035202662291699 : ℚ) / 1208925819614629174706176⟩, ⟨(1531019931896916767049165 : ℚ) / 1208925819614629174706176, (1542852664425316898015423 : ℚ) / 1208925819614629174706176⟩, ⟨(6790147194590069545721543 : ℚ) / 1208925819614629174706176, (6829742189780524550444893 : ℚ) / 1208925819614629174706176⟩]
def sin96 : Fin 3 → ScaledInterval := ![⟨-16093786842393603355, -15354815802277968587⟩, ⟨17451906328209267657, 17799114167755627289⟩, ⟨-11532370754240203716, -10795922254710837638⟩]
def cos96 : Fin 3 → ScaledInterval := ![⟨-9926823107810642396, -9357696851289553276⟩, ⟨5293737358556214334, 5590307040930056130⟩, ⟨14471186462957052500, 14892256935270820413⟩]
def winding96 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect96 : Fin 3 → Bool := ![true, false, false]
def field96 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin96 i).toRational 18446744073709551616)
  (fun i => (cos96 i).toRational 18446744073709551616)
theorem sin96_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube96 i) (winding96 i) (reflect96 i)).Included
      ((sin96 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube96 i) (winding96 i)
    (reflect96 i) (sin96 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos96_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube96 i) (winding96 i) (reflect96 i)).Included
      ((cos96 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube96 i) (winding96 i)
    (reflect96 i) (cos96 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed96 {ξ : Fin 2 → ℝ} {x : Space} (hx : state96.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step96.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step96 step96_accepted
    tangent96_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube96 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin96_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding96 i) (reflect96 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos96_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding96 i) (reflect96 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field96 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field96).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
