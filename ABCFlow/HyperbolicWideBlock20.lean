/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock19
import ABCFlow.HyperbolicHalf.Step80
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state78 : Doubleton 2 := {HyperbolicHalf.state78 with
  parameters := wideParameters
  remainderBox := ![⟨(-34806287475777 : ℚ) / 1152921504606846976, (34806287475777 : ℚ) / 1152921504606846976⟩, ⟨(-2039819652127 : ℚ) / 288230376151711744, (2039819652127 : ℚ) / 288230376151711744⟩, ⟨(-485926052135 : ℚ) / 72057594037927936, (485926052135 : ℚ) / 72057594037927936⟩]}
def step77 : DoubletonEndpoint 2 := {HyperbolicHalf.step77 with
  input := state77
  output := state78}
theorem step77_valid : step77.Valid := by
  refine ⟨HyperbolicHalf.step77_accepted.2.1.1,?_,
    HyperbolicHalf.step77_accepted.2.1.2.2.1,
    HyperbolicHalf.step77_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step77_accepted : step77.Accepted :=
  ⟨HyperbolicHalf.step77_accepted.1,step77_valid,HyperbolicHalf.step77_accepted.2.2⟩
def tangent77 : DoubletonTangent 2 where
  step := step77
  inputBox := ![⟨(2699107266566391483 : ℚ) / 576460752303423488, (5718966244296839 : ℚ) / 1125899906842624⟩, ⟨(476475264564120595 : ℚ) / 1152921504606846976, (570555999205863847 : ℚ) / 1152921504606846976⟩, ⟨(-99216495793517633 : ℚ) / 1152921504606846976, (-2972908096529257 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5196273843376855243 : ℚ) / 1152921504606846976, (5642131957338084083 : ℚ) / 1152921504606846976⟩, ⟨(511462099292663329 : ℚ) / 1152921504606846976, (308710639874330817 : ℚ) / 576460752303423488⟩, ⟨(-52619134146990685 : ℚ) / 576460752303423488, (-263643913830631 : ℚ) / 72057594037927936⟩]
  transfer := HyperbolicHalf.transfer77
  offsetRadius := (2640518491661891 : ℚ) / 1152921504606846976
  inputRadius := (8628325492644843871 : ℚ) / 1152921504606846976
theorem tangent77_valid : tangent77.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer77_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube77 : JetChecker.Box := ![⟨(-809064692061333415107131 : ℚ) / 604462909807314587353088, (-1510538474528829878228393 : ℚ) / 1208925819614629174706176⟩, ⟨(2123378734549500196134283 : ℚ) / 1208925819614629174706176, (276244957625737999964011 : ℚ) / 151115727451828646838272⟩, ⟨(5664927085056792726687355 : ℚ) / 1208925819614629174706176, (2887435384670155505634375 : ℚ) / 604462909807314587353088⟩]
def sin77 : Fin 3 → ScaledInterval := ![⟨-19336961246556360725, -16116943311155545577⟩, ⟨16625627087102325762, 19344006310180713318⟩, ⟨-20493471664336528938, -16355228717332727157⟩]
def cos77 : Fin 3 → ScaledInterval := ![⟨3651409001763756727, 6421162463029579410⟩, ⟨-5236575996747783603, -2860974777164758381⟩, ⟨-1541230927949834623, 2241459588708131345⟩]
def winding77 : Fin 3 → ℤ := ![0, 0, 1]
def reflect77 : Fin 3 → Bool := ![false, true, false]
def field77 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin77 i).toRational 18446744073709551616)
  (fun i => (cos77 i).toRational 18446744073709551616)
theorem sin77_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube77 i) (winding77 i) (reflect77 i)).Included
      ((sin77 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube77 i) (winding77 i)
    (reflect77 i) (sin77 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos77_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube77 i) (winding77 i) (reflect77 i)).Included
      ((cos77 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube77 i) (winding77 i)
    (reflect77 i) (cos77 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed77 {ξ : Fin 2 → ℝ} {x : Space} (hx : state77.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step77.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step77 step77_accepted
    tangent77_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube77 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin77_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding77 i) (reflect77 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos77_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding77 i) (reflect77 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field77 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field77).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state79 : Doubleton 2 := {HyperbolicHalf.state79 with
  parameters := wideParameters
  remainderBox := ![⟨(-33827959458507 : ℚ) / 1152921504606846976, (33827959458507 : ℚ) / 1152921504606846976⟩, ⟨(-4543290995397 : ℚ) / 576460752303423488, (4543290995397 : ℚ) / 576460752303423488⟩, ⟨(-8375422380581 : ℚ) / 1152921504606846976, (8375422380581 : ℚ) / 1152921504606846976⟩]}
def step78 : DoubletonEndpoint 2 := {HyperbolicHalf.step78 with
  input := state78
  output := state79}
theorem step78_valid : step78.Valid := by
  refine ⟨HyperbolicHalf.step78_accepted.2.1.1,?_,
    HyperbolicHalf.step78_accepted.2.1.2.2.1,
    HyperbolicHalf.step78_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step78_accepted : step78.Accepted :=
  ⟨HyperbolicHalf.step78_accepted.1,step78_valid,HyperbolicHalf.step78_accepted.2.2⟩
def tangent78 : DoubletonTangent 2 where
  step := step78
  inputBox := ![⟨(5196273843376855243 : ℚ) / 1152921504606846976, (5642131957338084083 : ℚ) / 1152921504606846976⟩, ⟨(511462099292663329 : ℚ) / 1152921504606846976, (308710639874330817 : ℚ) / 576460752303423488⟩, ⟨(-52619134146990685 : ℚ) / 576460752303423488, (-263643913830631 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(2495217315404598039 : ℚ) / 576460752303423488, (5423867224119475535 : ℚ) / 1152921504606846976⟩, ⟨(136480299518001805 : ℚ) / 288230376151711744, (663947508987925279 : ℚ) / 1152921504606846976⟩, ⟨(-111417254243282733 : ℚ) / 1152921504606846976, (-2568683338555141 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer78
  offsetRadius := (2519634813774695 : ℚ) / 1152921504606846976
  inputRadius := (8240564863964153269 : ℚ) / 1152921504606846976
theorem tangent78_valid : tangent78.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer78_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube78 : JetChecker.Box := ![⟨(-1705516793815046624176907 : ℚ) / 1208925819614629174706176, (-801389955139229414239923 : ℚ) / 604462909807314587353088⟩, ⟨(514185397393659782543059 : ℚ) / 302231454903657293676544, (1069290728713346550264781 : ℚ) / 604462909807314587353088⟩, ⟨(5759443539433116119550387 : ℚ) / 1208925819614629174706176, (5864387786926283223888205 : ℚ) / 1208925819614629174706176⟩]
def sin78 : Fin 3 → ScaledInterval := ![⟨-19693350679754202086, -16413542020170423786⟩, ⟨16836803957846474867, 19538701856728591831⟩, ⟨-20189224831822926975, -16502914677828107682⟩]
def cos78 : Fin 3 → ScaledInterval := ![⟨2266617344318992768, 5147271604178499580⟩, ⟨-4214275608732783627, -1818401672693235080⟩, ⟨90219207521427360, 3410315487928043930⟩]
def winding78 : Fin 3 → ℤ := ![0, 0, 1]
def reflect78 : Fin 3 → Bool := ![false, true, false]
def field78 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin78 i).toRational 18446744073709551616)
  (fun i => (cos78 i).toRational 18446744073709551616)
theorem sin78_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube78 i) (winding78 i) (reflect78 i)).Included
      ((sin78 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube78 i) (winding78 i)
    (reflect78 i) (sin78 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos78_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube78 i) (winding78 i) (reflect78 i)).Included
      ((cos78 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube78 i) (winding78 i)
    (reflect78 i) (cos78 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed78 {ξ : Fin 2 → ℝ} {x : Space} (hx : state78.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step78.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step78 step78_accepted
    tangent78_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube78 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin78_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding78 i) (reflect78 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos78_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding78 i) (reflect78 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field78 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field78).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state80 : Doubleton 2 := {HyperbolicHalf.state80 with
  parameters := wideParameters
  remainderBox := ![⟨(-16434909753479 : ℚ) / 576460752303423488, (16434909753479 : ℚ) / 576460752303423488⟩, ⟨(-5009608304149 : ℚ) / 576460752303423488, (5009608304149 : ℚ) / 576460752303423488⟩, ⟨(-8986100876653 : ℚ) / 1152921504606846976, (8986100876653 : ℚ) / 1152921504606846976⟩]}
def step79 : DoubletonEndpoint 2 := {HyperbolicHalf.step79 with
  input := state79
  output := state80}
theorem step79_valid : step79.Valid := by
  refine ⟨HyperbolicHalf.step79_accepted.2.1.1,?_,
    HyperbolicHalf.step79_accepted.2.1.2.2.1,
    HyperbolicHalf.step79_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step79_accepted : step79.Accepted :=
  ⟨HyperbolicHalf.step79_accepted.1,step79_valid,HyperbolicHalf.step79_accepted.2.2⟩
def tangent79 : DoubletonTangent 2 where
  step := step79
  inputBox := ![⟨(2495217315404598039 : ℚ) / 576460752303423488, (5423867224119475535 : ℚ) / 1152921504606846976⟩, ⟨(136480299518001805 : ℚ) / 288230376151711744, (663947508987925279 : ℚ) / 1152921504606846976⟩, ⟨(-111417254243282733 : ℚ) / 1152921504606846976, (-2568683338555141 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1196402639424887637 : ℚ) / 288230376151711744, (2603440836950318261 : ℚ) / 576460752303423488⟩, ⟨(579952699522280047 : ℚ) / 1152921504606846976, (710118298345464673 : ℚ) / 1152921504606846976⟩, ⟨(-117820429610189555 : ℚ) / 1152921504606846976, (-1010372355812245 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer79
  offsetRadius := (37434256634693 : ℚ) / 18014398509481984
  inputRadius := (3921409599470752901 : ℚ) / 576460752303423488
theorem tangent79_valid : tangent79.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer79_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube79 : JetChecker.Box := ![⟨(-894069984523200905279749 : ℚ) / 604462909807314587353088, (-1690515718389893622031313 : ℚ) / 1208925819614629174706176⟩, ⟨(997338770861814095192405 : ℚ) / 604462909807314587353088, (2071562034089242834838877 : ℚ) / 1208925819614629174706176⟩, ⟨(5849388778582506548880173 : ℚ) / 1208925819614629174706176, (5949156989598535768889855 : ℚ) / 1208925819614629174706176⟩]
def sin79 : Fin 3 → ScaledInterval := ![⟨-19929854821435494618, -16612594671132911557⟩, ⟨16992991304925830455, 19655071091613938580⟩, ⟨-19816112743244506313, -16530840304387458122⟩]
def cos79 : Fin 3 → ScaledInterval := ![⟨945095011760881997, 3908879361972693839⟩, ⟨-3236406662517459662, -846868950252226353⟩, ⟨1614993762630009665, 4526037210999727794⟩]
def winding79 : Fin 3 → ℤ := ![0, 0, 1]
def reflect79 : Fin 3 → Bool := ![false, true, false]
def field79 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin79 i).toRational 18446744073709551616)
  (fun i => (cos79 i).toRational 18446744073709551616)
theorem sin79_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube79 i) (winding79 i) (reflect79 i)).Included
      ((sin79 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube79 i) (winding79 i)
    (reflect79 i) (sin79 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos79_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube79 i) (winding79 i) (reflect79 i)).Included
      ((cos79 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube79 i) (winding79 i)
    (reflect79 i) (cos79 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed79 {ξ : Fin 2 → ℝ} {x : Space} (hx : state79.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step79.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step79 step79_accepted
    tangent79_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube79 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin79_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding79 i) (reflect79 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos79_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding79 i) (reflect79 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field79 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field79).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state81 : Doubleton 2 := {HyperbolicHalf.state81 with
  parameters := wideParameters
  remainderBox := ![⟨(-7992993145873 : ℚ) / 288230376151711744, (7992993145873 : ℚ) / 288230376151711744⟩, ⟨(-10947322915007 : ℚ) / 1152921504606846976, (10947322915007 : ℚ) / 1152921504606846976⟩, ⟨(-1201517927921 : ℚ) / 144115188075855872, (1201517927921 : ℚ) / 144115188075855872⟩]}
def step80 : DoubletonEndpoint 2 := {HyperbolicHalf.step80 with
  input := state80
  output := state81}
theorem step80_valid : step80.Valid := by
  refine ⟨HyperbolicHalf.step80_accepted.2.1.1,?_,
    HyperbolicHalf.step80_accepted.2.1.2.2.1,
    HyperbolicHalf.step80_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step80_accepted : step80.Accepted :=
  ⟨HyperbolicHalf.step80_accepted.1,step80_valid,HyperbolicHalf.step80_accepted.2.2⟩
def tangent80 : DoubletonTangent 2 where
  step := step80
  inputBox := ![⟨(1196402639424887637 : ℚ) / 288230376151711744, (2603440836950318261 : ℚ) / 576460752303423488⟩, ⟨(579952699522280047 : ℚ) / 1152921504606846976, (710118298345464673 : ℚ) / 1152921504606846976⟩, ⟨(-117820429610189555 : ℚ) / 1152921504606846976, (-1010372355812245 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2293012729897813409 : ℚ) / 576460752303423488, (4995915229420953651 : ℚ) / 1152921504606846976⟩, ⟨(306819004214705269 : ℚ) / 576460752303423488, (377943230418819955 : ℚ) / 576460752303423488⟩, ⟨(-62259363076439647 : ℚ) / 576460752303423488, (454141013492657 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer80
  offsetRadius := (1135898556023995 : ℚ) / 576460752303423488
  inputRadius := (7444177315567826423 : ℚ) / 1152921504606846976
theorem tangent80_valid : tangent80.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer80_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube80 : JetChecker.Box := ![⟨(-1822217897108774157517 : ℚ) / 1180591620717411303424, (-1773585009209207366410683 : ℚ) / 1208925819614629174706176⟩, ⟨(484303724923950993374041 : ℚ) / 302231454903657293676544, (2009030060876846404309307 : ℚ) / 1208925819614629174706176⟩, ⟨(1483667801648888855971289 : ℚ) / 302231454903657293676544, (6029216023136516622397185 : ℚ) / 1208925819614629174706176⟩]
def sin80 : Fin 3 → ScaledInterval := ![⟨-20059817835065890565, -16727650818691242604⟩, ⟨17103748756503850901, 19704128700191354394⟩, ⟨-19388585761304684636, -16456909921315038790⟩]
def cos80 : Fin 3 → ScaledInterval := ![⟨-302758706071965795, 2716508752431485685⟩, ⟨-2309243324736707270, 48895322880468318⟩, ⟨3029537227192798764, 5581488205583152959⟩]
def winding80 : Fin 3 → ℤ := ![0, 0, 1]
def reflect80 : Fin 3 → Bool := ![false, true, false]
def field80 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin80 i).toRational 18446744073709551616)
  (fun i => (cos80 i).toRational 18446744073709551616)
theorem sin80_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube80 i) (winding80 i) (reflect80 i)).Included
      ((sin80 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube80 i) (winding80 i)
    (reflect80 i) (sin80 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos80_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube80 i) (winding80 i) (reflect80 i)).Included
      ((cos80 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube80 i) (winding80 i)
    (reflect80 i) (cos80 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed80 {ξ : Fin 2 → ℝ} {x : Space} (hx : state80.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step80.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step80 step80_accepted
    tangent80_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube80 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin80_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding80 i) (reflect80 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos80_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding80 i) (reflect80 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field80 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field80).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
