/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock2
import ABCFlow.HyperbolicHalf.Step12
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state10 : Doubleton 2 := {HyperbolicHalf.state10 with
  parameters := wideParameters
  remainderBox := ![⟨(-138958424715 : ℚ) / 1152921504606846976, (138958424715 : ℚ) / 1152921504606846976⟩, ⟨(-71430080521 : ℚ) / 576460752303423488, (71430080521 : ℚ) / 576460752303423488⟩, ⟨(-115083592039 : ℚ) / 1152921504606846976, (115083592039 : ℚ) / 1152921504606846976⟩]}
def step9 : DoubletonEndpoint 2 := {HyperbolicHalf.step9 with
  input := state9
  output := state10}
theorem step9_valid : step9.Valid := by
  refine ⟨HyperbolicHalf.step9_accepted.2.1.1,?_,
    HyperbolicHalf.step9_accepted.2.1.2.2.1,
    HyperbolicHalf.step9_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step9_accepted : step9.Accepted :=
  ⟨HyperbolicHalf.step9_accepted.1,step9_valid,HyperbolicHalf.step9_accepted.2.2⟩
def tangent9 : DoubletonTangent 2 where
  step := step9
  inputBox := ![⟨(21729483802573395 : ℚ) / 288230376151711744, (88446126527545699 : ℚ) / 1152921504606846976⟩, ⟨(188148153858443427 : ℚ) / 144115188075855872, (753386609121846187 : ℚ) / 576460752303423488⟩, ⟨(-976676710141924613 : ℚ) / 1152921504606846976, (-975371809773153497 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(157522207240295795 : ℚ) / 1152921504606846976, (79645966403498355 : ℚ) / 576460752303423488⟩, ⟨(1513200727669871305 : ℚ) / 1152921504606846976, (757510059013915711 : ℚ) / 576460752303423488⟩, ⟨(-460734902622268291 : ℚ) / 576460752303423488, (-230001026437689339 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer9
  offsetRadius := (638175937517841 : ℚ) / 1152921504606846976
  inputRadius := (63515983006927797 : ℚ) / 36028797018963968
theorem tangent9_valid : tangent9.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer9_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube9 : JetChecker.Box := ![⟨(573067668503874298201133 : ℚ) / 604462909807314587353088, (1166234006244679321113721 : ℚ) / 1208925819614629174706176⟩, ⟨(171664510412748308153781 : ℚ) / 75557863725914323419136, (1425397712104495126988087 : ℚ) / 604462909807314587353088⟩, ⟨(316521358936021189656373 : ℚ) / 302231454903657293676544, (1372753264911826905620737 : ℚ) / 1208925819614629174706176⟩]
def sin9 : Fin 3 → ScaledInterval := ![⟨14843450176993094646, 15301411428077000197⟩, ⟨12474507158272524764, 14639134470304435702⟩, ⟨15002370026442942933, 17700362689257546864⟩]
def cos9 : Fin 3 → ScaledInterval := ![⟨10463886596664223290, 10803993768058680406⟩, ⟨-13219022329582853677, -11750063736449401919⟩, ⟨7424522367383943407, 9575868974322704745⟩]
def winding9 : Fin 3 → ℤ := ![0, 0, 0]
def reflect9 : Fin 3 → Bool := ![false, true, false]
def field9 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin9 i).toRational 18446744073709551616)
  (fun i => (cos9 i).toRational 18446744073709551616)
theorem sin9_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube9 i) (winding9 i) (reflect9 i)).Included
      ((sin9 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube9 i) (winding9 i)
    (reflect9 i) (sin9 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos9_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube9 i) (winding9 i) (reflect9 i)).Included
      ((cos9 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube9 i) (winding9 i)
    (reflect9 i) (cos9 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed9 {ξ : Fin 2 → ℝ} {x : Space} (hx : state9.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step9.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step9 step9_accepted
    tangent9_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube9 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin9_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding9 i) (reflect9 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos9_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding9 i) (reflect9 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field9 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field9).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state11 : Doubleton 2 := {HyperbolicHalf.state11 with
  parameters := wideParameters
  remainderBox := ![⟨(-157777178639 : ℚ) / 1152921504606846976, (157777178639 : ℚ) / 1152921504606846976⟩, ⟨(-159672292083 : ℚ) / 1152921504606846976, (159672292083 : ℚ) / 1152921504606846976⟩, ⟨(-127182688903 : ℚ) / 1152921504606846976, (127182688903 : ℚ) / 1152921504606846976⟩]}
def step10 : DoubletonEndpoint 2 := {HyperbolicHalf.step10 with
  input := state10
  output := state11}
theorem step10_valid : step10.Valid := by
  refine ⟨HyperbolicHalf.step10_accepted.2.1.1,?_,
    HyperbolicHalf.step10_accepted.2.1.2.2.1,
    HyperbolicHalf.step10_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step10_accepted : step10.Accepted :=
  ⟨HyperbolicHalf.step10_accepted.1,step10_valid,HyperbolicHalf.step10_accepted.2.2⟩
def tangent10 : DoubletonTangent 2 where
  step := step10
  inputBox := ![⟨(157522207240295795 : ℚ) / 1152921504606846976, (79645966403498355 : ℚ) / 576460752303423488⟩, ⟨(1513200727669871305 : ℚ) / 1152921504606846976, (757510059013915711 : ℚ) / 576460752303423488⟩, ⟨(-460734902622268291 : ℚ) / 576460752303423488, (-230001026437689339 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(224569043123781013 : ℚ) / 1152921504606846976, (56644631914605393 : ℚ) / 288230376151711744⟩, ⟨(1500433714354697333 : ℚ) / 1152921504606846976, (1502467307635906377 : ℚ) / 1152921504606846976⟩, ⟨(-862592330394050977 : ℚ) / 1152921504606846976, (-215243110258759093 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer10
  offsetRadius := (164317508230097 : ℚ) / 288230376151711744
  inputRadius := (523388505934982329 : ℚ) / 288230376151711744
theorem tangent10_valid : tangent10.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer10_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube10 : JetChecker.Box := ![⟨(580962051035654813162745 : ℚ) / 604462909807314587353088, (1180535698273362970199437 : ℚ) / 1208925819614629174706176⟩, ⟨(2843150066417174474431113 : ℚ) / 1208925819614629174706176, (2942474381016790741282241 : ℚ) / 1208925819614629174706176⟩, ⟨(85320155619428228954723 : ℚ) / 75557863725914323419136, (1466995691139536693575593 : ℚ) / 1208925819614629174706176⟩]
def sin10 : Fin 3 → ScaledInterval := ![⟨14989661181635447229, 15417690251507214545⟩, ⟨11565494530571111487, 13526627037124312233⟩, ⟨15604723008786247252, 18354022354920042516⟩]
def cos10 : Fin 3 → ScaledInterval := ![⟨10285472335166253486, 10605717136451840798⟩, ⟨-14124082890571362753, -12879976915326534785⟩, ⟨6034278433766124051, 8301626121096375897⟩]
def winding10 : Fin 3 → ℤ := ![0, 0, 0]
def reflect10 : Fin 3 → Bool := ![false, true, false]
def field10 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin10 i).toRational 18446744073709551616)
  (fun i => (cos10 i).toRational 18446744073709551616)
theorem sin10_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube10 i) (winding10 i) (reflect10 i)).Included
      ((sin10 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube10 i) (winding10 i)
    (reflect10 i) (sin10 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos10_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube10 i) (winding10 i) (reflect10 i)).Included
      ((cos10 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube10 i) (winding10 i)
    (reflect10 i) (cos10 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed10 {ξ : Fin 2 → ℝ} {x : Space} (hx : state10.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step10.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step10 step10_accepted
    tangent10_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube10 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin10_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding10 i) (reflect10 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos10_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding10 i) (reflect10 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field10 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field10).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state12 : Doubleton 2 := {HyperbolicHalf.state12 with
  parameters := wideParameters
  remainderBox := ![⟨(-21937048697 : ℚ) / 144115188075855872, (21937048697 : ℚ) / 144115188075855872⟩, ⟨(-174461756733 : ℚ) / 1152921504606846976, (174461756733 : ℚ) / 1152921504606846976⟩, ⟨(-138685911939 : ℚ) / 1152921504606846976, (138685911939 : ℚ) / 1152921504606846976⟩]}
def step11 : DoubletonEndpoint 2 := {HyperbolicHalf.step11 with
  input := state11
  output := state12}
theorem step11_valid : step11.Valid := by
  refine ⟨HyperbolicHalf.step11_accepted.2.1.1,?_,
    HyperbolicHalf.step11_accepted.2.1.2.2.1,
    HyperbolicHalf.step11_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step11_accepted : step11.Accepted :=
  ⟨HyperbolicHalf.step11_accepted.1,step11_valid,HyperbolicHalf.step11_accepted.2.2⟩
def tangent11 : DoubletonTangent 2 where
  step := step11
  inputBox := ![⟨(224569043123781013 : ℚ) / 1152921504606846976, (56644631914605393 : ℚ) / 288230376151711744⟩, ⟨(1500433714354697333 : ℚ) / 1152921504606846976, (1502467307635906377 : ℚ) / 1152921504606846976⟩, ⟨(-862592330394050977 : ℚ) / 1152921504606846976, (-215243110258759093 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(282254252289867037 : ℚ) / 1152921504606846976, (142244758035189681 : ℚ) / 576460752303423488⟩, ⟨(734305422130571443 : ℚ) / 576460752303423488, (1470832905201795775 : ℚ) / 1152921504606846976⟩, ⟨(-802620959944669437 : ℚ) / 1152921504606846976, (-800854441931537539 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer11
  offsetRadius := (675425064201619 : ℚ) / 1152921504606846976
  inputRadius := (2151631507564494173 : ℚ) / 1152921504606846976
theorem tangent11_valid : tangent11.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer11_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube11 : JetChecker.Box := ![⟨(147016081379492413577317 : ℚ) / 151115727451828646838272, (1193211252980111269097433 : ℚ) / 1208925819614629174706176⟩, ⟨(2934767248745778985224921 : ℚ) / 1208925819614629174706176, (1514620240395259625685181 : ℚ) / 604462909807314587353088⟩, ⟨(1459273064480319963642095 : ℚ) / 1208925819614629174706176, (389072993260706971984247 : ℚ) / 302231454903657293676544⟩]
def sin11 : Fin 3 → ScaledInterval := ![⟨15120854218869588063, 15517011029910112895⟩, ⟨10626115558389531339, 12409112494843258652⟩, ⟨16080420254782432779, 18870165427768621849⟩]
def cos11 : Fin 3 → ScaledInterval := ![⟨10126815481243602228, 10425136695381085634⟩, ⟨-14915631776329444935, -13866840936073492372⟩, ⟨4678641333555428783, 7042947568792455869⟩]
def winding11 : Fin 3 → ℤ := ![0, 0, 0]
def reflect11 : Fin 3 → Bool := ![false, true, false]
def field11 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin11 i).toRational 18446744073709551616)
  (fun i => (cos11 i).toRational 18446744073709551616)
theorem sin11_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube11 i) (winding11 i) (reflect11 i)).Included
      ((sin11 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube11 i) (winding11 i)
    (reflect11 i) (sin11 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos11_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube11 i) (winding11 i) (reflect11 i)).Included
      ((cos11 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube11 i) (winding11 i)
    (reflect11 i) (cos11 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed11 {ξ : Fin 2 → ℝ} {x : Space} (hx : state11.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step11.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step11 step11_accepted
    tangent11_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube11 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin11_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding11 i) (reflect11 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos11_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding11 i) (reflect11 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field11 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field11).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state13 : Doubleton 2 := {HyperbolicHalf.state13 with
  parameters := wideParameters
  remainderBox := ![⟨(-24800741957 : ℚ) / 144115188075855872, (24800741957 : ℚ) / 144115188075855872⟩, ⟨(-46771993051 : ℚ) / 288230376151711744, (46771993051 : ℚ) / 288230376151711744⟩, ⟨(-74804897855 : ℚ) / 576460752303423488, (74804897855 : ℚ) / 576460752303423488⟩]}
def step12 : DoubletonEndpoint 2 := {HyperbolicHalf.step12 with
  input := state12
  output := state13}
theorem step12_valid : step12.Valid := by
  refine ⟨HyperbolicHalf.step12_accepted.2.1.1,?_,
    HyperbolicHalf.step12_accepted.2.1.2.2.1,
    HyperbolicHalf.step12_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step12_accepted : step12.Accepted :=
  ⟨HyperbolicHalf.step12_accepted.1,step12_valid,HyperbolicHalf.step12_accepted.2.2⟩
def tangent12 : DoubletonTangent 2 where
  step := step12
  inputBox := ![⟨(282254252289867037 : ℚ) / 1152921504606846976, (142244758035189681 : ℚ) / 576460752303423488⟩, ⟨(734305422130571443 : ℚ) / 576460752303423488, (1470832905201795775 : ℚ) / 1152921504606846976⟩, ⟨(-802620959944669437 : ℚ) / 1152921504606846976, (-800854441931537539 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(84767484588008043 : ℚ) / 288230376151711744, (42699639466262165 : ℚ) / 144115188075855872⟩, ⟨(1421557468111353865 : ℚ) / 1152921504606846976, (355985117190494885 : ℚ) / 288230376151711744⟩, ⟨(-743765151367511363 : ℚ) / 1152921504606846976, (-741859355671048699 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer12
  offsetRadius := (692354860111071 : ℚ) / 1152921504606846976
  inputRadius := (551456528405291907 : ℚ) / 288230376151711744
theorem tangent12_valid : tangent12.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer12_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube12 : JetChecker.Box := ![⟨(9286954404763832520603 : ℚ) / 9444732965739290427392, (1204269212925378309547415 : ℚ) / 1208925819614629174706176⟩, ⟨(3021527339986387300906941 : ℚ) / 1208925819614629174706176, (3111182885347382028358159 : ℚ) / 1208925819614629174706176⟩, ⟨(1548540438731839994620967 : ℚ) / 1208925819614629174706176, (102544726604252730182041 : ℚ) / 75557863725914323419136⟩]
def sin12 : Fin 3 → ScaledInterval := ![⟨15237301329449338862, 15600334306110019555⟩, ⟨9673745272697632407, 11300394514351109542⟩, ⟨16442911749377828173, 19261649344547332050⟩]
def cos12 : Fin 3 → ScaledInterval := ![⟨9988177150072055068, 10263081504696547011⟩, ⟨-15600120682410925694, -14720569705063379489⟩, ⟨3370463361409191568, 5813030094285453154⟩]
def winding12 : Fin 3 → ℤ := ![0, 0, 0]
def reflect12 : Fin 3 → Bool := ![false, true, false]
def field12 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin12 i).toRational 18446744073709551616)
  (fun i => (cos12 i).toRational 18446744073709551616)
theorem sin12_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube12 i) (winding12 i) (reflect12 i)).Included
      ((sin12 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube12 i) (winding12 i)
    (reflect12 i) (sin12 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos12_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube12 i) (winding12 i) (reflect12 i)).Included
      ((cos12 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube12 i) (winding12 i)
    (reflect12 i) (cos12 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed12 {ξ : Fin 2 → ℝ} {x : Space} (hx : state12.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step12.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step12 step12_accepted
    tangent12_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube12 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin12_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding12 i) (reflect12 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos12_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding12 i) (reflect12 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field12 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field12).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
