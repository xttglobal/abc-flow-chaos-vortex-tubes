/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock16
import ABCFlow.HyperbolicHalf.Step68
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state66 : Doubleton 2 := {HyperbolicHalf.state66 with
  parameters := wideParameters
  remainderBox := ![⟨(-2165444515691 : ℚ) / 72057594037927936, (2165444515691 : ℚ) / 72057594037927936⟩, ⟨(-2819761151439 : ℚ) / 1152921504606846976, (2819761151439 : ℚ) / 1152921504606846976⟩, ⟨(-3010388348201 : ℚ) / 1152921504606846976, (3010388348201 : ℚ) / 1152921504606846976⟩]}
def step65 : DoubletonEndpoint 2 := {HyperbolicHalf.step65 with
  input := state65
  output := state66}
theorem step65_valid : step65.Valid := by
  refine ⟨HyperbolicHalf.step65_accepted.2.1.1,?_,
    HyperbolicHalf.step65_accepted.2.1.2.2.1,
    HyperbolicHalf.step65_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step65_accepted : step65.Accepted :=
  ⟨HyperbolicHalf.step65_accepted.1,step65_valid,HyperbolicHalf.step65_accepted.2.2⟩
def tangent65 : DoubletonTangent 2 where
  step := step65
  inputBox := ![⟨(5710864894432115127 : ℚ) / 1152921504606846976, (6135676738299965031 : ℚ) / 1152921504606846976⟩, ⟨(132400319363578573 : ℚ) / 288230376151711744, (563902367995585455 : ℚ) / 1152921504606846976⟩, ⟨(-72066880502593777 : ℚ) / 1152921504606846976, (-18755160823416123 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5886174086032190251 : ℚ) / 1152921504606846976, (6329017429623624073 : ℚ) / 1152921504606846976⟩, ⟨(498465043906002937 : ℚ) / 1152921504606846976, (267469554654427195 : ℚ) / 576460752303423488⟩, ⟨(-18391080871054745 : ℚ) / 288230376151711744, (-34578615678311549 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer65
  offsetRadius := (1442842506992613 : ℚ) / 576460752303423488
  inputRadius := (9365062283349349035 : ℚ) / 1152921504606846976
theorem tangent65_valid : tangent65.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer65_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube65 : JetChecker.Box := ![⟨(-22008594950285887707631 : ℚ) / 75557863725914323419136, (-118769357870972472681727 : ℚ) / 604462909807314587353088⟩, ⟨(786750182878805124901799 : ℚ) / 302231454903657293676544, (3243924235375066431515279 : ℚ) / 1208925819614629174706176⟩, ⟨(2168658639237084053534477 : ℚ) / 604462909807314587353088, (1114752284684592634688621 : ℚ) / 302231454903657293676544⟩]
def sin65 : Fin 3 → ScaledInterval := ![⟨-5350192044278115902, -3548616280814976741⟩, ⟨7976887463230198568, 9643764176143453340⟩, ⟨-9821392262457741722, -7730044694366712868⟩]
def cos65 : Fin 3 → ScaledInterval := ![⟨17665318793384928906, 18096186052677352667⟩, ⟨-16574011019237885213, -15805859660000533906⟩, ⟨-16679334805719849305, -15718681662830328120⟩]
def winding65 : Fin 3 → ℤ := ![0, 0, 0]
def reflect65 : Fin 3 → Bool := ![false, true, true]
def field65 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin65 i).toRational 18446744073709551616)
  (fun i => (cos65 i).toRational 18446744073709551616)
theorem sin65_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube65 i) (winding65 i) (reflect65 i)).Included
      ((sin65 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube65 i) (winding65 i)
    (reflect65 i) (sin65 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos65_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube65 i) (winding65 i) (reflect65 i)).Included
      ((cos65 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube65 i) (winding65 i)
    (reflect65 i) (cos65 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed65 {ξ : Fin 2 → ℝ} {x : Space} (hx : state65.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step65.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step65 step65_accepted
    tangent65_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube65 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin65_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding65 i) (reflect65 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos65_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding65 i) (reflect65 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field65 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field65).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state67 : Doubleton 2 := {HyperbolicHalf.state67 with
  parameters := wideParameters
  remainderBox := ![⟨(-35890328451929 : ℚ) / 1152921504606846976, (35890328451929 : ℚ) / 1152921504606846976⟩, ⟨(-2989515536277 : ℚ) / 1152921504606846976, (2989515536277 : ℚ) / 1152921504606846976⟩, ⟨(-3357421286875 : ℚ) / 1152921504606846976, (3357421286875 : ℚ) / 1152921504606846976⟩]}
def step66 : DoubletonEndpoint 2 := {HyperbolicHalf.step66 with
  input := state66
  output := state67}
theorem step66_valid : step66.Valid := by
  refine ⟨HyperbolicHalf.step66_accepted.2.1.1,?_,
    HyperbolicHalf.step66_accepted.2.1.2.2.1,
    HyperbolicHalf.step66_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step66_accepted : step66.Accepted :=
  ⟨HyperbolicHalf.step66_accepted.1,step66_valid,HyperbolicHalf.step66_accepted.2.2⟩
def tangent66 : DoubletonTangent 2 where
  step := step66
  inputBox := ![⟨(5886174086032190251 : ℚ) / 1152921504606846976, (6329017429623624073 : ℚ) / 1152921504606846976⟩, ⟨(498465043906002937 : ℚ) / 1152921504606846976, (267469554654427195 : ℚ) / 576460752303423488⟩, ⟨(-18391080871054745 : ℚ) / 288230376151711744, (-34578615678311549 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(6028999297634740671 : ℚ) / 1152921504606846976, (6487805945329600507 : ℚ) / 1152921504606846976⟩, ⟨(58403512294233121 : ℚ) / 144115188075855872, (252957371530125279 : ℚ) / 576460752303423488⟩, ⟨(-74949113070184007 : ℚ) / 1152921504606846976, (-31454880460841983 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer66
  offsetRadius := (2975920639008231 : ℚ) / 1152921504606846976
  inputRadius := (4830880931565203529 : ℚ) / 576460752303423488
theorem tangent66_valid : tangent66.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer66_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube66 : JetChecker.Box := ![⟨(-457865411900017525597713 : ℚ) / 1208925819614629174706176, (-169828352026616782841085 : ℚ) / 604462909807314587353088⟩, ⟨(382437285516388407043249 : ℚ) / 151115727451828646838272, (3159485935877007980625587 : ℚ) / 1208925819614629174706176⟩, ⟨(4446510490414808768190053 : ℚ) / 1208925819614629174706176, (4571403678863790607980025 : ℚ) / 1208925819614629174706176⟩]
def sin66 : Fin 3 → ScaledInterval := ![⟨-6919483971089604828, -5015989433268997769⟩, ⟨9047713064543572530, 10828067022190775607⟩, ⟨-11343664428557373041, -9097746367260814681⟩]
def cos66 : Fin 3 → ScaledInterval := ![⟨17128438716679524918, 17734480287560827445⟩, ⟨-15980634967895730590, -15063791726510054822⟩, ⟨-15920391362725022541, -14733314075417616932⟩]
def winding66 : Fin 3 → ℤ := ![0, 0, 0]
def reflect66 : Fin 3 → Bool := ![false, true, true]
def field66 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin66 i).toRational 18446744073709551616)
  (fun i => (cos66 i).toRational 18446744073709551616)
theorem sin66_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube66 i) (winding66 i) (reflect66 i)).Included
      ((sin66 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube66 i) (winding66 i)
    (reflect66 i) (sin66 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos66_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube66 i) (winding66 i) (reflect66 i)).Included
      ((cos66 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube66 i) (winding66 i)
    (reflect66 i) (cos66 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed66 {ξ : Fin 2 → ℝ} {x : Space} (hx : state66.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step66.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step66 step66_accepted
    tangent66_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube66 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin66_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding66 i) (reflect66 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos66_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding66 i) (reflect66 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field66 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field66).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state68 : Doubleton 2 := {HyperbolicHalf.state68 with
  parameters := wideParameters
  remainderBox := ![⟨(-36936419469481 : ℚ) / 1152921504606846976, (36936419469481 : ℚ) / 1152921504606846976⟩, ⟨(-3339476085063 : ℚ) / 1152921504606846976, (3339476085063 : ℚ) / 1152921504606846976⟩, ⟨(-462053075795 : ℚ) / 144115188075855872, (462053075795 : ℚ) / 144115188075855872⟩]}
def step67 : DoubletonEndpoint 2 := {HyperbolicHalf.step67 with
  input := state67
  output := state68}
theorem step67_valid : step67.Valid := by
  refine ⟨HyperbolicHalf.step67_accepted.2.1.1,?_,
    HyperbolicHalf.step67_accepted.2.1.2.2.1,
    HyperbolicHalf.step67_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step67_accepted : step67.Accepted :=
  ⟨HyperbolicHalf.step67_accepted.1,step67_valid,HyperbolicHalf.step67_accepted.2.2⟩
def tangent67 : DoubletonTangent 2 where
  step := step67
  inputBox := ![⟨(6028999297634740671 : ℚ) / 1152921504606846976, (6487805945329600507 : ℚ) / 1152921504606846976⟩, ⟨(58403512294233121 : ℚ) / 144115188075855872, (252957371530125279 : ℚ) / 576460752303423488⟩, ⟨(-74949113070184007 : ℚ) / 1152921504606846976, (-31454880460841983 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1533726306524086601 : ℚ) / 288230376151711744, (6607162571071918849 : ℚ) / 1152921504606846976⟩, ⟨(462185251575110287 : ℚ) / 1152921504606846976, (505418883977044323 : ℚ) / 1152921504606846976⟩, ⟨(-76101547545397311 : ℚ) / 1152921504606846976, (-28200483308491299 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer67
  offsetRadius := (1524426533438041 : ℚ) / 576460752303423488
  inputRadius := (9902719258938533371 : ℚ) / 1152921504606846976
theorem tangent67_valid : tangent67.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer67_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube67 : JetChecker.Box := ![⟨(-566107257543609487481911 : ℚ) / 1208925819614629174706176, (-445008207411089417045283 : ℚ) / 1208925819614629174706176⟩, ⟨(742504769263873182091527 : ℚ) / 302231454903657293676544, (3072353089028041058783401 : ℚ) / 1208925819614629174706176⟩, ⟨(4558531454642279028459631 : ℚ) / 1208925819614629174706176, (1171464441566147076173323 : ℚ) / 302231454903657293676544⟩]
def sin67 : Fin 3 → ScaledInterval := ![⟨-8488222793073582442, -6475613689378616878⟩, ⟨10095941120628775080, 11991566017866541797⟩, ⟨-12815471851612988393, -10402182627638682619⟩]
def cos67 : Fin 3 → ScaledInterval := ![⟨16438088969282702124, 17233879533376164407⟩, ⟨-15292000907532541573, -14217907444755595543⟩, ⟨-15018123409899257526, -13587799545779378682⟩]
def winding67 : Fin 3 → ℤ := ![0, 0, 0]
def reflect67 : Fin 3 → Bool := ![false, true, true]
def field67 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin67 i).toRational 18446744073709551616)
  (fun i => (cos67 i).toRational 18446744073709551616)
theorem sin67_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube67 i) (winding67 i) (reflect67 i)).Included
      ((sin67 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube67 i) (winding67 i)
    (reflect67 i) (sin67 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos67_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube67 i) (winding67 i) (reflect67 i)).Included
      ((cos67 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube67 i) (winding67 i)
    (reflect67 i) (cos67 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed67 {ξ : Fin 2 → ℝ} {x : Space} (hx : state67.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step67.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step67 step67_accepted
    tangent67_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube67 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin67_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding67 i) (reflect67 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos67_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding67 i) (reflect67 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field67 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field67).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state69 : Doubleton 2 := {HyperbolicHalf.state69 with
  parameters := wideParameters
  remainderBox := ![⟨(-18877684044681 : ℚ) / 576460752303423488, (18877684044681 : ℚ) / 576460752303423488⟩, ⟨(-950491589145 : ℚ) / 288230376151711744, (950491589145 : ℚ) / 288230376151711744⟩, ⟨(-4012532742603 : ℚ) / 1152921504606846976, (4012532742603 : ℚ) / 1152921504606846976⟩]}
def step68 : DoubletonEndpoint 2 := {HyperbolicHalf.step68 with
  input := state68
  output := state69}
theorem step68_valid : step68.Valid := by
  refine ⟨HyperbolicHalf.step68_accepted.2.1.1,?_,
    HyperbolicHalf.step68_accepted.2.1.2.2.1,
    HyperbolicHalf.step68_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step68_accepted : step68.Accepted :=
  ⟨HyperbolicHalf.step68_accepted.1,step68_valid,HyperbolicHalf.step68_accepted.2.2⟩
def tangent68 : DoubletonTangent 2 where
  step := step68
  inputBox := ![⟨(1533726306524086601 : ℚ) / 288230376151711744, (6607162571071918849 : ℚ) / 1152921504606846976⟩, ⟨(462185251575110287 : ℚ) / 1152921504606846976, (505418883977044323 : ℚ) / 1152921504606846976⟩, ⟨(-76101547545397311 : ℚ) / 1152921504606846976, (-28200483308491299 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1550164372832615123 : ℚ) / 288230376151711744, (6683467521268823981 : ℚ) / 1152921504606846976⟩, ⟨(117036697050564655 : ℚ) / 288230376151711744, (32336738948370197 : ℚ) / 72057594037927936⟩, ⟨(-76913372080318919 : ℚ) / 1152921504606846976, (-24900159780622545 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer68
  offsetRadius := (193869636224255 : ℚ) / 72057594037927936
  inputRadius := (5039752195312177339 : ℚ) / 576460752303423488
theorem tangent68_valid : tangent68.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer68_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube68 : JetChecker.Box := ![⟨(-42257779333070644794233 : ℚ) / 75557863725914323419136, (-552957590749185327584177 : ℚ) / 1208925819614629174706176⟩, ⟨(2879278840395039228442009 : ℚ) / 1208925819614629174706176, (1491579757926830439316487 : ℚ) / 604462909807314587353088⟩, ⟨(4672697068468027570875503 : ℚ) / 1208925819614629174706176, (4801596592081299925631075 : ℚ) / 1208925819614629174706176⟩]
def sin68 : Fin 3 → ScaledInterval := ![⟨-10031035530762195688, -7902642635644665966⟩, ⟨11104469849704081579, 13115310050882265382⟩, ⟨-14209948588300909061, -11617866580175971085⟩]
def cos68 : Fin 3 → ScaledInterval := ![⟨15594616397505048009, 16592083491337662274⟩, ⟨-14510977546109963389, -13274283906973615377⟩, ⟨-13979331810373847175, -12292108831447923979⟩]
def winding68 : Fin 3 → ℤ := ![0, 0, 0]
def reflect68 : Fin 3 → Bool := ![false, true, true]
def field68 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin68 i).toRational 18446744073709551616)
  (fun i => (cos68 i).toRational 18446744073709551616)
theorem sin68_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube68 i) (winding68 i) (reflect68 i)).Included
      ((sin68 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube68 i) (winding68 i)
    (reflect68 i) (sin68 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos68_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube68 i) (winding68 i) (reflect68 i)).Included
      ((cos68 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube68 i) (winding68 i)
    (reflect68 i) (cos68 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed68 {ξ : Fin 2 → ℝ} {x : Space} (hx : state68.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step68.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step68 step68_accepted
    tangent68_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube68 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin68_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding68 i) (reflect68 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos68_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding68 i) (reflect68 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field68 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field68).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
