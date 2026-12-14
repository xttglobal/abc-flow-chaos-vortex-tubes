/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock12
import ABCFlow.HyperbolicHalf.Step52
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state50 : Doubleton 2 := {HyperbolicHalf.state50 with
  parameters := wideParameters
  remainderBox := ![⟨(-5751067338543 : ℚ) / 576460752303423488, (5751067338543 : ℚ) / 576460752303423488⟩, ⟨(-236436206825 : ℚ) / 288230376151711744, (236436206825 : ℚ) / 288230376151711744⟩, ⟨(-467471941069 : ℚ) / 1152921504606846976, (467471941069 : ℚ) / 1152921504606846976⟩]}
def step49 : DoubletonEndpoint 2 := {HyperbolicHalf.step49 with
  input := state49
  output := state50}
theorem step49_valid : step49.Valid := by
  refine ⟨HyperbolicHalf.step49_accepted.2.1.1,?_,
    HyperbolicHalf.step49_accepted.2.1.2.2.1,
    HyperbolicHalf.step49_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step49_accepted : step49.Accepted :=
  ⟨HyperbolicHalf.step49_accepted.1,step49_valid,HyperbolicHalf.step49_accepted.2.2⟩
def tangent49 : DoubletonTangent 2 where
  step := step49
  inputBox := ![⟨(2208477043313157037 : ℚ) / 1152921504606846976, (2343410686448993581 : ℚ) / 1152921504606846976⟩, ⟨(1050480910942217603 : ℚ) / 1152921504606846976, (531076558014981499 : ℚ) / 576460752303423488⟩, ⟨(-80866330402701579 : ℚ) / 1152921504606846976, (-75164340962349017 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2361416547959022577 : ℚ) / 1152921504606846976, (156761259499644019 : ℚ) / 72057594037927936⟩, ⟨(1014770316692982625 : ℚ) / 1152921504606846976, (513445784244946761 : ℚ) / 576460752303423488⟩, ⟨(-38471403309023859 : ℚ) / 576460752303423488, (-17734003298245113 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer49
  offsetRadius := (565907262300525 : ℚ) / 576460752303423488
  inputRadius := (1826666748884652865 : ℚ) / 576460752303423488
theorem tangent49_valid : tangent49.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer49_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube49 : JetChecker.Box := ![⟨(769936262826683233893299 : ℚ) / 1208925819614629174706176, (812007138466046124822379 : ℚ) / 1208925819614629174706176⟩, ⟨(1003216578284861860880705 : ℚ) / 302231454903657293676544, (4037550644490875068763779 : ℚ) / 1208925819614629174706176⟩, ⟨(789014014860926946165641 : ℚ) / 302231454903657293676544, (400826257248920281302533 : ℚ) / 151115727451828646838272⟩]
def sin49 : Fin 3 → ScaledInterval := ![⟨10832535144236664445, 11616899757896608191⟩, ⟨-3638752138075861121, -3255417933156622625⟩, ⟨8567211538476901063, 9441203863897137991⟩]
def cos49 : Fin 3 → ScaledInterval := ![⟨14409737912046603267, 14860388176713547535⟩, ⟨-18156442157177749521, -18085219285905884637⟩, ⟨-16300657977570342223, -15889891601998332462⟩]
def winding49 : Fin 3 → ℤ := ![0, 0, 0]
def reflect49 : Fin 3 → Bool := ![false, true, true]
def field49 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin49 i).toRational 18446744073709551616)
  (fun i => (cos49 i).toRational 18446744073709551616)
theorem sin49_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube49 i) (winding49 i) (reflect49 i)).Included
      ((sin49 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube49 i) (winding49 i)
    (reflect49 i) (sin49 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos49_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube49 i) (winding49 i) (reflect49 i)).Included
      ((cos49 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube49 i) (winding49 i)
    (reflect49 i) (cos49 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed49 {ξ : Fin 2 → ℝ} {x : Space} (hx : state49.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step49.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step49 step49_accepted
    tangent49_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube49 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin49_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding49 i) (reflect49 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos49_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding49 i) (reflect49 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field49 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field49).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state51 : Doubleton 2 := {HyperbolicHalf.state51 with
  parameters := wideParameters
  remainderBox := ![⟨(-1562756911127 : ℚ) / 144115188075855872, (1562756911127 : ℚ) / 144115188075855872⟩, ⟨(-987113496469 : ℚ) / 1152921504606846976, (987113496469 : ℚ) / 1152921504606846976⟩, ⟨(-249794620285 : ℚ) / 576460752303423488, (249794620285 : ℚ) / 576460752303423488⟩]}
def step50 : DoubletonEndpoint 2 := {HyperbolicHalf.step50 with
  input := state50
  output := state51}
theorem step50_valid : step50.Valid := by
  refine ⟨HyperbolicHalf.step50_accepted.2.1.1,?_,
    HyperbolicHalf.step50_accepted.2.1.2.2.1,
    HyperbolicHalf.step50_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step50_accepted : step50.Accepted :=
  ⟨HyperbolicHalf.step50_accepted.1,step50_valid,HyperbolicHalf.step50_accepted.2.2⟩
def tangent50 : DoubletonTangent 2 where
  step := step50
  inputBox := ![⟨(2361416547959022577 : ℚ) / 1152921504606846976, (156761259499644019 : ℚ) / 72057594037927936⟩, ⟨(1014770316692982625 : ℚ) / 1152921504606846976, (513445784244946761 : ℚ) / 576460752303423488⟩, ⟨(-38471403309023859 : ℚ) / 576460752303423488, (-17734003298245113 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2527004608702771813 : ℚ) / 1152921504606846976, (1343268675003499869 : ℚ) / 576460752303423488⟩, ⟨(489814333153965961 : ℚ) / 576460752303423488, (992286948118188399 : ℚ) / 1152921504606846976⟩, ⟨(-18488257146298237 : ℚ) / 288230376151711744, (-67529956637663775 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer50
  offsetRadius := (150228384264667 : ℚ) / 144115188075855872
  inputRadius := (3881317591986738409 : ℚ) / 1152921504606846976
theorem tangent50_valid : tangent50.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer50_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube50 : JetChecker.Box := ![⟨(729625271429718810856469 : ℚ) / 1208925819614629174706176, (387415146008264564924043 : ℚ) / 604462909807314587353088⟩, ⟨(1994724971337825640988319 : ℚ) / 604462909807314587353088, (502220043580393416315049 : ℚ) / 151115727451828646838272⟩, ⟨(1600858012493164512894319 : ℚ) / 604462909807314587353088, (3255333315974704877065817 : ℚ) / 1208925819614629174706176⟩]
def sin50 : Fin 3 → ScaledInterval := ![⟨10335896898682836488, 11163612341626816244⟩, ⟨-3341812889912592688, -2903554907855130834⟩, ⟨7913656685524310630, 8824312127353789966⟩]
def cos50 : Fin 3 → ScaledInterval := ![⟨14758138025912901038, 15215597769746722528⟩, ⟨-18216155359251466356, -18142313370752302831⟩, ⟨-16633862805141328964, -16234064306937100906⟩]
def winding50 : Fin 3 → ℤ := ![0, 0, 0]
def reflect50 : Fin 3 → Bool := ![false, true, true]
def field50 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin50 i).toRational 18446744073709551616)
  (fun i => (cos50 i).toRational 18446744073709551616)
theorem sin50_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube50 i) (winding50 i) (reflect50 i)).Included
      ((sin50 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube50 i) (winding50 i)
    (reflect50 i) (sin50 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos50_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube50 i) (winding50 i) (reflect50 i)).Included
      ((cos50 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube50 i) (winding50 i)
    (reflect50 i) (cos50 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed50 {ξ : Fin 2 → ℝ} {x : Space} (hx : state50.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step50.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step50 step50_accepted
    tangent50_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube50 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin50_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding50 i) (reflect50 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos50_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding50 i) (reflect50 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field50 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field50).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state52 : Doubleton 2 := {HyperbolicHalf.state52 with
  parameters := wideParameters
  remainderBox := ![⟨(-6789522408049 : ℚ) / 576460752303423488, (6789522408049 : ℚ) / 576460752303423488⟩, ⟨(-1036391700395 : ℚ) / 1152921504606846976, (1036391700395 : ℚ) / 1152921504606846976⟩, ⟨(-542892284213 : ℚ) / 1152921504606846976, (542892284213 : ℚ) / 1152921504606846976⟩]}
def step51 : DoubletonEndpoint 2 := {HyperbolicHalf.step51 with
  input := state51
  output := state52}
theorem step51_valid : step51.Valid := by
  refine ⟨HyperbolicHalf.step51_accepted.2.1.1,?_,
    HyperbolicHalf.step51_accepted.2.1.2.2.1,
    HyperbolicHalf.step51_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step51_accepted : step51.Accepted :=
  ⟨HyperbolicHalf.step51_accepted.1,step51_valid,HyperbolicHalf.step51_accepted.2.2⟩
def tangent51 : DoubletonTangent 2 where
  step := step51
  inputBox := ![⟨(2527004608702771813 : ℚ) / 1152921504606846976, (1343268675003499869 : ℚ) / 576460752303423488⟩, ⟨(489814333153965961 : ℚ) / 576460752303423488, (992286948118188399 : ℚ) / 1152921504606846976⟩, ⟨(-18488257146298237 : ℚ) / 288230376151711744, (-67529956637663775 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(676368118666443725 : ℚ) / 288230376151711744, (1439380134361694313 : ℚ) / 576460752303423488⟩, ⟨(945058328858938391 : ℚ) / 1152921504606846976, (479178114344277713 : ℚ) / 576460752303423488⟩, ⟨(-4496510769643657 : ℚ) / 72057594037927936, (-4060022523116033 : ℚ) / 72057594037927936⟩]
  transfer := HyperbolicHalf.transfer51
  offsetRadius := (319818953903011 : ℚ) / 288230376151711744
  inputRadius := (2066679731426114999 : ℚ) / 576460752303423488
theorem tangent51_valid : tangent51.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer51_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube51 : JetChecker.Box := ![⟨(343116594270498845065217 : ℚ) / 604462909807314587353088, (183707140599634934875501 : ℚ) / 302231454903657293676544⟩, ⟨(3962513903991815213022567 : ℚ) / 1208925819614629174706176, (3994653239260649032774933 : ℚ) / 1208925819614629174706176⟩, ⟨(3250130019748467367058799 : ℚ) / 1208925819614629174706176, (826774128690646498429681 : ℚ) / 302231454903657293676544⟩]
def sin51 : Fin 3 → ScaledInterval := ![⟨9789592335907850701, 10662958335185171139⟩, ⟨-2993678519731445837, -2497772287627834824⟩, ⟨7205468532264701908, 8156244360144958240⟩]
def cos51 : Fin 3 → ScaledInterval := ![⟨15117546893980268964, 15578916758765139997⟩, ⟨-18276380837902549616, -18202831742988162756⟩, ⟨-16958496885877191915, -16573455141768540383⟩]
def winding51 : Fin 3 → ℤ := ![0, 0, 0]
def reflect51 : Fin 3 → Bool := ![false, true, true]
def field51 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin51 i).toRational 18446744073709551616)
  (fun i => (cos51 i).toRational 18446744073709551616)
theorem sin51_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube51 i) (winding51 i) (reflect51 i)).Included
      ((sin51 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube51 i) (winding51 i)
    (reflect51 i) (sin51 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos51_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube51 i) (winding51 i) (reflect51 i)).Included
      ((cos51 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube51 i) (winding51 i)
    (reflect51 i) (cos51 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed51 {ξ : Fin 2 → ℝ} {x : Space} (hx : state51.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step51.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step51 step51_accepted
    tangent51_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube51 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin51_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding51 i) (reflect51 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos51_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding51 i) (reflect51 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field51 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field51).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state53 : Doubleton 2 := {HyperbolicHalf.state53 with
  parameters := wideParameters
  remainderBox := ![⟨(-14736089391195 : ℚ) / 1152921504606846976, (14736089391195 : ℚ) / 1152921504606846976⟩, ⟨(-273697237351 : ℚ) / 288230376151711744, (273697237351 : ℚ) / 288230376151711744⟩, ⟨(-297198310303 : ℚ) / 576460752303423488, (297198310303 : ℚ) / 576460752303423488⟩]}
def step52 : DoubletonEndpoint 2 := {HyperbolicHalf.step52 with
  input := state52
  output := state53}
theorem step52_valid : step52.Valid := by
  refine ⟨HyperbolicHalf.step52_accepted.2.1.1,?_,
    HyperbolicHalf.step52_accepted.2.1.2.2.1,
    HyperbolicHalf.step52_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step52_accepted : step52.Accepted :=
  ⟨HyperbolicHalf.step52_accepted.1,step52_valid,HyperbolicHalf.step52_accepted.2.2⟩
def tangent52 : DoubletonTangent 2 where
  step := step52
  inputBox := ![⟨(676368118666443725 : ℚ) / 288230376151711744, (1439380134361694313 : ℚ) / 576460752303423488⟩, ⟨(945058328858938391 : ℚ) / 1152921504606846976, (479178114344277713 : ℚ) / 576460752303423488⟩, ⟨(-4496510769643657 : ℚ) / 72057594037927936, (-4060022523116033 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(2896882628550801727 : ℚ) / 1152921504606846976, (3084949944932137485 : ℚ) / 1152921504606846976⟩, ⟨(911046100602924129 : ℚ) / 1152921504606846976, (925101905178591373 : ℚ) / 1152921504606846976⟩, ⟨(-70225216302627525 : ℚ) / 1152921504606846976, (-62574414915943113 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer52
  offsetRadius := (1364266997644425 : ℚ) / 1152921504606846976
  inputRadius := (1102454830579855021 : ℚ) / 288230376151711744
theorem tangent52_valid : tangent52.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer52_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube52 : JetChecker.Box := ![⟨(639526863095561537813253 : ℚ) / 1208925819614629174706176, (172944289225781610302189 : ℚ) / 302231454903657293676544⟩, ⟨(3931882397970892271089787 : ℚ) / 1208925819614629174706176, (3968057876726904096652737 : ℚ) / 1208925819614629174706176⟩, ⟨(3301552488766032671619239 : ℚ) / 1208925819614629174706176, (3362156878726742799485465 : ℚ) / 1208925819614629174706176⟩]
def sin52 : Fin 3 → ScaledInterval := ![⟨9188640006535362141, 10109929986083517328⟩, ⟨-2591430690902426995, -2035046095426313806⟩, ⟨6437795941303790375, 7432235684843628212⟩]
def cos52 : Fin 3 → ScaledInterval := ![⟨15485929608157906694, 15947477994416947237⟩, ⟨-18333845512654956269, -18264248776381625696⟩, ⟨-17269987668136568700, -16904516097429239811⟩]
def winding52 : Fin 3 → ℤ := ![0, 0, 0]
def reflect52 : Fin 3 → Bool := ![false, true, true]
def field52 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin52 i).toRational 18446744073709551616)
  (fun i => (cos52 i).toRational 18446744073709551616)
theorem sin52_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube52 i) (winding52 i) (reflect52 i)).Included
      ((sin52 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube52 i) (winding52 i)
    (reflect52 i) (sin52 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos52_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube52 i) (winding52 i) (reflect52 i)).Included
      ((cos52 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube52 i) (winding52 i)
    (reflect52 i) (cos52 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed52 {ξ : Fin 2 → ℝ} {x : Space} (hx : state52.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step52.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step52 step52_accepted
    tangent52_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube52 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin52_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding52 i) (reflect52 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos52_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding52 i) (reflect52 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field52 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field52).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
