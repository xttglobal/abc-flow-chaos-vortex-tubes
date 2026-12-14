/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock21
import ABCFlow.HyperbolicHalf.Step88
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state86 : Doubleton 2 := {HyperbolicHalf.state86 with
  parameters := wideParameters
  remainderBox := ![⟨(-14809718255331 : ℚ) / 576460752303423488, (14809718255331 : ℚ) / 576460752303423488⟩, ⟨(-3783503861427 : ℚ) / 288230376151711744, (3783503861427 : ℚ) / 288230376151711744⟩, ⟨(-13191612327365 : ℚ) / 1152921504606846976, (13191612327365 : ℚ) / 1152921504606846976⟩]}
def step85 : DoubletonEndpoint 2 := {HyperbolicHalf.step85 with
  input := state85
  output := state86}
theorem step85_valid : step85.Valid := by
  refine ⟨HyperbolicHalf.step85_accepted.2.1.1,?_,
    HyperbolicHalf.step85_accepted.2.1.2.2.1,
    HyperbolicHalf.step85_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step85_accepted : step85.Accepted :=
  ⟨HyperbolicHalf.step85_accepted.1,step85_valid,HyperbolicHalf.step85_accepted.2.2⟩
def tangent85 : DoubletonTangent 2 where
  step := step85
  inputBox := ![⟨(3900093041090810203 : ℚ) / 1152921504606846976, (4281511904260944801 : ℚ) / 1152921504606846976⟩, ⟨(372445038716730721 : ℚ) / 576460752303423488, (931391559948124385 : ℚ) / 1152921504606846976⟩, ⟨(-155708952220217399 : ℚ) / 1152921504606846976, (1387989107813445 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3766176190852509745 : ℚ) / 1152921504606846976, (4146768790298589213 : ℚ) / 1152921504606846976⟩, ⟨(24232164776638633 : ℚ) / 36028797018963968, (486106019994133497 : ℚ) / 576460752303423488⟩, ⟨(-82468532130156133 : ℚ) / 576460752303423488, (6707004404011243 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer85
  offsetRadius := (430542113578683 : ℚ) / 288230376151711744
  inputRadius := (1418190536889191997 : ℚ) / 288230376151711744
theorem tangent85_valid : tangent85.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer85_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube85 : JetChecker.Box := ![⟨(-68304052723146059956279 : ℚ) / 37778931862957161709568, (-2118803539317447298379081 : ℚ) / 1208925819614629174706176⟩, ⟨(1716025414478049199855769 : ℚ) / 1208925819614629174706176, (881717411070705776716001 : ℚ) / 604462909807314587353088⟩, ⟨(3146809839829951383295833 : ℚ) / 604462909807314587353088, (3181910015711790437085423 : ℚ) / 604462909807314587353088⟩]
def sin85 : Fin 3 → ScaledInterval := ![⟨-19097991150141146660, -16974868503453040823⟩, ⟨17477864969335655683, 19088975365683496822⟩, ⟨-16835643818438474592, -15119889447421320216⟩]
def cos85 : Fin 3 → ScaledInterval := ![⟨-4765879865546773421, -2904560572919464946⟩, ⟨1702644090278597357, 3142188251006388608⟩, ⟨8533527517754043365, 9873706753967151488⟩]
def winding85 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect85 : Fin 3 → Bool := ![true, false, false]
def field85 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin85 i).toRational 18446744073709551616)
  (fun i => (cos85 i).toRational 18446744073709551616)
theorem sin85_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube85 i) (winding85 i) (reflect85 i)).Included
      ((sin85 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube85 i) (winding85 i)
    (reflect85 i) (sin85 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos85_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube85 i) (winding85 i) (reflect85 i)).Included
      ((cos85 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube85 i) (winding85 i)
    (reflect85 i) (cos85 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed85 {ξ : Fin 2 → ℝ} {x : Space} (hx : state85.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step85.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step85 step85_accepted
    tangent85_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube85 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin85_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding85 i) (reflect85 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos85_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding85 i) (reflect85 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field85 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field85).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state87 : Doubleton 2 := {HyperbolicHalf.state87 with
  parameters := wideParameters
  remainderBox := ![⟨(-14895648341903 : ℚ) / 576460752303423488, (14895648341903 : ℚ) / 576460752303423488⟩, ⟨(-15953911256005 : ℚ) / 1152921504606846976, (15953911256005 : ℚ) / 1152921504606846976⟩, ⟨(-14037796989137 : ℚ) / 1152921504606846976, (14037796989137 : ℚ) / 1152921504606846976⟩]}
def step86 : DoubletonEndpoint 2 := {HyperbolicHalf.step86 with
  input := state86
  output := state87}
theorem step86_valid : step86.Valid := by
  refine ⟨HyperbolicHalf.step86_accepted.2.1.1,?_,
    HyperbolicHalf.step86_accepted.2.1.2.2.1,
    HyperbolicHalf.step86_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step86_accepted : step86.Accepted :=
  ⟨HyperbolicHalf.step86_accepted.1,step86_valid,HyperbolicHalf.step86_accepted.2.2⟩
def tangent86 : DoubletonTangent 2 where
  step := step86
  inputBox := ![⟨(3766176190852509745 : ℚ) / 1152921504606846976, (4146768790298589213 : ℚ) / 1152921504606846976⟩, ⟨(24232164776638633 : ℚ) / 36028797018963968, (486106019994133497 : ℚ) / 576460752303423488⟩, ⟨(-82468532130156133 : ℚ) / 576460752303423488, (6707004404011243 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3649107700306365809 : ℚ) / 1152921504606846976, (2016074055340304781 : ℚ) / 576460752303423488⟩, ⟨(100471214467682913 : ℚ) / 144115188075855872, (1011234921236361103 : ℚ) / 1152921504606846976⟩, ⟨(-174830999953267261 : ℚ) / 1152921504606846976, (7843906177799119 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer86
  offsetRadius := (1635881772275313 : ℚ) / 1152921504606846976
  inputRadius := (5393975234222439997 : ℚ) / 1152921504606846976
theorem tangent86_valid : tangent86.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer86_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube86 : JetChecker.Box := ![⟨(-1118488373238730374589139 : ℚ) / 604462909807314587353088, (-1087301020031084378318255 : ℚ) / 604462909807314587353088⟩, ⟨(1683962446955658081076739 : ℚ) / 1208925819614629174706176, (1726992360199999009544761 : ℚ) / 1208925819614629174706176⟩, ⟨(6353087956615094756722509 : ℚ) / 1208925819614629174706176, (6419113087914448045858929 : ℚ) / 1208925819614629174706176⟩]
def sin86 : Fin 3 → ScaledInterval := ![⟨-18801821575455116116, -16898005433624905263⟩, ⟨17495158704537451133, 18920987853323330684⟩, ⟨-16301675389229898981, -14746023689598310532⟩]
def cos86 : Fin 3 → ScaledInterval := ![⟨-5454349468462273992, -3805573225959994888⟩, ⟨2306682528768800599, 3572320791310025928⟩, ⟨9359198036275673520, 10544447837031354621⟩]
def winding86 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect86 : Fin 3 → Bool := ![true, false, false]
def field86 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin86 i).toRational 18446744073709551616)
  (fun i => (cos86 i).toRational 18446744073709551616)
theorem sin86_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube86 i) (winding86 i) (reflect86 i)).Included
      ((sin86 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube86 i) (winding86 i)
    (reflect86 i) (sin86 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos86_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube86 i) (winding86 i) (reflect86 i)).Included
      ((cos86 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube86 i) (winding86 i)
    (reflect86 i) (cos86 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed86 {ξ : Fin 2 → ℝ} {x : Space} (hx : state86.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step86.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step86 step86_accepted
    tangent86_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube86 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin86_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding86 i) (reflect86 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos86_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding86 i) (reflect86 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field86 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field86).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state88 : Doubleton 2 := {HyperbolicHalf.state88 with
  parameters := wideParameters
  remainderBox := ![⟨(-15122298066453 : ℚ) / 576460752303423488, (15122298066453 : ℚ) / 576460752303423488⟩, ⟨(-525551658057 : ℚ) / 36028797018963968, (525551658057 : ℚ) / 36028797018963968⟩, ⟨(-14934789116219 : ℚ) / 1152921504606846976, (14934789116219 : ℚ) / 1152921504606846976⟩]}
def step87 : DoubletonEndpoint 2 := {HyperbolicHalf.step87 with
  input := state87
  output := state88}
theorem step87_valid : step87.Valid := by
  refine ⟨HyperbolicHalf.step87_accepted.2.1.1,?_,
    HyperbolicHalf.step87_accepted.2.1.2.2.1,
    HyperbolicHalf.step87_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step87_accepted : step87.Accepted :=
  ⟨HyperbolicHalf.step87_accepted.1,step87_valid,HyperbolicHalf.step87_accepted.2.2⟩
def tangent87 : DoubletonTangent 2 where
  step := step87
  inputBox := ![⟨(3649107700306365809 : ℚ) / 1152921504606846976, (2016074055340304781 : ℚ) / 576460752303423488⟩, ⟨(100471214467682913 : ℚ) / 144115188075855872, (1011234921236361103 : ℚ) / 1152921504606846976⟩, ⟨(-174830999953267261 : ℚ) / 1152921504606846976, (7843906177799119 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(887225535102773997 : ℚ) / 288230376151711744, (492254311344716859 : ℚ) / 144115188075855872⟩, ⟨(103644567482892639 : ℚ) / 144115188075855872, (1047875249102104675 : ℚ) / 1152921504606846976⟩, ⟨(-92696432827047417 : ℚ) / 576460752303423488, (8974314441318753 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer87
  offsetRadius := (24362796681305 : ℚ) / 18014398509481984
  inputRadius := (5146106651368164823 : ℚ) / 1152921504606846976
theorem tangent87_valid : tangent87.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer87_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube87 : JetChecker.Box := ![⟨(-2284479647987755757996403 : ℚ) / 1208925819614629174706176, (-2226406201833752969106467 : ℚ) / 1208925819614629174706176⟩, ⟨(25867479897268567763491 : ℚ) / 18889465931478580854784, (1694396458397894724218169 : ℚ) / 1208925819614629174706176⟩, ⟨(6408972920854159827711905 : ℚ) / 1208925819614629174706176, (6471110887692154499152729 : ℚ) / 1208925819614629174706176⟩]
def sin87 : Fin 3 → ScaledInterval := ![⟨-18500998823697724474, -16790063961056217552⟩, ⟨17498712281307431331, 18758483027864560511⟩, ⟨-15773002313166890553, -14357288491367770395⟩]
def cos87 : Fin 3 → ScaledInterval := ![⟨-6090992504245838336, -4627462561260474676⟩, ⟨2842615871467637846, 3953954416818737172⟩, ⟨10109195396929637731, 11160413272553679451⟩]
def winding87 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect87 : Fin 3 → Bool := ![true, false, false]
def field87 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin87 i).toRational 18446744073709551616)
  (fun i => (cos87 i).toRational 18446744073709551616)
theorem sin87_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube87 i) (winding87 i) (reflect87 i)).Included
      ((sin87 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube87 i) (winding87 i)
    (reflect87 i) (sin87 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos87_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube87 i) (winding87 i) (reflect87 i)).Included
      ((cos87 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube87 i) (winding87 i)
    (reflect87 i) (cos87 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed87 {ξ : Fin 2 → ℝ} {x : Space} (hx : state87.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step87.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step87 step87_accepted
    tangent87_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube87 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin87_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding87 i) (reflect87 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos87_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding87 i) (reflect87 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field87 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field87).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state89 : Doubleton 2 := {HyperbolicHalf.state89 with
  parameters := wideParameters
  remainderBox := ![⟨(-7751360727067 : ℚ) / 288230376151711744, (7751360727067 : ℚ) / 288230376151711744⟩, ⟨(-17740221695241 : ℚ) / 1152921504606846976, (17740221695241 : ℚ) / 1152921504606846976⟩, ⟨(-3969862754691 : ℚ) / 288230376151711744, (3969862754691 : ℚ) / 288230376151711744⟩]}
def step88 : DoubletonEndpoint 2 := {HyperbolicHalf.step88 with
  input := state88
  output := state89}
theorem step88_valid : step88.Valid := by
  refine ⟨HyperbolicHalf.step88_accepted.2.1.1,?_,
    HyperbolicHalf.step88_accepted.2.1.2.2.1,
    HyperbolicHalf.step88_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step88_accepted : step88.Accepted :=
  ⟨HyperbolicHalf.step88_accepted.1,step88_valid,HyperbolicHalf.step88_accepted.2.2⟩
def tangent88 : DoubletonTangent 2 where
  step := step88
  inputBox := ![⟨(887225535102773997 : ℚ) / 288230376151711744, (492254311344716859 : ℚ) / 144115188075855872⟩, ⟨(103644567482892639 : ℚ) / 144115188075855872, (1047875249102104675 : ℚ) / 1152921504606846976⟩, ⟨(-92696432827047417 : ℚ) / 576460752303423488, (8974314441318753 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(216567823394097057 : ℚ) / 72057594037927936, (483036746215739349 : ℚ) / 144115188075855872⟩, ⟨(850759024531814071 : ℚ) / 1152921504606846976, (135187172585317187 : ℚ) / 144115188075855872⟩, ⟨(-196574274249471999 : ℚ) / 1152921504606846976, (5052906434268763 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer88
  offsetRadius := (1492442872792137 : ℚ) / 1152921504606846976
  inputRadius := (4930158858463654173 : ℚ) / 1152921504606846976
theorem tangent88_valid : tangent88.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer88_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube88 : JetChecker.Box := ![⟨(-1164233026413362610654887 : ℚ) / 604462909807314587353088, (-1137216171790506561000141 : ℚ) / 604462909807314587353088⟩, ⟨(1630493863562592145791639 : ℚ) / 1208925819614629174706176, (832727846188316383875935 : ℚ) / 604462909807314587353088⟩, ⟨(6461523134655556545677029 : ℚ) / 1208925819614629174706176, (815008459313229406490341 : ℚ) / 151115727451828646838272⟩]
def sin88 : Fin 3 → ScaledInterval := ![⟨-18200140646465931809, -16658923365956168520⟩, ⟨17493263082303792039, 18604109784251352295⟩, ⟨-15252775609036756941, -13959365205492814535⟩]
def cos88 : Fin 3 → ScaledInterval := ![⟨-6677976500505316675, -5375879934529436900⟩, ⟨3314946454138029438, 4289299984075031183⟩, ⟨10790498591459688224, 11725771841503187618⟩]
def winding88 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect88 : Fin 3 → Bool := ![true, false, false]
def field88 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin88 i).toRational 18446744073709551616)
  (fun i => (cos88 i).toRational 18446744073709551616)
theorem sin88_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube88 i) (winding88 i) (reflect88 i)).Included
      ((sin88 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube88 i) (winding88 i)
    (reflect88 i) (sin88 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos88_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube88 i) (winding88 i) (reflect88 i)).Included
      ((cos88 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube88 i) (winding88 i)
    (reflect88 i) (cos88 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed88 {ξ : Fin 2 → ℝ} {x : Space} (hx : state88.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step88.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step88 step88_accepted
    tangent88_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube88 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin88_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding88 i) (reflect88 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos88_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding88 i) (reflect88 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field88 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field88).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
