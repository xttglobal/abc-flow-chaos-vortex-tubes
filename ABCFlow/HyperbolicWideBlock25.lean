/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock24
import ABCFlow.HyperbolicHalf.Step100
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state98 : Doubleton 2 := {HyperbolicHalf.state98 with
  parameters := wideParameters
  remainderBox := ![⟨(-51753573556155 : ℚ) / 1152921504606846976, (51753573556155 : ℚ) / 1152921504606846976⟩, ⟨(-7670153906189 : ℚ) / 288230376151711744, (7670153906189 : ℚ) / 288230376151711744⟩, ⟨(-21765200735765 : ℚ) / 1152921504606846976, (21765200735765 : ℚ) / 1152921504606846976⟩]}
def step97 : DoubletonEndpoint 2 := {HyperbolicHalf.step97 with
  input := state97
  output := state98}
theorem step97_valid : step97.Valid := by
  refine ⟨HyperbolicHalf.step97_accepted.2.1.1,?_,
    HyperbolicHalf.step97_accepted.2.1.2.2.1,
    HyperbolicHalf.step97_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step97_accepted : step97.Accepted :=
  ⟨HyperbolicHalf.step97_accepted.1,step97_valid,HyperbolicHalf.step97_accepted.2.2⟩
def tangent97 : DoubletonTangent 2 where
  step := step97
  inputBox := ![⟨(1598848716440542285 : ℚ) / 576460752303423488, (3827590492635027731 : ℚ) / 1152921504606846976⟩, ⟨(817407733124745 : ℚ) / 1125899906842624, (303408045784485729 : ℚ) / 288230376151711744⟩, ⟨(-133942597861367087 : ℚ) / 576460752303423488, (18101613576985893 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3187217771812965069 : ℚ) / 1152921504606846976, (3857573049544455729 : ℚ) / 1152921504606846976⟩, ⟨(819793670296749059 : ℚ) / 1152921504606846976, (609646136194201839 : ℚ) / 576460752303423488⟩, ⟨(-265163704966846187 : ℚ) / 1152921504606846976, (18408416416023421 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer97
  offsetRadius := (1323878073755957 : ℚ) / 1152921504606846976
  inputRadius := (1127281179194376135 : ℚ) / 288230376151711744
theorem tangent97_valid : tangent97.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer97_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube97 : JetChecker.Box := ![⟨(-2600988979697271777818439 : ℚ) / 1208925819614629174706176, (-1286004694042285697171317 : ℚ) / 604462909807314587353088⟩, ⟨(1528740082404321631401877 : ℚ) / 1208925819614629174706176, (769275975290235278723147 : ℚ) / 604462909807314587353088⟩, ⟨(1705721200134434124996477 : ℚ) / 302231454903657293676544, (857640467268357619553645 : ℚ) / 151115727451828646838272⟩]
def sin97 : Fin 3 → ScaledInterval := ![⟨-15883809155380882659, -15200364658183190941⟩, ⟨17467079040932534605, 17754320061141021916⟩, ⟨-11121363101545224323, -10420673875958513646⟩]
def cos97 : Fin 3 → ScaledInterval := ![⟨-10194183992325180715, -9673077527703168269⟩, ⟨5367424738902058848, 5612561502038682351⟩, ⟨14778758552735155573, 15166686679444390077⟩]
def winding97 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect97 : Fin 3 → Bool := ![true, false, false]
def field97 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin97 i).toRational 18446744073709551616)
  (fun i => (cos97 i).toRational 18446744073709551616)
theorem sin97_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube97 i) (winding97 i) (reflect97 i)).Included
      ((sin97 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube97 i) (winding97 i)
    (reflect97 i) (sin97 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos97_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube97 i) (winding97 i) (reflect97 i)).Included
      ((cos97 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube97 i) (winding97 i)
    (reflect97 i) (cos97 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed97 {ξ : Fin 2 → ℝ} {x : Space} (hx : state97.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step97.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step97 step97_accepted
    tangent97_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube97 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin97_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding97 i) (reflect97 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos97_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding97 i) (reflect97 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field97 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field97).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state99 : Doubleton 2 := {HyperbolicHalf.state99 with
  parameters := wideParameters
  remainderBox := ![⟨(-27390867810065 : ℚ) / 576460752303423488, (27390867810065 : ℚ) / 576460752303423488⟩, ⟨(-32381750682275 : ℚ) / 1152921504606846976, (32381750682275 : ℚ) / 1152921504606846976⟩, ⟨(-10616537926673 : ℚ) / 576460752303423488, (10616537926673 : ℚ) / 576460752303423488⟩]}
def step98 : DoubletonEndpoint 2 := {HyperbolicHalf.step98 with
  input := state98
  output := state99}
theorem step98_valid : step98.Valid := by
  refine ⟨HyperbolicHalf.step98_accepted.2.1.1,?_,
    HyperbolicHalf.step98_accepted.2.1.2.2.1,
    HyperbolicHalf.step98_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step98_accepted : step98.Accepted :=
  ⟨HyperbolicHalf.step98_accepted.1,step98_valid,HyperbolicHalf.step98_accepted.2.2⟩
def tangent98 : DoubletonTangent 2 where
  step := step98
  inputBox := ![⟨(3187217771812965069 : ℚ) / 1152921504606846976, (3857573049544455729 : ℚ) / 1152921504606846976⟩, ⟨(819793670296749059 : ℚ) / 1152921504606846976, (609646136194201839 : ℚ) / 576460752303423488⟩, ⟨(-265163704966846187 : ℚ) / 1152921504606846976, (18408416416023421 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(397277689167018173 : ℚ) / 144115188075855872, (972025598005860469 : ℚ) / 288230376151711744⟩, ⟨(401797000171283257 : ℚ) / 576460752303423488, (153164173810867853 : ℚ) / 144115188075855872⟩, ⟨(-129135228724734215 : ℚ) / 576460752303423488, (18419020429935189 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer98
  offsetRadius := (334995883022621 : ℚ) / 288230376151711744
  inputRadius := (2291821274266439367 : ℚ) / 576460752303423488
theorem tangent98_valid : tangent98.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer98_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube98 : JetChecker.Box := ![⟨(-40951698054182109874607 : ℚ) / 18889465931478580854784, (-2593667521077058756064695 : ℚ) / 1208925819614629174706176⟩, ⟨(1528261238493471042702089 : ℚ) / 1208925819614629174706176, (1536202979448468915893821 : ℚ) / 1208925819614629174706176⟩, ⟨(428397091437006555513805 : ℚ) / 75557863725914323419136, (6891406725411067373706879 : ℚ) / 1208925819614629174706176⟩]
def sin98 : Fin 3 → ScaledInterval := ![⟨-15686162887418805898, -15052047759683270412⟩, ⟨17488186039812533763, 17720447238964007129⟩, ⟨-10720015674586122355, -10050434457986320764⟩]
def cos98 : Fin 3 → ScaledInterval := ![⟨-10438933333443915329, -9960064243153717043⟩, ⟨5411530673800284088, 5609672774898076553⟩, ⟨15063677281134879684, 15422356086671294440⟩]
def winding98 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect98 : Fin 3 → Bool := ![true, false, false]
def field98 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin98 i).toRational 18446744073709551616)
  (fun i => (cos98 i).toRational 18446744073709551616)
theorem sin98_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube98 i) (winding98 i) (reflect98 i)).Included
      ((sin98 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube98 i) (winding98 i)
    (reflect98 i) (sin98 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos98_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube98 i) (winding98 i) (reflect98 i)).Included
      ((cos98 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube98 i) (winding98 i)
    (reflect98 i) (cos98 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed98 {ξ : Fin 2 → ℝ} {x : Space} (hx : state98.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step98.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step98 step98_accepted
    tangent98_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube98 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin98_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding98 i) (reflect98 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos98_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding98 i) (reflect98 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field98 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field98).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state100 : Doubleton 2 := {HyperbolicHalf.state100 with
  parameters := wideParameters
  remainderBox := ![⟨(-14411331877359 : ℚ) / 288230376151711744, (14411331877359 : ℚ) / 288230376151711744⟩, ⟨(-16998133827633 : ℚ) / 576460752303423488, (16998133827633 : ℚ) / 576460752303423488⟩, ⟨(-20389188398579 : ℚ) / 1152921504606846976, (20389188398579 : ℚ) / 1152921504606846976⟩]}
def step99 : DoubletonEndpoint 2 := {HyperbolicHalf.step99 with
  input := state99
  output := state100}
theorem step99_valid : step99.Valid := by
  refine ⟨HyperbolicHalf.step99_accepted.2.1.1,?_,
    HyperbolicHalf.step99_accepted.2.1.2.2.1,
    HyperbolicHalf.step99_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step99_accepted : step99.Accepted :=
  ⟨HyperbolicHalf.step99_accepted.1,step99_valid,HyperbolicHalf.step99_accepted.2.2⟩
def tangent99 : DoubletonTangent 2 where
  step := step99
  inputBox := ![⟨(397277689167018173 : ℚ) / 144115188075855872, (972025598005860469 : ℚ) / 288230376151711744⟩, ⟨(401797000171283257 : ℚ) / 576460752303423488, (153164173810867853 : ℚ) / 144115188075855872⟩, ⟨(-129135228724734215 : ℚ) / 576460752303423488, (18419020429935189 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(198172558611010225 : ℚ) / 72057594037927936, (979506774660192385 : ℚ) / 288230376151711744⟩, ⟨(789835309770807145 : ℚ) / 1152921504606846976, (616327829731065751 : ℚ) / 576460752303423488⟩, ⟨(-247604119313835627 : ℚ) / 1152921504606846976, (9071066173129653 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer99
  offsetRadius := (679927305572753 : ℚ) / 576460752303423488
  inputRadius := (291873636447280849 : ℚ) / 72057594037927936
theorem tangent99_valid : tangent99.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer99_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube99 : JetChecker.Box := ![⟨(-329913693227240100374301 : ℚ) / 151115727451828646838272, (-653412232301683311899501 : ℚ) / 302231454903657293676544⟩, ⟨(23892324027472054423303 : ℚ) / 18889465931478580854784, (192005447471403654899839 : ℚ) / 151115727451828646838272⟩, ⟨(6884694147057583182923913 : ℚ) / 1208925819614629174706176, (1730179119112355674366729 : ℚ) / 302231454903657293676544⟩]
def sin99 : Fin 3 → ScaledInterval := ![⟨-15500490267385098906, -14910253848273439768⟩, ⟨17504475267080584131, 17707338236377039129⟩, ⟨-10327381618317245274, -9684837008426991222⟩]
def cos99 : Fin 3 → ScaledInterval := ![⟨-10663084631584526152, -10221426481181665654⟩, ⟨5419059431902352571, 5592137606249602093⟩, ⟨15328292412482159912, 15661035955783273110⟩]
def winding99 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect99 : Fin 3 → Bool := ![true, false, false]
def field99 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin99 i).toRational 18446744073709551616)
  (fun i => (cos99 i).toRational 18446744073709551616)
theorem sin99_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube99 i) (winding99 i) (reflect99 i)).Included
      ((sin99 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube99 i) (winding99 i)
    (reflect99 i) (sin99 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos99_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube99 i) (winding99 i) (reflect99 i)).Included
      ((cos99 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube99 i) (winding99 i)
    (reflect99 i) (cos99 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed99 {ξ : Fin 2 → ℝ} {x : Space} (hx : state99.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step99.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step99 step99_accepted
    tangent99_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube99 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin99_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding99 i) (reflect99 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos99_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding99 i) (reflect99 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field99 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field99).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state101 : Doubleton 2 := {HyperbolicHalf.state101 with
  parameters := wideParameters
  remainderBox := ![⟨(-15067616939117 : ℚ) / 288230376151711744, (15067616939117 : ℚ) / 288230376151711744⟩, ⟨(-2219693434603 : ℚ) / 72057594037927936, (2219693434603 : ℚ) / 72057594037927936⟩, ⟨(-19299217320135 : ℚ) / 1152921504606846976, (19299217320135 : ℚ) / 1152921504606846976⟩]}
def step100 : DoubletonEndpoint 2 := {HyperbolicHalf.step100 with
  input := state100
  output := state101}
theorem step100_valid : step100.Valid := by
  refine ⟨HyperbolicHalf.step100_accepted.2.1.1,?_,
    HyperbolicHalf.step100_accepted.2.1.2.2.1,
    HyperbolicHalf.step100_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step100_accepted : step100.Accepted :=
  ⟨HyperbolicHalf.step100_accepted.1,step100_valid,HyperbolicHalf.step100_accepted.2.2⟩
def tangent100 : DoubletonTangent 2 where
  step := step100
  inputBox := ![⟨(198172558611010225 : ℚ) / 72057594037927936, (979506774660192385 : ℚ) / 288230376151711744⟩, ⟨(789835309770807145 : ℚ) / 1152921504606846976, (616327829731065751 : ℚ) / 576460752303423488⟩, ⟨(-247604119313835627 : ℚ) / 1152921504606846976, (9071066173129653 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1582537609255749543 : ℚ) / 576460752303423488, (3946623607319051583 : ℚ) / 1152921504606846976⟩, ⟨(779670428854505629 : ℚ) / 1152921504606846976, (1242352500393603083 : ℚ) / 1152921504606846976⟩, ⟨(-116979534878468587 : ℚ) / 576460752303423488, (4409816804412805 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer100
  offsetRadius := (1382731554359959 : ℚ) / 1152921504606846976
  inputRadius := (4765124514659013345 : ℚ) / 1152921504606846976
theorem tangent100_valid : tangent100.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer100_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube100 : JetChecker.Box := ![⟨(-2656312563542534486990837 : ℚ) / 1208925819614629174706176, (-1316043830685471708768183 : ℚ) / 604462909807314587353088⟩, ⟨(765128252455177495186205 : ℚ) / 604462909807314587353088, (1538879263742381802440619 : ℚ) / 1208925819614629174706176⟩, ⟨(108031813594305671625845 : ℚ) / 18889465931478580854784, (6949167415928681917682433 : ℚ) / 1208925819614629174706176⟩]
def sin100 : Fin 3 → ScaledInterval := ![⟨-15326349500534514166, -14775190122177671552⟩, ⟨17488616753237462434, 17741210960310390157⟩, ⟨-9942512404552041662, -9323440160663112002⟩]
def cos100 : Fin 3 → ScaledInterval := ![⟨-10868488535541371669, -10459665367054477746⟩, ⟨5368762317493750516, 5584383149169134532⟩, ⟨15574659550244559239, 15884285082579926224⟩]
def winding100 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect100 : Fin 3 → Bool := ![true, false, false]
def field100 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin100 i).toRational 18446744073709551616)
  (fun i => (cos100 i).toRational 18446744073709551616)
theorem sin100_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube100 i) (winding100 i) (reflect100 i)).Included
      ((sin100 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube100 i) (winding100 i)
    (reflect100 i) (sin100 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos100_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube100 i) (winding100 i) (reflect100 i)).Included
      ((cos100 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube100 i) (winding100 i)
    (reflect100 i) (cos100 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed100 {ξ : Fin 2 → ℝ} {x : Space} (hx : state100.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step100.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step100 step100_accepted
    tangent100_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube100 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin100_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding100 i) (reflect100 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos100_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding100 i) (reflect100 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field100 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field100).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
