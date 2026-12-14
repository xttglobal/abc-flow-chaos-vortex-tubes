/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxDomain
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state1 : Doubleton 2 := { KAMCoreIIC0.Family.state1 with
  parameters := parameters
  remainderBox := ![⟨(-127593 : ℚ) / 288230376151711744, (510371 : ℚ) / 1152921504606846976⟩, ⟨(-477107 : ℚ) / 1152921504606846976, (238553 : ℚ) / 576460752303423488⟩, ⟨(-252381 : ℚ) / 576460752303423488, (504761 : ℚ) / 1152921504606846976⟩] }
def step0 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step0 with
  input := state0
  output := state1 }
theorem step0_valid : step0.Valid := by
  refine ⟨KAMCoreIIC0.Family.step0_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step0_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step0_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step0_accepted : step0.Accepted :=
  ⟨KAMCoreIIC0.Family.step0_accepted.1,step0_valid,KAMCoreIIC0.Family.step0_accepted.2.2⟩
theorem transfer0_valid : DoubletonTangentSemantic.CenterBounds step0
    KAMCoreIIPrecise.transfer0 := KAMCoreIIPrecise.transfer0_valid

def tangent0_0 : DoubletonTangent 2 where
  step := step0
  inputBox := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (-1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(1193545525160044601 : ℚ) / 1152921504606846976, (1193545733085382293 : ℚ) / 1152921504606846976⟩, ⟨(-1153574669440890379 : ℚ) / 1152921504606846976, (-1153574469231314961 : ℚ) / 1152921504606846976⟩, ⟨(-25726758913 : ℚ) / 288230376151711744, (25726758919 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer0
  offsetRadius := (887207591923 : ℚ) / 1152921504606846976
  inputRadius := (1630477228166597777 : ℚ) / 1152921504606846976
theorem tangent0_0_valid : DoubletonTangentSemantic.ResidualValid tangent0_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent0_1 : DoubletonTangent 2 where
  step := step0
  inputBox := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  outputBox := ![⟨(1186092365649688015 : ℚ) / 1152921504606846976, (1186092573575025707 : ℚ) / 1152921504606846976⟩, ⟨(-40583868417873029 : ℚ) / 576460752303423488, (-81167536626170641 : ℚ) / 1152921504606846976⟩, ⟨(574720250623808269 : ℚ) / 576460752303423488, (574720353530843933 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer0
  offsetRadius := (887207591923 : ℚ) / 1152921504606846976
  inputRadius := (1630477228166597777 : ℚ) / 1152921504606846976
theorem tangent0_1_valid : DoubletonTangentSemantic.ResidualValid tangent0_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state2 : Doubleton 2 := { KAMCoreIIC0.Family.state2 with
  parameters := parameters
  remainderBox := ![⟨(-67783 : ℚ) / 72057594037927936, (67783 : ℚ) / 72057594037927936⟩, ⟨(-1032139 : ℚ) / 1152921504606846976, (1032139 : ℚ) / 1152921504606846976⟩, ⟨(-523775 : ℚ) / 576460752303423488, (261887 : ℚ) / 288230376151711744⟩] }
def step1 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step1 with
  input := state1
  output := state2 }
theorem step1_valid : step1.Valid := by
  refine ⟨KAMCoreIIC0.Family.step1_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step1_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step1_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step1_accepted : step1.Accepted :=
  ⟨KAMCoreIIC0.Family.step1_accepted.1,step1_valid,KAMCoreIIC0.Family.step1_accepted.2.2⟩
theorem transfer1_valid : DoubletonTangentSemantic.CenterBounds step1
    KAMCoreIIPrecise.transfer1 := KAMCoreIIPrecise.transfer1_valid

def tangent1_0 : DoubletonTangent 2 where
  step := step1
  inputBox := ![⟨(1193545525160044601 : ℚ) / 1152921504606846976, (1193545733085382293 : ℚ) / 1152921504606846976⟩, ⟨(-1153574669440890379 : ℚ) / 1152921504606846976, (-1153574469231314961 : ℚ) / 1152921504606846976⟩, ⟨(-25726758913 : ℚ) / 288230376151711744, (25726758919 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(616058066371635179 : ℚ) / 576460752303423488, (616058292372144185 : ℚ) / 576460752303423488⟩, ⟨(-1155214229129048467 : ℚ) / 1152921504606846976, (-1155213799175776619 : ℚ) / 1152921504606846976⟩, ⟨(-26955435951 : ℚ) / 144115188075855872, (215643487679 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer1
  offsetRadius := (458924340555 : ℚ) / 576460752303423488
  inputRadius := (830923680263641851 : ℚ) / 576460752303423488
theorem tangent1_0_valid : DoubletonTangentSemantic.ResidualValid tangent1_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent1_1 : DoubletonTangent 2 where
  step := step1
  inputBox := ![⟨(1186092365649688015 : ℚ) / 1152921504606846976, (1186092573575025707 : ℚ) / 1152921504606846976⟩, ⟨(-40583868417873029 : ℚ) / 576460752303423488, (-81167536626170641 : ℚ) / 1152921504606846976⟩, ⟨(574720250623808269 : ℚ) / 576460752303423488, (574720353530843933 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1208697650947671827 : ℚ) / 1152921504606846976, (1208698102221046513 : ℚ) / 1152921504606846976⟩, ⟨(-75691999313130165 : ℚ) / 576460752303423488, (-151383569350813985 : ℚ) / 1152921504606846976⟩, ⟨(1140571764061360115 : ℚ) / 1152921504606846976, (1140572194638780095 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer1
  offsetRadius := (458924340555 : ℚ) / 576460752303423488
  inputRadius := (207081443674196125 : ℚ) / 144115188075855872
theorem tangent1_1_valid : DoubletonTangentSemantic.ResidualValid tangent1_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state3 : Doubleton 2 := { KAMCoreIIC0.Family.state3 with
  parameters := parameters
  remainderBox := ![⟨(-217701 : ℚ) / 144115188075855872, (1741607 : ℚ) / 1152921504606846976⟩, ⟨(-832217 : ℚ) / 576460752303423488, (1664435 : ℚ) / 1152921504606846976⟩, ⟨(-205393 : ℚ) / 144115188075855872, (1643141 : ℚ) / 1152921504606846976⟩] }
def step2 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step2 with
  input := state2
  output := state3 }
theorem step2_valid : step2.Valid := by
  refine ⟨KAMCoreIIC0.Family.step2_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step2_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step2_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step2_accepted : step2.Accepted :=
  ⟨KAMCoreIIC0.Family.step2_accepted.1,step2_valid,KAMCoreIIC0.Family.step2_accepted.2.2⟩
theorem transfer2_valid : DoubletonTangentSemantic.CenterBounds step2
    KAMCoreIIPrecise.transfer2 := KAMCoreIIPrecise.transfer2_valid

def tangent2_0 : DoubletonTangent 2 where
  step := step2
  inputBox := ![⟨(616058066371635179 : ℚ) / 576460752303423488, (616058292372144185 : ℚ) / 576460752303423488⟩, ⟨(-1155214229129048467 : ℚ) / 1152921504606846976, (-1155213799175776619 : ℚ) / 1152921504606846976⟩, ⟨(-26955435951 : ℚ) / 144115188075855872, (215643487679 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1265341786455421613 : ℚ) / 1152921504606846976, (1265342514449089239 : ℚ) / 1152921504606846976⟩, ⟨(-18081529479384433 : ℚ) / 18014398509481984, (-289304300272514045 : ℚ) / 288230376151711744⟩, ⟨(-336322272323 : ℚ) / 1152921504606846976, (336322272441 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer2
  offsetRadius := (946480522211 : ℚ) / 1152921504606846976
  inputRadius := (848368221448619609 : ℚ) / 576460752303423488
theorem tangent2_0_valid : DoubletonTangentSemantic.ResidualValid tangent2_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent2_1 : DoubletonTangent 2 where
  step := step2
  inputBox := ![⟨(1208697650947671827 : ℚ) / 1152921504606846976, (1208698102221046513 : ℚ) / 1152921504606846976⟩, ⟨(-75691999313130165 : ℚ) / 576460752303423488, (-151383569350813985 : ℚ) / 1152921504606846976⟩, ⟨(1140571764061360115 : ℚ) / 1152921504606846976, (1140572194638780095 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1220295046898193661 : ℚ) / 1152921504606846976, (152536971457440401 : ℚ) / 144115188075855872⟩, ⟨(-52393198424824985 : ℚ) / 288230376151711744, (-209572111064730181 : ℚ) / 1152921504606846976⟩, ⟨(564178894083762791 : ℚ) / 576460752303423488, (564179228872124559 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer2
  offsetRadius := (946480522211 : ℚ) / 1152921504606846976
  inputRadius := (420103071064301425 : ℚ) / 288230376151711744
theorem tangent2_1_valid : DoubletonTangentSemantic.ResidualValid tangent2_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state4 : Doubleton 2 := { KAMCoreIIC0.Family.state4 with
  parameters := parameters
  remainderBox := ![⟨(-1227001 : ℚ) / 576460752303423488, (1227001 : ℚ) / 576460752303423488⟩, ⟨(-2332271 : ℚ) / 1152921504606846976, (2332271 : ℚ) / 1152921504606846976⟩, ⟨(-2259729 : ℚ) / 1152921504606846976, (2259727 : ℚ) / 1152921504606846976⟩] }
def step3 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step3 with
  input := state3
  output := state4 }
theorem step3_valid : step3.Valid := by
  refine ⟨KAMCoreIIC0.Family.step3_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step3_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step3_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step3_accepted : step3.Accepted :=
  ⟨KAMCoreIIC0.Family.step3_accepted.1,step3_valid,KAMCoreIIC0.Family.step3_accepted.2.2⟩
theorem transfer3_valid : DoubletonTangentSemantic.CenterBounds step3
    KAMCoreIIPrecise.transfer3 := KAMCoreIIPrecise.transfer3_valid

def tangent3_0 : DoubletonTangent 2 where
  step := step3
  inputBox := ![⟨(1265341786455421613 : ℚ) / 1152921504606846976, (1265342514449089239 : ℚ) / 1152921504606846976⟩, ⟨(-18081529479384433 : ℚ) / 18014398509481984, (-289304300272514045 : ℚ) / 288230376151711744⟩, ⟨(-336322272323 : ℚ) / 1152921504606846976, (336322272441 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1290027249410266945 : ℚ) / 1152921504606846976, (645014139026209831 : ℚ) / 576460752303423488⟩, ⟨(-1158810273117827967 : ℚ) / 1152921504606846976, (-1158809311737186245 : ℚ) / 1152921504606846976⟩, ⟨(-463227513833 : ℚ) / 1152921504606846976, (463227513967 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer3
  offsetRadius := (972011240617 : ℚ) / 1152921504606846976
  inputRadius := (866171131988127199 : ℚ) / 576460752303423488
theorem tangent3_0_valid : DoubletonTangentSemantic.ResidualValid tangent3_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent3_1 : DoubletonTangent 2 where
  step := step3
  inputBox := ![⟨(1220295046898193661 : ℚ) / 1152921504606846976, (152536971457440401 : ℚ) / 144115188075855872⟩, ⟨(-52393198424824985 : ℚ) / 288230376151711744, (-209572111064730181 : ℚ) / 1152921504606846976⟩, ⟨(564178894083762791 : ℚ) / 576460752303423488, (564179228872124559 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1220606616846212015 : ℚ) / 1152921504606846976, (1220607637060763379 : ℚ) / 1152921504606846976⟩, ⟨(-255009331680196319 : ℚ) / 1152921504606846976, (-255008377899287491 : ℚ) / 1152921504606846976⟩, ⟨(1114239232949389165 : ℚ) / 1152921504606846976, (278560037899407267 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer3
  offsetRadius := (972011240617 : ℚ) / 1152921504606846976
  inputRadius := (425194001391195509 : ℚ) / 288230376151711744
theorem tangent3_1_valid : DoubletonTangentSemantic.ResidualValid tangent3_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state5 : Doubleton 2 := { KAMCoreIIC0.Family.state5 with
  parameters := parameters
  remainderBox := ![⟨(-401841 : ℚ) / 144115188075855872, (3214729 : ℚ) / 1152921504606846976⟩, ⟨(-94495 : ℚ) / 36028797018963968, (3023839 : ℚ) / 1152921504606846976⟩, ⟨(-1451487 : ℚ) / 576460752303423488, (2902973 : ℚ) / 1152921504606846976⟩] }
def step4 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step4 with
  input := state4
  output := state5 }
theorem step4_valid : step4.Valid := by
  refine ⟨KAMCoreIIC0.Family.step4_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step4_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step4_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step4_accepted : step4.Accepted :=
  ⟨KAMCoreIIC0.Family.step4_accepted.1,step4_valid,KAMCoreIIC0.Family.step4_accepted.2.2⟩
theorem transfer4_valid : DoubletonTangentSemantic.CenterBounds step4
    KAMCoreIIPrecise.transfer4 := KAMCoreIIPrecise.transfer4_valid

def tangent4_0 : DoubletonTangent 2 where
  step := step4
  inputBox := ![⟨(1290027249410266945 : ℚ) / 1152921504606846976, (645014139026209831 : ℚ) / 576460752303423488⟩, ⟨(-1158810273117827967 : ℚ) / 1152921504606846976, (-1158809311737186245 : ℚ) / 1152921504606846976⟩, ⟨(-463227513833 : ℚ) / 1152921504606846976, (463227513967 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(325807473687380461 : ℚ) / 288230376151711744, (651615619245855859 : ℚ) / 576460752303423488⟩, ⟨(-579549516256558835 : ℚ) / 576460752303423488, (-1159097783048904209 : ℚ) / 1152921504606846976⟩, ⟨(-37398352907 : ℚ) / 72057594037927936, (598373646613 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer4
  offsetRadius := (993432605749 : ℚ) / 1152921504606846976
  inputRadius := (882981962419553317 : ℚ) / 576460752303423488
theorem tangent4_0_valid : DoubletonTangentSemantic.ResidualValid tangent4_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent4_1 : DoubletonTangent 2 where
  step := step4
  inputBox := ![⟨(1220606616846212015 : ℚ) / 1152921504606846976, (1220607637060763379 : ℚ) / 1152921504606846976⟩, ⟨(-255009331680196319 : ℚ) / 1152921504606846976, (-255008377899287491 : ℚ) / 1152921504606846976⟩, ⟨(1114239232949389165 : ℚ) / 1152921504606846976, (278560037899407267 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(302381147169951107 : ℚ) / 288230376151711744, (604762957757190701 : ℚ) / 576460752303423488⟩, ⟨(-287185745520558363 : ℚ) / 1152921504606846976, (-287184511149732119 : ℚ) / 1152921504606846976⟩, ⟨(1098963453918895535 : ℚ) / 1152921504606846976, (274741158772910911 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer4
  offsetRadius := (993432605749 : ℚ) / 1152921504606846976
  inputRadius := (429204089475790135 : ℚ) / 288230376151711744
theorem tangent4_1_valid : DoubletonTangentSemantic.ResidualValid tangent4_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state6 : Doubleton 2 := { KAMCoreIIC0.Family.state6 with
  parameters := parameters
  remainderBox := ![⟨(-1998391 : ℚ) / 576460752303423488, (3996781 : ℚ) / 1152921504606846976⟩, ⟨(-3715561 : ℚ) / 1152921504606846976, (3715559 : ℚ) / 1152921504606846976⟩, ⟨(-3572123 : ℚ) / 1152921504606846976, (3572121 : ℚ) / 1152921504606846976⟩] }
def step5 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step5 with
  input := state5
  output := state6 }
theorem step5_valid : step5.Valid := by
  refine ⟨KAMCoreIIC0.Family.step5_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step5_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step5_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step5_accepted : step5.Accepted :=
  ⟨KAMCoreIIC0.Family.step5_accepted.1,step5_valid,KAMCoreIIC0.Family.step5_accepted.2.2⟩
theorem transfer5_valid : DoubletonTangentSemantic.CenterBounds step5
    KAMCoreIIPrecise.transfer5 := KAMCoreIIPrecise.transfer5_valid

def tangent5_0 : DoubletonTangent 2 where
  step := step5
  inputBox := ![⟨(325807473687380461 : ℚ) / 288230376151711744, (651615619245855859 : ℚ) / 576460752303423488⟩, ⟨(-579549516256558835 : ℚ) / 576460752303423488, (-1159097783048904209 : ℚ) / 1152921504606846976⟩, ⟨(-37398352907 : ℚ) / 72057594037927936, (598373646613 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(162801733968209119 : ℚ) / 144115188075855872, (1302415534980890911 : ℚ) / 1152921504606846976⟩, ⟨(-578547028685152457 : ℚ) / 576460752303423488, (-1157092514344738081 : ℚ) / 1152921504606846976⟩, ⟨(-370221302583 : ℚ) / 576460752303423488, (185110651297 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer5
  offsetRadius := (504936491437 : ℚ) / 576460752303423488
  inputRadius := (448786324869425859 : ℚ) / 288230376151711744
theorem tangent5_0_valid : DoubletonTangentSemantic.ResidualValid tangent5_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent5_1 : DoubletonTangent 2 where
  step := step5
  inputBox := ![⟨(302381147169951107 : ℚ) / 288230376151711744, (604762957757190701 : ℚ) / 576460752303423488⟩, ⟨(-287185745520558363 : ℚ) / 1152921504606846976, (-287184511149732119 : ℚ) / 1152921504606846976⟩, ⟨(1098963453918895535 : ℚ) / 1152921504606846976, (274741158772910911 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(593570829918619245 : ℚ) / 576460752303423488, (1187143294236392793 : ℚ) / 1152921504606846976⟩, ⟨(-152892144976976179 : ℚ) / 576460752303423488, (-305782772586299083 : ℚ) / 1152921504606846976⟩, ⟨(541309222511489877 : ℚ) / 576460752303423488, (135327487403930393 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer5
  offsetRadius := (504936491437 : ℚ) / 576460752303423488
  inputRadius := (431938449115738757 : ℚ) / 288230376151711744
theorem tangent5_1_valid : DoubletonTangentSemantic.ResidualValid tangent5_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state7 : Doubleton 2 := { KAMCoreIIC0.Family.state7 with
  parameters := parameters
  remainderBox := ![⟨(-1184481 : ℚ) / 288230376151711744, (4737923 : ℚ) / 1152921504606846976⟩, ⟨(-34729 : ℚ) / 9007199254740992, (4445311 : ℚ) / 1152921504606846976⟩, ⟨(-4301105 : ℚ) / 1152921504606846976, (268819 : ℚ) / 72057594037927936⟩] }
def step6 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step6 with
  input := state6
  output := state7 }
theorem step6_valid : step6.Valid := by
  refine ⟨KAMCoreIIC0.Family.step6_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step6_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step6_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step6_accepted : step6.Accepted :=
  ⟨KAMCoreIIC0.Family.step6_accepted.1,step6_valid,KAMCoreIIC0.Family.step6_accepted.2.2⟩
theorem transfer6_valid : DoubletonTangentSemantic.CenterBounds step6
    KAMCoreIIPrecise.transfer6 := KAMCoreIIPrecise.transfer6_valid

def tangent6_0 : DoubletonTangent 2 where
  step := step6
  inputBox := ![⟨(162801733968209119 : ℚ) / 144115188075855872, (1302415534980890911 : ℚ) / 1152921504606846976⟩, ⟨(-578547028685152457 : ℚ) / 576460752303423488, (-1157092514344738081 : ℚ) / 1152921504606846976⟩, ⟨(-370221302583 : ℚ) / 576460752303423488, (185110651297 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1285609867787932895 : ℚ) / 1152921504606846976, (1285611845716990767 : ℚ) / 1152921504606846976⟩, ⟨(-1151709947077378757 : ℚ) / 1152921504606846976, (-575854055496483405 : ℚ) / 576460752303423488⟩, ⟨(-443510029021 : ℚ) / 576460752303423488, (6929844203 : ℚ) / 9007199254740992⟩]
  transfer := KAMCoreIIPrecise.transfer6
  offsetRadius := (127581706093 : ℚ) / 144115188075855872
  inputRadius := (908901224194853015 : ℚ) / 576460752303423488
theorem tangent6_0_valid : DoubletonTangentSemantic.ResidualValid tangent6_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent6_1 : DoubletonTangent 2 where
  step := step6
  inputBox := ![⟨(593570829918619245 : ℚ) / 576460752303423488, (1187143294236392793 : ℚ) / 1152921504606846976⟩, ⟨(-152892144976976179 : ℚ) / 576460752303423488, (-305782772586299083 : ℚ) / 1152921504606846976⟩, ⟨(541309222511489877 : ℚ) / 576460752303423488, (135327487403930393 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(576897415151644777 : ℚ) / 576460752303423488, (1153796764315250515 : ℚ) / 1152921504606846976⟩, ⟨(-310752175975842099 : ℚ) / 1152921504606846976, (-155375189588564967 : ℚ) / 576460752303423488⟩, ⟨(266190838778249005 : ℚ) / 288230376151711744, (1064765088110722161 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer6
  offsetRadius := (127581706093 : ℚ) / 144115188075855872
  inputRadius := (1733048828010788651 : ℚ) / 1152921504606846976
theorem tangent6_1_valid : DoubletonTangentSemantic.ResidualValid tangent6_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state8 : Doubleton 2 := { KAMCoreIIC0.Family.state8 with
  parameters := parameters
  remainderBox := ![⟨(-2726911 : ℚ) / 576460752303423488, (5453821 : ℚ) / 1152921504606846976⟩, ⟨(-5176723 : ℚ) / 1152921504606846976, (5176721 : ℚ) / 1152921504606846976⟩, ⟨(-2509055 : ℚ) / 576460752303423488, (2509055 : ℚ) / 576460752303423488⟩] }
def step7 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step7 with
  input := state7
  output := state8 }
theorem step7_valid : step7.Valid := by
  refine ⟨KAMCoreIIC0.Family.step7_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step7_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step7_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step7_accepted : step7.Accepted :=
  ⟨KAMCoreIIC0.Family.step7_accepted.1,step7_valid,KAMCoreIIC0.Family.step7_accepted.2.2⟩
theorem transfer7_valid : DoubletonTangentSemantic.CenterBounds step7
    KAMCoreIIPrecise.transfer7 := KAMCoreIIPrecise.transfer7_valid

def tangent7_0 : DoubletonTangent 2 where
  step := step7
  inputBox := ![⟨(1285609867787932895 : ℚ) / 1152921504606846976, (1285611845716990767 : ℚ) / 1152921504606846976⟩, ⟨(-1151709947077378757 : ℚ) / 1152921504606846976, (-575854055496483405 : ℚ) / 576460752303423488⟩, ⟨(-443510029021 : ℚ) / 576460752303423488, (6929844203 : ℚ) / 9007199254740992⟩]
  outputBox := ![⟨(1251585336123554905 : ℚ) / 1152921504606846976, (78224225436352217 : ℚ) / 72057594037927936⟩, ⟨(-285439809382330731 : ℚ) / 288230376151711744, (-1141757102816369409 : ℚ) / 1152921504606846976⟩, ⟨(-258621900787 : ℚ) / 288230376151711744, (258621900765 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer7
  offsetRadius := (1025342802955 : ℚ) / 1152921504606846976
  inputRadius := (1832330057287727481 : ℚ) / 1152921504606846976
theorem tangent7_0_valid : DoubletonTangentSemantic.ResidualValid tangent7_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent7_1 : DoubletonTangent 2 where
  step := step7
  inputBox := ![⟨(576897415151644777 : ℚ) / 576460752303423488, (1153796764315250515 : ℚ) / 1152921504606846976⟩, ⟨(-310752175975842099 : ℚ) / 1152921504606846976, (-155375189588564967 : ℚ) / 576460752303423488⟩, ⟨(266190838778249005 : ℚ) / 288230376151711744, (1064765088110722161 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(138763662078172015 : ℚ) / 144115188075855872, (1110111506256818169 : ℚ) / 1152921504606846976⟩, ⟨(-302442773583488433 : ℚ) / 1152921504606846976, (-302440694658512225 : ℚ) / 1152921504606846976⟩, ⟨(1044637039174114191 : ℚ) / 1152921504606846976, (1044639049985725111 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer7
  offsetRadius := (1025342802955 : ℚ) / 1152921504606846976
  inputRadius := (1732486437915260547 : ℚ) / 1152921504606846976
theorem tangent7_1_valid : DoubletonTangentSemantic.ResidualValid tangent7_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state9 : Doubleton 2 := { KAMCoreIIC0.Family.state9 with
  parameters := parameters
  remainderBox := ![⟨(-379225 : ℚ) / 72057594037927936, (379225 : ℚ) / 72057594037927936⟩, ⟨(-5960089 : ℚ) / 1152921504606846976, (745011 : ℚ) / 144115188075855872⟩, ⟨(-5734503 : ℚ) / 1152921504606846976, (5734503 : ℚ) / 1152921504606846976⟩] }
def step8 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step8 with
  input := state8
  output := state9 }
theorem step8_valid : step8.Valid := by
  refine ⟨KAMCoreIIC0.Family.step8_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step8_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step8_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step8_accepted : step8.Accepted :=
  ⟨KAMCoreIIC0.Family.step8_accepted.1,step8_valid,KAMCoreIIC0.Family.step8_accepted.2.2⟩
theorem transfer8_valid : DoubletonTangentSemantic.CenterBounds step8
    KAMCoreIIPrecise.transfer8 := KAMCoreIIPrecise.transfer8_valid

def tangent8_0 : DoubletonTangent 2 where
  step := step8
  inputBox := ![⟨(1251585336123554905 : ℚ) / 1152921504606846976, (78224225436352217 : ℚ) / 72057594037927936⟩, ⟨(-285439809382330731 : ℚ) / 288230376151711744, (-1141757102816369409 : ℚ) / 1152921504606846976⟩, ⟨(-258621900787 : ℚ) / 288230376151711744, (258621900765 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(75001443360981845 : ℚ) / 72057594037927936, (37500800563417801 : ℚ) / 36028797018963968⟩, ⟨(-1125953150209871321 : ℚ) / 1152921504606846976, (-140743837306766739 : ℚ) / 144115188075855872⟩, ⟨(-589109785999 : ℚ) / 576460752303423488, (589109785975 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer8
  offsetRadius := (511899296533 : ℚ) / 576460752303423488
  inputRadius := (1837680398756884715 : ℚ) / 1152921504606846976
theorem tangent8_0_valid : DoubletonTangentSemantic.ResidualValid tangent8_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent8_1 : DoubletonTangent 2 where
  step := step8
  inputBox := ![⟨(138763662078172015 : ℚ) / 144115188075855872, (1110111506256818169 : ℚ) / 1152921504606846976⟩, ⟨(-302442773583488433 : ℚ) / 1152921504606846976, (-302440694658512225 : ℚ) / 1152921504606846976⟩, ⟨(1044637039174114191 : ℚ) / 1152921504606846976, (1044639049985725111 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(528514410209130195 : ℚ) / 576460752303423488, (1057031265363244405 : ℚ) / 1152921504606846976⟩, ⟨(-281765530765026531 : ℚ) / 1152921504606846976, (-281763153979939941 : ℚ) / 1152921504606846976⟩, ⟨(510712108369730843 : ℚ) / 576460752303423488, (1021426496087947067 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer8
  offsetRadius := (511899296533 : ℚ) / 576460752303423488
  inputRadius := (1726238138801585661 : ℚ) / 1152921504606846976
theorem tangent8_1_valid : DoubletonTangentSemantic.ResidualValid tangent8_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state10 : Doubleton 2 := { KAMCoreIIC0.Family.state10 with
  parameters := parameters
  remainderBox := ![⟨(-6659293 : ℚ) / 1152921504606846976, (1664823 : ℚ) / 288230376151711744⟩, ⟨(-3380239 : ℚ) / 576460752303423488, (1690119 : ℚ) / 288230376151711744⟩, ⟨(-3213181 : ℚ) / 576460752303423488, (6426363 : ℚ) / 1152921504606846976⟩] }
def step9 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step9 with
  input := state9
  output := state10 }
theorem step9_valid : step9.Valid := by
  refine ⟨KAMCoreIIC0.Family.step9_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step9_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step9_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step9_accepted : step9.Accepted :=
  ⟨KAMCoreIIC0.Family.step9_accepted.1,step9_valid,KAMCoreIIC0.Family.step9_accepted.2.2⟩
theorem transfer9_valid : DoubletonTangentSemantic.CenterBounds step9
    KAMCoreIIPrecise.transfer9 := KAMCoreIIPrecise.transfer9_valid

def tangent9_0 : DoubletonTangent 2 where
  step := step9
  inputBox := ![⟨(75001443360981845 : ℚ) / 72057594037927936, (37500800563417801 : ℚ) / 36028797018963968⟩, ⟨(-1125953150209871321 : ℚ) / 1152921504606846976, (-140743837306766739 : ℚ) / 144115188075855872⟩, ⟨(-589109785999 : ℚ) / 576460752303423488, (589109785975 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1131692161003539175 : ℚ) / 1152921504606846976, (1131694924343351243 : ℚ) / 1152921504606846976⟩, ⟨(-1102935868389025241 : ℚ) / 1152921504606846976, (-551466545577545175 : ℚ) / 576460752303423488⟩, ⟨(-164142184483 : ℚ) / 144115188075855872, (656568737949 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer9
  offsetRadius := (254048920273 : ℚ) / 288230376151711744
  inputRadius := (1833408550647179051 : ℚ) / 1152921504606846976
theorem tangent9_0_valid : DoubletonTangentSemantic.ResidualValid tangent9_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent9_1 : DoubletonTangent 2 where
  step := step9
  inputBox := ![⟨(528514410209130195 : ℚ) / 576460752303423488, (1057031265363244405 : ℚ) / 1152921504606846976⟩, ⟨(-281765530765026531 : ℚ) / 1152921504606846976, (-281763153979939941 : ℚ) / 1152921504606846976⟩, ⟨(510712108369730843 : ℚ) / 576460752303423488, (1021426496087947067 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(248955097295603925 : ℚ) / 288230376151711744, (995823054898789125 : ℚ) / 1152921504606846976⟩, ⟨(-250276206708543617 : ℚ) / 1152921504606846976, (-250273525296647297 : ℚ) / 1152921504606846976⟩, ⟨(994539876420461407 : ℚ) / 1152921504606846976, (62158900386386205 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer9
  offsetRadius := (254048920273 : ℚ) / 288230376151711744
  inputRadius := (1714889569773520425 : ℚ) / 1152921504606846976
theorem tangent9_1_valid : DoubletonTangentSemantic.ResidualValid tangent9_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
