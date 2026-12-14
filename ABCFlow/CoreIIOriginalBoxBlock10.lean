/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock9
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state101 : Doubleton 2 := { KAMCoreIIC0.Family.state101 with
  parameters := parameters
  remainderBox := ![⟨(-200675045 : ℚ) / 144115188075855872, (1605400343 : ℚ) / 1152921504606846976⟩, ⟨(-512106179 : ℚ) / 1152921504606846976, (256053089 : ℚ) / 576460752303423488⟩, ⟨(-118660517 : ℚ) / 144115188075855872, (118660519 : ℚ) / 144115188075855872⟩] }
def step100 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step100 with
  input := state100
  output := state101 }
theorem step100_valid : step100.Valid := by
  refine ⟨KAMCoreIIC0.Family.step100_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step100_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step100_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step100_accepted : step100.Accepted :=
  ⟨KAMCoreIIC0.Family.step100_accepted.1,step100_valid,KAMCoreIIC0.Family.step100_accepted.2.2⟩
theorem transfer100_valid : DoubletonTangentSemantic.CenterBounds step100
    KAMCoreIIPrecise.transfer100 := KAMCoreIIPrecise.transfer100_valid

def tangent100_0 : DoubletonTangent 2 where
  step := step100
  inputBox := ![⟨(10902696569260105275 : ℚ) / 1152921504606846976, (340840144462082293 : ℚ) / 36028797018963968⟩, ⟨(-496128228604452247 : ℚ) / 1152921504606846976, (-494191560315370403 : ℚ) / 1152921504606846976⟩, ⟨(-1836532274317165 : ℚ) / 1152921504606846976, (918266137158669 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(10664644282792722703 : ℚ) / 1152921504606846976, (10668936696849054465 : ℚ) / 1152921504606846976⟩, ⟨(-116590616221067289 : ℚ) / 288230376151711744, (-464317908578777223 : ℚ) / 1152921504606846976⟩, ⟨(-2012803938694113 : ℚ) / 1152921504606846976, (2012803938694283 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer100
  offsetRadius := (2604063132551 : ℚ) / 576460752303423488
  inputRadius := (12896911160189488869 : ℚ) / 1152921504606846976
theorem tangent100_0_valid : DoubletonTangentSemantic.ResidualValid tangent100_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent100_1 : DoubletonTangent 2 where
  step := step100
  inputBox := ![⟨(1561000314023572501 : ℚ) / 576460752303423488, (3123011771463811041 : ℚ) / 1152921504606846976⟩, ⟨(337014965789791447 : ℚ) / 576460752303423488, (674406093368861369 : ℚ) / 1152921504606846976⟩, ⟨(95942996972262983 : ℚ) / 576460752303423488, (96287078837626451 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3101893569151650535 : ℚ) / 1152921504606846976, (3102921851147889077 : ℚ) / 1152921504606846976⟩, ⟨(77786253771391747 : ℚ) / 144115188075855872, (622686868805595093 : ℚ) / 1152921504606846976⟩, ⟨(104833946252190201 : ℚ) / 576460752303423488, (105211697498902897 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer100
  offsetRadius := (2604063132551 : ℚ) / 576460752303423488
  inputRadius := (236630666118414771 : ℚ) / 72057594037927936
theorem tangent100_1_valid : DoubletonTangentSemantic.ResidualValid tangent100_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state102 : Doubleton 2 := { KAMCoreIIC0.Family.state102 with
  parameters := parameters
  remainderBox := ![⟨(-1620169683 : ℚ) / 1152921504606846976, (1620169665 : ℚ) / 1152921504606846976⟩, ⟨(-276248629 : ℚ) / 576460752303423488, (69062157 : ℚ) / 144115188075855872⟩, ⟨(-1039545449 : ℚ) / 1152921504606846976, (519772733 : ℚ) / 576460752303423488⟩] }
def step101 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step101 with
  input := state101
  output := state102 }
theorem step101_valid : step101.Valid := by
  refine ⟨KAMCoreIIC0.Family.step101_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step101_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step101_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step101_accepted : step101.Accepted :=
  ⟨KAMCoreIIC0.Family.step101_accepted.1,step101_valid,KAMCoreIIC0.Family.step101_accepted.2.2⟩
theorem transfer101_valid : DoubletonTangentSemantic.CenterBounds step101
    KAMCoreIIPrecise.transfer101 := KAMCoreIIPrecise.transfer101_valid

def tangent101_0 : DoubletonTangent 2 where
  step := step101
  inputBox := ![⟨(10664644282792722703 : ℚ) / 1152921504606846976, (10668936696849054465 : ℚ) / 1152921504606846976⟩, ⟨(-116590616221067289 : ℚ) / 288230376151711744, (-464317908578777223 : ℚ) / 1152921504606846976⟩, ⟨(-2012803938694113 : ℚ) / 1152921504606846976, (2012803938694283 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1305062830114430181 : ℚ) / 144115188075855872, (2611223114789999631 : ℚ) / 288230376151711744⟩, ⟨(-109803876297368189 : ℚ) / 288230376151711744, (-27312440051855511 : ℚ) / 72057594037927936⟩, ⟨(-1100345672617157 : ℚ) / 576460752303423488, (1100345672617241 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer101
  offsetRadius := (5185126417145 : ℚ) / 1152921504606846976
  inputRadius := (12793847927397822391 : ℚ) / 1152921504606846976
theorem tangent101_0_valid : DoubletonTangentSemantic.ResidualValid tangent101_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent101_1 : DoubletonTangent 2 where
  step := step101
  inputBox := ![⟨(3101893569151650535 : ℚ) / 1152921504606846976, (3102921851147889077 : ℚ) / 1152921504606846976⟩, ⟨(77786253771391747 : ℚ) / 144115188075855872, (622686868805595093 : ℚ) / 1152921504606846976⟩, ⟨(104833946252190201 : ℚ) / 576460752303423488, (105211697498902897 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3076739626742400429 : ℚ) / 1152921504606846976, (1538891926921973129 : ℚ) / 576460752303423488⟩, ⟨(285622668335891445 : ℚ) / 576460752303423488, (285837479450690495 : ℚ) / 576460752303423488⟩, ⟨(228614186084799045 : ℚ) / 1152921504606846976, (229441523074638859 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer101
  offsetRadius := (5185126417145 : ℚ) / 1152921504606846976
  inputRadius := (3802224565662751299 : ℚ) / 1152921504606846976
theorem tangent101_1_valid : DoubletonTangentSemantic.ResidualValid tangent101_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state103 : Doubleton 2 := { KAMCoreIIC0.Family.state103 with
  parameters := parameters
  remainderBox := ![⟨(-816646383 : ℚ) / 576460752303423488, (1633292749 : ℚ) / 1152921504606846976⟩, ⟨(-610155591 : ℚ) / 1152921504606846976, (152538897 : ℚ) / 288230376151711744⟩, ⟨(-566415799 : ℚ) / 576460752303423488, (1132831615 : ℚ) / 1152921504606846976⟩] }
def step102 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step102 with
  input := state102
  output := state103 }
theorem step102_valid : step102.Valid := by
  refine ⟨KAMCoreIIC0.Family.step102_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step102_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step102_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step102_accepted : step102.Accepted :=
  ⟨KAMCoreIIC0.Family.step102_accepted.1,step102_valid,KAMCoreIIC0.Family.step102_accepted.2.2⟩
theorem transfer102_valid : DoubletonTangentSemantic.CenterBounds step102
    KAMCoreIIPrecise.transfer102 := KAMCoreIIPrecise.transfer102_valid

def tangent102_0 : DoubletonTangent 2 where
  step := step102
  inputBox := ![⟨(1305062830114430181 : ℚ) / 144115188075855872, (2611223114789999631 : ℚ) / 288230376151711744⟩, ⟨(-109803876297368189 : ℚ) / 288230376151711744, (-27312440051855511 : ℚ) / 72057594037927936⟩, ⟨(-1100345672617157 : ℚ) / 576460752303423488, (1100345672617241 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5113501125003522983 : ℚ) / 576460752303423488, (10231482262055587745 : ℚ) / 1152921504606846976⟩, ⟨(-207450226822149093 : ℚ) / 576460752303423488, (-206219797151252367 : ℚ) / 576460752303423488⟩, ⟨(-2394816711831821 : ℚ) / 1152921504606846976, (2394816711832003 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer102
  offsetRadius := (1292048551907 : ℚ) / 288230376151711744
  inputRadius := (12713124664578155767 : ℚ) / 1152921504606846976
theorem tangent102_0_valid : DoubletonTangentSemantic.ResidualValid tangent102_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent102_1 : DoubletonTangent 2 where
  step := step102
  inputBox := ![⟨(3076739626742400429 : ℚ) / 1152921504606846976, (1538891926921973129 : ℚ) / 576460752303423488⟩, ⟨(285622668335891445 : ℚ) / 576460752303423488, (285837479450690495 : ℚ) / 576460752303423488⟩, ⟨(228614186084799045 : ℚ) / 1152921504606846976, (229441523074638859 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3046781057632026733 : ℚ) / 1152921504606846976, (1523919967114353199 : ℚ) / 576460752303423488⟩, ⟨(520798898604015225 : ℚ) / 1152921504606846976, (521275036174505317 : ℚ) / 1152921504606846976⟩, ⟨(124084005572669461 : ℚ) / 576460752303423488, (124534824100988883 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer102
  offsetRadius := (1292048551907 : ℚ) / 288230376151711744
  inputRadius := (954180250864641365 : ℚ) / 288230376151711744
theorem tangent102_1_valid : DoubletonTangentSemantic.ResidualValid tangent102_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state104 : Doubleton 2 := { KAMCoreIIC0.Family.state104 with
  parameters := parameters
  remainderBox := ![⟨(-1644435829 : ℚ) / 1152921504606846976, (1644435813 : ℚ) / 1152921504606846976⟩, ⟨(-686428147 : ℚ) / 1152921504606846976, (686428143 : ℚ) / 1152921504606846976⟩, ⟨(-1224995915 : ℚ) / 1152921504606846976, (1224995933 : ℚ) / 1152921504606846976⟩] }
def step103 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step103 with
  input := state103
  output := state104 }
theorem step103_valid : step103.Valid := by
  refine ⟨KAMCoreIIC0.Family.step103_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step103_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step103_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step103_accepted : step103.Accepted :=
  ⟨KAMCoreIIC0.Family.step103_accepted.1,step103_valid,KAMCoreIIC0.Family.step103_accepted.2.2⟩
theorem transfer103_valid : DoubletonTangentSemantic.CenterBounds step103
    KAMCoreIIPrecise.transfer103 := KAMCoreIIPrecise.transfer103_valid

def tangent103_0 : DoubletonTangent 2 where
  step := step103
  inputBox := ![⟨(5113501125003522983 : ℚ) / 576460752303423488, (10231482262055587745 : ℚ) / 1152921504606846976⟩, ⟨(-207450226822149093 : ℚ) / 576460752303423488, (-206219797151252367 : ℚ) / 576460752303423488⟩, ⟨(-2394816711831821 : ℚ) / 1152921504606846976, (2394816711832003 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5010501788587920085 : ℚ) / 576460752303423488, (10025565566077470607 : ℚ) / 1152921504606846976⟩, ⟨(-196745373610522941 : ℚ) / 576460752303423488, (-390707484603748475 : ℚ) / 1152921504606846976⟩, ⟨(-2586449375825507 : ℚ) / 1152921504606846976, (323306171978213 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer103
  offsetRadius := (2577734559559 : ℚ) / 576460752303423488
  inputRadius := (12649298847652374817 : ℚ) / 1152921504606846976
theorem tangent103_0_valid : DoubletonTangentSemantic.ResidualValid tangent103_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent103_1 : DoubletonTangent 2 where
  step := step103
  inputBox := ![⟨(3046781057632026733 : ℚ) / 1152921504606846976, (1523919967114353199 : ℚ) / 576460752303423488⟩, ⟨(520798898604015225 : ℚ) / 1152921504606846976, (521275036174505317 : ℚ) / 1152921504606846976⟩, ⟨(124084005572669461 : ℚ) / 576460752303423488, (124534824100988883 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(753061210824852905 : ℚ) / 288230376151711744, (3013316832963900819 : ℚ) / 1152921504606846976⟩, ⟨(235395262961175849 : ℚ) / 576460752303423488, (235663989873127071 : ℚ) / 576460752303423488⟩, ⟨(133715938180542955 : ℚ) / 576460752303423488, (268406971685328087 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer103
  offsetRadius := (2577734559559 : ℚ) / 576460752303423488
  inputRadius := (3829101207008235411 : ℚ) / 1152921504606846976
theorem tangent103_1_valid : DoubletonTangentSemantic.ResidualValid tangent103_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state105 : Doubleton 2 := { KAMCoreIIC0.Family.state105 with
  parameters := parameters
  remainderBox := ![⟨(-826536737 : ℚ) / 576460752303423488, (826536729 : ℚ) / 576460752303423488⟩, ⟨(-781383925 : ℚ) / 1152921504606846976, (781383919 : ℚ) / 1152921504606846976⟩, ⟨(-1310207819 : ℚ) / 1152921504606846976, (40943995 : ℚ) / 36028797018963968⟩] }
def step104 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step104 with
  input := state104
  output := state105 }
theorem step104_valid : step104.Valid := by
  refine ⟨KAMCoreIIC0.Family.step104_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step104_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step104_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step104_accepted : step104.Accepted :=
  ⟨KAMCoreIIC0.Family.step104_accepted.1,step104_valid,KAMCoreIIC0.Family.step104_accepted.2.2⟩
theorem transfer104_valid : DoubletonTangentSemantic.CenterBounds step104
    KAMCoreIIPrecise.transfer104 := KAMCoreIIPrecise.transfer104_valid

def tangent104_0 : DoubletonTangent 2 where
  step := step104
  inputBox := ![⟨(5010501788587920085 : ℚ) / 576460752303423488, (10025565566077470607 : ℚ) / 1152921504606846976⟩, ⟨(-196745373610522941 : ℚ) / 576460752303423488, (-390707484603748475 : ℚ) / 1152921504606846976⟩, ⟨(-2586449375825507 : ℚ) / 1152921504606846976, (323306171978213 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1227439608466984703 : ℚ) / 144115188075855872, (9824150937488812319 : ℚ) / 1152921504606846976⟩, ⟨(-187475378908626839 : ℚ) / 576460752303423488, (-185883545555696877 : ℚ) / 576460752303423488⟩, ⟨(-345418624523659 : ℚ) / 144115188075855872, (1381674498094745 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer104
  offsetRadius := (2572679305033 : ℚ) / 576460752303423488
  inputRadius := (12597614755401731463 : ℚ) / 1152921504606846976
theorem tangent104_0_valid : DoubletonTangentSemantic.ResidualValid tangent104_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent104_1 : DoubletonTangent 2 where
  step := step104
  inputBox := ![⟨(753061210824852905 : ℚ) / 288230376151711744, (3013316832963900819 : ℚ) / 1152921504606846976⟩, ⟨(235395262961175849 : ℚ) / 576460752303423488, (235663989873127071 : ℚ) / 576460752303423488⟩, ⟨(133715938180542955 : ℚ) / 576460752303423488, (268406971685328087 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1486656871155409075 : ℚ) / 576460752303423488, (1487198471774626197 : ℚ) / 576460752303423488⟩, ⟨(421178557682312727 : ℚ) / 1152921504606846976, (421792150615180865 : ℚ) / 1152921504606846976⟩, ⟨(35644194245330517 : ℚ) / 144115188075855872, (4471822138921453 : ℚ) / 18014398509481984⟩]
  transfer := KAMCoreIIPrecise.transfer104
  offsetRadius := (2572679305033 : ℚ) / 576460752303423488
  inputRadius := (1919499868783105677 : ℚ) / 576460752303423488
theorem tangent104_1_valid : DoubletonTangentSemantic.ResidualValid tangent104_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state106 : Doubleton 2 := { KAMCoreIIC0.Family.state106 with
  parameters := parameters
  remainderBox := ![⟨(-207334329 : ℚ) / 144115188075855872, (1658674615 : ℚ) / 1152921504606846976⟩, ⟨(-446503307 : ℚ) / 576460752303423488, (893006605 : ℚ) / 1152921504606846976⟩, ⟨(-1381363557 : ℚ) / 1152921504606846976, (690681789 : ℚ) / 576460752303423488⟩] }
def step105 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step105 with
  input := state105
  output := state106 }
theorem step105_valid : step105.Valid := by
  refine ⟨KAMCoreIIC0.Family.step105_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step105_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step105_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step105_accepted : step105.Accepted :=
  ⟨KAMCoreIIC0.Family.step105_accepted.1,step105_valid,KAMCoreIIC0.Family.step105_accepted.2.2⟩
theorem transfer105_valid : DoubletonTangentSemantic.CenterBounds step105
    KAMCoreIIPrecise.transfer105 := KAMCoreIIPrecise.transfer105_valid

def tangent105_0 : DoubletonTangent 2 where
  step := step105
  inputBox := ![⟨(1227439608466984703 : ℚ) / 144115188075855872, (9824150937488812319 : ℚ) / 1152921504606846976⟩, ⟨(-187475378908626839 : ℚ) / 576460752303423488, (-185883545555696877 : ℚ) / 576460752303423488⟩, ⟨(-345418624523659 : ℚ) / 144115188075855872, (1381674498094745 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(9619708085511208773 : ℚ) / 1152921504606846976, (9624402294333631711 : ℚ) / 1152921504606846976⟩, ⟨(-359161139646952997 : ℚ) / 1152921504606846976, (-88876835108057047 : ℚ) / 288230376151711744⟩, ⟨(-2910675837413239 : ℚ) / 1152921504606846976, (2910675837413477 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer105
  offsetRadius := (5136524341685 : ℚ) / 1152921504606846976
  inputRadius := (6276994948360959617 : ℚ) / 576460752303423488
theorem tangent105_0_valid : DoubletonTangentSemantic.ResidualValid tangent105_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent105_1 : DoubletonTangent 2 where
  step := step105
  inputBox := ![⟨(1486656871155409075 : ℚ) / 576460752303423488, (1487198471774626197 : ℚ) / 576460752303423488⟩, ⟨(421178557682312727 : ℚ) / 1152921504606846976, (421792150615180865 : ℚ) / 1152921504606846976⟩, ⟨(35644194245330517 : ℚ) / 144115188075855872, (4471822138921453 : ℚ) / 18014398509481984⟩]
  outputBox := ![⟨(2930111298080366385 : ℚ) / 1152921504606846976, (732800844326204359 : ℚ) / 288230376151711744⟩, ⟨(372220807955852661 : ℚ) / 1152921504606846976, (186461907826453343 : ℚ) / 576460752303423488⟩, ⟨(18738821011119139 : ℚ) / 72057594037927936, (300921026375673783 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer105
  offsetRadius := (5136524341685 : ℚ) / 1152921504606846976
  inputRadius := (3846155813255311407 : ℚ) / 1152921504606846976
theorem tangent105_1_valid : DoubletonTangentSemantic.ResidualValid tangent105_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state107 : Doubleton 2 := { KAMCoreIIC0.Family.state107 with
  parameters := parameters
  remainderBox := ![⟨(-415162845 : ℚ) / 288230376151711744, (1660651363 : ℚ) / 1152921504606846976⟩, ⟨(-1017030829 : ℚ) / 1152921504606846976, (1017030819 : ℚ) / 1152921504606846976⟩, ⟨(-22366237 : ℚ) / 18014398509481984, (715719595 : ℚ) / 576460752303423488⟩] }
def step106 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step106 with
  input := state106
  output := state107 }
theorem step106_valid : step106.Valid := by
  refine ⟨KAMCoreIIC0.Family.step106_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step106_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step106_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step106_accepted : step106.Accepted :=
  ⟨KAMCoreIIC0.Family.step106_accepted.1,step106_valid,KAMCoreIIC0.Family.step106_accepted.2.2⟩
theorem transfer106_valid : DoubletonTangentSemantic.CenterBounds step106
    KAMCoreIIPrecise.transfer106 := KAMCoreIIPrecise.transfer106_valid

def tangent106_0 : DoubletonTangent 2 where
  step := step106
  inputBox := ![⟨(9619708085511208773 : ℚ) / 1152921504606846976, (9624402294333631711 : ℚ) / 1152921504606846976⟩, ⟨(-359161139646952997 : ℚ) / 1152921504606846976, (-88876835108057047 : ℚ) / 288230376151711744⟩, ⟨(-2910675837413239 : ℚ) / 1152921504606846976, (2910675837413477 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4709447448477181439 : ℚ) / 576460752303423488, (9423635451378783297 : ℚ) / 1152921504606846976⟩, ⟨(-172969134151733827 : ℚ) / 576460752303423488, (-341762787163434921 : ℚ) / 1152921504606846976⟩, ⟨(-1506786722480313 : ℚ) / 576460752303423488, (94174170155027 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer106
  offsetRadius := (5127865775079 : ℚ) / 1152921504606846976
  inputRadius := (12514984332022682657 : ℚ) / 1152921504606846976
theorem tangent106_0_valid : DoubletonTangentSemantic.ResidualValid tangent106_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent106_1 : DoubletonTangent 2 where
  step := step106
  inputBox := ![⟨(2930111298080366385 : ℚ) / 1152921504606846976, (732800844326204359 : ℚ) / 288230376151711744⟩, ⟨(372220807955852661 : ℚ) / 1152921504606846976, (186461907826453343 : ℚ) / 576460752303423488⟩, ⟨(18738821011119139 : ℚ) / 72057594037927936, (300921026375673783 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2882696899211491909 : ℚ) / 1152921504606846976, (180237195591806475 : ℚ) / 72057594037927936⟩, ⟨(162294311381559965 : ℚ) / 576460752303423488, (325390888654155637 : ℚ) / 1152921504606846976⟩, ⟨(309902420289153389 : ℚ) / 1152921504606846976, (38880297990522707 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer106
  offsetRadius := (5127865775079 : ℚ) / 1152921504606846976
  inputRadius := (120325213524283053 : ℚ) / 36028797018963968
theorem tangent106_1_valid : DoubletonTangentSemantic.ResidualValid tangent106_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state108 : Doubleton 2 := { KAMCoreIIC0.Family.state108 with
  parameters := parameters
  remainderBox := ![⟨(-414681613 : ℚ) / 288230376151711744, (829363217 : ℚ) / 576460752303423488⟩, ⟨(-286749889 : ℚ) / 288230376151711744, (1146999543 : ℚ) / 1152921504606846976⟩, ⟨(-1454919217 : ℚ) / 1152921504606846976, (727459619 : ℚ) / 576460752303423488⟩] }
def step107 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step107 with
  input := state107
  output := state108 }
theorem step107_valid : step107.Valid := by
  refine ⟨KAMCoreIIC0.Family.step107_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step107_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step107_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step107_accepted : step107.Accepted :=
  ⟨KAMCoreIIC0.Family.step107_accepted.1,step107_valid,KAMCoreIIC0.Family.step107_accepted.2.2⟩
theorem transfer107_valid : DoubletonTangentSemantic.CenterBounds step107
    KAMCoreIIPrecise.transfer107 := KAMCoreIIPrecise.transfer107_valid

def tangent107_0 : DoubletonTangent 2 where
  step := step107
  inputBox := ![⟨(4709447448477181439 : ℚ) / 576460752303423488, (9423635451378783297 : ℚ) / 1152921504606846976⟩, ⟨(-172969134151733827 : ℚ) / 576460752303423488, (-341762787163434921 : ℚ) / 1152921504606846976⟩, ⟨(-1506786722480313 : ℚ) / 576460752303423488, (94174170155027 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(2303634067743197829 : ℚ) / 288230376151711744, (2304827121167728217 : ℚ) / 288230376151711744⟩, ⟨(-83762093485484673 : ℚ) / 288230376151711744, (-330326773353311581 : ℚ) / 1152921504606846976⟩, ⟨(-382548998426965 : ℚ) / 144115188075855872, (1530195993707985 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer107
  offsetRadius := (5118558401165 : ℚ) / 1152921504606846976
  inputRadius := (6238936252676150423 : ℚ) / 576460752303423488
theorem tangent107_0_valid : DoubletonTangentSemantic.ResidualValid tangent107_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent107_1 : DoubletonTangent 2 where
  step := step107
  inputBox := ![⟨(2882696899211491909 : ℚ) / 1152921504606846976, (180237195591806475 : ℚ) / 72057594037927936⟩, ⟨(162294311381559965 : ℚ) / 576460752303423488, (325390888654155637 : ℚ) / 1152921504606846976⟩, ⟨(309902420289153389 : ℚ) / 1152921504606846976, (38880297990522707 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(353883424097486407 : ℚ) / 144115188075855872, (1416084418777035163 : ℚ) / 576460752303423488⟩, ⟨(139669521562815333 : ℚ) / 576460752303423488, (140122639953762495 : ℚ) / 576460752303423488⟩, ⟨(157098214839696403 : ℚ) / 576460752303423488, (78838827606248695 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer107
  offsetRadius := (5118558401165 : ℚ) / 1152921504606846976
  inputRadius := (962927269916058643 : ℚ) / 288230376151711744
theorem tangent107_1_valid : DoubletonTangentSemantic.ResidualValid tangent107_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state109 : Doubleton 2 := { KAMCoreIIC0.Family.state109 with
  parameters := parameters
  remainderBox := ![⟨(-1653033791 : ℚ) / 1152921504606846976, (1653033773 : ℚ) / 1152921504606846976⟩, ⟨(-637823081 : ℚ) / 576460752303423488, (637823073 : ℚ) / 576460752303423488⟩, ⟨(-90570097 : ℚ) / 72057594037927936, (724560787 : ℚ) / 576460752303423488⟩] }
def step108 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step108 with
  input := state108
  output := state109 }
theorem step108_valid : step108.Valid := by
  refine ⟨KAMCoreIIC0.Family.step108_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step108_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step108_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step108_accepted : step108.Accepted :=
  ⟨KAMCoreIIC0.Family.step108_accepted.1,step108_valid,KAMCoreIIC0.Family.step108_accepted.2.2⟩
theorem transfer108_valid : DoubletonTangentSemantic.CenterBounds step108
    KAMCoreIIPrecise.transfer108 := KAMCoreIIPrecise.transfer108_valid

def tangent108_0 : DoubletonTangent 2 where
  step := step108
  inputBox := ![⟨(2303634067743197829 : ℚ) / 288230376151711744, (2304827121167728217 : ℚ) / 288230376151711744⟩, ⟨(-83762093485484673 : ℚ) / 288230376151711744, (-330326773353311581 : ℚ) / 1152921504606846976⟩, ⟨(-382548998426965 : ℚ) / 144115188075855872, (1530195993707985 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4502109356705725615 : ℚ) / 576460752303423488, (4504504375231958807 : ℚ) / 576460752303423488⟩, ⟨(-163108767288267671 : ℚ) / 576460752303423488, (-320956408489229549 : ℚ) / 1152921504606846976⟩, ⟨(-761423218843189 : ℚ) / 288230376151711744, (3045692875373013 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer108
  offsetRadius := (159623094895 : ℚ) / 36028797018963968
  inputRadius := (12440404333074289967 : ℚ) / 1152921504606846976
theorem tangent108_0_valid : DoubletonTangentSemantic.ResidualValid tangent108_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent108_1 : DoubletonTangent 2 where
  step := step108
  inputBox := ![⟨(353883424097486407 : ℚ) / 144115188075855872, (1416084418777035163 : ℚ) / 576460752303423488⟩, ⟨(139669521562815333 : ℚ) / 576460752303423488, (140122639953762495 : ℚ) / 576460752303423488⟩, ⟨(157098214839696403 : ℚ) / 576460752303423488, (78838827606248695 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2775162477995963639 : ℚ) / 1152921504606846976, (2776264323517338721 : ℚ) / 1152921504606846976⟩, ⟨(464286865421201 : ℚ) / 2251799813685248, (29840503072905807 : ℚ) / 144115188075855872⟩, ⟨(312173058884447859 : ℚ) / 1152921504606846976, (313327573597318859 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer108
  offsetRadius := (159623094895 : ℚ) / 36028797018963968
  inputRadius := (3850091155265207591 : ℚ) / 1152921504606846976
theorem tangent108_1_valid : DoubletonTangentSemantic.ResidualValid tangent108_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state110 : Doubleton 2 := { KAMCoreIIC0.Family.state110 with
  parameters := parameters
  remainderBox := ![⟨(-822113889 : ℚ) / 576460752303423488, (102764235 : ℚ) / 72057594037927936⟩, ⟨(-1409607011 : ℚ) / 1152921504606846976, (704803497 : ℚ) / 576460752303423488⟩, ⟨(-707668049 : ℚ) / 576460752303423488, (1415336119 : ℚ) / 1152921504606846976⟩] }
def step109 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step109 with
  input := state109
  output := state110 }
theorem step109_valid : step109.Valid := by
  refine ⟨KAMCoreIIC0.Family.step109_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step109_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step109_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step109_accepted : step109.Accepted :=
  ⟨KAMCoreIIC0.Family.step109_accepted.1,step109_valid,KAMCoreIIC0.Family.step109_accepted.2.2⟩
theorem transfer109_valid : DoubletonTangentSemantic.CenterBounds step109
    KAMCoreIIPrecise.transfer109 := KAMCoreIIPrecise.transfer109_valid

def tangent109_0 : DoubletonTangent 2 where
  step := step109
  inputBox := ![⟨(4502109356705725615 : ℚ) / 576460752303423488, (4504504375231958807 : ℚ) / 576460752303423488⟩, ⟨(-163108767288267671 : ℚ) / 576460752303423488, (-320956408489229549 : ℚ) / 1152921504606846976⟩, ⟨(-761423218843189 : ℚ) / 288230376151711744, (3045692875373013 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4392820814691606581 : ℚ) / 576460752303423488, (549402425831785545 : ℚ) / 72057594037927936⟩, ⟨(-322334944666357299 : ℚ) / 1152921504606846976, (-316513956966215091 : ℚ) / 1152921504606846976⟩, ⟨(-2972237699270085 : ℚ) / 1152921504606846976, (2972237699270351 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer109
  offsetRadius := (5095490346927 : ℚ) / 1152921504606846976
  inputRadius := (3100192438903292025 : ℚ) / 288230376151711744
theorem tangent109_0_valid : DoubletonTangentSemantic.ResidualValid tangent109_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent109_1 : DoubletonTangent 2 where
  step := step109
  inputBox := ![⟨(2775162477995963639 : ℚ) / 1152921504606846976, (2776264323517338721 : ℚ) / 1152921504606846976⟩, ⟨(464286865421201 : ℚ) / 2251799813685248, (29840503072905807 : ℚ) / 144115188075855872⟩, ⟨(312173058884447859 : ℚ) / 1152921504606846976, (313327573597318859 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2714871860150314669 : ℚ) / 1152921504606846976, (678992964297929747 : ℚ) / 288230376151711744⟩, ⟨(202848940400454353 : ℚ) / 1152921504606846976, (6373911105940687 : ℚ) / 36028797018963968⟩, ⟨(304137306376531521 : ℚ) / 1152921504606846976, (305265165786100489 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer109
  offsetRadius := (5095490346927 : ℚ) / 1152921504606846976
  inputRadius := (961411940456267367 : ℚ) / 288230376151711744
theorem tangent109_1_valid : DoubletonTangentSemantic.ResidualValid tangent109_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
