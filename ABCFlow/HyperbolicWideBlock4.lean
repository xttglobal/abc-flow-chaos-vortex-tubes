/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock3
import ABCFlow.HyperbolicHalf.Step16
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state14 : Doubleton 2 := {HyperbolicHalf.state14 with
  parameters := wideParameters
  remainderBox := ![⟨(-244979978353 : ℚ) / 1152921504606846976, (244979978353 : ℚ) / 1152921504606846976⟩, ⟨(-212488279301 : ℚ) / 1152921504606846976, (212488279301 : ℚ) / 1152921504606846976⟩, ⟨(-40007750581 : ℚ) / 288230376151711744, (40007750581 : ℚ) / 288230376151711744⟩]}
def step13 : DoubletonEndpoint 2 := {HyperbolicHalf.step13 with
  input := state13
  output := state14}
theorem step13_valid : step13.Valid := by
  refine ⟨HyperbolicHalf.step13_accepted.2.1.1,?_,
    HyperbolicHalf.step13_accepted.2.1.2.2.1,
    HyperbolicHalf.step13_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step13_accepted : step13.Accepted :=
  ⟨HyperbolicHalf.step13_accepted.1,step13_valid,HyperbolicHalf.step13_accepted.2.2⟩
def tangent13 : DoubletonTangent 2 where
  step := step13
  inputBox := ![⟨(84767484588008043 : ℚ) / 288230376151711744, (42699639466262165 : ℚ) / 144115188075855872⟩, ⟨(1421557468111353865 : ℚ) / 1152921504606846976, (355985117190494885 : ℚ) / 288230376151711744⟩, ⟨(-743765151367511363 : ℚ) / 1152921504606846976, (-741859355671048699 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(213877178227045223 : ℚ) / 576460752303423488, (215437457317213521 : ℚ) / 576460752303423488⟩, ⟨(732967683849209851 : ℚ) / 576460752303423488, (734321025033502361 : ℚ) / 576460752303423488⟩, ⟨(-687646227569133513 : ℚ) / 1152921504606846976, (-342803764526326187 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer13
  offsetRadius := (44240938587113 : ℚ) / 72057594037927936
  inputRadius := (2255487778811212647 : ℚ) / 1152921504606846976
theorem tangent13_valid : tangent13.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer13_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube13 : JetChecker.Box := ![⟨(599867336144157220102161 : ℚ) / 604462909807314587353088, (1213730665539689614716149 : ℚ) / 1208925819614629174706176⟩, ⟨(1551759168151653182984313 : ℚ) / 604462909807314587353088, (49819447216188993923569 : ℚ) / 18889465931478580854784⟩, ⟨(816497578766585814057387 : ℚ) / 604462909807314587353088, (1720392139606011902004719 : ℚ) / 1208925819614629174706176⟩]
def sin13 : Fin 3 → ScaledInterval := ![⟨15339488330895213680, 15668578648950689954⟩, ⟨8722560279503199030, 10211797702243381716⟩, ⟨16705934698135414149, 19541979078775131528⟩]
def cos13 : Fin 3 → ScaledInterval := ![⟨9869603072850596124, 10119985259020924344⟩, ⟨-16185517616399797924, -15452133387330996330⟩, ⟨2119086141031609437, 4621876277606917159⟩]
def winding13 : Fin 3 → ℤ := ![0, 0, 0]
def reflect13 : Fin 3 → Bool := ![false, true, false]
def field13 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin13 i).toRational 18446744073709551616)
  (fun i => (cos13 i).toRational 18446744073709551616)
theorem sin13_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube13 i) (winding13 i) (reflect13 i)).Included
      ((sin13 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube13 i) (winding13 i)
    (reflect13 i) (sin13 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos13_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube13 i) (winding13 i) (reflect13 i)).Included
      ((cos13 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube13 i) (winding13 i)
    (reflect13 i) (cos13 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed13 {ξ : Fin 2 → ℝ} {x : Space} (hx : state13.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step13.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step13 step13_accepted
    tangent13_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube13 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin13_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding13 i) (reflect13 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos13_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding13 i) (reflect13 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field13 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field13).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state15 : Doubleton 2 := {HyperbolicHalf.state15 with
  parameters := wideParameters
  remainderBox := ![⟨(-295729294607 : ℚ) / 1152921504606846976, (295729294607 : ℚ) / 1152921504606846976⟩, ⟨(-30780832441 : ℚ) / 144115188075855872, (30780832441 : ℚ) / 144115188075855872⟩, ⟨(-42512817953 : ℚ) / 288230376151711744, (42512817953 : ℚ) / 288230376151711744⟩]}
def step14 : DoubletonEndpoint 2 := {HyperbolicHalf.step14 with
  input := state14
  output := state15}
theorem step14_valid : step14.Valid := by
  refine ⟨HyperbolicHalf.step14_accepted.2.1.1,?_,
    HyperbolicHalf.step14_accepted.2.1.2.2.1,
    HyperbolicHalf.step14_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step14_accepted : step14.Accepted :=
  ⟨HyperbolicHalf.step14_accepted.1,step14_valid,HyperbolicHalf.step14_accepted.2.2⟩
def tangent14 : DoubletonTangent 2 where
  step := step14
  inputBox := ![⟨(213877178227045223 : ℚ) / 576460752303423488, (215437457317213521 : ℚ) / 576460752303423488⟩, ⟨(732967683849209851 : ℚ) / 576460752303423488, (734321025033502361 : ℚ) / 576460752303423488⟩, ⟨(-687646227569133513 : ℚ) / 1152921504606846976, (-342803764526326187 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(32121837768468627 : ℚ) / 72057594037927936, (258858293388114519 : ℚ) / 576460752303423488⟩, ⟨(775411196852781971 : ℚ) / 576460752303423488, (1553959274062247119 : ℚ) / 1152921504606846976⟩, ⟨(-158815997801636359 : ℚ) / 288230376151711744, (-19784295915384013 : ℚ) / 36028797018963968⟩]
  transfer := HyperbolicHalf.transfer14
  offsetRadius := (360894205077035 : ℚ) / 576460752303423488
  inputRadius := (2300176972069306539 : ℚ) / 1152921504606846976
theorem tangent14_valid : tangent14.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer14_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube14 : JetChecker.Box := ![⟨(604581780593532745181799 : ℚ) / 604462909807314587353088, (1221632000901234050465223 : ℚ) / 1208925819614629174706176⟩, ⟨(795217797019409825538451 : ℚ) / 302231454903657293676544, (3261198490786883430240477 : ℚ) / 1208925819614629174706176⟩, ⟨(1712756106482703256298039 : ℚ) / 1208925819614629174706176, (1795493019455679285814869 : ℚ) / 1208925819614629174706176⟩]
def sin14 : Fin 3 → ScaledInterval := ![⟨15427937962242553845, 15722716614105407223⟩, ⟨7783954329413761106, 9152138841109244312⟩, ⟨16882701893465977558, 19724829467477435650⟩]
def cos14 : Fin 3 → ScaledInterval := ![⟨9770864763942489344, 9996026523124334219⟩, ⟨-16680529801245974622, -16073041521786129147⟩, ⟨930574273774760857, 3476796734403826792⟩]
def winding14 : Fin 3 → ℤ := ![0, 0, 0]
def reflect14 : Fin 3 → Bool := ![false, true, false]
def field14 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin14 i).toRational 18446744073709551616)
  (fun i => (cos14 i).toRational 18446744073709551616)
theorem sin14_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube14 i) (winding14 i) (reflect14 i)).Included
      ((sin14 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube14 i) (winding14 i)
    (reflect14 i) (sin14 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos14_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube14 i) (winding14 i) (reflect14 i)).Included
      ((cos14 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube14 i) (winding14 i)
    (reflect14 i) (cos14 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed14 {ξ : Fin 2 → ℝ} {x : Space} (hx : state14.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step14.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step14 step14_accepted
    tangent14_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube14 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin14_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding14 i) (reflect14 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos14_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding14 i) (reflect14 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field14 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field14).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state16 : Doubleton 2 := {HyperbolicHalf.state16 with
  parameters := wideParameters
  remainderBox := ![⟨(-349858760383 : ℚ) / 1152921504606846976, (349858760383 : ℚ) / 1152921504606846976⟩, ⟨(-280065502725 : ℚ) / 1152921504606846976, (280065502725 : ℚ) / 1152921504606846976⟩, ⟨(-44942270865 : ℚ) / 288230376151711744, (44942270865 : ℚ) / 288230376151711744⟩]}
def step15 : DoubletonEndpoint 2 := {HyperbolicHalf.step15 with
  input := state15
  output := state16}
theorem step15_valid : step15.Valid := by
  refine ⟨HyperbolicHalf.step15_accepted.2.1.1,?_,
    HyperbolicHalf.step15_accepted.2.1.2.2.1,
    HyperbolicHalf.step15_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step15_accepted : step15.Accepted :=
  ⟨HyperbolicHalf.step15_accepted.1,step15_valid,HyperbolicHalf.step15_accepted.2.2⟩
def tangent15 : DoubletonTangent 2 where
  step := step15
  inputBox := ![⟨(32121837768468627 : ℚ) / 72057594037927936, (258858293388114519 : ℚ) / 576460752303423488⟩, ⟨(775411196852781971 : ℚ) / 576460752303423488, (1553959274062247119 : ℚ) / 1152921504606846976⟩, ⟨(-158815997801636359 : ℚ) / 288230376151711744, (-19784295915384013 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(37153118967354781 : ℚ) / 72057594037927936, (1169739901797379 : ℚ) / 2251799813685248⟩, ⟨(202280569621921823 : ℚ) / 144115188075855872, (202726557988505355 : ℚ) / 144115188075855872⟩, ⟨(-587086152804600139 : ℚ) / 1152921504606846976, (-584795633859519953 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer15
  offsetRadius := (183518291071347 : ℚ) / 288230376151711744
  inputRadius := (2339622515154987635 : ℚ) / 1152921504606846976
theorem tangent15_valid : tangent15.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer15_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube15 : JetChecker.Box := ![⟨(608525565549436910864813 : ℚ) / 604462909807314587353088, (1228020838761307735442415 : ℚ) / 1208925819614629174706176⟩, ⟨(406718487210295262762255 : ℚ) / 151115727451828646838272, (3329636489515541723023847 : ℚ) / 1208925819614629174706176⟩, ⟨(446995983346721427469853 : ℚ) / 302231454903657293676544, (933109891208559526057317 : ℚ) / 604462909807314587353088⟩]
def sin15 : Fin 3 → ScaledInterval := ![⟨15503200243526836973, 15763719842566352797⟩, ⟨6866811725341256920, 8128014128131048051⟩, ⟨16985623251801880554, 19823402757371139405⟩]
def cos15 : Fin 3 → ScaledInterval := ![⟨9691521758858634245, 9891153202698029505⟩, ⟨-17094116923030884745, -16594816210020889503⟩, ⟨-191688075428641532, 2382680601056594458⟩]
def winding15 : Fin 3 → ℤ := ![0, 0, 0]
def reflect15 : Fin 3 → Bool := ![false, true, false]
def field15 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin15 i).toRational 18446744073709551616)
  (fun i => (cos15 i).toRational 18446744073709551616)
theorem sin15_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube15 i) (winding15 i) (reflect15 i)).Included
      ((sin15 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube15 i) (winding15 i)
    (reflect15 i) (sin15 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos15_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube15 i) (winding15 i) (reflect15 i)).Included
      ((cos15 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube15 i) (winding15 i)
    (reflect15 i) (cos15 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed15 {ξ : Fin 2 → ℝ} {x : Space} (hx : state15.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step15.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step15 step15_accepted
    tangent15_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube15 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin15_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding15 i) (reflect15 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos15_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding15 i) (reflect15 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field15 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field15).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state17 : Doubleton 2 := {HyperbolicHalf.state17 with
  parameters := wideParameters
  remainderBox := ![⟨(-406654855041 : ℚ) / 1152921504606846976, (406654855041 : ℚ) / 1152921504606846976⟩, ⟨(-313603484963 : ℚ) / 1152921504606846976, (313603484963 : ℚ) / 1152921504606846976⟩, ⟨(-189262353517 : ℚ) / 1152921504606846976, (189262353517 : ℚ) / 1152921504606846976⟩]}
def step16 : DoubletonEndpoint 2 := {HyperbolicHalf.step16 with
  input := state16
  output := state17}
theorem step16_valid : step16.Valid := by
  refine ⟨HyperbolicHalf.step16_accepted.2.1.1,?_,
    HyperbolicHalf.step16_accepted.2.1.2.2.1,
    HyperbolicHalf.step16_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step16_accepted : step16.Accepted :=
  ⟨HyperbolicHalf.step16_accepted.1,step16_valid,HyperbolicHalf.step16_accepted.2.2⟩
def tangent16 : DoubletonTangent 2 where
  step := step16
  inputBox := ![⟨(37153118967354781 : ℚ) / 72057594037927936, (1169739901797379 : ℚ) / 2251799813685248⟩, ⟨(202280569621921823 : ℚ) / 144115188075855872, (202726557988505355 : ℚ) / 144115188075855872⟩, ⟨(-587086152804600139 : ℚ) / 1152921504606846976, (-584795633859519953 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(667224149086635883 : ℚ) / 1152921504606846976, (672404851239812153 : ℚ) / 1152921504606846976⟩, ⟨(1670293642141268119 : ℚ) / 1152921504606846976, (1674289056463927853 : ℚ) / 1152921504606846976⟩, ⟨(-543188429365045553 : ℚ) / 1152921504606846976, (-4224818348163211 : ℚ) / 9007199254740992⟩]
  transfer := HyperbolicHalf.transfer16
  offsetRadius := (372338656788707 : ℚ) / 576460752303423488
  inputRadius := (296714900217115381 : ℚ) / 144115188075855872
theorem tangent16_valid : tangent16.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer16_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube16 : JetChecker.Box := ![⟨(19116284420288075108103 : ℚ) / 18889465931478580854784, (1232952360762249650895105 : ℚ) / 1208925819614629174706176⟩, ⟨(51911424328937685317911 : ℚ) / 18889465931478580854784, (3393961090858372512039929 : ℚ) / 1208925819614629174706176⟩, ⟨(58089703936681162404227 : ℚ) / 37778931862957161709568, (1932794763943514757405721 : ℚ) / 1208925819614629174706176⟩]
def sin16 : Fin 3 → ScaledInterval := ![⟨15565845790146610606, 15792515297521163754⟩, ⟨5977834056992399251, 7144120248296264257⟩, ⟨17026041181708716475, 19850079790713490502⟩]
def cos16 : Fin 3 → ScaledInterval := ![⟨9630980391895411861, 9805109743777482555⟩, ⟨-17435129120489026161, -17028612896863069145⟩, ⟨-1246507295360020473, 1342397161468737544⟩]
def winding16 : Fin 3 → ℤ := ![0, 0, 0]
def reflect16 : Fin 3 → Bool := ![false, true, false]
def field16 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin16 i).toRational 18446744073709551616)
  (fun i => (cos16 i).toRational 18446744073709551616)
theorem sin16_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube16 i) (winding16 i) (reflect16 i)).Included
      ((sin16 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube16 i) (winding16 i)
    (reflect16 i) (sin16 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos16_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube16 i) (winding16 i) (reflect16 i)).Included
      ((cos16 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube16 i) (winding16 i)
    (reflect16 i) (cos16 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed16 {ξ : Fin 2 → ℝ} {x : Space} (hx : state16.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step16.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step16 step16_accepted
    tangent16_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube16 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin16_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding16 i) (reflect16 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos16_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding16 i) (reflect16 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field16 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field16).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
