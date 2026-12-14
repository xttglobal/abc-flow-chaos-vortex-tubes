/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock14
import ABCFlow.HyperbolicHalf.Step60
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state58 : Doubleton 2 := {HyperbolicHalf.state58 with
  parameters := wideParameters
  remainderBox := ![⟨(-10868075520959 : ℚ) / 576460752303423488, (10868075520959 : ℚ) / 576460752303423488⟩, ⟨(-1564899601013 : ℚ) / 1152921504606846976, (1564899601013 : ℚ) / 1152921504606846976⟩, ⟨(-514580573769 : ℚ) / 576460752303423488, (514580573769 : ℚ) / 576460752303423488⟩]}
def step57 : DoubletonEndpoint 2 := {HyperbolicHalf.step57 with
  input := state57
  output := state58}
theorem step57_valid : step57.Valid := by
  refine ⟨HyperbolicHalf.step57_accepted.2.1.1,?_,
    HyperbolicHalf.step57_accepted.2.1.2.2.1,
    HyperbolicHalf.step57_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step57_accepted : step57.Accepted :=
  ⟨HyperbolicHalf.step57_accepted.1,step57_valid,HyperbolicHalf.step57_accepted.2.2⟩
def tangent57 : DoubletonTangent 2 where
  step := step57
  inputBox := ![⟨(1891960554217156397 : ℚ) / 576460752303423488, (4041587342170553997 : ℚ) / 1152921504606846976⟩, ⟨(779861551291053789 : ℚ) / 1152921504606846976, (798448748789367953 : ℚ) / 1152921504606846976⟩, ⟨(-66208231291205033 : ℚ) / 1152921504606846976, (-27235255308002281 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(31489726858875255 : ℚ) / 9007199254740992, (538526887883265355 : ℚ) / 144115188075855872⟩, ⟨(374009635535647173 : ℚ) / 576460752303423488, (192044127721878107 : ℚ) / 288230376151711744⟩, ⟨(-65941243757946329 : ℚ) / 1152921504606846976, (-6582277701780943 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer57
  offsetRadius := (1897688732942045 : ℚ) / 1152921504606846976
  inputRadius := (3072021375909347995 : ℚ) / 576460752303423488
theorem tangent57_valid : tangent57.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer57_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube57 : JetChecker.Box := ![⟨(348099435178412647499623 : ℚ) / 1208925819614629174706176, (211277049576606401588625 : ℚ) / 604462909807314587353088⟩, ⟨(3717421057349041806100191 : ℚ) / 1208925819614629174706176, (3776695587787732298691463 : ℚ) / 1208925819614629174706176⟩, ⟨(3612632268078793243370771 : ℚ) / 1208925819614629174706176, (1847743711781856795691013 : ℚ) / 604462909807314587353088⟩]
def sin57 : Fin 3 → ScaledInterval := ![⟨5180592378870784961, 6375068032172964275⟩, ⟨323445543374571025, 1228795382128125587⟩, ⟨1552418400959327280, 2825902976869236575⟩]
def cos57 : Fin 3 → ScaledInterval := ![⟨17325159565998169218, 17693491066117099646⟩, ⟨-18443907601126906330, -18405816091055331255⟩, ⟨-18380909938397547209, -18230044954810552083⟩]
def winding57 : Fin 3 → ℤ := ![0, 0, 0]
def reflect57 : Fin 3 → Bool := ![false, true, true]
def field57 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin57 i).toRational 18446744073709551616)
  (fun i => (cos57 i).toRational 18446744073709551616)
theorem sin57_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube57 i) (winding57 i) (reflect57 i)).Included
      ((sin57 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube57 i) (winding57 i)
    (reflect57 i) (sin57 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos57_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube57 i) (winding57 i) (reflect57 i)).Included
      ((cos57 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube57 i) (winding57 i)
    (reflect57 i) (cos57 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed57 {ξ : Fin 2 → ℝ} {x : Space} (hx : state57.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step57.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step57 step57_accepted
    tangent57_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube57 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin57_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding57 i) (reflect57 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos57_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding57 i) (reflect57 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field57 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field57).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state59 : Doubleton 2 := {HyperbolicHalf.state59 with
  parameters := wideParameters
  remainderBox := ![⟨(-23351885747877 : ℚ) / 1152921504606846976, (23351885747877 : ℚ) / 1152921504606846976⟩, ⟨(-212484494551 : ℚ) / 144115188075855872, (212484494551 : ℚ) / 144115188075855872⟩, ⟨(-1172903717853 : ℚ) / 1152921504606846976, (1172903717853 : ℚ) / 1152921504606846976⟩]}
def step58 : DoubletonEndpoint 2 := {HyperbolicHalf.step58 with
  input := state58
  output := state59}
theorem step58_valid : step58.Valid := by
  refine ⟨HyperbolicHalf.step58_accepted.2.1.1,?_,
    HyperbolicHalf.step58_accepted.2.1.2.2.1,
    HyperbolicHalf.step58_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step58_accepted : step58.Accepted :=
  ⟨HyperbolicHalf.step58_accepted.1,step58_valid,HyperbolicHalf.step58_accepted.2.2⟩
def tangent58 : DoubletonTangent 2 where
  step := step58
  inputBox := ![⟨(31489726858875255 : ℚ) / 9007199254740992, (538526887883265355 : ℚ) / 144115188075855872⟩, ⟨(374009635535647173 : ℚ) / 576460752303423488, (192044127721878107 : ℚ) / 288230376151711744⟩, ⟨(-65941243757946329 : ℚ) / 1152921504606846976, (-6582277701780943 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1070883016118037615 : ℚ) / 288230376151711744, (4581724370807228525 : ℚ) / 1152921504606846976⟩, ⟨(179108866648956735 : ℚ) / 288230376151711744, (738345107300563905 : ℚ) / 1152921504606846976⟩, ⟨(-65991182467057401 : ℚ) / 1152921504606846976, (-25422672975729839 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer58
  offsetRadius := (2022657015283759 : ℚ) / 1152921504606846976
  inputRadius := (6550529947851096387 : ℚ) / 1152921504606846976
theorem tangent58_valid : tangent58.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer58_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube58 : JetChecker.Box := ![⟨(138378234896955649316267 : ℚ) / 604462909807314587353088, (356324410082081102472979 : ℚ) / 1208925819614629174706176⟩, ⟨(3661309691822725010574181 : ℚ) / 1208925819614629174706176, (1862823094120127947346907 : ℚ) / 604462909807314587353088⟩, ⟨(3687261735864733393964695 : ℚ) / 1208925819614629174706176, (29493852193660435769435 : ℚ) / 9444732965739290427392⟩]
def sin58 : Fin 3 → ScaledInterval := ![⟨4144340709060069648, 5400534735608501278⟩, ⟨1098867019166689681, 2084348414634179813⟩, ⟨344615646009886255, 1688987148035461040⟩]
def cos58 : Fin 3 → ScaledInterval := ![⟨17647563382737699331, 17969164265532500062⟩, ⟨-18413874944715290435, -18328921703900177431⟩, ⟨-18443534860269048172, -18369420391155487396⟩]
def winding58 : Fin 3 → ℤ := ![0, 0, 0]
def reflect58 : Fin 3 → Bool := ![false, true, true]
def field58 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin58 i).toRational 18446744073709551616)
  (fun i => (cos58 i).toRational 18446744073709551616)
theorem sin58_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube58 i) (winding58 i) (reflect58 i)).Included
      ((sin58 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube58 i) (winding58 i)
    (reflect58 i) (sin58 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos58_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube58 i) (winding58 i) (reflect58 i)).Included
      ((cos58 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube58 i) (winding58 i)
    (reflect58 i) (cos58 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed58 {ξ : Fin 2 → ℝ} {x : Space} (hx : state58.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step58.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step58 step58_accepted
    tangent58_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube58 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin58_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding58 i) (reflect58 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos58_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding58 i) (reflect58 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field58 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field58).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state60 : Doubleton 2 := {HyperbolicHalf.state60 with
  parameters := wideParameters
  remainderBox := ![⟨(-25015751165135 : ℚ) / 1152921504606846976, (25015751165135 : ℚ) / 1152921504606846976⟩, ⟨(-923906731331 : ℚ) / 576460752303423488, (923906731331 : ℚ) / 576460752303423488⟩, ⟨(-672174287763 : ℚ) / 576460752303423488, (672174287763 : ℚ) / 576460752303423488⟩]}
def step59 : DoubletonEndpoint 2 := {HyperbolicHalf.step59 with
  input := state59
  output := state60}
theorem step59_valid : step59.Valid := by
  refine ⟨HyperbolicHalf.step59_accepted.2.1.1,?_,
    HyperbolicHalf.step59_accepted.2.1.2.2.1,
    HyperbolicHalf.step59_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step59_accepted : step59.Accepted :=
  ⟨HyperbolicHalf.step59_accepted.1,step59_valid,HyperbolicHalf.step59_accepted.2.2⟩
def tangent59 : DoubletonTangent 2 where
  step := step59
  inputBox := ![⟨(1070883016118037615 : ℚ) / 288230376151711744, (4581724370807228525 : ℚ) / 1152921504606846976⟩, ⟨(179108866648956735 : ℚ) / 288230376151711744, (738345107300563905 : ℚ) / 1152921504606846976⟩, ⟨(-65991182467057401 : ℚ) / 1152921504606846976, (-25422672975729839 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4539407865604743047 : ℚ) / 1152921504606846976, (2429441834839156435 : ℚ) / 576460752303423488⟩, ⟨(342524661090944085 : ℚ) / 576460752303423488, (354440064877199863 : ℚ) / 576460752303423488⟩, ⟨(-4147285124908751 : ℚ) / 72057594037927936, (-48988468343749731 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer59
  offsetRadius := (1075701883429905 : ℚ) / 576460752303423488
  inputRadius := (3484740062727790253 : ℚ) / 576460752303423488
theorem tangent59_valid : tangent59.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer59_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube59 : JetChecker.Box := ![⟨(200697273563858155315841 : ℚ) / 1208925819614629174706176, (285514634016875616019895 : ℚ) / 1208925819614629174706176⟩, ⟨(3600615845665413901590595 : ℚ) / 1208925819614629174706176, (3670067868822607090907665 : ℚ) / 1208925819614629174706176⟩, ⟨(470806775691893527456811 : ℚ) / 151115727451828646838272, (3859609752027159858627815 : ℚ) / 1208925819614629174706176⟩]
def sin59 : Fin 3 → ScaledInterval := ![⟨3021916633465263748, 4342653755793035504⟩, ⟨1937994349504014979, 3007496440611695309⟩, ⟨-941023823239253965, 481033326646146103⟩]
def cos59 : Fin 3 → ScaledInterval := ![⟨17932868711685074417, 18194936058963432912⟩, ⟨-18344078491733856858, -18201082875067038580⟩, ⟨-18459005632707179142, -18422749821494550644⟩]
def winding59 : Fin 3 → ℤ := ![0, 0, 0]
def reflect59 : Fin 3 → Bool := ![false, true, true]
def field59 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin59 i).toRational 18446744073709551616)
  (fun i => (cos59 i).toRational 18446744073709551616)
theorem sin59_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube59 i) (winding59 i) (reflect59 i)).Included
      ((sin59 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube59 i) (winding59 i)
    (reflect59 i) (sin59 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos59_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube59 i) (winding59 i) (reflect59 i)).Included
      ((cos59 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube59 i) (winding59 i)
    (reflect59 i) (cos59 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed59 {ξ : Fin 2 → ℝ} {x : Space} (hx : state59.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step59.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step59 step59_accepted
    tangent59_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube59 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin59_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding59 i) (reflect59 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos59_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding59 i) (reflect59 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field59 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field59).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state61 : Doubleton 2 := {HyperbolicHalf.state61 with
  parameters := wideParameters
  remainderBox := ![⟨(-6677307700513 : ℚ) / 288230376151711744, (6677307700513 : ℚ) / 288230376151711744⟩, ⟨(-1003190475237 : ℚ) / 576460752303423488, (1003190475237 : ℚ) / 576460752303423488⟩, ⟨(-386577550437 : ℚ) / 288230376151711744, (386577550437 : ℚ) / 288230376151711744⟩]}
def step60 : DoubletonEndpoint 2 := {HyperbolicHalf.step60 with
  input := state60
  output := state61}
theorem step60_valid : step60.Valid := by
  refine ⟨HyperbolicHalf.step60_accepted.2.1.1,?_,
    HyperbolicHalf.step60_accepted.2.1.2.2.1,
    HyperbolicHalf.step60_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step60_accepted : step60.Accepted :=
  ⟨HyperbolicHalf.step60_accepted.1,step60_valid,HyperbolicHalf.step60_accepted.2.2⟩
def tangent60 : DoubletonTangent 2 where
  step := step60
  inputBox := ![⟨(4539407865604743047 : ℚ) / 1152921504606846976, (2429441834839156435 : ℚ) / 576460752303423488⟩, ⟨(342524661090944085 : ℚ) / 576460752303423488, (354440064877199863 : ℚ) / 576460752303423488⟩, ⟨(-4147285124908751 : ℚ) / 72057594037927936, (-48988468343749731 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4794559512059910473 : ℚ) / 1152921504606846976, (5135704237629048655 : ℚ) / 1152921504606846976⟩, ⟨(326903564733355955 : ℚ) / 576460752303423488, (84962228053170697 : ℚ) / 144115188075855872⟩, ⟨(-16756963234387221 : ℚ) / 288230376151711744, (-23520677361745899 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer60
  offsetRadius := (2282284908517591 : ℚ) / 1152921504606846976
  inputRadius := (3697798002570434121 : ℚ) / 576460752303423488
theorem tangent60_valid : tangent60.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer60_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube60 : JetChecker.Box := ![⟨(14982956562897538594525 : ℚ) / 151115727451828646838272, (52500276574172039215277 : ℚ) / 302231454903657293676544⟩, ⟨(1767677322828482885320759 : ℚ) / 604462909807314587353088, (3609928243423845258247105 : ℚ) / 1208925819614629174706176⟩, ⟨(481287908526785514356667 : ℚ) / 151115727451828646838272, (493587631577859764999127 : ℚ) / 151115727451828646838272⟩]
def sin60 : Fin 3 → ScaledInterval := ![⟨1812860498655002750, 3201390274578067756⟩, ⟨2837526372840173413, 3995432452910501737⟩, ⟨-2299995748293663177, -792848615164729260⟩]
def cos60 : Fin 3 → ScaledInterval := ![⟨18168504588059676924, 18356773505697671483⟩, ⟨-18225345311287346093, -18012007366878029969⟩, ⟨-18429634253038666202, -18303330921475758992⟩]
def winding60 : Fin 3 → ℤ := ![0, 0, 0]
def reflect60 : Fin 3 → Bool := ![false, true, true]
def field60 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin60 i).toRational 18446744073709551616)
  (fun i => (cos60 i).toRational 18446744073709551616)
theorem sin60_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube60 i) (winding60 i) (reflect60 i)).Included
      ((sin60 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube60 i) (winding60 i)
    (reflect60 i) (sin60 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos60_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube60 i) (winding60 i) (reflect60 i)).Included
      ((cos60 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube60 i) (winding60 i)
    (reflect60 i) (cos60 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed60 {ξ : Fin 2 → ℝ} {x : Space} (hx : state60.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step60.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step60 step60_accepted
    tangent60_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube60 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin60_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding60 i) (reflect60 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos60_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding60 i) (reflect60 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field60 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field60).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
