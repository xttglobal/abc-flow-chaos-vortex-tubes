/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock20
import ABCFlow.HyperbolicHalf.Step84
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state82 : Doubleton 2 := {HyperbolicHalf.state82 with
  parameters := wideParameters
  remainderBox := ![⟨(-31172154338203 : ℚ) / 1152921504606846976, (31172154338203 : ℚ) / 1152921504606846976⟩, ⟨(-11859379536411 : ℚ) / 1152921504606846976, (11859379536411 : ℚ) / 1152921504606846976⟩, ⟨(-10259604762199 : ℚ) / 1152921504606846976, (10259604762199 : ℚ) / 1152921504606846976⟩]}
def step81 : DoubletonEndpoint 2 := {HyperbolicHalf.step81 with
  input := state81
  output := state82}
theorem step81_valid : step81.Valid := by
  refine ⟨HyperbolicHalf.step81_accepted.2.1.1,?_,
    HyperbolicHalf.step81_accepted.2.1.2.2.1,
    HyperbolicHalf.step81_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step81_accepted : step81.Accepted :=
  ⟨HyperbolicHalf.step81_accepted.1,step81_valid,HyperbolicHalf.step81_accepted.2.2⟩
def tangent81 : DoubletonTangent 2 where
  step := step81
  inputBox := ![⟨(2293012729897813409 : ℚ) / 576460752303423488, (4995915229420953651 : ℚ) / 1152921504606846976⟩, ⟨(306819004214705269 : ℚ) / 576460752303423488, (377943230418819955 : ℚ) / 576460752303423488⟩, ⟨(-62259363076439647 : ℚ) / 576460752303423488, (454141013492657 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4395186957967384925 : ℚ) / 1152921504606846976, (4794961876177482429 : ℚ) / 1152921504606846976⟩, ⟨(161755602887153657 : ℚ) / 288230376151711744, (100143380839263447 : ℚ) / 144115188075855872⟩, ⟨(-131585090653607753 : ℚ) / 1152921504606846976, (915175783946697 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer81
  offsetRadius := (268762451678025 : ℚ) / 144115188075855872
  inputRadius := (3526289558430270947 : ℚ) / 576460752303423488
theorem tangent81_valid : tangent81.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer81_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube81 : JetChecker.Box := ![⟨(-484746713151990571888003 : ℚ) / 302231454903657293676544, (-462976903567141907312999 : ℚ) / 302231454903657293676544⟩, ⟨(471076986286844710964521 : ℚ) / 302231454903657293676544, (487761462848516791178529 : ℚ) / 302231454903657293676544⟩, ⟨(6015301582306822208403451 : ℚ) / 1208925819614629174706176, (6104656057721545079306049 : ℚ) / 1208925819614629174706176⟩]
def sin81 : Fin 3 → ScaledInterval := ![⟨-20097609274852479293, -16771797292756995545⟩, ⟨17177726893878388722, 19697295712385693567⟩, ⟨-18919457888990122987, -16298814204961160976⟩]
def cos81 : Fin 3 → ScaledInterval := ![⟨-1470551718995473697, 1578178363953090865⟩, ⟨-1437504089580031654, 867045331551115247⟩, ⟨4334164436077414466, 6572010554966216834⟩]
def winding81 : Fin 3 → ℤ := ![0, 0, 1]
def reflect81 : Fin 3 → Bool := ![false, true, false]
def field81 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin81 i).toRational 18446744073709551616)
  (fun i => (cos81 i).toRational 18446744073709551616)
theorem sin81_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube81 i) (winding81 i) (reflect81 i)).Included
      ((sin81 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube81 i) (winding81 i)
    (reflect81 i) (sin81 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos81_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube81 i) (winding81 i) (reflect81 i)).Included
      ((cos81 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube81 i) (winding81 i)
    (reflect81 i) (cos81 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed81 {ξ : Fin 2 → ℝ} {x : Space} (hx : state81.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step81.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step81 step81_accepted
    tangent81_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube81 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin81_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding81 i) (reflect81 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos81_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding81 i) (reflect81 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field81 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field81).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state83 : Doubleton 2 := {HyperbolicHalf.state83 with
  parameters := wideParameters
  remainderBox := ![⟨(-30505611243145 : ℚ) / 1152921504606846976, (30505611243145 : ℚ) / 1152921504606846976⟩, ⟨(-796329336323 : ℚ) / 72057594037927936, (796329336323 : ℚ) / 72057594037927936⟩, ⟨(-1366869645449 : ℚ) / 144115188075855872, (1366869645449 : ℚ) / 144115188075855872⟩]}
def step82 : DoubletonEndpoint 2 := {HyperbolicHalf.step82 with
  input := state82
  output := state83}
theorem step82_valid : step82.Valid := by
  refine ⟨HyperbolicHalf.step82_accepted.2.1.1,?_,
    HyperbolicHalf.step82_accepted.2.1.2.2.1,
    HyperbolicHalf.step82_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step82_accepted : step82.Accepted :=
  ⟨HyperbolicHalf.step82_accepted.1,step82_valid,HyperbolicHalf.step82_accepted.2.2⟩
def tangent82 : DoubletonTangent 2 where
  step := step82
  inputBox := ![⟨(4395186957967384925 : ℚ) / 1152921504606846976, (4794961876177482429 : ℚ) / 1152921504606846976⟩, ⟨(161755602887153657 : ℚ) / 288230376151711744, (100143380839263447 : ℚ) / 144115188075855872⟩, ⟨(-131585090653607753 : ℚ) / 1152921504606846976, (915175783946697 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1053976755084808503 : ℚ) / 288230376151711744, (1151822158288677245 : ℚ) / 288230376151711744⟩, ⟨(680097910122775637 : ℚ) / 1152921504606846976, (422854016823417341 : ℚ) / 576460752303423488⟩, ⟨(-139092606946758805 : ℚ) / 1152921504606846976, (391139812900059 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer82
  offsetRadius := (508192618894949 : ℚ) / 288230376151711744
  inputRadius := (6674730015183224115 : ℚ) / 1152921504606846976
theorem tangent82_valid : tangent82.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer82_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube82 : JetChecker.Box := ![⟨(-1003664658568438972652627 : ℚ) / 604462909807314587353088, (-481374064300725790306783 : ℚ) / 302231454903657293676544⟩, ⟨(1835878314788822324332877 : ℚ) / 1208925819614629174706176, (1897584053630655953739587 : ℚ) / 1208925819614629174706176⟩, ⟨(6091358520138789426611907 : ℚ) / 1208925819614629174706176, (96494177441448678995579 : ℚ) / 18889465931478580854784⟩]
def sin82 : Fin 3 → ScaledInterval := ![⟨-19896609345211237142, -16918397769137760998⟩, ⟨17281268331720217568, 19587087450649326598⟩, ⟨-18420288959858900452, -16072704377223075943⟩]
def cos82 : Fin 3 → ScaledInterval := ![⟨-2379724736169237607, 323969678533457064⟩, ⟨-560586294015673270, 1544190126882271460⟩, ⟨5531667816190579019, 7495617479179589084⟩]
def winding82 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect82 : Fin 3 → Bool := ![true, false, false]
def field82 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin82 i).toRational 18446744073709551616)
  (fun i => (cos82 i).toRational 18446744073709551616)
theorem sin82_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube82 i) (winding82 i) (reflect82 i)).Included
      ((sin82 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube82 i) (winding82 i)
    (reflect82 i) (sin82 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos82_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube82 i) (winding82 i) (reflect82 i)).Included
      ((cos82 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube82 i) (winding82 i)
    (reflect82 i) (cos82 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed82 {ξ : Fin 2 → ℝ} {x : Space} (hx : state82.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step82.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step82 step82_accepted
    tangent82_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube82 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin82_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding82 i) (reflect82 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos82_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding82 i) (reflect82 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field82 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field82).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state84 : Doubleton 2 := {HyperbolicHalf.state84 with
  parameters := wideParameters
  remainderBox := ![⟨(-3750633780599 : ℚ) / 144115188075855872, (3750633780599 : ℚ) / 144115188075855872⟩, ⟨(-6787598603711 : ℚ) / 576460752303423488, (6787598603711 : ℚ) / 576460752303423488⟩, ⟨(-11644743817833 : ℚ) / 1152921504606846976, (11644743817833 : ℚ) / 1152921504606846976⟩]}
def step83 : DoubletonEndpoint 2 := {HyperbolicHalf.step83 with
  input := state83
  output := state84}
theorem step83_valid : step83.Valid := by
  refine ⟨HyperbolicHalf.step83_accepted.2.1.1,?_,
    HyperbolicHalf.step83_accepted.2.1.2.2.1,
    HyperbolicHalf.step83_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step83_accepted : step83.Accepted :=
  ⟨HyperbolicHalf.step83_accepted.1,step83_valid,HyperbolicHalf.step83_accepted.2.2⟩
def tangent83 : DoubletonTangent 2 where
  step := step83
  inputBox := ![⟨(1053976755084808503 : ℚ) / 288230376151711744, (1151822158288677245 : ℚ) / 288230376151711744⟩, ⟨(680097910122775637 : ℚ) / 1152921504606846976, (422854016823417341 : ℚ) / 576460752303423488⟩, ⟨(-139092606946758805 : ℚ) / 1152921504606846976, (391139812900059 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(4050350314230888817 : ℚ) / 1152921504606846976, (554435428221862777 : ℚ) / 144115188075855872⟩, ⟨(356393657679615035 : ℚ) / 576460752303423488, (889260338822872533 : ℚ) / 1152921504606846976⟩, ⟨(-73556079041030649 : ℚ) / 576460752303423488, (4364491074337323 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer83
  offsetRadius := (1921502404177019 : ℚ) / 1152921504606846976
  inputRadius := (3158053226362337075 : ℚ) / 576460752303423488
theorem tangent83_valid : tangent83.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer83_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube83 : JetChecker.Box := ![⟨(-1035556806891555759187723 : ℚ) / 604462909807314587353088, (-249302818568580294964613 : ℚ) / 151115727451828646838272⟩, ⟨(895898717273183959271253 : ℚ) / 604462909807314587353088, (1848574914881472072672757 : ℚ) / 1208925819614629174706176⟩, ⟨(3081487117889033643474179 : ℚ) / 604462909807314587353088, (780290691846903835201521 : ℚ) / 151115727451828646838272⟩]
def sin83 : Fin 3 → ScaledInterval := ![⟨-19652707847953602123, -16996634070116639587⟩, ⟨17378197670322077588, 19426813738524638742⟩, ⟨-17901188541831827661, -15792878312919519650⟩]
def cos83 : Fin 3 → ScaledInterval := ![⟨-3228460315304004738, -844163638077769125⟩, ⟨272872676493948324, 2129244892052391481⟩, ⟨6626654422200045440, 8352457856071200507⟩]
def winding83 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect83 : Fin 3 → Bool := ![true, false, false]
def field83 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin83 i).toRational 18446744073709551616)
  (fun i => (cos83 i).toRational 18446744073709551616)
theorem sin83_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube83 i) (winding83 i) (reflect83 i)).Included
      ((sin83 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube83 i) (winding83 i)
    (reflect83 i) (sin83 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos83_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube83 i) (winding83 i) (reflect83 i)).Included
      ((cos83 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube83 i) (winding83 i)
    (reflect83 i) (cos83 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed83 {ξ : Fin 2 → ℝ} {x : Space} (hx : state83.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step83.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step83 step83_accepted
    tangent83_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube83 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin83_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding83 i) (reflect83 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos83_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding83 i) (reflect83 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field83 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field83).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state85 : Doubleton 2 := {HyperbolicHalf.state85 with
  parameters := wideParameters
  remainderBox := ![⟨(-14850296268391 : ℚ) / 576460752303423488, (14850296268391 : ℚ) / 576460752303423488⟩, ⟨(-7172455596001 : ℚ) / 576460752303423488, (7172455596001 : ℚ) / 576460752303423488⟩, ⟨(-12395177708753 : ℚ) / 1152921504606846976, (12395177708753 : ℚ) / 1152921504606846976⟩]}
def step84 : DoubletonEndpoint 2 := {HyperbolicHalf.step84 with
  input := state84
  output := state85}
theorem step84_valid : step84.Valid := by
  refine ⟨HyperbolicHalf.step84_accepted.2.1.1,?_,
    HyperbolicHalf.step84_accepted.2.1.2.2.1,
    HyperbolicHalf.step84_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step84_accepted : step84.Accepted :=
  ⟨HyperbolicHalf.step84_accepted.1,step84_valid,HyperbolicHalf.step84_accepted.2.2⟩
def tangent84 : DoubletonTangent 2 where
  step := step84
  inputBox := ![⟨(4050350314230888817 : ℚ) / 1152921504606846976, (554435428221862777 : ℚ) / 144115188075855872⟩, ⟨(356393657679615035 : ℚ) / 576460752303423488, (889260338822872533 : ℚ) / 1152921504606846976⟩, ⟨(-73556079041030649 : ℚ) / 576460752303423488, (4364491074337323 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3900093041090810203 : ℚ) / 1152921504606846976, (4281511904260944801 : ℚ) / 1152921504606846976⟩, ⟨(372445038716730721 : ℚ) / 576460752303423488, (931391559948124385 : ℚ) / 1152921504606846976⟩, ⟨(-155708952220217399 : ℚ) / 1152921504606846976, (1387989107813445 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer84
  offsetRadius := (1817630887898475 : ℚ) / 1152921504606846976
  inputRadius := (5981023493352644175 : ℚ) / 1152921504606846976
theorem tangent84_valid : tangent84.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer84_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube84 : JetChecker.Box := ![⟨(-1065256957468823419336053 : ℚ) / 604462909807314587353088, (-128675354797774831175139 : ℚ) / 75557863725914323419136⟩, ⟨(1751906298285749598103949 : ℚ) / 1208925819614629174706176, (112744161118617988666071 : ℚ) / 75557863725914323419136⟩, ⟨(3115162560710561281371815 : ℚ) / 604462909807314587353088, (788121914315743765847287 : ℚ) / 151115727451828646838272⟩]
def sin84 : Fin 3 → ScaledInterval := ![⟨-19383869404909342099, -17011347141443049731⟩, ⟨17441124504202196465, 19259020225371624349⟩, ⟨-17370656568922231743, -15471759149569437802⟩]
def cos84 : Fin 3 → ScaledInterval := ![⟨-4024095388427846293, -1919035050238949043⟩, ⟨1026083960612827339, 2661647150029329642⟩, ⟨7625039479283215546, 9144221854493069850⟩]
def winding84 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect84 : Fin 3 → Bool := ![true, false, false]
def field84 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin84 i).toRational 18446744073709551616)
  (fun i => (cos84 i).toRational 18446744073709551616)
theorem sin84_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube84 i) (winding84 i) (reflect84 i)).Included
      ((sin84 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube84 i) (winding84 i)
    (reflect84 i) (sin84 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos84_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube84 i) (winding84 i) (reflect84 i)).Included
      ((cos84 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube84 i) (winding84 i)
    (reflect84 i) (cos84 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed84 {ξ : Fin 2 → ℝ} {x : Space} (hx : state84.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step84.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step84 step84_accepted
    tangent84_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube84 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin84_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding84 i) (reflect84 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos84_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding84 i) (reflect84 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field84 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field84).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
