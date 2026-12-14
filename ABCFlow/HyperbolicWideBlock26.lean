/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock25
import ABCFlow.HyperbolicHalf.Step104
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state102 : Doubleton 2 := {HyperbolicHalf.state102 with
  parameters := wideParameters
  remainderBox := ![⟨(-7826026796151 : ℚ) / 144115188075855872, (7826026796151 : ℚ) / 144115188075855872⟩, ⟨(-36956463004929 : ℚ) / 1152921504606846976, (36956463004929 : ℚ) / 1152921504606846976⟩, ⟨(-4511476571499 : ℚ) / 288230376151711744, (4511476571499 : ℚ) / 288230376151711744⟩]}
def step101 : DoubletonEndpoint 2 := {HyperbolicHalf.step101 with
  input := state101
  output := state102}
theorem step101_valid : step101.Valid := by
  refine ⟨HyperbolicHalf.step101_accepted.2.1.1,?_,
    HyperbolicHalf.step101_accepted.2.1.2.2.1,
    HyperbolicHalf.step101_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step101_accepted : step101.Accepted :=
  ⟨HyperbolicHalf.step101_accepted.1,step101_valid,HyperbolicHalf.step101_accepted.2.2⟩
def tangent101 : DoubletonTangent 2 where
  step := step101
  inputBox := ![⟨(1582537609255749543 : ℚ) / 576460752303423488, (3946623607319051583 : ℚ) / 1152921504606846976⟩, ⟨(779670428854505629 : ℚ) / 1152921504606846976, (1242352500393603083 : ℚ) / 1152921504606846976⟩, ⟨(-116979534878468587 : ℚ) / 576460752303423488, (4409816804412805 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3161434541109809049 : ℚ) / 1152921504606846976, (3973524641985961723 : ℚ) / 1152921504606846976⟩, ⟨(773970655155367417 : ℚ) / 1152921504606846976, (1255512423175247965 : ℚ) / 1152921504606846976⟩, ⟨(-13645913327006657 : ℚ) / 72057594037927936, (8495347379343841 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer101
  offsetRadius := (1408953364925051 : ℚ) / 1152921504606846976
  inputRadius := (4872979760612388741 : ℚ) / 1152921504606846976
theorem tangent101_valid : tangent101.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer101_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube101 : JetChecker.Box := ![⟨(-334004011968898116114605 : ℚ) / 151115727451828646838272, (-2649106072733954455185703 : ℚ) / 1208925819614629174706176⟩, ⟨(1532991675025661726689639 : ℚ) / 1208925819614629174706176, (1543217582265132372407097 : ℚ) / 1208925819614629174706176⟩, ⟨(6942495111469125690775397 : ℚ) / 1208925819614629174706176, (6976865803266601466393587 : ℚ) / 1208925819614629174706176⟩]
def sin101 : Fin 3 → ScaledInterval := ![⟨-15163287847056974306, -14646872218886510387⟩, ⟨17480661597039692620, 17780967893696575005⟩, ⟨-9564514691481668943, -8965720297597488879⟩]
def cos101 : Fin 3 → ScaledInterval := ![⟨-11056876515063535423, -10677001459618898274⟩, ⟨5296709025028190559, 5553295886387095467⟩, ⟨15804551837106897154, 16093486100520778430⟩]
def winding101 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect101 : Fin 3 → Bool := ![true, false, false]
def field101 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin101 i).toRational 18446744073709551616)
  (fun i => (cos101 i).toRational 18446744073709551616)
theorem sin101_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube101 i) (winding101 i) (reflect101 i)).Included
      ((sin101 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube101 i) (winding101 i)
    (reflect101 i) (sin101 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos101_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube101 i) (winding101 i) (reflect101 i)).Included
      ((cos101 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube101 i) (winding101 i)
    (reflect101 i) (cos101 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed101 {ξ : Fin 2 → ℝ} {x : Space} (hx : state101.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step101.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step101 step101_accepted
    tangent101_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube101 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin101_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding101 i) (reflect101 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos101_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding101 i) (reflect101 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field101 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field101).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state103 : Doubleton 2 := {HyperbolicHalf.state103 with
  parameters := wideParameters
  remainderBox := ![⟨(-64635027935057 : ℚ) / 1152921504606846976, (64635027935057 : ℚ) / 1152921504606846976⟩, ⟨(-9590105804843 : ℚ) / 288230376151711744, (9590105804843 : ℚ) / 288230376151711744⟩, ⟨(-4177491228717 : ℚ) / 288230376151711744, (4177491228717 : ℚ) / 288230376151711744⟩]}
def step102 : DoubletonEndpoint 2 := {HyperbolicHalf.step102 with
  input := state102
  output := state103}
theorem step102_valid : step102.Valid := by
  refine ⟨HyperbolicHalf.step102_accepted.2.1.1,?_,
    HyperbolicHalf.step102_accepted.2.1.2.2.1,
    HyperbolicHalf.step102_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step102_accepted : step102.Accepted :=
  ⟨HyperbolicHalf.step102_accepted.1,step102_valid,HyperbolicHalf.step102_accepted.2.2⟩
def tangent102 : DoubletonTangent 2 where
  step := step102
  inputBox := ![⟨(3161434541109809049 : ℚ) / 1152921504606846976, (3973524641985961723 : ℚ) / 1152921504606846976⟩, ⟨(773970655155367417 : ℚ) / 1152921504606846976, (1255512423175247965 : ℚ) / 1152921504606846976⟩, ⟨(-13645913327006657 : ℚ) / 72057594037927936, (8495347379343841 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3160033128862674341 : ℚ) / 1152921504606846976, (1999308786881271105 : ℚ) / 576460752303423488⟩, ⟨(193337703813830103 : ℚ) / 288230376151711744, (318317983606133407 : ℚ) / 288230376151711744⟩, ⟨(-201721152199536669 : ℚ) / 1152921504606846976, (4064130675676243 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer102
  offsetRadius := (718871607623001 : ℚ) / 576460752303423488
  inputRadius := (311877047583715263 : ℚ) / 72057594037927936
theorem tangent102_valid : tangent102.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer102_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube102 : JetChecker.Box := ![⟨(-1343285905306323398464423 : ℚ) / 604462909807314587353088, (-1332409989592521463078275 : ℚ) / 604462909807314587353088⟩, ⟨(768608450115423441062823 : ℚ) / 604462909807314587353088, (387241188514810526688825 : ℚ) / 302231454903657293676544⟩, ⟨(3485089515076319809159983 : ℚ) / 604462909807314587353088, (7003905677986152845017601 : ℚ) / 1208925819614629174706176⟩]
def sin102 : Fin 3 → ScaledInterval := ![⟨-15010756509379429697, -14525262173150780101⟩, ⟨17479879238633346649, 17826099915023254571⟩, ⟨-9192484062692680005, -8611177730882512446⟩]
def cos102 : Fin 3 → ScaledInterval := ![⟨-11229792371619946124, -10875476435721460977⟩, ⟨5204122620458808772, 5500323675319208326⟩, ⟨16019530028073498370, 16289822639888422213⟩]
def winding102 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect102 : Fin 3 → Bool := ![true, false, false]
def field102 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin102 i).toRational 18446744073709551616)
  (fun i => (cos102 i).toRational 18446744073709551616)
theorem sin102_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube102 i) (winding102 i) (reflect102 i)).Included
      ((sin102 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube102 i) (winding102 i)
    (reflect102 i) (sin102 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos102_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube102 i) (winding102 i) (reflect102 i)).Included
      ((cos102 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube102 i) (winding102 i)
    (reflect102 i) (cos102 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed102 {ξ : Fin 2 → ℝ} {x : Space} (hx : state102.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step102.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step102 step102_accepted
    tangent102_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube102 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin102_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding102 i) (reflect102 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos102_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding102 i) (reflect102 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field102 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field102).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state104 : Doubleton 2 := {HyperbolicHalf.state104 with
  parameters := wideParameters
  remainderBox := ![⟨(-4146778055913 : ℚ) / 72057594037927936, (4146778055913 : ℚ) / 72057594037927936⟩, ⟨(-39779668797545 : ℚ) / 1152921504606846976, (39779668797545 : ℚ) / 1152921504606846976⟩, ⟨(-15361673371457 : ℚ) / 1152921504606846976, (15361673371457 : ℚ) / 1152921504606846976⟩]}
def step103 : DoubletonEndpoint 2 := {HyperbolicHalf.step103 with
  input := state103
  output := state104}
theorem step103_valid : step103.Valid := by
  refine ⟨HyperbolicHalf.step103_accepted.2.1.1,?_,
    HyperbolicHalf.step103_accepted.2.1.2.2.1,
    HyperbolicHalf.step103_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step103_accepted : step103.Accepted :=
  ⟨HyperbolicHalf.step103_accepted.1,step103_valid,HyperbolicHalf.step103_accepted.2.2⟩
def tangent103 : DoubletonTangent 2 where
  step := step103
  inputBox := ![⟨(3160033128862674341 : ℚ) / 1152921504606846976, (1999308786881271105 : ℚ) / 576460752303423488⟩, ⟨(193337703813830103 : ℚ) / 288230376151711744, (318317983606133407 : ℚ) / 288230376151711744⟩, ⟨(-201721152199536669 : ℚ) / 1152921504606846976, (4064130675676243 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3160935613197509725 : ℚ) / 1152921504606846976, (4021933698805571775 : ℚ) / 1152921504606846976⟩, ⟨(389111173321172583 : ℚ) / 576460752303423488, (1296728261960836797 : ℚ) / 1152921504606846976⟩, ⟨(-92489253146179083 : ℚ) / 576460752303423488, (7745496938530979 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer103
  offsetRadius := (1467598464233857 : ℚ) / 1152921504606846976
  inputRadius := (2553920743384317459 : ℚ) / 576460752303423488
theorem tangent103_valid : tangent103.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer103_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube103 : JetChecker.Box := ![⟨(-2700026048691817763046741 : ℚ) / 1208925819614629174706176, (-2679338372572913460052255 : ℚ) / 1208925819614629174706176⟩, ⟨(771421590061092815537673 : ℚ) / 604462909807314587353088, (1556031760449868894352193 : ℚ) / 1208925819614629174706176⟩, ⟨(3498593610781232717039625 : ℚ) / 604462909807314587353088, (7030370253363741545703999 : ℚ) / 1208925819614629174706176⟩]
def sin103 : Fin 3 → ScaledInterval := ![⟨-14868147349073606786, -14410273028153851726⟩, ⟨17485574187004836298, 17876005942147421677⟩, ⟨-8825532861199501149, -8259338778142525402⟩]
def cos103 : Fin 3 → ScaledInterval := ![⟨-11388619412740502836, -11056957511992700964⟩, ⟨5092172724550463645, 5426744548955760644⟩, ⟨16220956449615907185, 16474307303084736577⟩]
def winding103 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect103 : Fin 3 → Bool := ![true, false, false]
def field103 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin103 i).toRational 18446744073709551616)
  (fun i => (cos103 i).toRational 18446744073709551616)
theorem sin103_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube103 i) (winding103 i) (reflect103 i)).Included
      ((sin103 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube103 i) (winding103 i)
    (reflect103 i) (sin103 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos103_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube103 i) (winding103 i) (reflect103 i)).Included
      ((cos103 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube103 i) (winding103 i)
    (reflect103 i) (cos103 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed103 {ξ : Fin 2 → ℝ} {x : Space} (hx : state103.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step103.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step103 step103_accepted
    tangent103_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube103 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin103_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding103 i) (reflect103 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos103_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding103 i) (reflect103 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field103 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field103).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state105 : Doubleton 2 := {HyperbolicHalf.state105 with
  parameters := wideParameters
  remainderBox := ![⟨(-67760787354937 : ℚ) / 1152921504606846976, (67760787354937 : ℚ) / 1152921504606846976⟩, ⟨(-41271097045855 : ℚ) / 1152921504606846976, (41271097045855 : ℚ) / 1152921504606846976⟩, ⟨(-3513669044295 : ℚ) / 288230376151711744, (3513669044295 : ℚ) / 288230376151711744⟩]}
def step104 : DoubletonEndpoint 2 := {HyperbolicHalf.step104 with
  input := state104
  output := state105}
theorem step104_valid : step104.Valid := by
  refine ⟨HyperbolicHalf.step104_accepted.2.1.1,?_,
    HyperbolicHalf.step104_accepted.2.1.2.2.1,
    HyperbolicHalf.step104_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step104_accepted : step104.Accepted :=
  ⟨HyperbolicHalf.step104_accepted.1,step104_valid,HyperbolicHalf.step104_accepted.2.2⟩
def tangent104 : DoubletonTangent 2 where
  step := step104
  inputBox := ![⟨(3160935613197509725 : ℚ) / 1152921504606846976, (4021933698805571775 : ℚ) / 1152921504606846976⟩, ⟨(389111173321172583 : ℚ) / 576460752303423488, (1296728261960836797 : ℚ) / 1152921504606846976⟩, ⟨(-92489253146179083 : ℚ) / 576460752303423488, (7745496938530979 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3164060904816822395 : ℚ) / 1152921504606846976, (2021775464471020107 : ℚ) / 576460752303423488⟩, ⟨(788851138705904155 : ℚ) / 1152921504606846976, (1326888227715721109 : ℚ) / 1152921504606846976⟩, ⟨(-168760560962908375 : ℚ) / 1152921504606846976, (7369004626634153 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer104
  offsetRadius := (749114679126415 : ℚ) / 576460752303423488
  inputRadius := (2612806498420362691 : ℚ) / 576460752303423488
theorem tangent104_valid : tangent104.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer104_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube104 : JetChecker.Box := ![⟨(-1356242217044541909852775 : ℚ) / 604462909807314587353088, (-84148746726170933648713 : ℚ) / 37778931862957161709568⟩, ⟨(774892629431197747944321 : ℚ) / 604462909807314587353088, (391084471727039618841629 : ℚ) / 302231454903657293676544⟩, ⟨(7023607217933383293275677 : ℚ) / 1208925819614629174706176, (3528168268210503908207743 : ℚ) / 604462909807314587353088⟩]
def sin104 : Fin 3 → ScaledInterval := ![⟨-14734895707423321635, -14301698489118787608⟩, ⟨17496974756500196015, 17930124730553335631⟩, ⟨-8462868474276585907, -7909699964821542899⟩]
def cos104 : Fin 3 → ScaledInterval := ![⟨-11534656839484827878, -11223090910809928773⟩, ⟨4961884010054487255, 5333784087580157337⟩, ⟨16409984771992483368, 16647829364892972400⟩]
def winding104 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect104 : Fin 3 → Bool := ![true, false, false]
def field104 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin104 i).toRational 18446744073709551616)
  (fun i => (cos104 i).toRational 18446744073709551616)
theorem sin104_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube104 i) (winding104 i) (reflect104 i)).Included
      ((sin104 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube104 i) (winding104 i)
    (reflect104 i) (sin104 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos104_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube104 i) (winding104 i) (reflect104 i)).Included
      ((cos104 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube104 i) (winding104 i)
    (reflect104 i) (cos104 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed104 {ξ : Fin 2 → ℝ} {x : Space} (hx : state104.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step104.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step104 step104_accepted
    tangent104_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube104 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin104_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding104 i) (reflect104 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos104_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding104 i) (reflect104 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field104 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field104).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
