/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock3
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state41 : Doubleton 2 := { KAMCoreIIC0.Family.state41 with
  parameters := parameters
  remainderBox := ![⟨(-2309865 : ℚ) / 18014398509481984, (73915677 : ℚ) / 576460752303423488⟩, ⟨(-62268347 : ℚ) / 1152921504606846976, (31134173 : ℚ) / 576460752303423488⟩, ⟨(-3162111 : ℚ) / 288230376151711744, (3162111 : ℚ) / 288230376151711744⟩] }
def step40 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step40 with
  input := state40
  output := state41 }
theorem step40_valid : step40.Valid := by
  refine ⟨KAMCoreIIC0.Family.step40_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step40_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step40_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step40_accepted : step40.Accepted :=
  ⟨KAMCoreIIC0.Family.step40_accepted.1,step40_valid,KAMCoreIIC0.Family.step40_accepted.2.2⟩
theorem transfer40_valid : DoubletonTangentSemantic.CenterBounds step40
    KAMCoreIIPrecise.transfer40 := KAMCoreIIPrecise.transfer40_valid

def tangent40_0 : DoubletonTangent 2 where
  step := step40
  inputBox := ![⟨(2978975637118408677 : ℚ) / 1152921504606846976, (2979032682132697427 : ℚ) / 1152921504606846976⟩, ⟨(-530477705324415337 : ℚ) / 576460752303423488, (-1060927153026152183 : ℚ) / 1152921504606846976⟩, ⟨(-3988369817461 : ℚ) / 1152921504606846976, (3988369817477 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1617537229149518359 : ℚ) / 576460752303423488, (1617569107389209753 : ℚ) / 576460752303423488⟩, ⟨(-266931520313558223 : ℚ) / 288230376151711744, (-1067695782915875127 : ℚ) / 1152921504606846976⟩, ⟨(-4355031217507 : ℚ) / 1152921504606846976, (4355031217521 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer40
  offsetRadius := (1017296182825 : ℚ) / 576460752303423488
  inputRadius := (4321406232082214327 : ℚ) / 1152921504606846976
theorem tangent40_0_valid : DoubletonTangentSemantic.ResidualValid tangent40_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent40_1 : DoubletonTangent 2 where
  step := step40
  inputBox := ![⟨(1289385603298294303 : ℚ) / 1152921504606846976, (644719507485057799 : ℚ) / 576460752303423488⟩, ⟨(1330009015582044777 : ℚ) / 1152921504606846976, (1330034213033359893 : ℚ) / 1152921504606846976⟩, ⟨(232018448399923911 : ℚ) / 1152921504606846976, (58006142154142321 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(329112566085323023 : ℚ) / 288230376151711744, (658254682590908147 : ℚ) / 576460752303423488⟩, ⟨(673797651894655011 : ℚ) / 576460752303423488, (673810865628885389 : ℚ) / 576460752303423488⟩, ⟨(215004994279811783 : ℚ) / 1152921504606846976, (215011372042763753 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer40
  offsetRadius := (1017296182825 : ℚ) / 576460752303423488
  inputRadius := (2315442112491644903 : ℚ) / 1152921504606846976
theorem tangent40_1_valid : DoubletonTangentSemantic.ResidualValid tangent40_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state42 : Doubleton 2 := { KAMCoreIIC0.Family.state42 with
  parameters := parameters
  remainderBox := ![⟨(-162606759 : ℚ) / 1152921504606846976, (5081461 : ℚ) / 36028797018963968⟩, ⟨(-64523397 : ℚ) / 1152921504606846976, (64523395 : ℚ) / 1152921504606846976⟩, ⟨(-12970319 : ℚ) / 1152921504606846976, (12970319 : ℚ) / 1152921504606846976⟩] }
def step41 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step41 with
  input := state41
  output := state42 }
theorem step41_valid : step41.Valid := by
  refine ⟨KAMCoreIIC0.Family.step41_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step41_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step41_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step41_accepted : step41.Accepted :=
  ⟨KAMCoreIIC0.Family.step41_accepted.1,step41_valid,KAMCoreIIC0.Family.step41_accepted.2.2⟩
theorem transfer41_valid : DoubletonTangentSemantic.CenterBounds step41
    KAMCoreIIPrecise.transfer41 := KAMCoreIIPrecise.transfer41_valid

def tangent41_0 : DoubletonTangent 2 where
  step := step41
  inputBox := ![⟨(1617537229149518359 : ℚ) / 576460752303423488, (1617569107389209753 : ℚ) / 576460752303423488⟩, ⟨(-266931520313558223 : ℚ) / 288230376151711744, (-1067695782915875127 : ℚ) / 1152921504606846976⟩, ⟨(-4355031217507 : ℚ) / 1152921504606846976, (4355031217521 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3511418413455935109 : ℚ) / 1152921504606846976, (3511489716769133435 : ℚ) / 1152921504606846976⟩, ⟨(-8383681465069935 : ℚ) / 9007199254740992, (-16766854730902123 : ℚ) / 18014398509481984⟩, ⟨(-4784873880213 : ℚ) / 1152921504606846976, (4784873880229 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer41
  offsetRadius := (2145389506639 : ℚ) / 1152921504606846976
  inputRadius := (4639173441314196539 : ℚ) / 1152921504606846976
theorem tangent41_0_valid : DoubletonTangentSemantic.ResidualValid tangent41_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent41_1 : DoubletonTangent 2 where
  step := step41
  inputBox := ![⟨(329112566085323023 : ℚ) / 288230376151711744, (658254682590908147 : ℚ) / 576460752303423488⟩, ⟨(673797651894655011 : ℚ) / 576460752303423488, (673810865628885389 : ℚ) / 576460752303423488⟩, ⟨(215004994279811783 : ℚ) / 1152921504606846976, (215011372042763753 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1344432436944058257 : ℚ) / 1152921504606846976, (1344497801373635827 : ℚ) / 1152921504606846976⟩, ⟨(681192217081010121 : ℚ) / 576460752303423488, (1362412117222302795 : ℚ) / 1152921504606846976⟩, ⟨(99743511638852639 : ℚ) / 576460752303423488, (99746846830933985 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer41
  offsetRadius := (2145389506639 : ℚ) / 1152921504606846976
  inputRadius := (1173449595295197155 : ℚ) / 576460752303423488
theorem tangent41_1_valid : DoubletonTangentSemantic.ResidualValid tangent41_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state43 : Doubleton 2 := { KAMCoreIIC0.Family.state43 with
  parameters := parameters
  remainderBox := ![⟨(-89398283 : ℚ) / 576460752303423488, (178796559 : ℚ) / 1152921504606846976⟩, ⟨(-33372181 : ℚ) / 576460752303423488, (66744361 : ℚ) / 1152921504606846976⟩, ⟨(-6679727 : ℚ) / 576460752303423488, (13359453 : ℚ) / 1152921504606846976⟩] }
def step42 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step42 with
  input := state42
  output := state43 }
theorem step42_valid : step42.Valid := by
  refine ⟨KAMCoreIIC0.Family.step42_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step42_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step42_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step42_accepted : step42.Accepted :=
  ⟨KAMCoreIIC0.Family.step42_accepted.1,step42_valid,KAMCoreIIC0.Family.step42_accepted.2.2⟩
theorem transfer42_valid : DoubletonTangentSemantic.CenterBounds step42
    KAMCoreIIPrecise.transfer42 := KAMCoreIIPrecise.transfer42_valid

def tangent42_0 : DoubletonTangent 2 where
  step := step42
  inputBox := ![⟨(3511418413455935109 : ℚ) / 1152921504606846976, (3511489716769133435 : ℚ) / 1152921504606846976⟩, ⟨(-8383681465069935 : ℚ) / 9007199254740992, (-16766854730902123 : ℚ) / 18014398509481984⟩, ⟨(-4784873880213 : ℚ) / 1152921504606846976, (4784873880229 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1904682039276914007 : ℚ) / 576460752303423488, (3809443868167307843 : ℚ) / 1152921504606846976⟩, ⟨(-269227473606201943 : ℚ) / 288230376151711744, (-538437468228162331 : ℚ) / 576460752303423488⟩, ⟨(-2643319659753 : ℚ) / 576460752303423488, (5286639319525 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer42
  offsetRadius := (1132179221323 : ℚ) / 576460752303423488
  inputRadius := (4981598594868538357 : ℚ) / 1152921504606846976
theorem tangent42_0_valid : DoubletonTangentSemantic.ResidualValid tangent42_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent42_1 : DoubletonTangent 2 where
  step := step42
  inputBox := ![⟨(1344432436944058257 : ℚ) / 1152921504606846976, (1344497801373635827 : ℚ) / 1152921504606846976⟩, ⟨(681192217081010121 : ℚ) / 576460752303423488, (1362412117222302795 : ℚ) / 1152921504606846976⟩, ⟨(99743511638852639 : ℚ) / 576460752303423488, (99746846830933985 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1373711202005318029 : ℚ) / 1152921504606846976, (171722931622904089 : ℚ) / 144115188075855872⟩, ⟨(343576490731453717 : ℚ) / 288230376151711744, (687167462752422097 : ℚ) / 576460752303423488⟩, ⟨(185328012883977477 : ℚ) / 1152921504606846976, (46333753309795809 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer42
  offsetRadius := (1132179221323 : ℚ) / 576460752303423488
  inputRadius := (1189191290634779325 : ℚ) / 576460752303423488
theorem tangent42_1_valid : DoubletonTangentSemantic.ResidualValid tangent42_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state44 : Doubleton 2 := { KAMCoreIIC0.Family.state44 with
  parameters := parameters
  remainderBox := ![⟨(-12275387 : ℚ) / 72057594037927936, (24550773 : ℚ) / 144115188075855872⟩, ⟨(-68976251 : ℚ) / 1152921504606846976, (68976251 : ℚ) / 1152921504606846976⟩, ⟨(-6918955 : ℚ) / 576460752303423488, (6918955 : ℚ) / 576460752303423488⟩] }
def step43 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step43 with
  input := state43
  output := state44 }
theorem step43_valid : step43.Valid := by
  refine ⟨KAMCoreIIC0.Family.step43_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step43_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step43_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step43_accepted : step43.Accepted :=
  ⟨KAMCoreIIC0.Family.step43_accepted.1,step43_valid,KAMCoreIIC0.Family.step43_accepted.2.2⟩
theorem transfer43_valid : DoubletonTangentSemantic.CenterBounds step43
    KAMCoreIIPrecise.transfer43 := KAMCoreIIPrecise.transfer43_valid

def tangent43_0 : DoubletonTangent 2 where
  step := step43
  inputBox := ![⟨(1904682039276914007 : ℚ) / 576460752303423488, (3809443868167307843 : ℚ) / 1152921504606846976⟩, ⟨(-269227473606201943 : ℚ) / 288230376151711744, (-538437468228162331 : ℚ) / 576460752303423488⟩, ⟨(-2643319659753 : ℚ) / 576460752303423488, (5286639319525 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1032583988572405037 : ℚ) / 288230376151711744, (4130425286568917251 : ℚ) / 1152921504606846976⟩, ⟨(-539479534948829867 : ℚ) / 576460752303423488, (-539460723750069721 : ℚ) / 576460752303423488⟩, ⟨(-2935259480671 : ℚ) / 576460752303423488, (5870518961355 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer43
  offsetRadius := (1196078102165 : ℚ) / 576460752303423488
  inputRadius := (5350709003805780765 : ℚ) / 1152921504606846976
theorem tangent43_0_valid : DoubletonTangentSemantic.ResidualValid tangent43_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent43_1 : DoubletonTangent 2 where
  step := step43
  inputBox := ![⟨(1373711202005318029 : ℚ) / 1152921504606846976, (171722931622904089 : ℚ) / 144115188075855872⟩, ⟨(343576490731453717 : ℚ) / 288230376151711744, (687167462752422097 : ℚ) / 576460752303423488⟩, ⟨(185328012883977477 : ℚ) / 1152921504606846976, (46333753309795809 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1404709935770228629 : ℚ) / 1152921504606846976, (1404789747975915887 : ℚ) / 1152921504606846976⟩, ⟨(691650198000389369 : ℚ) / 576460752303423488, (1383330660963777951 : ℚ) / 1152921504606846976⟩, ⟨(172400978866289729 : ℚ) / 1152921504606846976, (172408349174188399 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer43
  offsetRadius := (1196078102165 : ℚ) / 576460752303423488
  inputRadius := (1205121805607579267 : ℚ) / 576460752303423488
theorem tangent43_1_valid : DoubletonTangentSemantic.ResidualValid tangent43_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state45 : Doubleton 2 := { KAMCoreIIC0.Family.state45 with
  parameters := parameters
  remainderBox := ![⟨(-107800901 : ℚ) / 576460752303423488, (215601795 : ℚ) / 1152921504606846976⟩, ⟨(-71173143 : ℚ) / 1152921504606846976, (35586571 : ℚ) / 576460752303423488⟩, ⟨(-7188813 : ℚ) / 576460752303423488, (7188813 : ℚ) / 576460752303423488⟩] }
def step44 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step44 with
  input := state44
  output := state45 }
theorem step44_valid : step44.Valid := by
  refine ⟨KAMCoreIIC0.Family.step44_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step44_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step44_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step44_accepted : step44.Accepted :=
  ⟨KAMCoreIIC0.Family.step44_accepted.1,step44_valid,KAMCoreIIC0.Family.step44_accepted.2.2⟩
theorem transfer44_valid : DoubletonTangentSemantic.CenterBounds step44
    KAMCoreIIPrecise.transfer44 := KAMCoreIIPrecise.transfer44_valid

def tangent44_0 : DoubletonTangent 2 where
  step := step44
  inputBox := ![⟨(1032583988572405037 : ℚ) / 288230376151711744, (4130425286568917251 : ℚ) / 1152921504606846976⟩, ⟨(-539479534948829867 : ℚ) / 576460752303423488, (-539460723750069721 : ℚ) / 576460752303423488⟩, ⟨(-2935259480671 : ℚ) / 576460752303423488, (5870518961355 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4475827685639848991 : ℚ) / 1152921504606846976, (4475927748113966103 : ℚ) / 1152921504606846976⟩, ⟨(-67446022946594661 : ℚ) / 72057594037927936, (-269773955197762129 : ℚ) / 288230376151711744⟩, ⟨(-3274191474931 : ℚ) / 576460752303423488, (6548382949877 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer44
  offsetRadius := (2529488702193 : ℚ) / 1152921504606846976
  inputRadius := (2874348796232032141 : ℚ) / 576460752303423488
theorem tangent44_0_valid : DoubletonTangentSemantic.ResidualValid tangent44_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent44_1 : DoubletonTangent 2 where
  step := step44
  inputBox := ![⟨(1404709935770228629 : ℚ) / 1152921504606846976, (1404789747975915887 : ℚ) / 1152921504606846976⟩, ⟨(691650198000389369 : ℚ) / 576460752303423488, (1383330660963777951 : ℚ) / 1152921504606846976⟩, ⟨(172400978866289729 : ℚ) / 1152921504606846976, (172408349174188399 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1437891558831967077 : ℚ) / 1152921504606846976, (1437979662000123665 : ℚ) / 1152921504606846976⟩, ⟨(1389328947590524745 : ℚ) / 1152921504606846976, (1389360537565252285 : ℚ) / 1152921504606846976⟩, ⟨(80294701805233823 : ℚ) / 576460752303423488, (160597186914959935 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer44
  offsetRadius := (2529488702193 : ℚ) / 1152921504606846976
  inputRadius := (2442894797820090881 : ℚ) / 1152921504606846976
theorem tangent44_1_valid : DoubletonTangentSemantic.ResidualValid tangent44_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state46 : Doubleton 2 := { KAMCoreIIC0.Family.state46 with
  parameters := parameters
  remainderBox := ![⟨(-118245707 : ℚ) / 576460752303423488, (118245703 : ℚ) / 576460752303423488⟩, ⟨(-573233 : ℚ) / 9007199254740992, (36686911 : ℚ) / 576460752303423488⟩, ⟨(-14982589 : ℚ) / 1152921504606846976, (14982589 : ℚ) / 1152921504606846976⟩] }
def step45 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step45 with
  input := state45
  output := state46 }
theorem step45_valid : step45.Valid := by
  refine ⟨KAMCoreIIC0.Family.step45_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step45_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step45_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step45_accepted : step45.Accepted :=
  ⟨KAMCoreIIC0.Family.step45_accepted.1,step45_valid,KAMCoreIIC0.Family.step45_accepted.2.2⟩
theorem transfer45_valid : DoubletonTangentSemantic.CenterBounds step45
    KAMCoreIIPrecise.transfer45 := KAMCoreIIPrecise.transfer45_valid

def tangent45_0 : DoubletonTangent 2 where
  step := step45
  inputBox := ![⟨(4475827685639848991 : ℚ) / 1152921504606846976, (4475927748113966103 : ℚ) / 1152921504606846976⟩, ⟨(-67446022946594661 : ℚ) / 72057594037927936, (-269773955197762129 : ℚ) / 288230376151711744⟩, ⟨(-3274191474931 : ℚ) / 576460752303423488, (6548382949877 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4847401540069307447 : ℚ) / 1152921504606846976, (2423756833643265659 : ℚ) / 576460752303423488⟩, ⟨(-538680568563959771 : ℚ) / 576460752303423488, (-1077317374411038941 : ℚ) / 1152921504606846976⟩, ⟨(-3667016786625 : ℚ) / 576460752303423488, (7334033573269 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer45
  offsetRadius := (2677109975241 : ℚ) / 1152921504606846976
  inputRadius := (6177917932184313585 : ℚ) / 1152921504606846976
theorem tangent45_0_valid : DoubletonTangentSemantic.ResidualValid tangent45_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent45_1 : DoubletonTangent 2 where
  step := step45
  inputBox := ![⟨(1437891558831967077 : ℚ) / 1152921504606846976, (1437979662000123665 : ℚ) / 1152921504606846976⟩, ⟨(1389328947590524745 : ℚ) / 1152921504606846976, (1389360537565252285 : ℚ) / 1152921504606846976⟩, ⟨(80294701805233823 : ℚ) / 576460752303423488, (160597186914959935 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(92109500914044505 : ℚ) / 72057594037927936, (736924598515825711 : ℚ) / 576460752303423488⟩, ⟨(1392380549840259799 : ℚ) / 1152921504606846976, (696206744133602715 : ℚ) / 576460752303423488⟩, ⟨(149787398118997183 : ℚ) / 1152921504606846976, (37448910258604179 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer45
  offsetRadius := (2677109975241 : ℚ) / 1152921504606846976
  inputRadius := (2476812658572055265 : ℚ) / 1152921504606846976
theorem tangent45_1_valid : DoubletonTangentSemantic.ResidualValid tangent45_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state47 : Doubleton 2 := { KAMCoreIIC0.Family.state47 with
  parameters := parameters
  remainderBox := ![⟨(-259221547 : ℚ) / 1152921504606846976, (129610769 : ℚ) / 576460752303423488⟩, ⟨(-75540059 : ℚ) / 1152921504606846976, (9442507 : ℚ) / 144115188075855872⟩, ⟨(-15655191 : ℚ) / 1152921504606846976, (15655191 : ℚ) / 1152921504606846976⟩] }
def step46 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step46 with
  input := state46
  output := state47 }
theorem step46_valid : step46.Valid := by
  refine ⟨KAMCoreIIC0.Family.step46_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step46_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step46_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step46_accepted : step46.Accepted :=
  ⟨KAMCoreIIC0.Family.step46_accepted.1,step46_valid,KAMCoreIIC0.Family.step46_accepted.2.2⟩
theorem transfer46_valid : DoubletonTangentSemantic.CenterBounds step46
    KAMCoreIIPrecise.transfer46 := KAMCoreIIPrecise.transfer46_valid

def tangent46_0 : DoubletonTangent 2 where
  step := step46
  inputBox := ![⟨(4847401540069307447 : ℚ) / 1152921504606846976, (2423756833643265659 : ℚ) / 576460752303423488⟩, ⟨(-538680568563959771 : ℚ) / 576460752303423488, (-1077317374411038941 : ℚ) / 1152921504606846976⟩, ⟨(-3667016786625 : ℚ) / 576460752303423488, (7334033573269 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5246684860313634625 : ℚ) / 1152921504606846976, (2623405275697083411 : ℚ) / 576460752303423488⟩, ⟨(-134199244872778971 : ℚ) / 144115188075855872, (-1073546649373325969 : ℚ) / 1152921504606846976⟩, ⟨(-8243483099613 : ℚ) / 1152921504606846976, (515217693727 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer46
  offsetRadius := (1417909645039 : ℚ) / 576460752303423488
  inputRadius := (1660218960831390383 : ℚ) / 288230376151711744
theorem tangent46_0_valid : DoubletonTangentSemantic.ResidualValid tangent46_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent46_1 : DoubletonTangent 2 where
  step := step46
  inputBox := ![⟨(92109500914044505 : ℚ) / 72057594037927936, (736924598515825711 : ℚ) / 576460752303423488⟩, ⟨(1392380549840259799 : ℚ) / 1152921504606846976, (696206744133602715 : ℚ) / 576460752303423488⟩, ⟨(149787398118997183 : ℚ) / 1152921504606846976, (37448910258604179 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1512812194770336203 : ℚ) / 1152921504606846976, (1512919306845436161 : ℚ) / 1152921504606846976⟩, ⟨(696238019481229259 : ℚ) / 576460752303423488, (1392510351348957885 : ℚ) / 1152921504606846976⟩, ⟨(139899379002613011 : ℚ) / 1152921504606846976, (69954066152541905 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer46
  offsetRadius := (1417909645039 : ℚ) / 576460752303423488
  inputRadius := (157033736835180881 : ℚ) / 72057594037927936
theorem tangent46_1_valid : DoubletonTangentSemantic.ResidualValid tangent46_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state48 : Doubleton 2 := { KAMCoreIIC0.Family.state48 with
  parameters := parameters
  remainderBox := ![⟨(-283884411 : ℚ) / 1152921504606846976, (141942201 : ℚ) / 576460752303423488⟩, ⟨(-19422315 : ℚ) / 288230376151711744, (38844629 : ℚ) / 576460752303423488⟩, ⟨(-8242007 : ℚ) / 576460752303423488, (16484015 : ℚ) / 1152921504606846976⟩] }
def step47 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step47 with
  input := state47
  output := state48 }
theorem step47_valid : step47.Valid := by
  refine ⟨KAMCoreIIC0.Family.step47_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step47_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step47_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step47_accepted : step47.Accepted :=
  ⟨KAMCoreIIC0.Family.step47_accepted.1,step47_valid,KAMCoreIIC0.Family.step47_accepted.2.2⟩
theorem transfer47_valid : DoubletonTangentSemantic.CenterBounds step47
    KAMCoreIIPrecise.transfer47 := KAMCoreIIPrecise.transfer47_valid

def tangent47_0 : DoubletonTangent 2 where
  step := step47
  inputBox := ![⟨(5246684860313634625 : ℚ) / 1152921504606846976, (2623405275697083411 : ℚ) / 576460752303423488⟩, ⟨(-134199244872778971 : ℚ) / 144115188075855872, (-1073546649373325969 : ℚ) / 1152921504606846976⟩, ⟨(-8243483099613 : ℚ) / 1152921504606846976, (515217693727 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(5675361931717569845 : ℚ) / 1152921504606846976, (5675502869667060859 : ℚ) / 1152921504606846976⟩, ⟨(-1067834575718690049 : ℚ) / 1152921504606846976, (-1067783344616496257 : ℚ) / 1152921504606846976⟩, ⟨(-582177936433 : ℚ) / 72057594037927936, (9314846982951 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer47
  offsetRadius := (3006456580895 : ℚ) / 1152921504606846976
  inputRadius := (7140216149083736861 : ℚ) / 1152921504606846976
theorem tangent47_0_valid : DoubletonTangentSemantic.ResidualValid tangent47_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent47_1 : DoubletonTangent 2 where
  step := step47
  inputBox := ![⟨(1512812194770336203 : ℚ) / 1152921504606846976, (1512919306845436161 : ℚ) / 1152921504606846976⟩, ⟨(696238019481229259 : ℚ) / 576460752303423488, (1392510351348957885 : ℚ) / 1152921504606846976⟩, ⟨(139899379002613011 : ℚ) / 1152921504606846976, (69954066152541905 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(777804279067906325 : ℚ) / 576460752303423488, (1555726516138470427 : ℚ) / 1152921504606846976⟩, ⟨(694834816752528389 : ℚ) / 576460752303423488, (347426337213228599 : ℚ) / 288230376151711744⟩, ⟨(65557627314393109 : ℚ) / 576460752303423488, (131124593580825809 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer47
  offsetRadius := (3006456580895 : ℚ) / 1152921504606846976
  inputRadius := (1275342837026817453 : ℚ) / 576460752303423488
theorem tangent47_1_valid : DoubletonTangentSemantic.ResidualValid tangent47_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state49 : Doubleton 2 := { KAMCoreIIC0.Family.state49 with
  parameters := parameters
  remainderBox := ![⟨(-310660197 : ℚ) / 1152921504606846976, (77665047 : ℚ) / 288230376151711744⟩, ⟨(-79835695 : ℚ) / 1152921504606846976, (79835693 : ℚ) / 1152921504606846976⟩, ⟨(-8713969 : ℚ) / 576460752303423488, (4356985 : ℚ) / 288230376151711744⟩] }
def step48 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step48 with
  input := state48
  output := state49 }
theorem step48_valid : step48.Valid := by
  refine ⟨KAMCoreIIC0.Family.step48_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step48_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step48_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step48_accepted : step48.Accepted :=
  ⟨KAMCoreIIC0.Family.step48_accepted.1,step48_valid,KAMCoreIIC0.Family.step48_accepted.2.2⟩
theorem transfer48_valid : DoubletonTangentSemantic.CenterBounds step48
    KAMCoreIIPrecise.transfer48 := KAMCoreIIPrecise.transfer48_valid

def tangent48_0 : DoubletonTangent 2 where
  step := step48
  inputBox := ![⟨(5675361931717569845 : ℚ) / 1152921504606846976, (5675502869667060859 : ℚ) / 1152921504606846976⟩, ⟨(-1067834575718690049 : ℚ) / 1152921504606846976, (-1067783344616496257 : ℚ) / 1152921504606846976⟩, ⟨(-582177936433 : ℚ) / 72057594037927936, (9314846982951 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1533789854433365789 : ℚ) / 288230376151711744, (6135317490514669119 : ℚ) / 1152921504606846976⟩, ⟨(-1060118454666960825 : ℚ) / 1152921504606846976, (-1060062876760420627 : ℚ) / 1152921504606846976⟩, ⟨(-10575884302077 : ℚ) / 1152921504606846976, (10575884302109 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer48
  offsetRadius := (3189895683231 : ℚ) / 1152921504606846976
  inputRadius := (7678702824376746169 : ℚ) / 1152921504606846976
theorem tangent48_0_valid : DoubletonTangentSemantic.ResidualValid tangent48_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent48_1 : DoubletonTangent 2 where
  step := step48
  inputBox := ![⟨(777804279067906325 : ℚ) / 576460752303423488, (1555726516138470427 : ℚ) / 1152921504606846976⟩, ⟨(694834816752528389 : ℚ) / 576460752303423488, (347426337213228599 : ℚ) / 288230376151711744⟩, ⟨(65557627314393109 : ℚ) / 576460752303423488, (131124593580825809 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1602682668278753665 : ℚ) / 1152921504606846976, (1602812457936085827 : ℚ) / 1152921504606846976⟩, ⟨(346011995452494791 : ℚ) / 288230376151711744, (692042567089302283 : ℚ) / 576460752303423488⟩, ⟨(61645337706234873 : ℚ) / 576460752303423488, (123300683654091669 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer48
  offsetRadius := (3189895683231 : ℚ) / 1152921504606846976
  inputRadius := (2591925575537515065 : ℚ) / 1152921504606846976
theorem tangent48_1_valid : DoubletonTangentSemantic.ResidualValid tangent48_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state50 : Doubleton 2 := { KAMCoreIIC0.Family.state50 with
  parameters := parameters
  remainderBox := ![⟨(-84910127 : ℚ) / 288230376151711744, (169820249 : ℚ) / 576460752303423488⟩, ⟨(-81981373 : ℚ) / 1152921504606846976, (40990685 : ℚ) / 576460752303423488⟩, ⟨(-1154911 : ℚ) / 72057594037927936, (9239289 : ℚ) / 576460752303423488⟩] }
def step49 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step49 with
  input := state49
  output := state50 }
theorem step49_valid : step49.Valid := by
  refine ⟨KAMCoreIIC0.Family.step49_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step49_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step49_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step49_accepted : step49.Accepted :=
  ⟨KAMCoreIIC0.Family.step49_accepted.1,step49_valid,KAMCoreIIC0.Family.step49_accepted.2.2⟩
theorem transfer49_valid : DoubletonTangentSemantic.CenterBounds step49
    KAMCoreIIPrecise.transfer49 := KAMCoreIIPrecise.transfer49_valid

def tangent49_0 : DoubletonTangent 2 where
  step := step49
  inputBox := ![⟨(1533789854433365789 : ℚ) / 288230376151711744, (6135317490514669119 : ℚ) / 1152921504606846976⟩, ⟨(-1060118454666960825 : ℚ) / 1152921504606846976, (-1060062876760420627 : ℚ) / 1152921504606846976⟩, ⟨(-10575884302077 : ℚ) / 1152921504606846976, (10575884302109 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(6627823219499160385 : ℚ) / 1152921504606846976, (1657000135689277165 : ℚ) / 288230376151711744⟩, ⟨(-525256121356611221 : ℚ) / 576460752303423488, (-525225917352126973 : ℚ) / 576460752303423488⟩, ⟨(-6022885168301 : ℚ) / 576460752303423488, (6022885168313 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer49
  offsetRadius := (3387034096025 : ℚ) / 1152921504606846976
  inputRadius := (8259190368853322775 : ℚ) / 1152921504606846976
theorem tangent49_0_valid : DoubletonTangentSemantic.ResidualValid tangent49_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent49_1 : DoubletonTangent 2 where
  step := step49
  inputBox := ![⟨(1602682668278753665 : ℚ) / 1152921504606846976, (1602812457936085827 : ℚ) / 1152921504606846976⟩, ⟨(346011995452494791 : ℚ) / 288230376151711744, (692042567089302283 : ℚ) / 576460752303423488⟩, ⟨(61645337706234873 : ℚ) / 576460752303423488, (123300683654091669 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(413642450105911589 : ℚ) / 288230376151711744, (1654712480365256795 : ℚ) / 1152921504606846976⟩, ⟨(1375727179210305013 : ℚ) / 1152921504606846976, (687882904684716069 : ℚ) / 576460752303423488⟩, ⟨(1815191197131535 : ℚ) / 18014398509481984, (29045748890605695 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer49
  offsetRadius := (3387034096025 : ℚ) / 1152921504606846976
  inputRadius := (2636996749616136921 : ℚ) / 1152921504606846976
theorem tangent49_1_valid : DoubletonTangentSemantic.ResidualValid tangent49_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
