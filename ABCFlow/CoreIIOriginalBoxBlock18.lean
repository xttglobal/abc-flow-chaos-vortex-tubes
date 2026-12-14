/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock17
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state181 : Doubleton 2 := { KAMCoreIIC0.Family.state181 with
  parameters := parameters
  remainderBox := ![⟨(-14668471963 : ℚ) / 1152921504606846976, (7334236007 : ℚ) / 576460752303423488⟩, ⟨(-3785920147 : ℚ) / 1152921504606846976, (3785920115 : ℚ) / 1152921504606846976⟩, ⟨(-3466920579 : ℚ) / 1152921504606846976, (866730145 : ℚ) / 288230376151711744⟩] }
def step180 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step180 with
  input := state180
  output := state181 }
theorem step180_valid : step180.Valid := by
  refine ⟨KAMCoreIIC0.Family.step180_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step180_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step180_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step180_accepted : step180.Accepted :=
  ⟨KAMCoreIIC0.Family.step180_accepted.1,step180_valid,KAMCoreIIC0.Family.step180_accepted.2.2⟩
theorem transfer180_valid : DoubletonTangentSemantic.CenterBounds step180
    KAMCoreIIPrecise.transfer180 := KAMCoreIIPrecise.transfer180_valid

def tangent180_0 : DoubletonTangent 2 where
  step := step180
  inputBox := ![⟨(5513845024384326187 : ℚ) / 1152921504606846976, (696350406279800551 : ℚ) / 144115188075855872⟩, ⟨(-155803370375652511 : ℚ) / 576460752303423488, (-148746934708144117 : ℚ) / 576460752303423488⟩, ⟨(-3020142876928215 : ℚ) / 576460752303423488, (6040285753857079 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2770726630218731227 : ℚ) / 576460752303423488, (699941089277174071 : ℚ) / 144115188075855872⟩, ⟨(-297687620474346935 : ℚ) / 1152921504606846976, (-283032246705705483 : ℚ) / 1152921504606846976⟩, ⟨(-6355707538474241 : ℚ) / 1152921504606846976, (6355707538474929 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer180
  offsetRadius := (3386598841971 : ℚ) / 1152921504606846976
  inputRadius := (1121381746215705777 : ℚ) / 144115188075855872
theorem tangent180_0_valid : DoubletonTangentSemantic.ResidualValid tangent180_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent180_1 : DoubletonTangent 2 where
  step := step180
  inputBox := ![⟨(546537336274039389 : ℚ) / 576460752303423488, (1104479337735358267 : ℚ) / 1152921504606846976⟩, ⟨(308021925521840807 : ℚ) / 1152921504606846976, (310969029347884849 : ℚ) / 1152921504606846976⟩, ⟨(117509540750590783 : ℚ) / 288230376151711744, (472784481214587953 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(133687130973671421 : ℚ) / 144115188075855872, (1081138513637138655 : ℚ) / 1152921504606846976⟩, ⟨(170084466124517731 : ℚ) / 576460752303423488, (171625731693584673 : ℚ) / 576460752303423488⟩, ⟨(61798013053587441 : ℚ) / 144115188075855872, (124318439856110129 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer180
  offsetRadius := (3386598841971 : ℚ) / 1152921504606846976
  inputRadius := (1907575003143634193 : ℚ) / 1152921504606846976
theorem tangent180_1_valid : DoubletonTangentSemantic.ResidualValid tangent180_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state182 : Doubleton 2 := { KAMCoreIIC0.Family.state182 with
  parameters := parameters
  remainderBox := ![⟨(-467290785 : ℚ) / 36028797018963968, (14953305173 : ℚ) / 1152921504606846976⟩, ⟨(-495860145 : ℚ) / 144115188075855872, (1983440565 : ℚ) / 576460752303423488⟩, ⟨(-1806566989 : ℚ) / 576460752303423488, (903283495 : ℚ) / 288230376151711744⟩] }
def step181 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step181 with
  input := state181
  output := state182 }
theorem step181_valid : step181.Valid := by
  refine ⟨KAMCoreIIC0.Family.step181_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step181_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step181_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step181_accepted : step181.Accepted :=
  ⟨KAMCoreIIC0.Family.step181_accepted.1,step181_valid,KAMCoreIIC0.Family.step181_accepted.2.2⟩
theorem transfer181_valid : DoubletonTangentSemantic.CenterBounds step181
    KAMCoreIIPrecise.transfer181 := KAMCoreIIPrecise.transfer181_valid

def tangent181_0 : DoubletonTangent 2 where
  step := step181
  inputBox := ![⟨(2770726630218731227 : ℚ) / 576460752303423488, (699941089277174071 : ℚ) / 144115188075855872⟩, ⟨(-297687620474346935 : ℚ) / 1152921504606846976, (-283032246705705483 : ℚ) / 1152921504606846976⟩, ⟨(-6355707538474241 : ℚ) / 1152921504606846976, (6355707538474929 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1389617894305122723 : ℚ) / 288230376151711744, (5617633186384850955 : ℚ) / 1152921504606846976⟩, ⟨(-284923873499659107 : ℚ) / 1152921504606846976, (-134821291365166249 : ℚ) / 576460752303423488⟩, ⟨(-3311124683228345 : ℚ) / 576460752303423488, (3311124683228701 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer181
  offsetRadius := (3349816093967 : ℚ) / 1152921504606846976
  inputRadius := (8909390719817206997 : ℚ) / 1152921504606846976
theorem tangent181_0_valid : DoubletonTangentSemantic.ResidualValid tangent181_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent181_1 : DoubletonTangent 2 where
  step := step181
  inputBox := ![⟨(133687130973671421 : ℚ) / 144115188075855872, (1081138513637138655 : ℚ) / 1152921504606846976⟩, ⟨(170084466124517731 : ℚ) / 576460752303423488, (171625731693584673 : ℚ) / 576460752303423488⟩, ⟨(61798013053587441 : ℚ) / 144115188075855872, (124318439856110129 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1040835979134802709 : ℚ) / 1152921504606846976, (1052709987987500743 : ℚ) / 1152921504606846976⟩, ⟨(187339462080027105 : ℚ) / 576460752303423488, (188957438992467029 : ℚ) / 576460752303423488⟩, ⟨(514915916724681439 : ℚ) / 1152921504606846976, (517926667392580349 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer181
  offsetRadius := (3349816093967 : ℚ) / 1152921504606846976
  inputRadius := (1871892375428588847 : ℚ) / 1152921504606846976
theorem tangent181_1_valid : DoubletonTangentSemantic.ResidualValid tangent181_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state183 : Doubleton 2 := { KAMCoreIIC0.Family.state183 with
  parameters := parameters
  remainderBox := ![⟨(-15235196005 : ℚ) / 1152921504606846976, (15235196061 : ℚ) / 1152921504606846976⟩, ⟨(-4158963565 : ℚ) / 1152921504606846976, (259935221 : ℚ) / 72057594037927936⟩, ⟨(-1862397229 : ℚ) / 576460752303423488, (3724794461 : ℚ) / 1152921504606846976⟩] }
def step182 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step182 with
  input := state182
  output := state183 }
theorem step182_valid : step182.Valid := by
  refine ⟨KAMCoreIIC0.Family.step182_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step182_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step182_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step182_accepted : step182.Accepted :=
  ⟨KAMCoreIIC0.Family.step182_accepted.1,step182_valid,KAMCoreIIC0.Family.step182_accepted.2.2⟩
theorem transfer182_valid : DoubletonTangentSemantic.CenterBounds step182
    KAMCoreIIPrecise.transfer182 := KAMCoreIIPrecise.transfer182_valid

def tangent182_0 : DoubletonTangent 2 where
  step := step182
  inputBox := ![⟨(1389617894305122723 : ℚ) / 288230376151711744, (5617633186384850955 : ℚ) / 1152921504606846976⟩, ⟨(-284923873499659107 : ℚ) / 1152921504606846976, (-134821291365166249 : ℚ) / 576460752303423488⟩, ⟨(-3311124683228345 : ℚ) / 576460752303423488, (3311124683228701 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5565212481359983645 : ℚ) / 1152921504606846976, (43948765341760619 : ℚ) / 9007199254740992⟩, ⟨(-273124245670935773 : ℚ) / 1152921504606846976, (-257173895069524775 : ℚ) / 1152921504606846976⟩, ⟨(-6825373853841411 : ℚ) / 1152921504606846976, (3412686926921067 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer182
  offsetRadius := (3311440869639 : ℚ) / 1152921504606846976
  inputRadius := (8846406353350416889 : ℚ) / 1152921504606846976
theorem tangent182_0_valid : DoubletonTangentSemantic.ResidualValid tangent182_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent182_1 : DoubletonTangent 2 where
  step := step182
  inputBox := ![⟨(1040835979134802709 : ℚ) / 1152921504606846976, (1052709987987500743 : ℚ) / 1152921504606846976⟩, ⟨(187339462080027105 : ℚ) / 576460752303423488, (188957438992467029 : ℚ) / 576460752303423488⟩, ⟨(514915916724681439 : ℚ) / 1152921504606846976, (517926667392580349 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1006800662470579651 : ℚ) / 1152921504606846976, (509452859934133755 : ℚ) / 576460752303423488⟩, ⟨(205060105417531953 : ℚ) / 576460752303423488, (413518575059921531 : ℚ) / 1152921504606846976⟩, ⟨(132627034498973211 : ℚ) / 288230376151711744, (533611135338664275 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer182
  offsetRadius := (3311440869639 : ℚ) / 1152921504606846976
  inputRadius := (1836355917951561747 : ℚ) / 1152921504606846976
theorem tangent182_1_valid : DoubletonTangentSemantic.ResidualValid tangent182_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state184 : Doubleton 2 := { KAMCoreIIC0.Family.state184 with
  parameters := parameters
  remainderBox := ![⟨(-7758692613 : ℚ) / 576460752303423488, (15517385283 : ℚ) / 1152921504606846976⟩, ⟨(-4349601801 : ℚ) / 1152921504606846976, (2174800887 : ℚ) / 576460752303423488⟩, ⟨(-1898027449 : ℚ) / 576460752303423488, (1898027451 : ℚ) / 576460752303423488⟩] }
def step183 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step183 with
  input := state183
  output := state184 }
theorem step183_valid : step183.Valid := by
  refine ⟨KAMCoreIIC0.Family.step183_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step183_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step183_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step183_accepted : step183.Accepted :=
  ⟨KAMCoreIIC0.Family.step183_accepted.1,step183_valid,KAMCoreIIC0.Family.step183_accepted.2.2⟩
theorem transfer183_valid : DoubletonTangentSemantic.CenterBounds step183
    KAMCoreIIPrecise.transfer183 := KAMCoreIIPrecise.transfer183_valid

def tangent183_0 : DoubletonTangent 2 where
  step := step183
  inputBox := ![⟨(5565212481359983645 : ℚ) / 1152921504606846976, (43948765341760619 : ℚ) / 9007199254740992⟩, ⟨(-273124245670935773 : ℚ) / 1152921504606846976, (-257173895069524775 : ℚ) / 1152921504606846976⟩, ⟨(-6825373853841411 : ℚ) / 1152921504606846976, (3412686926921067 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(43452488785939303 : ℚ) / 9007199254740992, (5623209833969346279 : ℚ) / 1152921504606846976⟩, ⟨(-262101938775204669 : ℚ) / 1152921504606846976, (-122742879153034687 : ℚ) / 576460752303423488⟩, ⟨(-6954381088134363 : ℚ) / 1152921504606846976, (108662204502111 : ℚ) / 18014398509481984⟩]
  transfer := KAMCoreIIPrecise.transfer183
  offsetRadius := (102237493491 : ℚ) / 36028797018963968
  inputRadius := (8782970054875133977 : ℚ) / 1152921504606846976
theorem tangent183_0_valid : DoubletonTangentSemantic.ResidualValid tangent183_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent183_1 : DoubletonTangent 2 where
  step := step183
  inputBox := ![⟨(1006800662470579651 : ℚ) / 1152921504606846976, (509452859934133755 : ℚ) / 576460752303423488⟩, ⟨(205060105417531953 : ℚ) / 576460752303423488, (413518575059921531 : ℚ) / 1152921504606846976⟩, ⟨(132627034498973211 : ℚ) / 288230376151711744, (533611135338664275 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(483540368593677805 : ℚ) / 576460752303423488, (979417999080077129 : ℚ) / 1152921504606846976⟩, ⟨(222409767969853245 : ℚ) / 576460752303423488, (112094724505124519 : ℚ) / 288230376151711744⟩, ⟨(540334829880096421 : ℚ) / 1152921504606846976, (543496362930803557 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer183
  offsetRadius := (102237493491 : ℚ) / 36028797018963968
  inputRadius := (225146267639790433 : ℚ) / 144115188075855872
theorem tangent183_1_valid : DoubletonTangentSemantic.ResidualValid tangent183_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state185 : Doubleton 2 := { KAMCoreIIC0.Family.state185 with
  parameters := parameters
  remainderBox := ![⟨(-15802770091 : ℚ) / 1152921504606846976, (15802770149 : ℚ) / 1152921504606846976⟩, ⟨(-4932179117 : ℚ) / 1152921504606846976, (4932179089 : ℚ) / 1152921504606846976⟩, ⟨(-956014597 : ℚ) / 288230376151711744, (3824058391 : ℚ) / 1152921504606846976⟩] }
def step184 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step184 with
  input := state184
  output := state185 }
theorem step184_valid : step184.Valid := by
  refine ⟨KAMCoreIIC0.Family.step184_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step184_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step184_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step184_accepted : step184.Accepted :=
  ⟨KAMCoreIIC0.Family.step184_accepted.1,step184_valid,KAMCoreIIC0.Family.step184_accepted.2.2⟩
theorem transfer184_valid : DoubletonTangentSemantic.CenterBounds step184
    KAMCoreIIPrecise.transfer184 := KAMCoreIIPrecise.transfer184_valid

def tangent184_0 : DoubletonTangent 2 where
  step := step184
  inputBox := ![⟨(43452488785939303 : ℚ) / 9007199254740992, (5623209833969346279 : ℚ) / 1152921504606846976⟩, ⟨(-262101938775204669 : ℚ) / 1152921504606846976, (-122742879153034687 : ℚ) / 576460752303423488⟩, ⟨(-6954381088134363 : ℚ) / 1152921504606846976, (108662204502111 : ℚ) / 18014398509481984⟩]
  outputBox := ![⟨(5548747285164031341 : ℚ) / 1152921504606846976, (1402776280997612917 : ℚ) / 288230376151711744⟩, ⟨(-274269214667999029 : ℚ) / 1152921504606846976, (-63872850482075033 : ℚ) / 288230376151711744⟩, ⟨(-7004116337736309 : ℚ) / 1152921504606846976, (7004116337737061 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer184
  offsetRadius := (3230461452599 : ℚ) / 1152921504606846976
  inputRadius := (4360052340197737951 : ℚ) / 576460752303423488
theorem tangent184_0_valid : DoubletonTangentSemantic.ResidualValid tangent184_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent184_1 : DoubletonTangent 2 where
  step := step184
  inputBox := ![⟨(483540368593677805 : ℚ) / 576460752303423488, (979417999080077129 : ℚ) / 1152921504606846976⟩, ⟨(222409767969853245 : ℚ) / 576460752303423488, (112094724505124519 : ℚ) / 288230376151711744⟩, ⟨(540334829880096421 : ℚ) / 1152921504606846976, (543496362930803557 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(921364302548875815 : ℚ) / 1152921504606846976, (466968652034382285 : ℚ) / 576460752303423488⟩, ⟨(519868931332576687 : ℚ) / 1152921504606846976, (261955018748272327 : ℚ) / 576460752303423488⟩, ⟨(136000407973206605 : ℚ) / 288230376151711744, (17099551556277747 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer184
  offsetRadius := (3230461452599 : ℚ) / 1152921504606846976
  inputRadius := (55206770800150893 : ℚ) / 36028797018963968
theorem tangent184_1_valid : DoubletonTangentSemantic.ResidualValid tangent184_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state186 : Doubleton 2 := { KAMCoreIIC0.Family.state186 with
  parameters := parameters
  remainderBox := ![⟨(-1005854127 : ℚ) / 72057594037927936, (16093666091 : ℚ) / 1152921504606846976⟩, ⟨(-2780592761 : ℚ) / 576460752303423488, (2780592747 : ℚ) / 576460752303423488⟩, ⟨(-1904693745 : ℚ) / 576460752303423488, (1904693747 : ℚ) / 576460752303423488⟩] }
def step185 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step185 with
  input := state185
  output := state186 }
theorem step185_valid : step185.Valid := by
  refine ⟨KAMCoreIIC0.Family.step185_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step185_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step185_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step185_accepted : step185.Accepted :=
  ⟨KAMCoreIIC0.Family.step185_accepted.1,step185_valid,KAMCoreIIC0.Family.step185_accepted.2.2⟩
theorem transfer185_valid : DoubletonTangentSemantic.CenterBounds step185
    KAMCoreIIPrecise.transfer185 := KAMCoreIIPrecise.transfer185_valid

def tangent185_0 : DoubletonTangent 2 where
  step := step185
  inputBox := ![⟨(5548747285164031341 : ℚ) / 1152921504606846976, (1402776280997612917 : ℚ) / 288230376151711744⟩, ⟨(-274269214667999029 : ℚ) / 1152921504606846976, (-63872850482075033 : ℚ) / 288230376151711744⟩, ⟨(-7004116337736309 : ℚ) / 1152921504606846976, (7004116337737061 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5525752359446838943 : ℚ) / 1152921504606846976, (5589190070145732917 : ℚ) / 1152921504606846976⟩, ⟨(-287431792251451343 : ℚ) / 1152921504606846976, (-266320291198903205 : ℚ) / 1152921504606846976⟩, ⟨(-6975624745553259 : ℚ) / 1152921504606846976, (6975624745554007 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer185
  offsetRadius := (1594119331793 : ℚ) / 576460752303423488
  inputRadius := (8658987862228550659 : ℚ) / 1152921504606846976
theorem tangent185_0_valid : DoubletonTangentSemantic.ResidualValid tangent185_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent185_1 : DoubletonTangent 2 where
  step := step185
  inputBox := ![⟨(921364302548875815 : ℚ) / 1152921504606846976, (466968652034382285 : ℚ) / 576460752303423488⟩, ⟨(519868931332576687 : ℚ) / 1152921504606846976, (261955018748272327 : ℚ) / 576460752303423488⟩, ⟨(136000407973206605 : ℚ) / 288230376151711744, (17099551556277747 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(54335292893651469 : ℚ) / 72057594037927936, (220544712161234993 : ℚ) / 288230376151711744⟩, ⟨(600856287646376277 : ℚ) / 1152921504606846976, (37838590024250451 : ℚ) / 72057594037927936⟩, ⟨(541595829616869197 : ℚ) / 1152921504606846976, (272383380478793879 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer185
  offsetRadius := (1594119331793 : ℚ) / 576460752303423488
  inputRadius := (866529945388480833 : ℚ) / 576460752303423488
theorem tangent185_1_valid : DoubletonTangentSemantic.ResidualValid tangent185_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state187 : Doubleton 2 := { KAMCoreIIC0.Family.state187 with
  parameters := parameters
  remainderBox := ![⟨(-1024457603 : ℚ) / 72057594037927936, (4097830427 : ℚ) / 288230376151711744⟩, ⟨(-1556417203 : ℚ) / 288230376151711744, (3112834391 : ℚ) / 576460752303423488⟩, ⟨(-3755623473 : ℚ) / 1152921504606846976, (1877811739 : ℚ) / 576460752303423488⟩] }
def step186 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step186 with
  input := state186
  output := state187 }
theorem step186_valid : step186.Valid := by
  refine ⟨KAMCoreIIC0.Family.step186_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step186_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step186_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step186_accepted : step186.Accepted :=
  ⟨KAMCoreIIC0.Family.step186_accepted.1,step186_valid,KAMCoreIIC0.Family.step186_accepted.2.2⟩
theorem transfer186_valid : DoubletonTangentSemantic.CenterBounds step186
    KAMCoreIIPrecise.transfer186 := KAMCoreIIPrecise.transfer186_valid

def tangent186_0 : DoubletonTangent 2 where
  step := step186
  inputBox := ![⟨(5525752359446838943 : ℚ) / 1152921504606846976, (5589190070145732917 : ℚ) / 1152921504606846976⟩, ⟨(-287431792251451343 : ℚ) / 1152921504606846976, (-266320291198903205 : ℚ) / 1152921504606846976⟩, ⟨(-6975624745553259 : ℚ) / 1152921504606846976, (6975624745554007 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2746430733757855307 : ℚ) / 576460752303423488, (5557397155133184975 : ℚ) / 1152921504606846976⟩, ⟨(-150731250519649241 : ℚ) / 576460752303423488, (-34735713744455325 : ℚ) / 144115188075855872⟩, ⟨(-3437779706636159 : ℚ) / 576460752303423488, (6875559413273045 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer186
  offsetRadius := (3145190844763 : ℚ) / 1152921504606846976
  inputRadius := (8600947942617927079 : ℚ) / 1152921504606846976
theorem tangent186_0_valid : DoubletonTangentSemantic.ResidualValid tangent186_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent186_1 : DoubletonTangent 2 where
  step := step186
  inputBox := ![⟨(54335292893651469 : ℚ) / 72057594037927936, (220544712161234993 : ℚ) / 288230376151711744⟩, ⟨(600856287646376277 : ℚ) / 1152921504606846976, (37838590024250451 : ℚ) / 72057594037927936⟩, ⟨(541595829616869197 : ℚ) / 1152921504606846976, (272383380478793879 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(202714488506453405 : ℚ) / 288230376151711744, (205979948284209691 : ℚ) / 288230376151711744⟩, ⟨(686294103259913909 : ℚ) / 1152921504606846976, (345702249853599259 : ℚ) / 576460752303423488⟩, ⟨(533639614495436373 : ℚ) / 1152921504606846976, (268382458481043595 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer186
  offsetRadius := (3145190844763 : ℚ) / 1152921504606846976
  inputRadius := (1700951544580948791 : ℚ) / 1152921504606846976
theorem tangent186_1_valid : DoubletonTangentSemantic.ResidualValid tangent186_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state188 : Doubleton 2 := { KAMCoreIIC0.Family.state188 with
  parameters := parameters
  remainderBox := ![⟨(-4173908659 : ℚ) / 288230376151711744, (16695634697 : ℚ) / 1152921504606846976⟩, ⟨(-6913758031 : ℚ) / 1152921504606846976, (432109875 : ℚ) / 72057594037927936⟩, ⟨(-3668548717 : ℚ) / 1152921504606846976, (1834274361 : ℚ) / 576460752303423488⟩] }
def step187 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step187 with
  input := state187
  output := state188 }
theorem step187_valid : step187.Valid := by
  refine ⟨KAMCoreIIC0.Family.step187_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step187_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step187_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step187_accepted : step187.Accepted :=
  ⟨KAMCoreIIC0.Family.step187_accepted.1,step187_valid,KAMCoreIIC0.Family.step187_accepted.2.2⟩
theorem transfer187_valid : DoubletonTangentSemantic.CenterBounds step187
    KAMCoreIIPrecise.transfer187 := KAMCoreIIPrecise.transfer187_valid

def tangent187_0 : DoubletonTangent 2 where
  step := step187
  inputBox := ![⟨(2746430733757855307 : ℚ) / 576460752303423488, (5557397155133184975 : ℚ) / 1152921504606846976⟩, ⟨(-150731250519649241 : ℚ) / 576460752303423488, (-34735713744455325 : ℚ) / 144115188075855872⟩, ⟨(-3437779706636159 : ℚ) / 576460752303423488, (6875559413273045 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2724925157781065467 : ℚ) / 576460752303423488, (5515501417256195739 : ℚ) / 1152921504606846976⟩, ⟨(-316201992748814047 : ℚ) / 1152921504606846976, (-36259026282031293 : ℚ) / 144115188075855872⟩, ⟨(-6714583785735415 : ℚ) / 1152921504606846976, (3357291892868065 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer187
  offsetRadius := (3101625296829 : ℚ) / 1152921504606846976
  inputRadius := (8547450570643409613 : ℚ) / 1152921504606846976
theorem tangent187_0_valid : DoubletonTangentSemantic.ResidualValid tangent187_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent187_1 : DoubletonTangent 2 where
  step := step187
  inputBox := ![⟨(202714488506453405 : ℚ) / 288230376151711744, (205979948284209691 : ℚ) / 288230376151711744⟩, ⟨(686294103259913909 : ℚ) / 1152921504606846976, (345702249853599259 : ℚ) / 576460752303423488⟩, ⟨(533639614495436373 : ℚ) / 1152921504606846976, (268382458481043595 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(745732595800142383 : ℚ) / 1152921504606846976, (379524274020694903 : ℚ) / 576460752303423488⟩, ⟨(774582343651082911 : ℚ) / 1152921504606846976, (97532664521681085 : ℚ) / 144115188075855872⟩, ⟨(65120681083382029 : ℚ) / 144115188075855872, (524017431979526773 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer187
  offsetRadius := (3101625296829 : ℚ) / 1152921504606846976
  inputRadius := (208854050087043983 : ℚ) / 144115188075855872
theorem tangent187_1_valid : DoubletonTangentSemantic.ResidualValid tangent187_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state189 : Doubleton 2 := { KAMCoreIIC0.Family.state189 with
  parameters := parameters
  remainderBox := ![⟨(-8502244791 : ℚ) / 576460752303423488, (8502244823 : ℚ) / 576460752303423488⟩, ⟨(-3806280753 : ℚ) / 576460752303423488, (3806280737 : ℚ) / 576460752303423488⟩, ⟨(-888763789 : ℚ) / 288230376151711744, (3555055161 : ℚ) / 1152921504606846976⟩] }
def step188 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step188 with
  input := state188
  output := state189 }
theorem step188_valid : step188.Valid := by
  refine ⟨KAMCoreIIC0.Family.step188_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step188_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step188_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step188_accepted : step188.Accepted :=
  ⟨KAMCoreIIC0.Family.step188_accepted.1,step188_valid,KAMCoreIIC0.Family.step188_accepted.2.2⟩
theorem transfer188_valid : DoubletonTangentSemantic.CenterBounds step188
    KAMCoreIIPrecise.transfer188 := KAMCoreIIPrecise.transfer188_valid

def tangent188_0 : DoubletonTangent 2 where
  step := step188
  inputBox := ![⟨(2724925157781065467 : ℚ) / 576460752303423488, (5515501417256195739 : ℚ) / 1152921504606846976⟩, ⟨(-316201992748814047 : ℚ) / 1152921504606846976, (-36259026282031293 : ℚ) / 144115188075855872⟩, ⟨(-6714583785735415 : ℚ) / 1152921504606846976, (3357291892868065 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5396313670444179877 : ℚ) / 1152921504606846976, (5463089361828893055 : ℚ) / 1152921504606846976⟩, ⟨(-165710495066423199 : ℚ) / 576460752303423488, (-302698333994153927 : ℚ) / 1152921504606846976⟩, ⟨(-406581328428733 : ℚ) / 72057594037927936, (6505301254860421 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer188
  offsetRadius := (1529033374531 : ℚ) / 576460752303423488
  inputRadius := (8500427488918229899 : ℚ) / 1152921504606846976
theorem tangent188_0_valid : DoubletonTangentSemantic.ResidualValid tangent188_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent188_1 : DoubletonTangent 2 where
  step := step188
  inputBox := ![⟨(745732595800142383 : ℚ) / 1152921504606846976, (379524274020694903 : ℚ) / 576460752303423488⟩, ⟨(774582343651082911 : ℚ) / 1152921504606846976, (97532664521681085 : ℚ) / 144115188075855872⟩, ⟨(65120681083382029 : ℚ) / 144115188075855872, (524017431979526773 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(168512882341291469 : ℚ) / 288230376151711744, (343813156129034567 : ℚ) / 576460752303423488⟩, ⟨(864027495245944551 : ℚ) / 1152921504606846976, (435141841384129345 : ℚ) / 576460752303423488⟩, ⟨(126138754328994789 : ℚ) / 288230376151711744, (507511724530295233 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer188
  offsetRadius := (1529033374531 : ℚ) / 576460752303423488
  inputRadius := (1643341171402848631 : ℚ) / 1152921504606846976
theorem tangent188_1_valid : DoubletonTangentSemantic.ResidualValid tangent188_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state190 : Doubleton 2 := { KAMCoreIIC0.Family.state190 with
  parameters := parameters
  remainderBox := ![⟨(-17313095277 : ℚ) / 1152921504606846976, (8656547671 : ℚ) / 576460752303423488⟩, ⟨(-8308291387 : ℚ) / 1152921504606846976, (4154145677 : ℚ) / 576460752303423488⟩, ⟨(-3421981379 : ℚ) / 1152921504606846976, (1710990691 : ℚ) / 576460752303423488⟩] }
def step189 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step189 with
  input := state189
  output := state190 }
theorem step189_valid : step189.Valid := by
  refine ⟨KAMCoreIIC0.Family.step189_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step189_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step189_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step189_accepted : step189.Accepted :=
  ⟨KAMCoreIIC0.Family.step189_accepted.1,step189_valid,KAMCoreIIC0.Family.step189_accepted.2.2⟩
theorem transfer189_valid : DoubletonTangentSemantic.CenterBounds step189
    KAMCoreIIPrecise.transfer189 := KAMCoreIIPrecise.transfer189_valid

def tangent189_0 : DoubletonTangent 2 where
  step := step189
  inputBox := ![⟨(5396313670444179877 : ℚ) / 1152921504606846976, (5463089361828893055 : ℚ) / 1152921504606846976⟩, ⟨(-165710495066423199 : ℚ) / 576460752303423488, (-302698333994153927 : ℚ) / 1152921504606846976⟩, ⟨(-406581328428733 : ℚ) / 72057594037927936, (6505301254860421 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5331634868445910149 : ℚ) / 1152921504606846976, (2699763017813557413 : ℚ) / 576460752303423488⟩, ⟨(-346814835666489249 : ℚ) / 1152921504606846976, (-157755316634084167 : ℚ) / 576460752303423488⟩, ⟨(-97816758619637 : ℚ) / 18014398509481984, (6260272551657435 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer189
  offsetRadius := (3014796609237 : ℚ) / 1152921504606846976
  inputRadius := (8461272137422482381 : ℚ) / 1152921504606846976
theorem tangent189_0_valid : DoubletonTangentSemantic.ResidualValid tangent189_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent189_1 : DoubletonTangent 2 where
  step := step189
  inputBox := ![⟨(168512882341291469 : ℚ) / 288230376151711744, (343813156129034567 : ℚ) / 576460752303423488⟩, ⟨(864027495245944551 : ℚ) / 1152921504606846976, (435141841384129345 : ℚ) / 576460752303423488⟩, ⟨(126138754328994789 : ℚ) / 288230376151711744, (507511724530295233 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(298062138147361871 : ℚ) / 576460752303423488, (152489678890419361 : ℚ) / 288230376151711744⟩, ⟨(59554109208785333 : ℚ) / 72057594037927936, (479848195499092249 : ℚ) / 576460752303423488⟩, ⟨(485385361564996357 : ℚ) / 1152921504606846976, (488230549024706401 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer189
  offsetRadius := (3014796609237 : ℚ) / 1152921504606846976
  inputRadius := (1619162052226269479 : ℚ) / 1152921504606846976
theorem tangent189_1_valid : DoubletonTangentSemantic.ResidualValid tangent189_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
