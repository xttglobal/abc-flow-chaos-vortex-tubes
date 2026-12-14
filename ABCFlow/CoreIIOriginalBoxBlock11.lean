/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock10
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state111 : Doubleton 2 := { KAMCoreIIC0.Family.state111 with
  parameters := parameters
  remainderBox := ![⟨(-828380765 : ℚ) / 576460752303423488, (207095189 : ℚ) / 144115188075855872⟩, ⟨(-811325467 : ℚ) / 576460752303423488, (1622650913 : ℚ) / 1152921504606846976⟩, ⟨(-169811791 : ℚ) / 144115188075855872, (1358494349 : ℚ) / 1152921504606846976⟩] }
def step110 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step110 with
  input := state110
  output := state111 }
theorem step110_valid : step110.Valid := by
  refine ⟨KAMCoreIIC0.Family.step110_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step110_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step110_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step110_accepted : step110.Accepted :=
  ⟨KAMCoreIIC0.Family.step110_accepted.1,step110_valid,KAMCoreIIC0.Family.step110_accepted.2.2⟩
theorem transfer110_valid : DoubletonTangentSemantic.CenterBounds step110
    KAMCoreIIPrecise.transfer110 := KAMCoreIIPrecise.transfer110_valid

def tangent110_0 : DoubletonTangent 2 where
  step := step110
  inputBox := ![⟨(4392820814691606581 : ℚ) / 576460752303423488, (549402425831785545 : ℚ) / 72057594037927936⟩, ⟨(-322334944666357299 : ℚ) / 1152921504606846976, (-316513956966215091 : ℚ) / 1152921504606846976⟩, ⟨(-2972237699270085 : ℚ) / 1152921504606846976, (2972237699270351 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(8651941808504305297 : ℚ) / 1152921504606846976, (8656815494662773891 : ℚ) / 1152921504606846976⟩, ⟨(-42356743638506675 : ℚ) / 144115188075855872, (-332147822823903801 : ℚ) / 1152921504606846976⟩, ⟨(-2850343488127671 : ℚ) / 1152921504606846976, (1425171744063967 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer110
  offsetRadius := (2540446771729 : ℚ) / 576460752303423488
  inputRadius := (12357664551597221161 : ℚ) / 1152921504606846976
theorem tangent110_0_valid : DoubletonTangentSemantic.ResidualValid tangent110_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent110_1 : DoubletonTangent 2 where
  step := step110
  inputBox := ![⟨(2714871860150314669 : ℚ) / 1152921504606846976, (678992964297929747 : ℚ) / 288230376151711744⟩, ⟨(202848940400454353 : ℚ) / 1152921504606846976, (6373911105940687 : ℚ) / 36028797018963968⟩, ⟨(304137306376531521 : ℚ) / 1152921504606846976, (305265165786100489 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2679570890962299659 : ℚ) / 1152921504606846976, (2680684018895071679 : ℚ) / 1152921504606846976⟩, ⟨(183140495309487243 : ℚ) / 1152921504606846976, (92213202258163483 : ℚ) / 576460752303423488⟩, ⟨(291128951131870827 : ℚ) / 1152921504606846976, (292211817253501383 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer110
  offsetRadius := (2540446771729 : ℚ) / 576460752303423488
  inputRadius := (3838592163177073543 : ℚ) / 1152921504606846976
theorem tangent110_1_valid : DoubletonTangentSemantic.ResidualValid tangent110_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state112 : Doubleton 2 := { KAMCoreIIC0.Family.state112 with
  parameters := parameters
  remainderBox := ![⟨(-1735604493 : ℚ) / 1152921504606846976, (1735604473 : ℚ) / 1152921504606846976⟩, ⟨(-919708777 : ℚ) / 576460752303423488, (919708765 : ℚ) / 576460752303423488⟩, ⟨(-642617085 : ℚ) / 576460752303423488, (1285234189 : ℚ) / 1152921504606846976⟩] }
def step111 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step111 with
  input := state111
  output := state112 }
theorem step111_valid : step111.Valid := by
  refine ⟨KAMCoreIIC0.Family.step111_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step111_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step111_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step111_accepted : step111.Accepted :=
  ⟨KAMCoreIIC0.Family.step111_accepted.1,step111_valid,KAMCoreIIC0.Family.step111_accepted.2.2⟩
theorem transfer111_valid : DoubletonTangentSemantic.CenterBounds step111
    KAMCoreIIPrecise.transfer111 := KAMCoreIIPrecise.transfer111_valid

def tangent111_0 : DoubletonTangent 2 where
  step := step111
  inputBox := ![⟨(8651941808504305297 : ℚ) / 1152921504606846976, (8656815494662773891 : ℚ) / 1152921504606846976⟩, ⟨(-42356743638506675 : ℚ) / 144115188075855872, (-332147822823903801 : ℚ) / 1152921504606846976⟩, ⟨(-2850343488127671 : ℚ) / 1152921504606846976, (1425171744063967 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(8810677230230856053 : ℚ) / 1152921504606846976, (4407917457177790291 : ℚ) / 576460752303423488⟩, ⟨(-357633588161019309 : ℚ) / 1152921504606846976, (-350028182001537569 : ℚ) / 1152921504606846976⟩, ⟨(-1347037505691415 : ℚ) / 576460752303423488, (2694075011383071 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer111
  offsetRadius := (19781629539 : ℚ) / 4503599627370496
  inputRadius := (384701581662338781 : ℚ) / 36028797018963968
theorem tangent111_0_valid : DoubletonTangentSemantic.ResidualValid tangent111_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent111_1 : DoubletonTangent 2 where
  step := step111
  inputBox := ![⟨(2679570890962299659 : ℚ) / 1152921504606846976, (2680684018895071679 : ℚ) / 1152921504606846976⟩, ⟨(183140495309487243 : ℚ) / 1152921504606846976, (92213202258163483 : ℚ) / 576460752303423488⟩, ⟨(291128951131870827 : ℚ) / 1152921504606846976, (292211817253501383 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1367161157395522013 : ℚ) / 576460752303423488, (2735494399886337963 : ℚ) / 1152921504606846976⟩, ⟨(83167916731136323 : ℚ) / 576460752303423488, (167794419746057271 : ℚ) / 1152921504606846976⟩, ⟨(34326815765324271 : ℚ) / 144115188075855872, (137819666584952493 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer111
  offsetRadius := (19781629539 : ℚ) / 4503599627370496
  inputRadius := (3829270910220513805 : ℚ) / 1152921504606846976
theorem tangent111_1_valid : DoubletonTangentSemantic.ResidualValid tangent111_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state113 : Doubleton 2 := { KAMCoreIIC0.Family.state113 with
  parameters := parameters
  remainderBox := ![⟨(-1827753991 : ℚ) / 1152921504606846976, (913876985 : ℚ) / 576460752303423488⟩, ⟨(-1029470605 : ℚ) / 576460752303423488, (2058941183 : ℚ) / 1152921504606846976⟩, ⟨(-601304979 : ℚ) / 576460752303423488, (1202609977 : ℚ) / 1152921504606846976⟩] }
def step112 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step112 with
  input := state112
  output := state113 }
theorem step112_valid : step112.Valid := by
  refine ⟨KAMCoreIIC0.Family.step112_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step112_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step112_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step112_accepted : step112.Accepted :=
  ⟨KAMCoreIIC0.Family.step112_accepted.1,step112_valid,KAMCoreIIC0.Family.step112_accepted.2.2⟩
theorem transfer112_valid : DoubletonTangentSemantic.CenterBounds step112
    KAMCoreIIPrecise.transfer112 := KAMCoreIIPrecise.transfer112_valid

def tangent112_0 : DoubletonTangent 2 where
  step := step112
  inputBox := ![⟨(8810677230230856053 : ℚ) / 1152921504606846976, (4407917457177790291 : ℚ) / 576460752303423488⟩, ⟨(-357633588161019309 : ℚ) / 1152921504606846976, (-350028182001537569 : ℚ) / 1152921504606846976⟩, ⟨(-1347037505691415 : ℚ) / 576460752303423488, (2694075011383071 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(8963120853588048951 : ℚ) / 1152921504606846976, (4484309355802729827 : ℚ) / 576460752303423488⟩, ⟨(-378986911613630295 : ℚ) / 1152921504606846976, (-185236079060324569 : ℚ) / 576460752303423488⟩, ⟨(-1259107500808807 : ℚ) / 576460752303423488, (78694218800557 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer112
  offsetRadius := (2522505793649 : ℚ) / 576460752303423488
  inputRadius := (6129241842985078647 : ℚ) / 576460752303423488
theorem tangent112_0_valid : DoubletonTangentSemantic.ResidualValid tangent112_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent112_1 : DoubletonTangent 2 where
  step := step112
  inputBox := ![⟨(1367161157395522013 : ℚ) / 576460752303423488, (2735494399886337963 : ℚ) / 1152921504606846976⟩, ⟨(83167916731136323 : ℚ) / 576460752303423488, (167794419746057271 : ℚ) / 1152921504606846976⟩, ⟨(34326815765324271 : ℚ) / 144115188075855872, (137819666584952493 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2787211557243647585 : ℚ) / 1152921504606846976, (2788453308640913177 : ℚ) / 1152921504606846976⟩, ⟨(76566324975592319 : ℚ) / 576460752303423488, (154766120068811663 : ℚ) / 1152921504606846976⟩, ⟨(256126469704145487 : ℚ) / 1152921504606846976, (128542857173357755 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer112
  offsetRadius := (2522505793649 : ℚ) / 576460752303423488
  inputRadius := (3818065511639042383 : ℚ) / 1152921504606846976
theorem tangent112_1_valid : DoubletonTangentSemantic.ResidualValid tangent112_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state114 : Doubleton 2 := { KAMCoreIIC0.Family.state114 with
  parameters := parameters
  remainderBox := ![⟨(-484236719 : ℚ) / 288230376151711744, (968473427 : ℚ) / 576460752303423488⟩, ⟨(-285267951 : ℚ) / 144115188075855872, (2282143577 : ℚ) / 1152921504606846976⟩, ⟨(-279168575 : ℚ) / 288230376151711744, (558337159 : ℚ) / 576460752303423488⟩] }
def step113 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step113 with
  input := state113
  output := state114 }
theorem step113_valid : step113.Valid := by
  refine ⟨KAMCoreIIC0.Family.step113_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step113_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step113_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step113_accepted : step113.Accepted :=
  ⟨KAMCoreIIC0.Family.step113_accepted.1,step113_valid,KAMCoreIIC0.Family.step113_accepted.2.2⟩
theorem transfer113_valid : DoubletonTangentSemantic.CenterBounds step113
    KAMCoreIIPrecise.transfer113 := KAMCoreIIPrecise.transfer113_valid

def tangent113_0 : DoubletonTangent 2 where
  step := step113
  inputBox := ![⟨(8963120853588048951 : ℚ) / 1152921504606846976, (4484309355802729827 : ℚ) / 576460752303423488⟩, ⟨(-378986911613630295 : ℚ) / 1152921504606846976, (-185236079060324569 : ℚ) / 576460752303423488⟩, ⟨(-1259107500808807 : ℚ) / 576460752303423488, (78694218800557 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(569413717269303197 : ℚ) / 72057594037927936, (4558264211506338477 : ℚ) / 576460752303423488⟩, ⟨(-201598980018178909 : ℚ) / 576460752303423488, (-393760019063263607 : ℚ) / 1152921504606846976⟩, ⟨(-2335612665303909 : ℚ) / 1152921504606846976, (72987895790753 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer113
  offsetRadius := (5023836055291 : ℚ) / 1152921504606846976
  inputRadius := (6100903169927593215 : ℚ) / 576460752303423488
theorem tangent113_0_valid : DoubletonTangentSemantic.ResidualValid tangent113_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent113_1 : DoubletonTangent 2 where
  step := step113
  inputBox := ![⟨(2787211557243647585 : ℚ) / 1152921504606846976, (2788453308640913177 : ℚ) / 1152921504606846976⟩, ⟨(76566324975592319 : ℚ) / 576460752303423488, (154766120068811663 : ℚ) / 1152921504606846976⟩, ⟨(256126469704145487 : ℚ) / 1152921504606846976, (128542857173357755 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(709771556665561959 : ℚ) / 288230376151711744, (2840411237569022483 : ℚ) / 1152921504606846976⟩, ⟨(2246452200473609 : ℚ) / 18014398509481984, (36396052691238831 : ℚ) / 288230376151711744⟩, ⟨(236990715341384493 : ℚ) / 1152921504606846976, (237881743609695159 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer113
  offsetRadius := (5023836055291 : ℚ) / 1152921504606846976
  inputRadius := (3805521557382811045 : ℚ) / 1152921504606846976
theorem tangent113_1_valid : DoubletonTangentSemantic.ResidualValid tangent113_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state115 : Doubleton 2 := { KAMCoreIIC0.Family.state115 with
  parameters := parameters
  remainderBox := ![⟨(-1033737651 : ℚ) / 576460752303423488, (2067475277 : ℚ) / 1152921504606846976⟩, ⟨(-1255589051 : ℚ) / 576460752303423488, (2511178067 : ℚ) / 1152921504606846976⟩, ⟨(-8063147 : ℚ) / 9007199254740992, (1032082833 : ℚ) / 1152921504606846976⟩] }
def step114 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step114 with
  input := state114
  output := state115 }
theorem step114_valid : step114.Valid := by
  refine ⟨KAMCoreIIC0.Family.step114_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step114_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step114_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step114_accepted : step114.Accepted :=
  ⟨KAMCoreIIC0.Family.step114_accepted.1,step114_valid,KAMCoreIIC0.Family.step114_accepted.2.2⟩
theorem transfer114_valid : DoubletonTangentSemantic.CenterBounds step114
    KAMCoreIIPrecise.transfer114 := KAMCoreIIPrecise.transfer114_valid

def tangent114_0 : DoubletonTangent 2 where
  step := step114
  inputBox := ![⟨(569413717269303197 : ℚ) / 72057594037927936, (4558264211506338477 : ℚ) / 576460752303423488⟩, ⟨(-201598980018178909 : ℚ) / 576460752303423488, (-393760019063263607 : ℚ) / 1152921504606846976⟩, ⟨(-2335612665303909 : ℚ) / 1152921504606846976, (72987895790753 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(9254466303433164841 : ℚ) / 1152921504606846976, (4630437224137770735 : ℚ) / 576460752303423488⟩, ⟨(-215253426288678543 : ℚ) / 576460752303423488, (-420123195495703471 : ℚ) / 1152921504606846976⟩, ⟨(-538976000212755 : ℚ) / 288230376151711744, (269488000106399 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer114
  offsetRadius := (5000946405713 : ℚ) / 1152921504606846976
  inputRadius := (12140897310382435945 : ℚ) / 1152921504606846976
theorem tangent114_0_valid : DoubletonTangentSemantic.ResidualValid tangent114_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent114_1 : DoubletonTangent 2 where
  step := step114
  inputBox := ![⟨(709771556665561959 : ℚ) / 288230376151711744, (2840411237569022483 : ℚ) / 1152921504606846976⟩, ⟨(2246452200473609 : ℚ) / 18014398509481984, (36396052691238831 : ℚ) / 288230376151711744⟩, ⟨(236990715341384493 : ℚ) / 1152921504606846976, (237881743609695159 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(361352430580765603 : ℚ) / 144115188075855872, (2892244669322848211 : ℚ) / 1152921504606846976⟩, ⟨(138174316700819929 : ℚ) / 1152921504606846976, (70083972553722191 : ℚ) / 576460752303423488⟩, ⟨(6818656096615073 : ℚ) / 36028797018963968, (219020800896982759 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer114
  offsetRadius := (5000946405713 : ℚ) / 1152921504606846976
  inputRadius := (3792318327498278205 : ℚ) / 1152921504606846976
theorem tangent114_1_valid : DoubletonTangentSemantic.ResidualValid tangent114_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state116 : Doubleton 2 := { KAMCoreIIC0.Family.state116 with
  parameters := parameters
  remainderBox := ![⟨(-2224314879 : ℚ) / 1152921504606846976, (2224314851 : ℚ) / 1152921504606846976⟩, ⟨(-1374236675 : ℚ) / 576460752303423488, (2748473311 : ℚ) / 1152921504606846976⟩, ⟨(-475915507 : ℚ) / 576460752303423488, (475915515 : ℚ) / 576460752303423488⟩] }
def step115 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step115 with
  input := state115
  output := state116 }
theorem step115_valid : step115.Valid := by
  refine ⟨KAMCoreIIC0.Family.step115_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step115_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step115_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step115_accepted : step115.Accepted :=
  ⟨KAMCoreIIC0.Family.step115_accepted.1,step115_valid,KAMCoreIIC0.Family.step115_accepted.2.2⟩
theorem transfer115_valid : DoubletonTangentSemantic.CenterBounds step115
    KAMCoreIIPrecise.transfer115 := KAMCoreIIPrecise.transfer115_valid

def tangent115_0 : DoubletonTangent 2 where
  step := step115
  inputBox := ![⟨(9254466303433164841 : ℚ) / 1152921504606846976, (4630437224137770735 : ℚ) / 576460752303423488⟩, ⟨(-215253426288678543 : ℚ) / 576460752303423488, (-420123195495703471 : ℚ) / 1152921504606846976⟩, ⟨(-538976000212755 : ℚ) / 288230376151711744, (269488000106399 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(4697942479739009025 : ℚ) / 576460752303423488, (1175362530987440913 : ℚ) / 144115188075855872⟩, ⟨(-461086442499808939 : ℚ) / 1152921504606846976, (-224862126263204323 : ℚ) / 576460752303423488⟩, ⟨(-248174449999285 : ℚ) / 144115188075855872, (1985395599994455 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer115
  offsetRadius := (2488449956129 : ℚ) / 576460752303423488
  inputRadius := (6038337159238471549 : ℚ) / 576460752303423488
theorem tangent115_0_valid : DoubletonTangentSemantic.ResidualValid tangent115_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent115_1 : DoubletonTangent 2 where
  step := step115
  inputBox := ![⟨(361352430580765603 : ℚ) / 144115188075855872, (2892244669322848211 : ℚ) / 1152921504606846976⟩, ⟨(138174316700819929 : ℚ) / 1152921504606846976, (70083972553722191 : ℚ) / 576460752303423488⟩, ⟨(6818656096615073 : ℚ) / 36028797018963968, (219020800896982759 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(735827740156422177 : ℚ) / 288230376151711744, (368107153365335027 : ℚ) / 144115188075855872⟩, ⟨(136066928203604769 : ℚ) / 1152921504606846976, (138249421618468651 : ℚ) / 1152921504606846976⟩, ⟨(200389185533090277 : ℚ) / 1152921504606846976, (201149159887667841 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer115
  offsetRadius := (2488449956129 : ℚ) / 576460752303423488
  inputRadius := (3779280544776301737 : ℚ) / 1152921504606846976
theorem tangent115_1_valid : DoubletonTangentSemantic.ResidualValid tangent115_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state117 : Doubleton 2 := { KAMCoreIIC0.Family.state117 with
  parameters := parameters
  remainderBox := ![⟨(-1206488717 : ℚ) / 576460752303423488, (2412977403 : ℚ) / 1152921504606846976⟩, ⟨(-374525327 : ℚ) / 144115188075855872, (1498101287 : ℚ) / 576460752303423488⟩, ⟨(-877588455 : ℚ) / 1152921504606846976, (438794235 : ℚ) / 576460752303423488⟩] }
def step116 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step116 with
  input := state116
  output := state117 }
theorem step116_valid : step116.Valid := by
  refine ⟨KAMCoreIIC0.Family.step116_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step116_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step116_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step116_accepted : step116.Accepted :=
  ⟨KAMCoreIIC0.Family.step116_accepted.1,step116_valid,KAMCoreIIC0.Family.step116_accepted.2.2⟩
theorem transfer116_valid : DoubletonTangentSemantic.CenterBounds step116
    KAMCoreIIPrecise.transfer116 := KAMCoreIIPrecise.transfer116_valid

def tangent116_0 : DoubletonTangent 2 where
  step := step116
  inputBox := ![⟨(4697942479739009025 : ℚ) / 576460752303423488, (1175362530987440913 : ℚ) / 144115188075855872⟩, ⟨(-461086442499808939 : ℚ) / 1152921504606846976, (-224862126263204323 : ℚ) / 576460752303423488⟩, ⟨(-248174449999285 : ℚ) / 144115188075855872, (1985395599994455 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1192001775780996879 : ℚ) / 144115188075855872, (9543767085013536537 : ℚ) / 1152921504606846976⟩, ⟨(-247504786732036845 : ℚ) / 576460752303423488, (-241313557760876547 : ℚ) / 576460752303423488⟩, ⟨(-1827606620443263 : ℚ) / 1152921504606846976, (1827606620443415 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer116
  offsetRadius := (1238110454981 : ℚ) / 288230376151711744
  inputRadius := (6005252096715085035 : ℚ) / 576460752303423488
theorem tangent116_0_valid : DoubletonTangentSemantic.ResidualValid tangent116_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent116_1 : DoubletonTangent 2 where
  step := step116
  inputBox := ![⟨(735827740156422177 : ℚ) / 288230376151711744, (368107153365335027 : ℚ) / 144115188075855872⟩, ⟨(136066928203604769 : ℚ) / 1152921504606846976, (138249421618468651 : ℚ) / 1152921504606846976⟩, ⟨(200389185533090277 : ℚ) / 1152921504606846976, (201149159887667841 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2997486072371490645 : ℚ) / 1152921504606846976, (749794649677774263 : ℚ) / 288230376151711744⟩, ⟨(68548214178148981 : ℚ) / 576460752303423488, (139475980884701369 : ℚ) / 1152921504606846976⟩, ⟨(183922954730825893 : ℚ) / 1152921504606846976, (184623835477535627 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer116
  offsetRadius := (1238110454981 : ℚ) / 288230376151711744
  inputRadius := (3767389929964884443 : ℚ) / 1152921504606846976
theorem tangent116_1_valid : DoubletonTangentSemantic.ResidualValid tangent116_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state118 : Doubleton 2 := { KAMCoreIIC0.Family.state118 with
  parameters := parameters
  remainderBox := ![⟨(-2639719547 : ℚ) / 1152921504606846976, (329964939 : ℚ) / 144115188075855872⟩, ⟨(-1627764007 : ℚ) / 576460752303423488, (101735249 : ℚ) / 36028797018963968⟩, ⟨(-405060043 : ℚ) / 576460752303423488, (405060049 : ℚ) / 576460752303423488⟩] }
def step117 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step117 with
  input := state117
  output := state118 }
theorem step117_valid : step117.Valid := by
  refine ⟨KAMCoreIIC0.Family.step117_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step117_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step117_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step117_accepted : step117.Accepted :=
  ⟨KAMCoreIIC0.Family.step117_accepted.1,step117_valid,KAMCoreIIC0.Family.step117_accepted.2.2⟩
theorem transfer117_valid : DoubletonTangentSemantic.CenterBounds step117
    KAMCoreIIPrecise.transfer117 := KAMCoreIIPrecise.transfer117_valid

def tangent117_0 : DoubletonTangent 2 where
  step := step117
  inputBox := ![⟨(1192001775780996879 : ℚ) / 144115188075855872, (9543767085013536537 : ℚ) / 1152921504606846976⟩, ⟨(-247504786732036845 : ℚ) / 576460752303423488, (-241313557760876547 : ℚ) / 576460752303423488⟩, ⟨(-1827606620443263 : ℚ) / 1152921504606846976, (1827606620443415 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4837948253211152617 : ℚ) / 576460752303423488, (9684542339824190601 : ℚ) / 1152921504606846976⟩, ⟨(-133051604619116079 : ℚ) / 288230376151711744, (-518756849767323019 : ℚ) / 1152921504606846976⟩, ⟨(-421005656571645 : ℚ) / 288230376151711744, (105251414142921 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer117
  offsetRadius := (1232128639521 : ℚ) / 288230376151711744
  inputRadius := (11944218851058401557 : ℚ) / 1152921504606846976
theorem tangent117_0_valid : DoubletonTangentSemantic.ResidualValid tangent117_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent117_1 : DoubletonTangent 2 where
  step := step117
  inputBox := ![⟨(2997486072371490645 : ℚ) / 1152921504606846976, (749794649677774263 : ℚ) / 288230376151711744⟩, ⟨(68548214178148981 : ℚ) / 576460752303423488, (139475980884701369 : ℚ) / 1152921504606846976⟩, ⟨(183922954730825893 : ℚ) / 1152921504606846976, (184623835477535627 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3054290635475865383 : ℚ) / 1152921504606846976, (3056159499607875417 : ℚ) / 1152921504606846976⟩, ⟨(140883004812655593 : ℚ) / 1152921504606846976, (143468770369965145 : ℚ) / 1152921504606846976⟩, ⟨(168944553954752045 : ℚ) / 1152921504606846976, (169591657639636515 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer117
  offsetRadius := (1232128639521 : ℚ) / 288230376151711744
  inputRadius := (1878897454390674933 : ℚ) / 576460752303423488
theorem tangent117_1_valid : DoubletonTangentSemantic.ResidualValid tangent117_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state119 : Doubleton 2 := { KAMCoreIIC0.Family.state119 with
  parameters := parameters
  remainderBox := ![⟨(-22743007 : ℚ) / 9007199254740992, (363888107 : ℚ) / 144115188075855872⟩, ⟨(-881567675 : ℚ) / 288230376151711744, (1763135325 : ℚ) / 576460752303423488⟩, ⟨(-749449499 : ℚ) / 1152921504606846976, (374724755 : ℚ) / 576460752303423488⟩] }
def step118 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step118 with
  input := state118
  output := state119 }
theorem step118_valid : step118.Valid := by
  refine ⟨KAMCoreIIC0.Family.step118_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step118_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step118_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step118_accepted : step118.Accepted :=
  ⟨KAMCoreIIC0.Family.step118_accepted.1,step118_valid,KAMCoreIIC0.Family.step118_accepted.2.2⟩
theorem transfer118_valid : DoubletonTangentSemantic.CenterBounds step118
    KAMCoreIIPrecise.transfer118 := KAMCoreIIPrecise.transfer118_valid

def tangent118_0 : DoubletonTangent 2 where
  step := step118
  inputBox := ![⟨(4837948253211152617 : ℚ) / 576460752303423488, (9684542339824190601 : ℚ) / 1152921504606846976⟩, ⟨(-133051604619116079 : ℚ) / 288230376151711744, (-518756849767323019 : ℚ) / 1152921504606846976⟩, ⟨(-421005656571645 : ℚ) / 288230376151711744, (105251414142921 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(9816474443279632935 : ℚ) / 1152921504606846976, (9826195267006135767 : ℚ) / 1152921504606846976⟩, ⟨(-286206396782719153 : ℚ) / 576460752303423488, (-278924989883321819 : ℚ) / 576460752303423488⟩, ⟨(-1554798134822751 : ℚ) / 1152921504606846976, (194349766852863 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer118
  offsetRadius := (4906266249897 : ℚ) / 1152921504606846976
  inputRadius := (11880133481188870923 : ℚ) / 1152921504606846976
theorem tangent118_0_valid : DoubletonTangentSemantic.ResidualValid tangent118_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent118_1 : DoubletonTangent 2 where
  step := step118
  inputBox := ![⟨(3054290635475865383 : ℚ) / 1152921504606846976, (3056159499607875417 : ℚ) / 1152921504606846976⟩, ⟨(140883004812655593 : ℚ) / 1152921504606846976, (143468770369965145 : ℚ) / 1152921504606846976⟩, ⟨(168944553954752045 : ℚ) / 1152921504606846976, (169591657639636515 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1557340023636558503 : ℚ) / 576460752303423488, (3116760527032324803 : ℚ) / 1152921504606846976⟩, ⟨(36760779250409893 : ℚ) / 288230376151711744, (149844095235555517 : ℚ) / 1152921504606846976⟩, ⟨(155463749577666073 : ℚ) / 1152921504606846976, (78031233719178895 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer118
  offsetRadius := (4906266249897 : ℚ) / 1152921504606846976
  inputRadius := (1875907941272380633 : ℚ) / 576460752303423488
theorem tangent118_1_valid : DoubletonTangentSemantic.ResidualValid tangent118_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state120 : Doubleton 2 := { KAMCoreIIC0.Family.state120 with
  parameters := parameters
  remainderBox := ![⟨(-808474117 : ℚ) / 288230376151711744, (3233896423 : ℚ) / 1152921504606846976⟩, ⟨(-3806395459 : ℚ) / 1152921504606846976, (951598851 : ℚ) / 288230376151711744⟩, ⟨(-347663799 : ℚ) / 576460752303423488, (86915951 : ℚ) / 144115188075855872⟩] }
def step119 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step119 with
  input := state119
  output := state120 }
theorem step119_valid : step119.Valid := by
  refine ⟨KAMCoreIIC0.Family.step119_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step119_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step119_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step119_accepted : step119.Accepted :=
  ⟨KAMCoreIIC0.Family.step119_accepted.1,step119_valid,KAMCoreIIC0.Family.step119_accepted.2.2⟩
theorem transfer119_valid : DoubletonTangentSemantic.CenterBounds step119
    KAMCoreIIPrecise.transfer119 := KAMCoreIIPrecise.transfer119_valid

def tangent119_0 : DoubletonTangent 2 where
  step := step119
  inputBox := ![⟨(9816474443279632935 : ℚ) / 1152921504606846976, (9826195267006135767 : ℚ) / 1152921504606846976⟩, ⟨(-286206396782719153 : ℚ) / 576460752303423488, (-278924989883321819 : ℚ) / 576460752303423488⟩, ⟨(-1554798134822751 : ℚ) / 1152921504606846976, (194349766852863 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(9958599320517483895 : ℚ) / 1152921504606846976, (2492401091705151913 : ℚ) / 288230376151711744⟩, ⟨(-76889123534216281 : ℚ) / 144115188075855872, (-299699503396791943 : ℚ) / 576460752303423488⟩, ⟨(-359825962665173 : ℚ) / 288230376151711744, (1439303850660849 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer119
  offsetRadius := (1221763903431 : ℚ) / 288230376151711744
  inputRadius := (2955265265616474281 : ℚ) / 288230376151711744
theorem tangent119_0_valid : DoubletonTangentSemantic.ResidualValid tangent119_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent119_1 : DoubletonTangent 2 where
  step := step119
  inputBox := ![⟨(1557340023636558503 : ℚ) / 576460752303423488, (3116760527032324803 : ℚ) / 1152921504606846976⟩, ⟨(36760779250409893 : ℚ) / 288230376151711744, (149844095235555517 : ℚ) / 1152921504606846976⟩, ⟨(155463749577666073 : ℚ) / 1152921504606846976, (78031233719178895 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1589799883919157215 : ℚ) / 576460752303423488, (3181932444460525779 : ℚ) / 1152921504606846976⟩, ⟨(155185854106603981 : ℚ) / 1152921504606846976, (158209449782766207 : ℚ) / 1152921504606846976⟩, ⟨(143410370174132247 : ℚ) / 1152921504606846976, (143965870472142701 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer119
  offsetRadius := (1221763903431 : ℚ) / 288230376151711744
  inputRadius := (937735628308533129 : ℚ) / 288230376151711744
theorem tangent119_1_valid : DoubletonTangentSemantic.ResidualValid tangent119_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
