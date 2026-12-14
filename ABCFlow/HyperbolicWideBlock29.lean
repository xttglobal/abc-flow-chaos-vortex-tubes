/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock28
import ABCFlow.HyperbolicHalf.Step116
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state114 : Doubleton 2 := {HyperbolicHalf.state114 with
  parameters := wideParameters
  remainderBox := ![⟨(-88240958123559 : ℚ) / 1152921504606846976, (88240958123559 : ℚ) / 1152921504606846976⟩, ⟨(-21049317599073 : ℚ) / 288230376151711744, (21049317599073 : ℚ) / 288230376151711744⟩, ⟨(-3253302185887 : ℚ) / 576460752303423488, (3253302185887 : ℚ) / 576460752303423488⟩]}
def step113 : DoubletonEndpoint 2 := {HyperbolicHalf.step113 with
  input := state113
  output := state114}
theorem step113_valid : step113.Valid := by
  refine ⟨HyperbolicHalf.step113_accepted.2.1.1,?_,
    HyperbolicHalf.step113_accepted.2.1.2.2.1,
    HyperbolicHalf.step113_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step113_accepted : step113.Accepted :=
  ⟨HyperbolicHalf.step113_accepted.1,step113_valid,HyperbolicHalf.step113_accepted.2.2⟩
def tangent113 : DoubletonTangent 2 where
  step := step113
  inputBox := ![⟨(1563573039521576421 : ℚ) / 576460752303423488, (4233536135380046391 : ℚ) / 1152921504606846976⟩, ⟨(700714256649081975 : ℚ) / 576460752303423488, (2420792537330609899 : ℚ) / 1152921504606846976⟩, ⟨(-20216636150063247 : ℚ) / 288230376151711744, (349629580387175 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(194070732658707985 : ℚ) / 72057594037927936, (4252609607374239867 : ℚ) / 1152921504606846976⟩, ⟨(753254911880176181 : ℚ) / 576460752303423488, (2605646371682321677 : ℚ) / 1152921504606846976⟩, ⟨(-37298770103904735 : ℚ) / 576460752303423488, (2771091754683397 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer113
  offsetRadius := (908170028431607 : ℚ) / 576460752303423488
  inputRadius := (3218554051771507881 : ℚ) / 576460752303423488
theorem tangent113_valid : tangent113.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer113_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube113 : JetChecker.Box := ![⟨(-2791750549083365444955543 : ℚ) / 1208925819614629174706176, (-2777151530163950377836729 : ℚ) / 1208925819614629174706176⟩, ⟨(103735566557001545637679 : ℚ) / 75557863725914323419136, (1683900302471789809657353 : ℚ) / 1208925819614629174706176⟩, ⟨(3622646768008887596817107 : ℚ) / 604462909807314587353088, (7276732056546353487052747 : ℚ) / 1208925819614629174706176⟩]
def sin113 : Fin 3 → ScaledInterval := ![⟨-13868511678851056519, -13562770555502221340⟩, ⟨17731131856830192780, 18511265807189043992⟩, ⟨-5293642658503316483, -4795390716401156821⟩]
def cos113 : Fin 3 → ScaledInterval := ![⟨-12439662584032141750, -12230250260480692924⟩, ⟨3101493976430044015, 3789260887416237707⟩, ⟨17674676149330592280, 17809274602066542483⟩]
def winding113 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect113 : Fin 3 → Bool := ![true, false, false]
def field113 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin113 i).toRational 18446744073709551616)
  (fun i => (cos113 i).toRational 18446744073709551616)
theorem sin113_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube113 i) (winding113 i) (reflect113 i)).Included
      ((sin113 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube113 i) (winding113 i)
    (reflect113 i) (sin113 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos113_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube113 i) (winding113 i) (reflect113 i)).Included
      ((cos113 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube113 i) (winding113 i)
    (reflect113 i) (cos113 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed113 {ξ : Fin 2 → ℝ} {x : Space} (hx : state113.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step113.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step113 step113_accepted
    tangent113_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube113 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin113_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding113 i) (reflect113 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos113_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding113 i) (reflect113 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field113 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field113).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state115 : Doubleton 2 := {HyperbolicHalf.state115 with
  parameters := wideParameters
  remainderBox := ![⟨(-91671051648905 : ℚ) / 1152921504606846976, (91671051648905 : ℚ) / 1152921504606846976⟩, ⟨(-90642813806789 : ℚ) / 1152921504606846976, (90642813806789 : ℚ) / 1152921504606846976⟩, ⟨(-6072701107659 : ℚ) / 1152921504606846976, (6072701107659 : ℚ) / 1152921504606846976⟩]}
def step114 : DoubletonEndpoint 2 := {HyperbolicHalf.step114 with
  input := state114
  output := state115}
theorem step114_valid : step114.Valid := by
  refine ⟨HyperbolicHalf.step114_accepted.2.1.1,?_,
    HyperbolicHalf.step114_accepted.2.1.2.2.1,
    HyperbolicHalf.step114_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step114_accepted : step114.Accepted :=
  ⟨HyperbolicHalf.step114_accepted.1,step114_valid,HyperbolicHalf.step114_accepted.2.2⟩
def tangent114 : DoubletonTangent 2 where
  step := step114
  inputBox := ![⟨(194070732658707985 : ℚ) / 72057594037927936, (4252609607374239867 : ℚ) / 1152921504606846976⟩, ⟨(753254911880176181 : ℚ) / 576460752303423488, (2605646371682321677 : ℚ) / 1152921504606846976⟩, ⟨(-37298770103904735 : ℚ) / 576460752303423488, (2771091754683397 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(768992943448716791 : ℚ) / 288230376151711744, (4268347974465728043 : ℚ) / 1152921504606846976⟩, ⟨(808263276139172533 : ℚ) / 576460752303423488, (2799976881432606123 : ℚ) / 1152921504606846976⟩, ⟨(-69057696410086913 : ℚ) / 1152921504606846976, (1380740435245653 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer114
  offsetRadius := (928804899731709 : ℚ) / 576460752303423488
  inputRadius := (6600846709003647941 : ℚ) / 1152921504606846976
theorem tangent114_valid : tangent114.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer114_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube114 : JetChecker.Box := ![⟨(-349746454925325123112583 : ℚ) / 151115727451828646838272, (-695908348451434857958791 : ℚ) / 302231454903657293676544⟩, ⟨(1676180327562538759459821 : ℚ) / 1208925819614629174706176, (1701140341346321526455265 : ℚ) / 1208925819614629174706176⟩, ⟨(7268914816831156947345089 : ℚ) / 1208925819614629174706176, (7300406652497516389736287 : ℚ) / 1208925819614629174706176⟩]
def sin114 : Fin 3 → ScaledInterval := ![⟨-13800256993643327483, -13501053623480956882⟩, ⟨17758877394494481946, 18575785099846544983⟩, ⟨-4944797007618940705, -4448242095107470021⟩]
def cos114 : Fin 3 → ScaledInterval := ![⟨-12508901796397983952, -12304804905292151787⟩, ⟨2831488234756502504, 3554176980005597792⟩, ⟨17774701576440336297, 17899790580993575615⟩]
def winding114 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect114 : Fin 3 → Bool := ![true, false, false]
def field114 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin114 i).toRational 18446744073709551616)
  (fun i => (cos114 i).toRational 18446744073709551616)
theorem sin114_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube114 i) (winding114 i) (reflect114 i)).Included
      ((sin114 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube114 i) (winding114 i)
    (reflect114 i) (sin114 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos114_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube114 i) (winding114 i) (reflect114 i)).Included
      ((cos114 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube114 i) (winding114 i)
    (reflect114 i) (cos114 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed114 {ξ : Fin 2 → ℝ} {x : Space} (hx : state114.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step114.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step114 step114_accepted
    tangent114_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube114 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin114_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding114 i) (reflect114 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos114_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding114 i) (reflect114 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field114 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field114).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state116 : Doubleton 2 := {HyperbolicHalf.state116 with
  parameters := wideParameters
  remainderBox := ![⟨(-47715819375331 : ℚ) / 576460752303423488, (47715819375331 : ℚ) / 576460752303423488⟩, ⟨(-24362722767113 : ℚ) / 288230376151711744, (24362722767113 : ℚ) / 288230376151711744⟩, ⟨(-2846265475923 : ℚ) / 576460752303423488, (2846265475923 : ℚ) / 576460752303423488⟩]}
def step115 : DoubletonEndpoint 2 := {HyperbolicHalf.step115 with
  input := state115
  output := state116}
theorem step115_valid : step115.Valid := by
  refine ⟨HyperbolicHalf.step115_accepted.2.1.1,?_,
    HyperbolicHalf.step115_accepted.2.1.2.2.1,
    HyperbolicHalf.step115_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step115_accepted : step115.Accepted :=
  ⟨HyperbolicHalf.step115_accepted.1,step115_valid,HyperbolicHalf.step115_accepted.2.2⟩
def tangent115 : DoubletonTangent 2 where
  step := step115
  inputBox := ![⟨(768992943448716791 : ℚ) / 288230376151711744, (4268347974465728043 : ℚ) / 1152921504606846976⟩, ⟨(808263276139172533 : ℚ) / 576460752303423488, (2799976881432606123 : ℚ) / 1152921504606846976⟩, ⟨(-69057696410086913 : ℚ) / 1152921504606846976, (1380740435245653 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(379780547064471719 : ℚ) / 144115188075855872, (33436344487919771 : ℚ) / 9007199254740992⟩, ⟨(216486224126071071 : ℚ) / 144115188075855872, (375552118486698591 : ℚ) / 144115188075855872⟩, ⟨(-64162341715995077 : ℚ) / 1152921504606846976, (11069922020555205 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer115
  offsetRadius := (1900482434378349 : ℚ) / 1152921504606846976
  inputRadius := (6772613889872557081 : ℚ) / 1152921504606846976
theorem tangent115_valid : tangent115.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer115_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube115 : JetChecker.Box := ![⟨(-2803847042586926742217487 : ℚ) / 1208925819614629174706176, (-2789719752933990997360621 : ℚ) / 1208925819614629174706176⟩, ⟨(1693244536243496327357915 : ℚ) / 1208925819614629174706176, (214874571393838904995131 : ℚ) / 151115727451828646838272⟩, ⟨(1823106374850536071012077 : ℚ) / 302231454903657293676544, (7323992121789101282200253 : ℚ) / 1208925819614629174706176⟩]
def sin115 : Fin 3 → ScaledInterval := ![⟨-13736020412151903329, -13442210478598995536⟩, ⟨17784641837269715096, 18638329405845225139⟩, ⟨-4595898894474593171, -4100512760354001286⟩]
def cos115 : Fin 3 → ScaledInterval := ![⟨-12574060119291935672, -12374422108067454842⟩, ⟨2551176030123585262, 3309048681925046911⟩, ⟨17867473478307074250, 17983187613451699840⟩]
def winding115 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect115 : Fin 3 → Bool := ![true, false, false]
def field115 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin115 i).toRational 18446744073709551616)
  (fun i => (cos115 i).toRational 18446744073709551616)
theorem sin115_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube115 i) (winding115 i) (reflect115 i)).Included
      ((sin115 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube115 i) (winding115 i)
    (reflect115 i) (sin115 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos115_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube115 i) (winding115 i) (reflect115 i)).Included
      ((cos115 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube115 i) (winding115 i)
    (reflect115 i) (cos115 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed115 {ξ : Fin 2 → ℝ} {x : Space} (hx : state115.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step115.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step115 step115_accepted
    tangent115_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube115 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin115_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding115 i) (reflect115 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos115_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding115 i) (reflect115 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field115 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field115).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state117 : Doubleton 2 := {HyperbolicHalf.state117 with
  parameters := wideParameters
  remainderBox := ![⟨(-49785324487323 : ℚ) / 576460752303423488, (49785324487323 : ℚ) / 576460752303423488⟩, ⟨(-104637717091851 : ℚ) / 1152921504606846976, (104637717091851 : ℚ) / 1152921504606846976⟩, ⟨(-5360161330257 : ℚ) / 1152921504606846976, (5360161330257 : ℚ) / 1152921504606846976⟩]}
def step116 : DoubletonEndpoint 2 := {HyperbolicHalf.step116 with
  input := state116
  output := state117}
theorem step116_valid : step116.Valid := by
  refine ⟨HyperbolicHalf.step116_accepted.2.1.1,?_,
    HyperbolicHalf.step116_accepted.2.1.2.2.1,
    HyperbolicHalf.step116_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step116_accepted : step116.Accepted :=
  ⟨HyperbolicHalf.step116_accepted.1,step116_valid,HyperbolicHalf.step116_accepted.2.2⟩
def tangent116 : DoubletonTangent 2 where
  step := step116
  inputBox := ![⟨(379780547064471719 : ℚ) / 144115188075855872, (33436344487919771 : ℚ) / 9007199254740992⟩, ⟨(216486224126071071 : ℚ) / 144115188075855872, (375552118486698591 : ℚ) / 144115188075855872⟩, ⟨(-64162341715995077 : ℚ) / 1152921504606846976, (11069922020555205 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2990323609284730491 : ℚ) / 1152921504606846976, (4286125169898805319 : ℚ) / 1152921504606846976⟩, ⟨(115810759298906439 : ℚ) / 72057594037927936, (201222137521503543 : ℚ) / 72057594037927936⟩, ⟨(-29918715540834427 : ℚ) / 576460752303423488, (1394279594113327 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer116
  offsetRadius := (972597739803801 : ℚ) / 576460752303423488
  inputRadius := (3476700522945672851 : ℚ) / 576460752303423488
theorem tangent116_valid : tangent116.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer116_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube116 : JetChecker.Box := ![⟨(-2809415026893870567279135 : ℚ) / 1208925819614629174706176, (-698862652994221467276909 : ℚ) / 302231454903657293676544⟩, ⟨(427729415622428456371935 : ℚ) / 302231454903657293676544, (1737427678495741793535029 : ℚ) / 1208925819614629174706176⟩, ⟨(7315835564430268838948917 : ℚ) / 1208925819614629174706176, (7347495036163227216305751 : ℚ) / 1208925819614629174706176⟩]
def sin116 : Fin 3 → ScaledInterval := ![⟨-13675431063605165399, -13385927531051488755⟩, ⟨17807863221621995986, 18698427430915955579⟩, ⟨-4246948889883402580, -3752263948042402810⟩]
def cos116 : Fin 3 → ScaledInterval := ![⟨-12635603432153576143, -12439622111943511510⟩, ⟨2261150865113161309, 3054541760722565983⟩, ⟨17953091523532923043, 18059527149413891887⟩]
def winding116 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect116 : Fin 3 → Bool := ![true, false, false]
def field116 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin116 i).toRational 18446744073709551616)
  (fun i => (cos116 i).toRational 18446744073709551616)
theorem sin116_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube116 i) (winding116 i) (reflect116 i)).Included
      ((sin116 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube116 i) (winding116 i)
    (reflect116 i) (sin116 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos116_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube116 i) (winding116 i) (reflect116 i)).Included
      ((cos116 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube116 i) (winding116 i)
    (reflect116 i) (cos116 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed116 {ξ : Fin 2 → ℝ} {x : Space} (hx : state116.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step116.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step116 step116_accepted
    tangent116_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube116 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin116_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding116 i) (reflect116 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos116_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding116 i) (reflect116 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field116 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field116).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
