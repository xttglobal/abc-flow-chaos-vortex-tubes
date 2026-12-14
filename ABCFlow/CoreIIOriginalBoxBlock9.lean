/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock8
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state91 : Doubleton 2 := { KAMCoreIIC0.Family.state91 with
  parameters := parameters
  remainderBox := ![⟨(-1389984707 : ℚ) / 1152921504606846976, (347496171 : ℚ) / 288230376151711744⟩, ⟨(-537123371 : ℚ) / 1152921504606846976, (537123373 : ℚ) / 1152921504606846976⟩, ⟨(-389492451 : ℚ) / 1152921504606846976, (389492457 : ℚ) / 1152921504606846976⟩] }
def step90 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step90 with
  input := state90
  output := state91 }
theorem step90_valid : step90.Valid := by
  refine ⟨KAMCoreIIC0.Family.step90_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step90_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step90_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step90_accepted : step90.Accepted :=
  ⟨KAMCoreIIC0.Family.step90_accepted.1,step90_valid,KAMCoreIIC0.Family.step90_accepted.2.2⟩
theorem transfer90_valid : DoubletonTangentSemantic.CenterBounds step90
    KAMCoreIIPrecise.transfer90 := KAMCoreIIPrecise.transfer90_valid

def tangent90_0 : DoubletonTangent 2 where
  step := step90
  inputBox := ![⟨(920482088923013497 : ℚ) / 72057594037927936, (14730439285589433271 : ℚ) / 1152921504606846976⟩, ⟨(-759646210776726595 : ℚ) / 1152921504606846976, (-189383729414715837 : ℚ) / 288230376151711744⟩, ⟨(-787187347543811 : ℚ) / 1152921504606846976, (787187347543871 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(14192440312135435885 : ℚ) / 1152921504606846976, (14195320650881253447 : ℚ) / 1152921504606846976⟩, ⟨(-188322758498370275 : ℚ) / 288230376151711744, (-375569137824663457 : ℚ) / 576460752303423488⟩, ⟨(-424619950915033 : ℚ) / 576460752303423488, (424619950915059 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer90
  offsetRadius := (791974703465 : ℚ) / 144115188075855872
  inputRadius := (8335802905128075657 : ℚ) / 576460752303423488
theorem tangent90_0_valid : DoubletonTangentSemantic.ResidualValid tangent90_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent90_1 : DoubletonTangent 2 where
  step := step90
  inputBox := ![⟨(3108803757719958997 : ℚ) / 1152921504606846976, (1554792667081011337 : ℚ) / 576460752303423488⟩, ⟨(1055291566072125619 : ℚ) / 1152921504606846976, (1055696553814003725 : ℚ) / 1152921504606846976⟩, ⟨(43690453062410035 : ℚ) / 576460752303423488, (21917377191587819 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(388821177933054965 : ℚ) / 144115188075855872, (777843211080166487 : ℚ) / 288230376151711744⟩, ⟨(1048712090216356465 : ℚ) / 1152921504606846976, (1049125262884348257 : ℚ) / 1152921504606846976⟩, ⟨(93305203953816841 : ℚ) / 1152921504606846976, (23404316890524477 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer90
  offsetRadius := (791974703465 : ℚ) / 144115188075855872
  inputRadius := (3740052307827751775 : ℚ) / 1152921504606846976
theorem tangent90_1_valid : DoubletonTangentSemantic.ResidualValid tangent90_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state92 : Doubleton 2 := { KAMCoreIIC0.Family.state92 with
  parameters := parameters
  remainderBox := ![⟨(-352816963 : ℚ) / 288230376151711744, (1411267829 : ℚ) / 1152921504606846976⟩, ⟨(-270423313 : ℚ) / 576460752303423488, (270423315 : ℚ) / 576460752303423488⟩, ⟨(-422474503 : ℚ) / 1152921504606846976, (422474509 : ℚ) / 1152921504606846976⟩] }
def step91 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step91 with
  input := state91
  output := state92 }
theorem step91_valid : step91.Valid := by
  refine ⟨KAMCoreIIC0.Family.step91_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step91_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step91_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step91_accepted : step91.Accepted :=
  ⟨KAMCoreIIC0.Family.step91_accepted.1,step91_valid,KAMCoreIIC0.Family.step91_accepted.2.2⟩
theorem transfer91_valid : DoubletonTangentSemantic.CenterBounds step91
    KAMCoreIIPrecise.transfer91 := KAMCoreIIPrecise.transfer91_valid

def tangent91_0 : DoubletonTangent 2 where
  step := step91
  inputBox := ![⟨(14192440312135435885 : ℚ) / 1152921504606846976, (14195320650881253447 : ℚ) / 1152921504606846976⟩, ⟨(-188322758498370275 : ℚ) / 288230376151711744, (-375569137824663457 : ℚ) / 576460752303423488⟩, ⟨(-424619950915033 : ℚ) / 576460752303423488, (424619950915059 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(13694370612060933859 : ℚ) / 1152921504606846976, (6848707127629233749 : ℚ) / 576460752303423488⟩, ⟨(-184888827761947019 : ℚ) / 288230376151711744, (-737389843390808585 : ℚ) / 1152921504606846976⟩, ⟨(-458846170480403 : ℚ) / 576460752303423488, (917692340960863 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer91
  offsetRadius := (3054270731523 : ℚ) / 576460752303423488
  inputRadius := (15968060997690042629 : ℚ) / 1152921504606846976
theorem tangent91_0_valid : DoubletonTangentSemantic.ResidualValid tangent91_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent91_1 : DoubletonTangent 2 where
  step := step91
  inputBox := ![⟨(388821177933054965 : ℚ) / 144115188075855872, (777843211080166487 : ℚ) / 288230376151711744⟩, ⟨(1048712090216356465 : ℚ) / 1152921504606846976, (1049125262884348257 : ℚ) / 1152921504606846976⟩, ⟨(93305203953816841 : ℚ) / 1152921504606846976, (23404316890524477 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3117302333966517205 : ℚ) / 1152921504606846976, (779532500643378117 : ℚ) / 288230376151711744⟩, ⟨(128940300831909813 : ℚ) / 144115188075855872, (1031938382873419065 : ℚ) / 1152921504606846976⟩, ⟨(99936260076515607 : ℚ) / 1152921504606846976, (100274268283117703 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer91
  offsetRadius := (3054270731523 : ℚ) / 576460752303423488
  inputRadius := (3715230175403650777 : ℚ) / 1152921504606846976
theorem tangent91_1_valid : DoubletonTangentSemantic.ResidualValid tangent91_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state93 : Doubleton 2 := { KAMCoreIIC0.Family.state93 with
  parameters := parameters
  remainderBox := ![⟨(-1435185729 : ℚ) / 1152921504606846976, (717592853 : ℚ) / 576460752303423488⟩, ⟨(-134329503 : ℚ) / 288230376151711744, (4197797 : ℚ) / 9007199254740992⟩, ⟨(-229530145 : ℚ) / 576460752303423488, (459060297 : ℚ) / 1152921504606846976⟩] }
def step92 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step92 with
  input := state92
  output := state93 }
theorem step92_valid : step92.Valid := by
  refine ⟨KAMCoreIIC0.Family.step92_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step92_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step92_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step92_accepted : step92.Accepted :=
  ⟨KAMCoreIIC0.Family.step92_accepted.1,step92_valid,KAMCoreIIC0.Family.step92_accepted.2.2⟩
theorem transfer92_valid : DoubletonTangentSemantic.CenterBounds step92
    KAMCoreIIPrecise.transfer92 := KAMCoreIIPrecise.transfer92_valid

def tangent92_0 : DoubletonTangent 2 where
  step := step92
  inputBox := ![⟨(13694370612060933859 : ℚ) / 1152921504606846976, (6848707127629233749 : ℚ) / 576460752303423488⟩, ⟨(-184888827761947019 : ℚ) / 288230376151711744, (-737389843390808585 : ℚ) / 1152921504606846976⟩, ⟨(-458846170480403 : ℚ) / 576460752303423488, (917692340960863 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(6616684324621209915 : ℚ) / 576460752303423488, (6618289771945095127 : ℚ) / 576460752303423488⟩, ⟨(-719222476256374873 : ℚ) / 1152921504606846976, (-358537053523003197 : ℚ) / 576460752303423488⟩, ⟨(-496787266271939 : ℚ) / 576460752303423488, (993574532543941 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer92
  offsetRadius := (5913072365495 : ℚ) / 1152921504606846976
  inputRadius := (7675570260887380423 : ℚ) / 576460752303423488
theorem tangent92_0_valid : DoubletonTangentSemantic.ResidualValid tangent92_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent92_1 : DoubletonTangent 2 where
  step := step92
  inputBox := ![⟨(3117302333966517205 : ℚ) / 1152921504606846976, (779532500643378117 : ℚ) / 288230376151711744⟩, ⟨(128940300831909813 : ℚ) / 144115188075855872, (1031938382873419065 : ℚ) / 1152921504606846976⟩, ⟨(99936260076515607 : ℚ) / 1152921504606846976, (100274268283117703 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(781667887988276787 : ℚ) / 288230376151711744, (781881227931990351 : ℚ) / 288230376151711744⟩, ⟨(502325429399823221 : ℚ) / 576460752303423488, (251266010984621815 : ℚ) / 288230376151711744⟩, ⟨(107370849141249717 : ℚ) / 1152921504606846976, (107737671552746185 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer92
  offsetRadius := (5913072365495 : ℚ) / 1152921504606846976
  inputRadius := (57831413650233217 : ℚ) / 18014398509481984
theorem tangent92_1_valid : DoubletonTangentSemantic.ResidualValid tangent92_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state94 : Doubleton 2 := { KAMCoreIIC0.Family.state94 with
  parameters := parameters
  remainderBox := ![⟨(-365087445 : ℚ) / 288230376151711744, (1460349759 : ℚ) / 1152921504606846976⟩, ⟨(-263264789 : ℚ) / 576460752303423488, (526529581 : ℚ) / 1152921504606846976⟩, ⟨(-499752549 : ℚ) / 1152921504606846976, (499752557 : ℚ) / 1152921504606846976⟩] }
def step93 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step93 with
  input := state93
  output := state94 }
theorem step93_valid : step93.Valid := by
  refine ⟨KAMCoreIIC0.Family.step93_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step93_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step93_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step93_accepted : step93.Accepted :=
  ⟨KAMCoreIIC0.Family.step93_accepted.1,step93_valid,KAMCoreIIC0.Family.step93_accepted.2.2⟩
theorem transfer93_valid : DoubletonTangentSemantic.CenterBounds step93
    KAMCoreIIPrecise.transfer93 := KAMCoreIIPrecise.transfer93_valid

def tangent93_0 : DoubletonTangent 2 where
  step := step93
  inputBox := ![⟨(6616684324621209915 : ℚ) / 576460752303423488, (6618289771945095127 : ℚ) / 576460752303423488⟩, ⟨(-719222476256374873 : ℚ) / 1152921504606846976, (-358537053523003197 : ℚ) / 576460752303423488⟩, ⟨(-496787266271939 : ℚ) / 576460752303423488, (993574532543941 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3202148658445844261 : ℚ) / 288230376151711744, (12811971677590741969 : ℚ) / 1152921504606846976⟩, ⟨(-693385566487462669 : ℚ) / 1152921504606846976, (-691284232156219579 : ℚ) / 1152921504606846976⟩, ⟨(-33688558892069 : ℚ) / 36028797018963968, (67377117784143 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer93
  offsetRadius := (5747691827369 : ℚ) / 1152921504606846976
  inputRadius := (7408840341494243549 : ℚ) / 576460752303423488
theorem tangent93_0_valid : DoubletonTangentSemantic.ResidualValid tangent93_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent93_1 : DoubletonTangent 2 where
  step := step93
  inputBox := ![⟨(781667887988276787 : ℚ) / 288230376151711744, (781881227931990351 : ℚ) / 288230376151711744⟩, ⟨(502325429399823221 : ℚ) / 576460752303423488, (251266010984621815 : ℚ) / 288230376151711744⟩, ⟨(107370849141249717 : ℚ) / 1152921504606846976, (107737671552746185 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1568219283360346603 : ℚ) / 576460752303423488, (3137318056745572975 : ℚ) / 1152921504606846976⟩, ⟨(969453170817610695 : ℚ) / 1152921504606846976, (484928967784539095 : ℚ) / 576460752303423488⟩, ⟨(115718236166567407 : ℚ) / 1152921504606846976, (116117174252084885 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer93
  offsetRadius := (5747691827369 : ℚ) / 1152921504606846976
  inputRadius := (462035179085578189 : ℚ) / 144115188075855872
theorem tangent93_1_valid : DoubletonTangentSemantic.ResidualValid tangent93_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state95 : Doubleton 2 := { KAMCoreIIC0.Family.state95 with
  parameters := parameters
  remainderBox := ![⟨(-1485467075 : ℚ) / 1152921504606846976, (742733527 : ℚ) / 576460752303423488⟩, ⟨(-31806257 : ℚ) / 72057594037927936, (254450057 : ℚ) / 576460752303423488⟩, ⟨(-272601883 : ℚ) / 576460752303423488, (545203775 : ℚ) / 1152921504606846976⟩] }
def step94 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step94 with
  input := state94
  output := state95 }
theorem step94_valid : step94.Valid := by
  refine ⟨KAMCoreIIC0.Family.step94_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step94_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step94_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step94_accepted : step94.Accepted :=
  ⟨KAMCoreIIC0.Family.step94_accepted.1,step94_valid,KAMCoreIIC0.Family.step94_accepted.2.2⟩
theorem transfer94_valid : DoubletonTangentSemantic.CenterBounds step94
    KAMCoreIIPrecise.transfer94 := KAMCoreIIPrecise.transfer94_valid

def tangent94_0 : DoubletonTangent 2 where
  step := step94
  inputBox := ![⟨(3202148658445844261 : ℚ) / 288230376151711744, (12811971677590741969 : ℚ) / 1152921504606846976⟩, ⟨(-693385566487462669 : ℚ) / 1152921504606846976, (-691284232156219579 : ℚ) / 1152921504606846976⟩, ⟨(-33688558892069 : ℚ) / 36028797018963968, (67377117784143 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(12418564988193734481 : ℚ) / 1152921504606846976, (1552762786231312901 : ℚ) / 144115188075855872⟩, ⟨(-82918378202210943 : ℚ) / 144115188075855872, (-82665173313700773 : ℚ) / 144115188075855872⟩, ⟨(-1172332498275493 : ℚ) / 1152921504606846976, (586166249137795 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer94
  offsetRadius := (5610110788877 : ℚ) / 1152921504606846976
  inputRadius := (14362816346384953731 : ℚ) / 1152921504606846976
theorem tangent94_0_valid : DoubletonTangentSemantic.ResidualValid tangent94_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent94_1 : DoubletonTangent 2 where
  step := step94
  inputBox := ![⟨(1568219283360346603 : ℚ) / 576460752303423488, (3137318056745572975 : ℚ) / 1152921504606846976⟩, ⟨(969453170817610695 : ℚ) / 1152921504606846976, (484928967784539095 : ℚ) / 576460752303423488⟩, ⟨(115718236166567407 : ℚ) / 1152921504606846976, (116117174252084885 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3144638499576133241 : ℚ) / 1152921504606846976, (1572771797426105839 : ℚ) / 576460752303423488⟩, ⟨(927570883699462227 : ℚ) / 1152921504606846976, (927961891403780323 : ℚ) / 1152921504606846976⟩, ⟨(15637485588302515 : ℚ) / 144115188075855872, (125534716842376237 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer94
  offsetRadius := (5610110788877 : ℚ) / 1152921504606846976
  inputRadius := (3698728551400408749 : ℚ) / 1152921504606846976
theorem tangent94_1_valid : DoubletonTangentSemantic.ResidualValid tangent94_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state96 : Doubleton 2 := { KAMCoreIIC0.Family.state96 with
  parameters := parameters
  remainderBox := ![⟨(-1509375503 : ℚ) / 1152921504606846976, (377343871 : ℚ) / 288230376151711744⟩, ⟨(-492167305 : ℚ) / 1152921504606846976, (123041827 : ℚ) / 288230376151711744⟩, ⟨(-595992005 : ℚ) / 1152921504606846976, (595992015 : ℚ) / 1152921504606846976⟩] }
def step95 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step95 with
  input := state95
  output := state96 }
theorem step95_valid : step95.Valid := by
  refine ⟨KAMCoreIIC0.Family.step95_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step95_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step95_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step95_accepted : step95.Accepted :=
  ⟨KAMCoreIIC0.Family.step95_accepted.1,step95_valid,KAMCoreIIC0.Family.step95_accepted.2.2⟩
theorem transfer95_valid : DoubletonTangentSemantic.CenterBounds step95
    KAMCoreIIPrecise.transfer95 := KAMCoreIIPrecise.transfer95_valid

def tangent95_0 : DoubletonTangent 2 where
  step := step95
  inputBox := ![⟨(12418564988193734481 : ℚ) / 1152921504606846976, (1552762786231312901 : ℚ) / 144115188075855872⟩, ⟨(-82918378202210943 : ℚ) / 144115188075855872, (-82665173313700773 : ℚ) / 144115188075855872⟩, ⟨(-1172332498275493 : ℚ) / 1152921504606846976, (586166249137795 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(12061220508719524835 : ℚ) / 1152921504606846976, (12064908059953256025 : ℚ) / 1152921504606846976⟩, ⟨(-19703500234448105 : ℚ) / 36028797018963968, (-628557478443717051 : ℚ) / 1152921504606846976⟩, ⟨(-79863942822443 : ℚ) / 72057594037927936, (638911542579597 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer95
  offsetRadius := (5497675898517 : ℚ) / 1152921504606846976
  inputRadius := (13980479722103717183 : ℚ) / 1152921504606846976
theorem tangent95_0_valid : DoubletonTangentSemantic.ResidualValid tangent95_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent95_1 : DoubletonTangent 2 where
  step := step95
  inputBox := ![⟨(3144638499576133241 : ℚ) / 1152921504606846976, (1572771797426105839 : ℚ) / 576460752303423488⟩, ⟨(927570883699462227 : ℚ) / 1152921504606846976, (927961891403780323 : ℚ) / 1152921504606846976⟩, ⟨(15637485588302515 : ℚ) / 144115188075855872, (125534716842376237 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3149700645508701953 : ℚ) / 1152921504606846976, (1575314991634122611 : ℚ) / 576460752303423488⟩, ⟨(880752806294570951 : ℚ) / 1152921504606846976, (881130880682876117 : ℚ) / 1152921504606846976⟩, ⟨(33911721605589285 : ℚ) / 288230376151711744, (17015238004565415 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer95
  offsetRadius := (5497675898517 : ℚ) / 1152921504606846976
  inputRadius := (3706926876325736039 : ℚ) / 1152921504606846976
theorem tangent95_1_valid : DoubletonTangentSemantic.ResidualValid tangent95_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state97 : Doubleton 2 := { KAMCoreIIC0.Family.state97 with
  parameters := parameters
  remainderBox := ![⟨(-1531743101 : ℚ) / 1152921504606846976, (1531743083 : ℚ) / 1152921504606846976⟩, ⟨(-239747431 : ℚ) / 576460752303423488, (29968429 : ℚ) / 72057594037927936⟩, ⟨(-652810515 : ℚ) / 1152921504606846976, (652810527 : ℚ) / 1152921504606846976⟩] }
def step96 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step96 with
  input := state96
  output := state97 }
theorem step96_valid : step96.Valid := by
  refine ⟨KAMCoreIIC0.Family.step96_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step96_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step96_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step96_accepted : step96.Accepted :=
  ⟨KAMCoreIIC0.Family.step96_accepted.1,step96_valid,KAMCoreIIC0.Family.step96_accepted.2.2⟩
theorem transfer96_valid : DoubletonTangentSemantic.CenterBounds step96
    KAMCoreIIPrecise.transfer96 := KAMCoreIIPrecise.transfer96_valid

def tangent96_0 : DoubletonTangent 2 where
  step := step96
  inputBox := ![⟨(12061220508719524835 : ℚ) / 1152921504606846976, (12064908059953256025 : ℚ) / 1152921504606846976⟩, ⟨(-19703500234448105 : ℚ) / 36028797018963968, (-628557478443717051 : ℚ) / 1152921504606846976⟩, ⟨(-79863942822443 : ℚ) / 72057594037927936, (638911542579597 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2933503157225355371 : ℚ) / 288230376151711744, (5868919851806906591 : ℚ) / 576460752303423488⟩, ⟨(-596242820614583009 : ℚ) / 1152921504606846976, (-297170762329335311 : ℚ) / 576460752303423488⟩, ⟨(-1395887492126877 : ℚ) / 1152921504606846976, (1395887492127003 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer96
  offsetRadius := (5407383906767 : ℚ) / 1152921504606846976
  inputRadius := (6831747295797912159 : ℚ) / 576460752303423488
theorem tangent96_0_valid : DoubletonTangentSemantic.ResidualValid tangent96_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent96_1 : DoubletonTangent 2 where
  step := step96
  inputBox := ![⟨(3149700645508701953 : ℚ) / 1152921504606846976, (1575314991634122611 : ℚ) / 576460752303423488⟩, ⟨(880752806294570951 : ℚ) / 1152921504606846976, (881130880682876117 : ℚ) / 1152921504606846976⟩, ⟨(33911721605589285 : ℚ) / 288230376151711744, (17015238004565415 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(3150497166037962735 : ℚ) / 1152921504606846976, (1575724587372560985 : ℚ) / 576460752303423488⟩, ⟨(415341591898218959 : ℚ) / 576460752303423488, (25970363746454267 : ℚ) / 36028797018963968⟩, ⟨(73746767288092891 : ℚ) / 576460752303423488, (74006777592777901 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer96
  offsetRadius := (5407383906767 : ℚ) / 1152921504606846976
  inputRadius := (464916721010396073 : ℚ) / 144115188075855872
theorem tangent96_1_valid : DoubletonTangentSemantic.ResidualValid tangent96_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state98 : Doubleton 2 := { KAMCoreIIC0.Family.state98 with
  parameters := parameters
  remainderBox := ![⟨(-1552441533 : ℚ) / 1152921504606846976, (1552441515 : ℚ) / 1152921504606846976⟩, ⟨(-472939385 : ℚ) / 1152921504606846976, (236469693 : ℚ) / 576460752303423488⟩, ⟨(-716260395 : ℚ) / 1152921504606846976, (89532551 : ℚ) / 144115188075855872⟩] }
def step97 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step97 with
  input := state97
  output := state98 }
theorem step97_valid : step97.Valid := by
  refine ⟨KAMCoreIIC0.Family.step97_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step97_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step97_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step97_accepted : step97.Accepted :=
  ⟨KAMCoreIIC0.Family.step97_accepted.1,step97_valid,KAMCoreIIC0.Family.step97_accepted.2.2⟩
theorem transfer97_valid : DoubletonTangentSemantic.CenterBounds step97
    KAMCoreIIPrecise.transfer97 := KAMCoreIIPrecise.transfer97_valid

def tangent97_0 : DoubletonTangent 2 where
  step := step97
  inputBox := ![⟨(2933503157225355371 : ℚ) / 288230376151711744, (5868919851806906591 : ℚ) / 576460752303423488⟩, ⟨(-596242820614583009 : ℚ) / 1152921504606846976, (-297170762329335311 : ℚ) / 576460752303423488⟩, ⟨(-1395887492126877 : ℚ) / 1152921504606846976, (1395887492127003 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(11434011075901814689 : ℚ) / 1152921504606846976, (11437967429936742887 : ℚ) / 1152921504606846976⟩, ⟨(-561769217486198815 : ℚ) / 1152921504606846976, (-69986834135184367 : ℚ) / 144115188075855872⟩, ⟨(-1527815032125501 : ℚ) / 1152921504606846976, (381953758031407 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer97
  offsetRadius := (5336202149763 : ℚ) / 1152921504606846976
  inputRadius := (209442065284702307 : ℚ) / 18014398509481984
theorem tangent97_0_valid : DoubletonTangentSemantic.ResidualValid tangent97_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent97_1 : DoubletonTangent 2 where
  step := step97
  inputBox := ![⟨(3150497166037962735 : ℚ) / 1152921504606846976, (1575724587372560985 : ℚ) / 576460752303423488⟩, ⟨(415341591898218959 : ℚ) / 576460752303423488, (25970363746454267 : ℚ) / 36028797018963968⟩, ⟨(73746767288092891 : ℚ) / 576460752303423488, (74006777592777901 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3146326590951054993 : ℚ) / 1152921504606846976, (3147299715905217043 : ℚ) / 1152921504606846976⟩, ⟨(778831881399720551 : ℚ) / 1152921504606846976, (779195665351512905 : ℚ) / 1152921504606846976⟩, ⟨(160764670209492899 : ℚ) / 1152921504606846976, (161335004535119007 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer97
  offsetRadius := (5336202149763 : ℚ) / 1152921504606846976
  inputRadius := (1867289615307944047 : ℚ) / 576460752303423488
theorem tangent97_1_valid : DoubletonTangentSemantic.ResidualValid tangent97_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state99 : Doubleton 2 := { KAMCoreIIC0.Family.state99 with
  parameters := parameters
  remainderBox := ![⟨(-196446385 : ℚ) / 144115188075855872, (1571571063 : ℚ) / 1152921504606846976⟩, ⟨(-474643033 : ℚ) / 1152921504606846976, (237321517 : ℚ) / 576460752303423488⟩, ⟨(-196698611 : ℚ) / 288230376151711744, (786794457 : ℚ) / 1152921504606846976⟩] }
def step98 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step98 with
  input := state98
  output := state99 }
theorem step98_valid : step98.Valid := by
  refine ⟨KAMCoreIIC0.Family.step98_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step98_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step98_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step98_accepted : step98.Accepted :=
  ⟨KAMCoreIIC0.Family.step98_accepted.1,step98_valid,KAMCoreIIC0.Family.step98_accepted.2.2⟩
theorem transfer98_valid : DoubletonTangentSemantic.CenterBounds step98
    KAMCoreIIPrecise.transfer98 := KAMCoreIIPrecise.transfer98_valid

def tangent98_0 : DoubletonTangent 2 where
  step := step98
  inputBox := ![⟨(11434011075901814689 : ℚ) / 1152921504606846976, (11437967429936742887 : ℚ) / 1152921504606846976⟩, ⟨(-561769217486198815 : ℚ) / 1152921504606846976, (-69986834135184367 : ℚ) / 144115188075855872⟩, ⟨(-1527815032125501 : ℚ) / 1152921504606846976, (381953758031407 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(5579010407265970757 : ℚ) / 576460752303423488, (5581048569960733451 : ℚ) / 576460752303423488⟩, ⟨(-132031718964402445 : ℚ) / 288230376151711744, (-16445114220617287 : ℚ) / 36028797018963968⟩, ⟨(-1674587633660475 : ℚ) / 1152921504606846976, (104661727103789 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer98
  offsetRadius := (5281136125525 : ℚ) / 1152921504606846976
  inputRadius := (206174052641499667 : ℚ) / 18014398509481984
theorem tangent98_0_valid : DoubletonTangentSemantic.ResidualValid tangent98_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent98_1 : DoubletonTangent 2 where
  step := step98
  inputBox := ![⟨(3146326590951054993 : ℚ) / 1152921504606846976, (3147299715905217043 : ℚ) / 1152921504606846976⟩, ⟨(778831881399720551 : ℚ) / 1152921504606846976, (779195665351512905 : ℚ) / 1152921504606846976⟩, ⟨(160764670209492899 : ℚ) / 1152921504606846976, (161335004535119007 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(98026553306355897 : ℚ) / 36028797018963968, (3137842497740245707 : ℚ) / 1152921504606846976⟩, ⟨(726351834674009833 : ℚ) / 1152921504606846976, (363358796829572917 : ℚ) / 576460752303423488⟩, ⟨(175553514688913955 : ℚ) / 1152921504606846976, (44044963107374309 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer98
  offsetRadius := (5281136125525 : ℚ) / 1152921504606846976
  inputRadius := (3751456259575265701 : ℚ) / 1152921504606846976
theorem tangent98_1_valid : DoubletonTangentSemantic.ResidualValid tangent98_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state100 : Doubleton 2 := { KAMCoreIIC0.Family.state100 with
  parameters := parameters
  remainderBox := ![⟨(-198650261 : ℚ) / 144115188075855872, (1589202071 : ℚ) / 1152921504606846976⟩, ⟨(-486927443 : ℚ) / 1152921504606846976, (121731861 : ℚ) / 288230376151711744⟩, ⟨(-432300537 : ℚ) / 576460752303423488, (864601089 : ℚ) / 1152921504606846976⟩] }
def step99 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step99 with
  input := state99
  output := state100 }
theorem step99_valid : step99.Valid := by
  refine ⟨KAMCoreIIC0.Family.step99_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step99_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step99_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step99_accepted : step99.Accepted :=
  ⟨KAMCoreIIC0.Family.step99_accepted.1,step99_valid,KAMCoreIIC0.Family.step99_accepted.2.2⟩
theorem transfer99_valid : DoubletonTangentSemantic.CenterBounds step99
    KAMCoreIIPrecise.transfer99 := KAMCoreIIPrecise.transfer99_valid

def tangent99_0 : DoubletonTangent 2 where
  step := step99
  inputBox := ![⟨(5579010407265970757 : ℚ) / 576460752303423488, (5581048569960733451 : ℚ) / 576460752303423488⟩, ⟨(-132031718964402445 : ℚ) / 288230376151711744, (-16445114220617287 : ℚ) / 36028797018963968⟩, ⟨(-1674587633660475 : ℚ) / 1152921504606846976, (104661727103789 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(10902696569260105275 : ℚ) / 1152921504606846976, (340840144462082293 : ℚ) / 36028797018963968⟩, ⟨(-496128228604452247 : ℚ) / 1152921504606846976, (-494191560315370403 : ℚ) / 1152921504606846976⟩, ⟨(-1836532274317165 : ℚ) / 1152921504606846976, (918266137158669 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer99
  offsetRadius := (2619664077689 : ℚ) / 576460752303423488
  inputRadius := (13028429807928102043 : ℚ) / 1152921504606846976
theorem tangent99_0_valid : DoubletonTangentSemantic.ResidualValid tangent99_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent99_1 : DoubletonTangent 2 where
  step := step99
  inputBox := ![⟨(98026553306355897 : ℚ) / 36028797018963968, (3137842497740245707 : ℚ) / 1152921504606846976⟩, ⟨(726351834674009833 : ℚ) / 1152921504606846976, (363358796829572917 : ℚ) / 576460752303423488⟩, ⟨(175553514688913955 : ℚ) / 1152921504606846976, (44044963107374309 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1561000314023572501 : ℚ) / 576460752303423488, (3123011771463811041 : ℚ) / 1152921504606846976⟩, ⟨(337014965789791447 : ℚ) / 576460752303423488, (674406093368861369 : ℚ) / 1152921504606846976⟩, ⟨(95942996972262983 : ℚ) / 576460752303423488, (96287078837626451 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer99
  offsetRadius := (2619664077689 : ℚ) / 576460752303423488
  inputRadius := (471115232875030243 : ℚ) / 144115188075855872
theorem tangent99_1_valid : DoubletonTangentSemantic.ResidualValid tangent99_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
