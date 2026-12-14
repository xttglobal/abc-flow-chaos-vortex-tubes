/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock17
import ABCFlow.HyperbolicHalf.Step72
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state70 : Doubleton 2 := {HyperbolicHalf.state70 with
  parameters := wideParameters
  remainderBox := ![⟨(-38324033111917 : ℚ) / 1152921504606846976, (38324033111917 : ℚ) / 1152921504606846976⟩, ⟨(-2142000095175 : ℚ) / 576460752303423488, (2142000095175 : ℚ) / 576460752303423488⟩, ⟨(-2145949369781 : ℚ) / 576460752303423488, (2145949369781 : ℚ) / 576460752303423488⟩]}
def step69 : DoubletonEndpoint 2 := {HyperbolicHalf.step69 with
  input := state69
  output := state70}
theorem step69_valid : step69.Valid := by
  refine ⟨HyperbolicHalf.step69_accepted.2.1.1,?_,
    HyperbolicHalf.step69_accepted.2.1.2.2.1,
    HyperbolicHalf.step69_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step69_accepted : step69.Accepted :=
  ⟨HyperbolicHalf.step69_accepted.1,step69_valid,HyperbolicHalf.step69_accepted.2.2⟩
def tangent69 : DoubletonTangent 2 where
  step := step69
  inputBox := ![⟨(1550164372832615123 : ℚ) / 288230376151711744, (6683467521268823981 : ℚ) / 1152921504606846976⟩, ⟨(117036697050564655 : ℚ) / 288230376151711744, (32336738948370197 : ℚ) / 72057594037927936⟩, ⟨(-76913372080318919 : ℚ) / 1152921504606846976, (-24900159780622545 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(778065004461280751 : ℚ) / 144115188075855872, (6714686698148175385 : ℚ) / 1152921504606846976⟩, ⟨(118184766628477131 : ℚ) / 288230376151711744, (264122190167835375 : ℚ) / 576460752303423488⟩, ⟨(-38651162839101281 : ℚ) / 576460752303423488, (-5412924263341625 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer69
  offsetRadius := (783286338979825 : ℚ) / 288230376151711744
  inputRadius := (5092813320946901663 : ℚ) / 576460752303423488
theorem tangent69_valid : tangent69.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer69_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube69 : JetChecker.Box := ![⟨(-787113499874146583326219 : ℚ) / 1208925819614629174706176, (-662778073576798231866139 : ℚ) / 1208925819614629174706176⟩, ⟨(1394019359952551261709945 : ℚ) / 604462909807314587353088, (2892609646028160786719269 : ℚ) / 1208925819614629174706176⟩, ⟨(4788244130958831883771745 : ℚ) / 1208925819614629174706176, (4917794667065127351174583 : ℚ) / 1208925819614629174706176⟩]
def sin69 : Fin 3 → ScaledInterval := ![⟨-11521720956333490187, -9272064825652571238⟩, ⟨12057259708442167763, 14180882883924167977⟩, ⟨-15501503137738664471, -12721558770260955496⟩]
def cos69 : Fin 3 → ScaledInterval := ![⟨14604336235089788271, 15811970474210544561⟩, ⟨-13643965293198369447, -12243191883019548930⟩, ⟨-12816202093350016754, -10862571230721622918⟩]
def winding69 : Fin 3 → ℤ := ![0, 0, 0]
def reflect69 : Fin 3 → Bool := ![false, true, true]
def field69 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin69 i).toRational 18446744073709551616)
  (fun i => (cos69 i).toRational 18446744073709551616)
theorem sin69_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube69 i) (winding69 i) (reflect69 i)).Included
      ((sin69 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube69 i) (winding69 i)
    (reflect69 i) (sin69 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos69_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube69 i) (winding69 i) (reflect69 i)).Included
      ((cos69 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube69 i) (winding69 i)
    (reflect69 i) (cos69 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed69 {ξ : Fin 2 → ℝ} {x : Space} (hx : state69.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step69.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step69 step69_accepted
    tangent69_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube69 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin69_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding69 i) (reflect69 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos69_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding69 i) (reflect69 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field69 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field69).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state71 : Doubleton 2 := {HyperbolicHalf.state71 with
  parameters := wideParameters
  remainderBox := ![⟨(-38627888217961 : ℚ) / 1152921504606846976, (38627888217961 : ℚ) / 1152921504606846976⟩, ⟨(-4767778451147 : ℚ) / 1152921504606846976, (4767778451147 : ℚ) / 1152921504606846976⟩, ⟨(-1130884697941 : ℚ) / 288230376151711744, (1130884697941 : ℚ) / 288230376151711744⟩]}
def step70 : DoubletonEndpoint 2 := {HyperbolicHalf.step70 with
  input := state70
  output := state71}
theorem step70_valid : step70.Valid := by
  refine ⟨HyperbolicHalf.step70_accepted.2.1.1,?_,
    HyperbolicHalf.step70_accepted.2.1.2.2.1,
    HyperbolicHalf.step70_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step70_accepted : step70.Accepted :=
  ⟨HyperbolicHalf.step70_accepted.1,step70_valid,HyperbolicHalf.step70_accepted.2.2⟩
def tangent70 : DoubletonTangent 2 where
  step := step70
  inputBox := ![⟨(778065004461280751 : ℚ) / 144115188075855872, (6714686698148175385 : ℚ) / 1152921504606846976⟩, ⟨(118184766628477131 : ℚ) / 288230376151711744, (264122190167835375 : ℚ) / 576460752303423488⟩, ⟨(-38651162839101281 : ℚ) / 576460752303423488, (-5412924263341625 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1551607883563101517 : ℚ) / 288230376151711744, (6700570423571011463 : ℚ) / 1152921504606846976⟩, ⟨(475903852276834449 : ℚ) / 1152921504606846976, (268849672465637385 : ℚ) / 576460752303423488⟩, ⟨(-77222552608838201 : ℚ) / 1152921504606846976, (-18552375212338157 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer70
  offsetRadius := (3141369194865629 : ℚ) / 1152921504606846976
  inputRadius := (2554275272267877395 : ℚ) / 288230376151711744
theorem tangent70_valid : tangent70.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer70_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube70 : JetChecker.Box := ![⟨(-3508731271788339708761 : ℚ) / 4722366482869645213696, (-773674399854217370793453 : ℚ) / 1208925819614629174706176⟩, ⟨(2696964378984697210379097 : ℚ) / 1208925819614629174706176, (2801570915432864339727477 : ℚ) / 1208925819614629174706176⟩, ⟨(4904188358987577182988349 : ℚ) / 1208925819614629174706176, (5033774183194982850631563 : ℚ) / 1208925819614629174706176⟩]
def sin70 : Fin 3 → ScaledInterval := ![⟨-12934801628692690446, -10560308076795511615⟩, ⟨12937849306599430965, 15173867113766901011⟩, ⟨-16671178471929456023, -13689940133488704548⟩]
def cos70 : Fin 3 → ScaledInterval := ![⟨13479581870323610818, 14901750428828657066⟩, ⟨-12702368423947988213, -11136983519848466479⟩, ⟨-11548579708148343207, -9318281138502182268⟩]
def winding70 : Fin 3 → ℤ := ![0, 0, 0]
def reflect70 : Fin 3 → Bool := ![false, true, true]
def field70 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin70 i).toRational 18446744073709551616)
  (fun i => (cos70 i).toRational 18446744073709551616)
theorem sin70_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube70 i) (winding70 i) (reflect70 i)).Included
      ((sin70 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube70 i) (winding70 i)
    (reflect70 i) (sin70 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos70_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube70 i) (winding70 i) (reflect70 i)).Included
      ((cos70 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube70 i) (winding70 i)
    (reflect70 i) (cos70 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed70 {ξ : Fin 2 → ℝ} {x : Space} (hx : state70.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step70.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step70 step70_accepted
    tangent70_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube70 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin70_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding70 i) (reflect70 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos70_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding70 i) (reflect70 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field70 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field70).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state72 : Doubleton 2 := {HyperbolicHalf.state72 with
  parameters := wideParameters
  remainderBox := ![⟨(-38666289676087 : ℚ) / 1152921504606846976, (38666289676087 : ℚ) / 1152921504606846976⟩, ⟨(-1308512738503 : ℚ) / 288230376151711744, (1308512738503 : ℚ) / 288230376151711744⟩, ⟨(-2352380392037 : ℚ) / 576460752303423488, (2352380392037 : ℚ) / 576460752303423488⟩]}
def step71 : DoubletonEndpoint 2 := {HyperbolicHalf.step71 with
  input := state71
  output := state72}
theorem step71_valid : step71.Valid := by
  refine ⟨HyperbolicHalf.step71_accepted.2.1.1,?_,
    HyperbolicHalf.step71_accepted.2.1.2.2.1,
    HyperbolicHalf.step71_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step71_accepted : step71.Accepted :=
  ⟨HyperbolicHalf.step71_accepted.1,step71_valid,HyperbolicHalf.step71_accepted.2.2⟩
def tangent71 : DoubletonTangent 2 where
  step := step71
  inputBox := ![⟨(1551607883563101517 : ℚ) / 288230376151711744, (6700570423571011463 : ℚ) / 1152921504606846976⟩, ⟨(475903852276834449 : ℚ) / 1152921504606846976, (268849672465637385 : ℚ) / 576460752303423488⟩, ⟨(-77222552608838201 : ℚ) / 1152921504606846976, (-18552375212338157 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3074001693497726241 : ℚ) / 576460752303423488, (6642719675190916623 : ℚ) / 1152921504606846976⟩, ⟨(477609712867810901 : ℚ) / 1152921504606846976, (545471145197636807 : ℚ) / 1152921504606846976⟩, ⟨(-76694934989343041 : ℚ) / 1152921504606846976, (-15658604331280565 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer71
  offsetRadius := (3126301223035297 : ℚ) / 1152921504606846976
  inputRadius := (5086412495383028543 : ℚ) / 576460752303423488
theorem tangent71_valid : tangent71.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer71_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube71 : JetChecker.Box := ![⟨(-504488590829042951134823 : ℚ) / 604462909807314587353088, (-110560177335484247908813 : ℚ) / 151115727451828646838272⟩, ⟨(651666713552238900772629 : ℚ) / 302231454903657293676544, (2710978325517038197741325 : ℚ) / 1208925819614629174706176⟩, ⟨(1254901175166266255302381 : ℚ) / 302231454903657293676544, (5148788958182853391351145 : ℚ) / 1208925819614629174706176⟩]
def sin71 : Fin 3 → ScaledInterval := ![⟨-14253594942015193606, -11739944054163888407⟩, ⟨13731129517669299436, 16083970955243837493⟩, ⟨-17703515414706458853, -14505798807802498485⟩]
def cos71 : Fin 3 → ScaledInterval := ![⟨12233641849044387798, 13878805348308925410⟩, ⟨-11701943981760468365, -9969636944571207781⟩, ⟨-10200161777517582796, -7683004327902187035⟩]
def winding71 : Fin 3 → ℤ := ![0, 0, 0]
def reflect71 : Fin 3 → Bool := ![false, true, true]
def field71 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin71 i).toRational 18446744073709551616)
  (fun i => (cos71 i).toRational 18446744073709551616)
theorem sin71_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube71 i) (winding71 i) (reflect71 i)).Included
      ((sin71 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube71 i) (winding71 i)
    (reflect71 i) (sin71 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos71_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube71 i) (winding71 i) (reflect71 i)).Included
      ((cos71 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube71 i) (winding71 i)
    (reflect71 i) (cos71 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed71 {ξ : Fin 2 → ℝ} {x : Space} (hx : state71.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step71.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step71 step71_accepted
    tangent71_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube71 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin71_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding71 i) (reflect71 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos71_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding71 i) (reflect71 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field71 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field71).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state73 : Doubleton 2 := {HyperbolicHalf.state73 with
  parameters := wideParameters
  remainderBox := ![⟨(-38464358835847 : ℚ) / 1152921504606846976, (38464358835847 : ℚ) / 1152921504606846976⟩, ⟨(-2832178987301 : ℚ) / 576460752303423488, (2832178987301 : ℚ) / 576460752303423488⟩, ⟨(-606893415575 : ℚ) / 144115188075855872, (606893415575 : ℚ) / 144115188075855872⟩]}
def step72 : DoubletonEndpoint 2 := {HyperbolicHalf.step72 with
  input := state72
  output := state73}
theorem step72_valid : step72.Valid := by
  refine ⟨HyperbolicHalf.step72_accepted.2.1.1,?_,
    HyperbolicHalf.step72_accepted.2.1.2.2.1,
    HyperbolicHalf.step72_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step72_accepted : step72.Accepted :=
  ⟨HyperbolicHalf.step72_accepted.1,step72_valid,HyperbolicHalf.step72_accepted.2.2⟩
def tangent72 : DoubletonTangent 2 where
  step := step72
  inputBox := ![⟨(3074001693497726241 : ℚ) / 576460752303423488, (6642719675190916623 : ℚ) / 1152921504606846976⟩, ⟨(477609712867810901 : ℚ) / 1152921504606846976, (545471145197636807 : ℚ) / 1152921504606846976⟩, ⟨(-76694934989343041 : ℚ) / 1152921504606846976, (-15658604331280565 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3026156600996510655 : ℚ) / 576460752303423488, (6544534004203225769 : ℚ) / 1152921504606846976⟩, ⟨(477841369201822393 : ℚ) / 1152921504606846976, (551304463508676399 : ℚ) / 1152921504606846976⟩, ⟨(-75891223791506607 : ℚ) / 1152921504606846976, (-1610956013017489 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer72
  offsetRadius := (1544335994796411 : ℚ) / 576460752303423488
  inputRadius := (5027638460752296305 : ℚ) / 576460752303423488
theorem tangent72_valid : tangent72.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer72_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube72 : JetChecker.Box := ![⟨(-69892287669791221231679 : ℚ) / 75557863725914323419136, (-248651420363712884727775 : ℚ) / 302231454903657293676544⟩, ⟨(1259084413866305058211837 : ℚ) / 604462909807314587353088, (1310656126806916349289891 : ℚ) / 604462909807314587353088⟩, ⟨(160435458458160895628915 : ℚ) / 37778931862957161709568, (1315445619649697408783293 : ℚ) / 302231454903657293676544⟩]
def sin72 : Fin 3 → ScaledInterval := ![⟨-15454673547121359177, -12798887217898121052⟩, ⟨14435589843743506181, 16894720274347009675⟩, ⟨-18580043807477409074, -15166887704728427891⟩]
def cos72 : Fin 3 → ScaledInterval := ![⟨10890892911498969274, 12758797332994944355⟩, ⟨-10653657281576214357, -8764521148000466931⟩, ⟨-8790439739512306328, -5990358457308961523⟩]
def winding72 : Fin 3 → ℤ := ![0, 0, 0]
def reflect72 : Fin 3 → Bool := ![false, true, true]
def field72 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin72 i).toRational 18446744073709551616)
  (fun i => (cos72 i).toRational 18446744073709551616)
theorem sin72_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube72 i) (winding72 i) (reflect72 i)).Included
      ((sin72 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube72 i) (winding72 i)
    (reflect72 i) (sin72 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos72_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube72 i) (winding72 i) (reflect72 i)).Included
      ((cos72 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube72 i) (winding72 i)
    (reflect72 i) (cos72 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed72 {ξ : Fin 2 → ℝ} {x : Space} (hx : state72.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step72.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step72 step72_accepted
    tangent72_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube72 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin72_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding72 i) (reflect72 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos72_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding72 i) (reflect72 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field72 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field72).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
