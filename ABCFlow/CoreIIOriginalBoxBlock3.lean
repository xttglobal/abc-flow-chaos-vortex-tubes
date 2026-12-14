/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock2
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state31 : Doubleton 2 := { KAMCoreIIC0.Family.state31 with
  parameters := parameters
  remainderBox := ![⟨(-63312091 : ℚ) / 1152921504606846976, (63312087 : ℚ) / 1152921504606846976⟩, ⟨(-40527407 : ℚ) / 1152921504606846976, (40527407 : ℚ) / 1152921504606846976⟩, ⟨(-12527141 : ℚ) / 1152921504606846976, (12527141 : ℚ) / 1152921504606846976⟩] }
def step30 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step30 with
  input := state30
  output := state31 }
theorem step30_valid : step30.Valid := by
  refine ⟨KAMCoreIIC0.Family.step30_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step30_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step30_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step30_accepted : step30.Accepted :=
  ⟨KAMCoreIIC0.Family.step30_accepted.1,step30_valid,KAMCoreIIC0.Family.step30_accepted.2.2⟩
theorem transfer30_valid : DoubletonTangentSemantic.CenterBounds step30
    KAMCoreIIPrecise.transfer30 := KAMCoreIIPrecise.transfer30_valid

def tangent30_0 : DoubletonTangent 2 where
  step := step30
  inputBox := ![⟨(1459621162204691117 : ℚ) / 1152921504606846976, (729821816646084821 : ℚ) / 576460752303423488⟩, ⟨(-488806300997505273 : ℚ) / 576460752303423488, (-977597764054915713 : ℚ) / 1152921504606846976⟩, ⟨(-1270975129613 : ℚ) / 576460752303423488, (635487564813 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(784168045176845177 : ℚ) / 576460752303423488, (392090165959412885 : ℚ) / 288230376151711744⟩, ⟨(-491411748911368243 : ℚ) / 576460752303423488, (-491403859118772803 : ℚ) / 576460752303423488⟩, ⟨(-2567852675935 : ℚ) / 1152921504606846976, (320981584495 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer30
  offsetRadius := (1265469356829 : ℚ) / 1152921504606846976
  inputRadius := (271961776549290217 : ℚ) / 144115188075855872
theorem tangent30_0_valid : DoubletonTangentSemantic.ResidualValid tangent30_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent30_1 : DoubletonTangent 2 where
  step := step30
  inputBox := ![⟨(1161455043525704595 : ℚ) / 1152921504606846976, (580738547761930745 : ℚ) / 576460752303423488⟩, ⟨(498530945725569573 : ℚ) / 576460752303423488, (997076558126269721 : ℚ) / 1152921504606846976⟩, ⟨(254745216757083085 : ℚ) / 576460752303423488, (254747751219594877 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(589337556732731811 : ℚ) / 576460752303423488, (589349601220611157 : ℚ) / 576460752303423488⟩, ⟨(261405733165654433 : ℚ) / 288230376151711744, (1045638496762784681 : ℚ) / 1152921504606846976⟩, ⟨(236420289190849201 : ℚ) / 576460752303423488, (472845659470780835 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer30
  offsetRadius := (1265469356829 : ℚ) / 1152921504606846976
  inputRadius := (1963496207134374093 : ℚ) / 1152921504606846976
theorem tangent30_1_valid : DoubletonTangentSemantic.ResidualValid tangent30_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state32 : Doubleton 2 := { KAMCoreIIC0.Family.state32 with
  parameters := parameters
  remainderBox := ![⟨(-68778465 : ℚ) / 1152921504606846976, (34389231 : ℚ) / 576460752303423488⟩, ⟨(-42586973 : ℚ) / 1152921504606846976, (21293487 : ℚ) / 576460752303423488⟩, ⟨(-12331441 : ℚ) / 1152921504606846976, (12331441 : ℚ) / 1152921504606846976⟩] }
def step31 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step31 with
  input := state31
  output := state32 }
theorem step31_valid : step31.Valid := by
  refine ⟨KAMCoreIIC0.Family.step31_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step31_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step31_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step31_accepted : step31.Accepted :=
  ⟨KAMCoreIIC0.Family.step31_accepted.1,step31_valid,KAMCoreIIC0.Family.step31_accepted.2.2⟩
theorem transfer31_valid : DoubletonTangentSemantic.CenterBounds step31
    KAMCoreIIPrecise.transfer31 := KAMCoreIIPrecise.transfer31_valid

def tangent31_0 : DoubletonTangent 2 where
  step := step31
  inputBox := ![⟨(784168045176845177 : ℚ) / 576460752303423488, (392090165959412885 : ℚ) / 288230376151711744⟩, ⟨(-491411748911368243 : ℚ) / 576460752303423488, (-491403859118772803 : ℚ) / 576460752303423488⟩, ⟨(-2567852675935 : ℚ) / 1152921504606846976, (320981584495 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1684662153913226141 : ℚ) / 1152921504606846976, (1684689024930769771 : ℚ) / 1152921504606846976⟩, ⟨(-494729419497812749 : ℚ) / 576460752303423488, (-494721027366721579 : ℚ) / 576460752303423488⟩, ⟨(-2610440274707 : ℚ) / 1152921504606846976, (652610068683 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer31
  offsetRadius := (330094899465 : ℚ) / 288230376151711744
  inputRadius := (2320774990534639107 : ℚ) / 1152921504606846976
theorem tangent31_0_valid : DoubletonTangentSemantic.ResidualValid tangent31_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent31_1 : DoubletonTangent 2 where
  step := step31
  inputBox := ![⟨(589337556732731811 : ℚ) / 576460752303423488, (589349601220611157 : ℚ) / 576460752303423488⟩, ⟨(261405733165654433 : ℚ) / 288230376151711744, (1045638496762784681 : ℚ) / 1152921504606846976⟩, ⟨(236420289190849201 : ℚ) / 576460752303423488, (472845659470780835 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(597042022631956711 : ℚ) / 576460752303423488, (1194110339764189891 : ℚ) / 1152921504606846976⟩, ⟨(1089997294741051551 : ℚ) / 1152921504606846976, (272503447531901299 : ℚ) / 288230376151711744⟩, ⟨(54713019791838737 : ℚ) / 144115188075855872, (437709264605829251 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer31
  offsetRadius := (330094899465 : ℚ) / 288230376151711744
  inputRadius := (15643141126007347 : ℚ) / 9007199254740992
theorem tangent31_1_valid : DoubletonTangentSemantic.ResidualValid tangent31_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state33 : Doubleton 2 := { KAMCoreIIC0.Family.state33 with
  parameters := parameters
  remainderBox := ![⟨(-74698999 : ℚ) / 1152921504606846976, (74698997 : ℚ) / 1152921504606846976⟩, ⟨(-22336543 : ℚ) / 576460752303423488, (44673087 : ℚ) / 1152921504606846976⟩, ⟨(-3042403 : ℚ) / 288230376151711744, (12169611 : ℚ) / 1152921504606846976⟩] }
def step32 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step32 with
  input := state32
  output := state33 }
theorem step32_valid : step32.Valid := by
  refine ⟨KAMCoreIIC0.Family.step32_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step32_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step32_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step32_accepted : step32.Accepted :=
  ⟨KAMCoreIIC0.Family.step32_accepted.1,step32_valid,KAMCoreIIC0.Family.step32_accepted.2.2⟩
theorem transfer32_valid : DoubletonTangentSemantic.CenterBounds step32
    KAMCoreIIPrecise.transfer32 := KAMCoreIIPrecise.transfer32_valid

def tangent32_0 : DoubletonTangent 2 where
  step := step32
  inputBox := ![⟨(1684662153913226141 : ℚ) / 1152921504606846976, (1684689024930769771 : ℚ) / 1152921504606846976⟩, ⟨(-494729419497812749 : ℚ) / 576460752303423488, (-494721027366721579 : ℚ) / 576460752303423488⟩, ⟨(-2610440274707 : ℚ) / 1152921504606846976, (652610068683 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1808652547220492691 : ℚ) / 1152921504606846976, (226085240727277423 : ℚ) / 144115188075855872⟩, ⟨(-498642137928641291 : ℚ) / 576460752303423488, (-997266415208670679 : ℚ) / 1152921504606846976⟩, ⟨(-2673325623337 : ℚ) / 1152921504606846976, (2673325623361 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer32
  offsetRadius := (1379406558613 : ℚ) / 1152921504606846976
  inputRadius := (1239854082820165289 : ℚ) / 576460752303423488
theorem tangent32_0_valid : DoubletonTangentSemantic.ResidualValid tangent32_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent32_1 : DoubletonTangent 2 where
  step := step32
  inputBox := ![⟨(597042022631956711 : ℚ) / 576460752303423488, (1194110339764189891 : ℚ) / 1152921504606846976⟩, ⟨(1089997294741051551 : ℚ) / 1152921504606846976, (272503447531901299 : ℚ) / 288230376151711744⟩, ⟨(54713019791838737 : ℚ) / 144115188075855872, (437709264605829251 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(301911136788900545 : ℚ) / 288230376151711744, (1207673224053971567 : ℚ) / 1152921504606846976⟩, ⟨(1130568693031820591 : ℚ) / 1152921504606846976, (1130586154529032933 : ℚ) / 1152921504606846976⟩, ⟨(101119107954886403 : ℚ) / 288230376151711744, (404481580097291499 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer32
  offsetRadius := (1379406558613 : ℚ) / 1152921504606846976
  inputRadius := (2040541199239118467 : ℚ) / 1152921504606846976
theorem tangent32_1_valid : DoubletonTangentSemantic.ResidualValid tangent32_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state34 : Doubleton 2 := { KAMCoreIIC0.Family.state34 with
  parameters := parameters
  remainderBox := ![⟨(-5064479 : ℚ) / 72057594037927936, (81031663 : ℚ) / 1152921504606846976⟩, ⟨(-46783717 : ℚ) / 1152921504606846976, (46783719 : ℚ) / 1152921504606846976⟩, ⟨(-12034135 : ℚ) / 1152921504606846976, (6017067 : ℚ) / 576460752303423488⟩] }
def step33 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step33 with
  input := state33
  output := state34 }
theorem step33_valid : step33.Valid := by
  refine ⟨KAMCoreIIC0.Family.step33_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step33_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step33_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step33_accepted : step33.Accepted :=
  ⟨KAMCoreIIC0.Family.step33_accepted.1,step33_valid,KAMCoreIIC0.Family.step33_accepted.2.2⟩
theorem transfer33_valid : DoubletonTangentSemantic.CenterBounds step33
    KAMCoreIIPrecise.transfer33 := KAMCoreIIPrecise.transfer33_valid

def tangent33_0 : DoubletonTangent 2 where
  step := step33
  inputBox := ![⟨(1808652547220492691 : ℚ) / 1152921504606846976, (226085240727277423 : ℚ) / 144115188075855872⟩, ⟨(-498642137928641291 : ℚ) / 576460752303423488, (-997266415208670679 : ℚ) / 1152921504606846976⟩, ⟨(-2673325623337 : ℚ) / 1152921504606846976, (2673325623361 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1940408113931085789 : ℚ) / 1152921504606846976, (1940440239129668979 : ℚ) / 1152921504606846976⟩, ⟨(-1006030953067089191 : ℚ) / 1152921504606846976, (-1006011935056224109 : ℚ) / 1152921504606846976⟩, ⟨(-2759968695007 : ℚ) / 1152921504606846976, (689992173757 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer33
  offsetRadius := (1442773214327 : ℚ) / 1152921504606846976
  inputRadius := (1326385972428051511 : ℚ) / 576460752303423488
theorem tangent33_0_valid : DoubletonTangentSemantic.ResidualValid tangent33_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent33_1 : DoubletonTangent 2 where
  step := step33
  inputBox := ![⟨(301911136788900545 : ℚ) / 288230376151711744, (1207673224053971567 : ℚ) / 1152921504606846976⟩, ⟨(1130568693031820591 : ℚ) / 1152921504606846976, (1130586154529032933 : ℚ) / 1152921504606846976⟩, ⟨(101119107954886403 : ℚ) / 288230376151711744, (404481580097291499 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(19052510303215571 : ℚ) / 18014398509481984, (304847979052042811 : ℚ) / 288230376151711744⟩, ⟨(583847752299652825 : ℚ) / 576460752303423488, (583856983861715189 : ℚ) / 576460752303423488⟩, ⟨(373386986577795967 : ℚ) / 1152921504606846976, (23337012300080617 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer33
  offsetRadius := (1442773214327 : ℚ) / 1152921504606846976
  inputRadius := (2077986024534559371 : ℚ) / 1152921504606846976
theorem tangent33_1_valid : DoubletonTangentSemantic.ResidualValid tangent33_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state35 : Doubleton 2 := { KAMCoreIIC0.Family.state35 with
  parameters := parameters
  remainderBox := ![⟨(-87905771 : ℚ) / 1152921504606846976, (43952885 : ℚ) / 576460752303423488⟩, ⟨(-48912397 : ℚ) / 1152921504606846976, (24456199 : ℚ) / 576460752303423488⟩, ⟨(-5982739 : ℚ) / 576460752303423488, (5982739 : ℚ) / 576460752303423488⟩] }
def step34 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step34 with
  input := state34
  output := state35 }
theorem step34_valid : step34.Valid := by
  refine ⟨KAMCoreIIC0.Family.step34_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step34_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step34_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step34_accepted : step34.Accepted :=
  ⟨KAMCoreIIC0.Family.step34_accepted.1,step34_valid,KAMCoreIIC0.Family.step34_accepted.2.2⟩
theorem transfer34_valid : DoubletonTangentSemantic.CenterBounds step34
    KAMCoreIIPrecise.transfer34 := KAMCoreIIPrecise.transfer34_valid

def tangent34_0 : DoubletonTangent 2 where
  step := step34
  inputBox := ![⟨(1940408113931085789 : ℚ) / 1152921504606846976, (1940440239129668979 : ℚ) / 1152921504606846976⟩, ⟨(-1006030953067089191 : ℚ) / 1152921504606846976, (-1006011935056224109 : ℚ) / 1152921504606846976⟩, ⟨(-2759968695007 : ℚ) / 1152921504606846976, (689992173757 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2080069730313797897 : ℚ) / 1152921504606846976, (2080104887946897933 : ℚ) / 1152921504606846976⟩, ⟨(-1015406766685110673 : ℚ) / 1152921504606846976, (-507693250270891205 : ℚ) / 576460752303423488⟩, ⟨(-1436904284821 : ℚ) / 576460752303423488, (718452142415 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer34
  offsetRadius := (1510738882659 : ℚ) / 1152921504606846976
  inputRadius := (1420214462955872705 : ℚ) / 576460752303423488
theorem tangent34_0_valid : DoubletonTangentSemantic.ResidualValid tangent34_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent34_1 : DoubletonTangent 2 where
  step := step34
  inputBox := ![⟨(19052510303215571 : ℚ) / 18014398509481984, (304847979052042811 : ℚ) / 288230376151711744⟩, ⟨(583847752299652825 : ℚ) / 576460752303423488, (583856983861715189 : ℚ) / 576460752303423488⟩, ⟨(373386986577795967 : ℚ) / 1152921504606846976, (23337012300080617 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(1229280871175496215 : ℚ) / 1152921504606846976, (1229314940329131153 : ℚ) / 1152921504606846976⟩, ⟨(1201679923500651881 : ℚ) / 1152921504606846976, (1201699424034236619 : ℚ) / 1152921504606846976⟩, ⟨(172267406231959191 : ℚ) / 576460752303423488, (43067513389445805 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer34
  offsetRadius := (1510738882659 : ℚ) / 1152921504606846976
  inputRadius := (2114545261931333409 : ℚ) / 1152921504606846976
theorem tangent34_1_valid : DoubletonTangentSemantic.ResidualValid tangent34_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state36 : Doubleton 2 := { KAMCoreIIC0.Family.state36 with
  parameters := parameters
  remainderBox := ![⟨(-95314871 : ℚ) / 1152921504606846976, (95314869 : ℚ) / 1152921504606846976⟩, ⟨(-51101157 : ℚ) / 1152921504606846976, (12775289 : ℚ) / 288230376151711744⟩, ⟨(-11941275 : ℚ) / 1152921504606846976, (11941275 : ℚ) / 1152921504606846976⟩] }
def step35 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step35 with
  input := state35
  output := state36 }
theorem step35_valid : step35.Valid := by
  refine ⟨KAMCoreIIC0.Family.step35_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step35_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step35_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step35_accepted : step35.Accepted :=
  ⟨KAMCoreIIC0.Family.step35_accepted.1,step35_valid,KAMCoreIIC0.Family.step35_accepted.2.2⟩
theorem transfer35_valid : DoubletonTangentSemantic.CenterBounds step35
    KAMCoreIIPrecise.transfer35 := KAMCoreIIPrecise.transfer35_valid

def tangent35_0 : DoubletonTangent 2 where
  step := step35
  inputBox := ![⟨(2080069730313797897 : ℚ) / 1152921504606846976, (2080104887946897933 : ℚ) / 1152921504606846976⟩, ⟨(-1015406766685110673 : ℚ) / 1152921504606846976, (-507693250270891205 : ℚ) / 576460752303423488⟩, ⟨(-1436904284821 : ℚ) / 576460752303423488, (718452142415 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1113906220847472707 : ℚ) / 576460752303423488, (2227850942904863495 : ℚ) / 1152921504606846976⟩, ⟨(-64069098461077415 : ℚ) / 72057594037927936, (-512541979993340125 : ℚ) / 576460752303423488⟩, ⟨(-3018408460787 : ℚ) / 1152921504606846976, (3018408460801 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer35
  offsetRadius := (1583600911129 : ℚ) / 1152921504606846976
  inputRadius := (1521662351051630603 : ℚ) / 576460752303423488
theorem tangent35_0_valid : DoubletonTangentSemantic.ResidualValid tangent35_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent35_1 : DoubletonTangent 2 where
  step := step35
  inputBox := ![⟨(1229280871175496215 : ℚ) / 1152921504606846976, (1229314940329131153 : ℚ) / 1152921504606846976⟩, ⟨(1201679923500651881 : ℚ) / 1152921504606846976, (1201699424034236619 : ℚ) / 1152921504606846976⟩, ⟨(172267406231959191 : ℚ) / 576460752303423488, (43067513389445805 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1237500665203887255 : ℚ) / 1152921504606846976, (1237537791326464161 : ℚ) / 1152921504606846976⟩, ⟨(616376059404454233 : ℚ) / 576460752303423488, (1232772692281785507 : ℚ) / 1152921504606846976⟩, ⟨(317922116647618767 : ℚ) / 1152921504606846976, (317927520320930387 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer35
  offsetRadius := (1583600911129 : ℚ) / 1152921504606846976
  inputRadius := (2150160137974129501 : ℚ) / 1152921504606846976
theorem tangent35_1_valid : DoubletonTangentSemantic.ResidualValid tangent35_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state37 : Doubleton 2 := { KAMCoreIIC0.Family.state37 with
  parameters := parameters
  remainderBox := ![⟨(-25824391 : ℚ) / 288230376151711744, (12912195 : ℚ) / 144115188075855872⟩, ⟨(-53290137 : ℚ) / 1152921504606846976, (6661267 : ℚ) / 144115188075855872⟩, ⟨(-5985953 : ℚ) / 576460752303423488, (5985953 : ℚ) / 576460752303423488⟩] }
def step36 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step36 with
  input := state36
  output := state37 }
theorem step36_valid : step36.Valid := by
  refine ⟨KAMCoreIIC0.Family.step36_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step36_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step36_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step36_accepted : step36.Accepted :=
  ⟨KAMCoreIIC0.Family.step36_accepted.1,step36_valid,KAMCoreIIC0.Family.step36_accepted.2.2⟩
theorem transfer36_valid : DoubletonTangentSemantic.CenterBounds step36
    KAMCoreIIPrecise.transfer36 := KAMCoreIIPrecise.transfer36_valid

def tangent36_0 : DoubletonTangent 2 where
  step := step36
  inputBox := ![⟨(1113906220847472707 : ℚ) / 576460752303423488, (2227850942904863495 : ℚ) / 1152921504606846976⟩, ⟨(-64069098461077415 : ℚ) / 72057594037927936, (-512541979993340125 : ℚ) / 576460752303423488⟩, ⟨(-3018408460787 : ℚ) / 1152921504606846976, (3018408460801 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2383841403373220013 : ℚ) / 1152921504606846976, (2383883587798876989 : ℚ) / 1152921504606846976⟩, ⟨(-1034815280142480111 : ℚ) / 1152921504606846976, (-517396101695687777 : ℚ) / 576460752303423488⟩, ⟨(-3197604526841 : ℚ) / 1152921504606846976, (3197604526855 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer36
  offsetRadius := (1661695102983 : ℚ) / 1152921504606846976
  inputRadius := (407785578771819353 : ℚ) / 144115188075855872
theorem tangent36_0_valid : DoubletonTangentSemantic.ResidualValid tangent36_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent36_1 : DoubletonTangent 2 where
  step := step36
  inputBox := ![⟨(1237500665203887255 : ℚ) / 1152921504606846976, (1237537791326464161 : ℚ) / 1152921504606846976⟩, ⟨(616376059404454233 : ℚ) / 576460752303423488, (1232772692281785507 : ℚ) / 1152921504606846976⟩, ⟨(317922116647618767 : ℚ) / 1152921504606846976, (317927520320930387 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1244164110484372255 : ℚ) / 1152921504606846976, (1244204551091718871 : ℚ) / 1152921504606846976⟩, ⟨(1261066413608223833 : ℚ) / 1152921504606846976, (630544047375128013 : ℚ) / 576460752303423488⟩, ⟨(293483805281355387 : ℚ) / 1152921504606846976, (73372336096751289 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer36
  offsetRadius := (1661695102983 : ℚ) / 1152921504606846976
  inputRadius := (2184821522350401525 : ℚ) / 1152921504606846976
theorem tangent36_1_valid : DoubletonTangentSemantic.ResidualValid tangent36_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state38 : Doubleton 2 := { KAMCoreIIC0.Family.state38 with
  parameters := parameters
  remainderBox := ![⟨(-13986135 : ℚ) / 144115188075855872, (27972269 : ℚ) / 288230376151711744⟩, ⟨(-55515639 : ℚ) / 1152921504606846976, (27757819 : ℚ) / 576460752303423488⟩, ⟨(-1506831 : ℚ) / 144115188075855872, (12054647 : ℚ) / 1152921504606846976⟩] }
def step37 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step37 with
  input := state37
  output := state38 }
theorem step37_valid : step37.Valid := by
  refine ⟨KAMCoreIIC0.Family.step37_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step37_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step37_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step37_accepted : step37.Accepted :=
  ⟨KAMCoreIIC0.Family.step37_accepted.1,step37_valid,KAMCoreIIC0.Family.step37_accepted.2.2⟩
theorem transfer37_valid : DoubletonTangentSemantic.CenterBounds step37
    KAMCoreIIPrecise.transfer37 := KAMCoreIIPrecise.transfer37_valid

def tangent37_0 : DoubletonTangent 2 where
  step := step37
  inputBox := ![⟨(2383841403373220013 : ℚ) / 1152921504606846976, (2383883587798876989 : ℚ) / 1152921504606846976⟩, ⟨(-1034815280142480111 : ℚ) / 1152921504606846976, (-517396101695687777 : ℚ) / 576460752303423488⟩, ⟨(-3197604526841 : ℚ) / 1152921504606846976, (3197604526855 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(318548706119156847 : ℚ) / 144115188075855872, (1274217944115367997 : ℚ) / 576460752303423488⟩, ⟨(-1044225342496625477 : ℚ) / 1152921504606846976, (-1044200680437334537 : ℚ) / 1152921504606846976⟩, ⟨(-3415655315677 : ℚ) / 1152921504606846976, (1707827657843 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer37
  offsetRadius := (872699337971 : ℚ) / 576460752303423488
  inputRadius := (1749155386985646883 : ℚ) / 576460752303423488
theorem tangent37_0_valid : DoubletonTangentSemantic.ResidualValid tangent37_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent37_1 : DoubletonTangent 2 where
  step := step37
  inputBox := ![⟨(1244164110484372255 : ℚ) / 1152921504606846976, (1244204551091718871 : ℚ) / 1152921504606846976⟩, ⟨(1261066413608223833 : ℚ) / 1152921504606846976, (630544047375128013 : ℚ) / 576460752303423488⟩, ⟨(293483805281355387 : ℚ) / 1152921504606846976, (73372336096751289 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1249464239502061583 : ℚ) / 1152921504606846976, (1249508265751689891 : ℚ) / 1152921504606846976⟩, ⟨(160838277303067557 : ℚ) / 144115188075855872, (1286729040653638477 : ℚ) / 1152921504606846976⟩, ⟨(271111399946370131 : ℚ) / 1152921504606846976, (271117102546353787 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer37
  offsetRadius := (872699337971 : ℚ) / 576460752303423488
  inputRadius := (1109284352272299681 : ℚ) / 576460752303423488
theorem tangent37_1_valid : DoubletonTangentSemantic.ResidualValid tangent37_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state39 : Doubleton 2 := { KAMCoreIIC0.Family.state39 with
  parameters := parameters
  remainderBox := ![⟨(-121993135 : ℚ) / 1152921504606846976, (121993131 : ℚ) / 1152921504606846976⟩, ⟨(-28881315 : ℚ) / 576460752303423488, (57762627 : ℚ) / 1152921504606846976⟩, ⟨(-6095513 : ℚ) / 576460752303423488, (12191025 : ℚ) / 1152921504606846976⟩] }
def step38 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step38 with
  input := state38
  output := state39 }
theorem step38_valid : step38.Valid := by
  refine ⟨KAMCoreIIC0.Family.step38_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step38_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step38_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step38_accepted : step38.Accepted :=
  ⟨KAMCoreIIC0.Family.step38_accepted.1,step38_valid,KAMCoreIIC0.Family.step38_accepted.2.2⟩
theorem transfer38_valid : DoubletonTangentSemantic.CenterBounds step38
    KAMCoreIIPrecise.transfer38 := KAMCoreIIPrecise.transfer38_valid

def tangent38_0 : DoubletonTangent 2 where
  step := step38
  inputBox := ![⟨(318548706119156847 : ℚ) / 144115188075855872, (1274217944115367997 : ℚ) / 576460752303423488⟩, ⟨(-1044225342496625477 : ℚ) / 1152921504606846976, (-1044200680437334537 : ℚ) / 1152921504606846976⟩, ⟨(-3415655315677 : ℚ) / 1152921504606846976, (1707827657843 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(685457839421661477 : ℚ) / 288230376151711744, (685470608495399449 : ℚ) / 288230376151711744⟩, ⟨(-1053034025147978659 : ℚ) / 1152921504606846976, (-1053007640909281487 : ℚ) / 1152921504606846976⟩, ⟨(-3677391682885 : ℚ) / 1152921504606846976, (229836980181 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer38
  offsetRadius := (458782962169 : ℚ) / 288230376151711744
  inputRadius := (938144791672379227 : ℚ) / 288230376151711744
theorem tangent38_0_valid : DoubletonTangentSemantic.ResidualValid tangent38_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent38_1 : DoubletonTangent 2 where
  step := step38
  inputBox := ![⟨(1249464239502061583 : ℚ) / 1152921504606846976, (1249508265751689891 : ℚ) / 1152921504606846976⟩, ⟨(160838277303067557 : ℚ) / 144115188075855872, (1286729040653638477 : ℚ) / 1152921504606846976⟩, ⟨(271111399946370131 : ℚ) / 1152921504606846976, (271117102546353787 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(631453252819682463 : ℚ) / 576460752303423488, (631477378531413897 : ℚ) / 576460752303423488⟩, ⟨(1309694741896255387 : ℚ) / 1152921504606846976, (654859368449282949 : ℚ) / 576460752303423488⟩, ⟨(125335680831292839 : ℚ) / 576460752303423488, (62669314354446171 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer38
  offsetRadius := (458782962169 : ℚ) / 288230376151711744
  inputRadius := (140718059168680111 : ℚ) / 72057594037927936
theorem tangent38_1_valid : DoubletonTangentSemantic.ResidualValid tangent38_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state40 : Doubleton 2 := { KAMCoreIIC0.Family.state40 with
  parameters := parameters
  remainderBox := ![⟨(-134315933 : ℚ) / 1152921504606846976, (134315927 : ℚ) / 1152921504606846976⟩, ⟨(-30010935 : ℚ) / 576460752303423488, (15005467 : ℚ) / 288230376151711744⟩, ⟨(-6197871 : ℚ) / 576460752303423488, (12395741 : ℚ) / 1152921504606846976⟩] }
def step39 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step39 with
  input := state39
  output := state40 }
theorem step39_valid : step39.Valid := by
  refine ⟨KAMCoreIIC0.Family.step39_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step39_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step39_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step39_accepted : step39.Accepted :=
  ⟨KAMCoreIIC0.Family.step39_accepted.1,step39_valid,KAMCoreIIC0.Family.step39_accepted.2.2⟩
theorem transfer39_valid : DoubletonTangentSemantic.CenterBounds step39
    KAMCoreIIPrecise.transfer39 := KAMCoreIIPrecise.transfer39_valid

def tangent39_0 : DoubletonTangent 2 where
  step := step39
  inputBox := ![⟨(685457839421661477 : ℚ) / 288230376151711744, (685470608495399449 : ℚ) / 288230376151711744⟩, ⟨(-1053034025147978659 : ℚ) / 1152921504606846976, (-1053007640909281487 : ℚ) / 1152921504606846976⟩, ⟨(-3677391682885 : ℚ) / 1152921504606846976, (229836980181 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(2978975637118408677 : ℚ) / 1152921504606846976, (2979032682132697427 : ℚ) / 1152921504606846976⟩, ⟨(-530477705324415337 : ℚ) / 576460752303423488, (-1060927153026152183 : ℚ) / 1152921504606846976⟩, ⟨(-3988369817461 : ℚ) / 1152921504606846976, (3988369817477 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer39
  offsetRadius := (965679693449 : ℚ) / 576460752303423488
  inputRadius := (1006609486628106641 : ℚ) / 288230376151711744
theorem tangent39_0_valid : DoubletonTangentSemantic.ResidualValid tangent39_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent39_1 : DoubletonTangent 2 where
  step := step39
  inputBox := ![⟨(631453252819682463 : ℚ) / 576460752303423488, (631477378531413897 : ℚ) / 576460752303423488⟩, ⟨(1309694741896255387 : ℚ) / 1152921504606846976, (654859368449282949 : ℚ) / 576460752303423488⟩, ⟨(125335680831292839 : ℚ) / 576460752303423488, (62669314354446171 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1289385603298294303 : ℚ) / 1152921504606846976, (644719507485057799 : ℚ) / 576460752303423488⟩, ⟨(1330009015582044777 : ℚ) / 1152921504606846976, (1330034213033359893 : ℚ) / 1152921504606846976⟩, ⟨(232018448399923911 : ℚ) / 1152921504606846976, (58006142154142321 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer39
  offsetRadius := (965679693449 : ℚ) / 576460752303423488
  inputRadius := (2283718104160900601 : ℚ) / 1152921504606846976
theorem tangent39_1_valid : DoubletonTangentSemantic.ResidualValid tangent39_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
