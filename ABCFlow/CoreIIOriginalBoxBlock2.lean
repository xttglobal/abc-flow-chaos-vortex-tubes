/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock1
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state21 : Doubleton 2 := { KAMCoreIIC0.Family.state21 with
  parameters := parameters
  remainderBox := ![⟨(-26522491 : ℚ) / 1152921504606846976, (13261245 : ℚ) / 576460752303423488⟩, ⟨(-20817389 : ℚ) / 1152921504606846976, (20817391 : ℚ) / 1152921504606846976⟩, ⟨(-3021429 : ℚ) / 288230376151711744, (6042859 : ℚ) / 576460752303423488⟩] }
def step20 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step20 with
  input := state20
  output := state21 }
theorem step20_valid : step20.Valid := by
  refine ⟨KAMCoreIIC0.Family.step20_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step20_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step20_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step20_accepted : step20.Accepted :=
  ⟨KAMCoreIIC0.Family.step20_accepted.1,step20_valid,KAMCoreIIC0.Family.step20_accepted.2.2⟩
theorem transfer20_valid : DoubletonTangentSemantic.CenterBounds step20
    KAMCoreIIPrecise.transfer20 := KAMCoreIIPrecise.transfer20_valid

def tangent20_0 : DoubletonTangent 2 where
  step := step20
  inputBox := ![⟨(825075350457914171 : ℚ) / 1152921504606846976, (51567778716425287 : ℚ) / 72057594037927936⟩, ⟨(-7658011683086427 : ℚ) / 9007199254740992, (-122527289126459995 : ℚ) / 144115188075855872⟩, ⟨(-266241875467 : ℚ) / 144115188075855872, (2129935003765 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(26482007230378567 : ℚ) / 36028797018963968, (211858592883764081 : ℚ) / 288230376151711744⟩, ⟨(-492794162231603059 : ℚ) / 576460752303423488, (-492790221013649243 : ℚ) / 576460752303423488⟩, ⟨(-1124437798279 : ℚ) / 576460752303423488, (2248875596591 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer20
  offsetRadius := (457384707125 : ℚ) / 576460752303423488
  inputRadius := (1512405515281936655 : ℚ) / 1152921504606846976
theorem tangent20_0_valid : DoubletonTangentSemantic.ResidualValid tangent20_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent20_1 : DoubletonTangent 2 where
  step := step20
  inputBox := ![⟨(57540446149764765 : ℚ) / 72057594037927936, (460327968715480705 : ℚ) / 576460752303423488⟩, ⟨(291355576529400869 : ℚ) / 1152921504606846976, (72840631367439335 : ℚ) / 288230376151711744⟩, ⟨(93686242183899855 : ℚ) / 144115188075855872, (749494073214796429 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(236827799848122519 : ℚ) / 288230376151711744, (473660510225604023 : ℚ) / 576460752303423488⟩, ⟨(92343470809569633 : ℚ) / 288230376151711744, (184690767772532113 : ℚ) / 576460752303423488⟩, ⟨(376417010129289289 : ℚ) / 576460752303423488, (376419205023491907 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer20
  offsetRadius := (457384707125 : ℚ) / 576460752303423488
  inputRadius := (406980417720152387 : ℚ) / 288230376151711744
theorem tangent20_1_valid : DoubletonTangentSemantic.ResidualValid tangent20_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state22 : Doubleton 2 := { KAMCoreIIC0.Family.state22 with
  parameters := parameters
  remainderBox := ![⟨(-29321531 : ℚ) / 1152921504606846976, (14660765 : ℚ) / 576460752303423488⟩, ⟨(-11394255 : ℚ) / 576460752303423488, (22788511 : ℚ) / 1152921504606846976⟩, ⟨(-3161207 : ℚ) / 288230376151711744, (12644831 : ℚ) / 1152921504606846976⟩] }
def step21 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step21 with
  input := state21
  output := state22 }
theorem step21_valid : step21.Valid := by
  refine ⟨KAMCoreIIC0.Family.step21_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step21_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step21_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step21_accepted : step21.Accepted :=
  ⟨KAMCoreIIC0.Family.step21_accepted.1,step21_valid,KAMCoreIIC0.Family.step21_accepted.2.2⟩
theorem transfer21_valid : DoubletonTangentSemantic.CenterBounds step21
    KAMCoreIIPrecise.transfer21 := KAMCoreIIPrecise.transfer21_valid

def tangent21_0 : DoubletonTangent 2 where
  step := step21
  inputBox := ![⟨(26482007230378567 : ℚ) / 36028797018963968, (211858592883764081 : ℚ) / 288230376151711744⟩, ⟨(-492794162231603059 : ℚ) / 576460752303423488, (-492790221013649243 : ℚ) / 576460752303423488⟩, ⟨(-1124437798279 : ℚ) / 576460752303423488, (2248875596591 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(219854515465990343 : ℚ) / 288230376151711744, (439714616832298135 : ℚ) / 576460752303423488⟩, ⟨(-986057916244989363 : ℚ) / 1152921504606846976, (-123256165599283567 : ℚ) / 144115188075855872⟩, ⟨(-1172805705781 : ℚ) / 576460752303423488, (586402852899 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer21
  offsetRadius := (116843744271 : ℚ) / 144115188075855872
  inputRadius := (1513233257517101055 : ℚ) / 1152921504606846976
theorem tangent21_0_valid : DoubletonTangentSemantic.ResidualValid tangent21_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent21_1 : DoubletonTangent 2 where
  step := step21
  inputBox := ![⟨(236827799848122519 : ℚ) / 288230376151711744, (473660510225604023 : ℚ) / 576460752303423488⟩, ⟨(92343470809569633 : ℚ) / 288230376151711744, (184690767772532113 : ℚ) / 576460752303423488⟩, ⟨(376417010129289289 : ℚ) / 576460752303423488, (376419205023491907 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(973994371870181881 : ℚ) / 1152921504606846976, (974005220935308301 : ℚ) / 1152921504606846976⟩, ⟨(449116761741062169 : ℚ) / 1152921504606846976, (449125132080005217 : ℚ) / 1152921504606846976⟩, ⟨(747576212229761543 : ℚ) / 1152921504606846976, (747580816333678871 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer21
  offsetRadius := (116843744271 : ℚ) / 144115188075855872
  inputRadius := (103025943924577729 : ℚ) / 72057594037927936
theorem tangent21_1_valid : DoubletonTangentSemantic.ResidualValid tangent21_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state23 : Doubleton 2 := { KAMCoreIIC0.Family.state23 with
  parameters := parameters
  remainderBox := ![⟨(-16027897 : ℚ) / 576460752303423488, (32055793 : ℚ) / 1152921504606846976⟩, ⟨(-24747405 : ℚ) / 1152921504606846976, (12373703 : ℚ) / 576460752303423488⟩, ⟨(-13044637 : ℚ) / 1152921504606846976, (13044639 : ℚ) / 1152921504606846976⟩] }
def step22 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step22 with
  input := state22
  output := state23 }
theorem step22_valid : step22.Valid := by
  refine ⟨KAMCoreIIC0.Family.step22_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step22_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step22_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step22_accepted : step22.Accepted :=
  ⟨KAMCoreIIC0.Family.step22_accepted.1,step22_valid,KAMCoreIIC0.Family.step22_accepted.2.2⟩
theorem transfer22_valid : DoubletonTangentSemantic.CenterBounds step22
    KAMCoreIIPrecise.transfer22 := KAMCoreIIPrecise.transfer22_valid

def tangent22_0 : DoubletonTangent 2 where
  step := step22
  inputBox := ![⟨(219854515465990343 : ℚ) / 288230376151711744, (439714616832298135 : ℚ) / 576460752303423488⟩, ⟨(-986057916244989363 : ℚ) / 1152921504606846976, (-123256165599283567 : ℚ) / 144115188075855872⟩, ⟨(-1172805705781 : ℚ) / 576460752303423488, (586402852899 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(460577682388203579 : ℚ) / 576460752303423488, (921167557510719429 : ℚ) / 1152921504606846976⟩, ⟨(-983661415734009305 : ℚ) / 1152921504606846976, (-491826051832076351 : ℚ) / 576460752303423488⟩, ⟨(-2419833358941 : ℚ) / 1152921504606846976, (2419833358975 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer22
  offsetRadius := (957900110963 : ℚ) / 1152921504606846976
  inputRadius := (1527678854943968697 : ℚ) / 1152921504606846976
theorem tangent22_0_valid : DoubletonTangentSemantic.ResidualValid tangent22_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent22_1 : DoubletonTangent 2 where
  step := step22
  inputBox := ![⟨(973994371870181881 : ℚ) / 1152921504606846976, (974005220935308301 : ℚ) / 1152921504606846976⟩, ⟨(449116761741062169 : ℚ) / 1152921504606846976, (449125132080005217 : ℚ) / 1152921504606846976⟩, ⟨(747576212229761543 : ℚ) / 1152921504606846976, (747580816333678871 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1000490286044902355 : ℚ) / 1152921504606846976, (500251078477016113 : ℚ) / 576460752303423488⟩, ⟨(528981567568738301 : ℚ) / 1152921504606846976, (528990671945093685 : ℚ) / 1152921504606846976⟩, ⟨(367155846736140257 : ℚ) / 576460752303423488, (734316469709004813 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer22
  offsetRadius := (957900110963 : ℚ) / 1152921504606846976
  inputRadius := (1673684051517133249 : ℚ) / 1152921504606846976
theorem tangent22_1_valid : DoubletonTangentSemantic.ResidualValid tangent22_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state24 : Doubleton 2 := { KAMCoreIIC0.Family.state24 with
  parameters := parameters
  remainderBox := ![⟨(-34870143 : ℚ) / 1152921504606846976, (34870143 : ℚ) / 1152921504606846976⟩, ⟨(-13357905 : ℚ) / 576460752303423488, (26715811 : ℚ) / 1152921504606846976⟩, ⟨(-13310865 : ℚ) / 1152921504606846976, (13310867 : ℚ) / 1152921504606846976⟩] }
def step23 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step23 with
  input := state23
  output := state24 }
theorem step23_valid : step23.Valid := by
  refine ⟨KAMCoreIIC0.Family.step23_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step23_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step23_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step23_accepted : step23.Accepted :=
  ⟨KAMCoreIIC0.Family.step23_accepted.1,step23_valid,KAMCoreIIC0.Family.step23_accepted.2.2⟩
theorem transfer23_valid : DoubletonTangentSemantic.CenterBounds step23
    KAMCoreIIPrecise.transfer23 := KAMCoreIIPrecise.transfer23_valid

def tangent23_0 : DoubletonTangent 2 where
  step := step23
  inputBox := ![⟨(460577682388203579 : ℚ) / 576460752303423488, (921167557510719429 : ℚ) / 1152921504606846976⟩, ⟨(-983661415734009305 : ℚ) / 1152921504606846976, (-491826051832076351 : ℚ) / 576460752303423488⟩, ⟨(-2419833358941 : ℚ) / 1152921504606846976, (2419833358975 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(121552165373866595 : ℚ) / 144115188075855872, (972430578303746531 : ℚ) / 1152921504606846976⟩, ⟨(-122503277147317059 : ℚ) / 144115188075855872, (-490008085903495871 : ℚ) / 576460752303423488⟩, ⟨(-2472370419983 : ℚ) / 1152921504606846976, (154523151251 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer23
  offsetRadius := (984314864493 : ℚ) / 1152921504606846976
  inputRadius := (778342949312910695 : ℚ) / 576460752303423488
theorem tangent23_0_valid : DoubletonTangentSemantic.ResidualValid tangent23_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent23_1 : DoubletonTangent 2 where
  step := step23
  inputBox := ![⟨(1000490286044902355 : ℚ) / 1152921504606846976, (500251078477016113 : ℚ) / 576460752303423488⟩, ⟨(528981567568738301 : ℚ) / 1152921504606846976, (528990671945093685 : ℚ) / 1152921504606846976⟩, ⟨(367155846736140257 : ℚ) / 576460752303423488, (734316469709004813 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(128320248849441161 : ℚ) / 144115188075855872, (256643731708670249 : ℚ) / 288230376151711744⟩, ⟨(303739160130326787 : ℚ) / 576460752303423488, (151872043519442833 : ℚ) / 288230376151711744⟩, ⟨(713899415107690911 : ℚ) / 1152921504606846976, (356952160351227865 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer23
  offsetRadius := (984314864493 : ℚ) / 1152921504606846976
  inputRadius := (1702994336538041681 : ℚ) / 1152921504606846976
theorem tangent23_1_valid : DoubletonTangentSemantic.ResidualValid tangent23_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state25 : Doubleton 2 := { KAMCoreIIC0.Family.state25 with
  parameters := parameters
  remainderBox := ![⟨(-37963491 : ℚ) / 1152921504606846976, (37963491 : ℚ) / 1152921504606846976⟩, ⟨(-14345993 : ℚ) / 576460752303423488, (14345993 : ℚ) / 576460752303423488⟩, ⟨(-13446289 : ℚ) / 1152921504606846976, (6723145 : ℚ) / 576460752303423488⟩] }
def step24 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step24 with
  input := state24
  output := state25 }
theorem step24_valid : step24.Valid := by
  refine ⟨KAMCoreIIC0.Family.step24_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step24_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step24_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step24_accepted : step24.Accepted :=
  ⟨KAMCoreIIC0.Family.step24_accepted.1,step24_valid,KAMCoreIIC0.Family.step24_accepted.2.2⟩
theorem transfer24_valid : DoubletonTangentSemantic.CenterBounds step24
    KAMCoreIIPrecise.transfer24 := KAMCoreIIPrecise.transfer24_valid

def tangent24_0 : DoubletonTangent 2 where
  step := step24
  inputBox := ![⟨(121552165373866595 : ℚ) / 144115188075855872, (972430578303746531 : ℚ) / 1152921504606846976⟩, ⟨(-122503277147317059 : ℚ) / 144115188075855872, (-490008085903495871 : ℚ) / 576460752303423488⟩, ⟨(-2472370419983 : ℚ) / 1152921504606846976, (154523151251 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(1032832709415005559 : ℚ) / 1152921504606846976, (1032847149184794043 : ℚ) / 1152921504606846976⟩, ⟨(-488182128734116539 : ℚ) / 576460752303423488, (-488176733270491361 : ℚ) / 576460752303423488⟩, ⟨(-2505180421565 : ℚ) / 1152921504606846976, (1252590210797 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer24
  offsetRadius := (1014056437361 : ℚ) / 1152921504606846976
  inputRadius := (1600761667011646983 : ℚ) / 1152921504606846976
theorem tangent24_0_valid : DoubletonTangentSemantic.ResidualValid tangent24_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent24_1 : DoubletonTangent 2 where
  step := step24
  inputBox := ![⟨(128320248849441161 : ℚ) / 144115188075855872, (256643731708670249 : ℚ) / 288230376151711744⟩, ⟨(303739160130326787 : ℚ) / 576460752303423488, (151872043519442833 : ℚ) / 288230376151711744⟩, ⟨(713899415107690911 : ℚ) / 1152921504606846976, (356952160351227865 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1051966163995764731 : ℚ) / 1152921504606846976, (525990142695277949 : ℚ) / 576460752303423488⟩, ⟨(683308604312243397 : ℚ) / 1152921504606846976, (170829805128495549 : ℚ) / 288230376151711744⟩, ⟨(687437596680753377 : ℚ) / 1152921504606846976, (85930323788978647 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer24
  offsetRadius := (1014056437361 : ℚ) / 1152921504606846976
  inputRadius := (1735587622681568893 : ℚ) / 1152921504606846976
theorem tangent24_1_valid : DoubletonTangentSemantic.ResidualValid tangent24_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state26 : Doubleton 2 := { KAMCoreIIC0.Family.state26 with
  parameters := parameters
  remainderBox := ![⟨(-41350745 : ℚ) / 1152921504606846976, (5168843 : ℚ) / 144115188075855872⟩, ⟨(-3833141 : ℚ) / 144115188075855872, (15332565 : ℚ) / 576460752303423488⟩, ⟨(-13429787 : ℚ) / 1152921504606846976, (3357447 : ℚ) / 288230376151711744⟩] }
def step25 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step25 with
  input := state25
  output := state26 }
theorem step25_valid : step25.Valid := by
  refine ⟨KAMCoreIIC0.Family.step25_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step25_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step25_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step25_accepted : step25.Accepted :=
  ⟨KAMCoreIIC0.Family.step25_accepted.1,step25_valid,KAMCoreIIC0.Family.step25_accepted.2.2⟩
theorem transfer25_valid : DoubletonTangentSemantic.CenterBounds step25
    KAMCoreIIPrecise.transfer25 := KAMCoreIIPrecise.transfer25_valid

def tangent25_0 : DoubletonTangent 2 where
  step := step25
  inputBox := ![⟨(1032832709415005559 : ℚ) / 1152921504606846976, (1032847149184794043 : ℚ) / 1152921504606846976⟩, ⟨(-488182128734116539 : ℚ) / 576460752303423488, (-488176733270491361 : ℚ) / 576460752303423488⟩, ⟨(-2505180421565 : ℚ) / 1152921504606846976, (1252590210797 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(275498144411747489 : ℚ) / 288230376151711744, (551004165493315031 : ℚ) / 576460752303423488⟩, ⟨(-486757161063066717 : ℚ) / 576460752303423488, (-486751387418580017 : ℚ) / 576460752303423488⟩, ⟨(-2521211912021 : ℚ) / 1152921504606846976, (157575744503 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer25
  offsetRadius := (261792907959 : ℚ) / 288230376151711744
  inputRadius := (1660036725714120893 : ℚ) / 1152921504606846976
theorem tangent25_0_valid : DoubletonTangentSemantic.ResidualValid tangent25_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent25_1 : DoubletonTangent 2 where
  step := step25
  inputBox := ![⟨(1051966163995764731 : ℚ) / 1152921504606846976, (525990142695277949 : ℚ) / 576460752303423488⟩, ⟨(683308604312243397 : ℚ) / 1152921504606846976, (170829805128495549 : ℚ) / 288230376151711744⟩, ⟨(687437596680753377 : ℚ) / 1152921504606846976, (85930323788978647 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1076468063165056099 : ℚ) / 1152921504606846976, (1076483495565195783 : ℚ) / 1152921504606846976⟩, ⟨(188859490304533879 : ℚ) / 288230376151711744, (755449348999901243 : ℚ) / 1152921504606846976⟩, ⟨(656197401041992033 : ℚ) / 1152921504606846976, (656202444818206609 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer25
  offsetRadius := (261792907959 : ℚ) / 288230376151711744
  inputRadius := (442682203308403873 : ℚ) / 288230376151711744
theorem tangent25_1_valid : DoubletonTangentSemantic.ResidualValid tangent25_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state27 : Doubleton 2 := { KAMCoreIIC0.Family.state27 with
  parameters := parameters
  remainderBox := ![⟨(-45050699 : ℚ) / 1152921504606846976, (45050697 : ℚ) / 1152921504606846976⟩, ⟨(-32602189 : ℚ) / 1152921504606846976, (32602191 : ℚ) / 1152921504606846976⟩, ⟨(-13307689 : ℚ) / 1152921504606846976, (13307689 : ℚ) / 1152921504606846976⟩] }
def step26 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step26 with
  input := state26
  output := state27 }
theorem step26_valid : step26.Valid := by
  refine ⟨KAMCoreIIC0.Family.step26_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step26_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step26_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step26_accepted : step26.Accepted :=
  ⟨KAMCoreIIC0.Family.step26_accepted.1,step26_valid,KAMCoreIIC0.Family.step26_accepted.2.2⟩
theorem transfer26_valid : DoubletonTangentSemantic.CenterBounds step26
    KAMCoreIIPrecise.transfer26 := KAMCoreIIPrecise.transfer26_valid

def tangent26_0 : DoubletonTangent 2 where
  step := step26
  inputBox := ![⟨(275498144411747489 : ℚ) / 288230376151711744, (551004165493315031 : ℚ) / 576460752303423488⟩, ⟨(-486757161063066717 : ℚ) / 576460752303423488, (-486751387418580017 : ℚ) / 576460752303423488⟩, ⟨(-2521211912021 : ℚ) / 1152921504606846976, (157575744503 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(1179519835117930409 : ℚ) / 1152921504606846976, (589768519361513757 : ℚ) / 576460752303423488⟩, ⟨(-121500967790719263 : ℚ) / 144115188075855872, (-485997712992175449 : ℚ) / 576460752303423488⟩, ⟨(-2524153198955 : ℚ) / 1152921504606846976, (2524153198981 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer26
  offsetRadius := (67731645017 : ℚ) / 72057594037927936
  inputRadius := (867181616403364473 : ℚ) / 576460752303423488
theorem tangent26_0_valid : DoubletonTangentSemantic.ResidualValid tangent26_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent26_1 : DoubletonTangent 2 where
  step := step26
  inputBox := ![⟨(1076468063165056099 : ℚ) / 1152921504606846976, (1076483495565195783 : ℚ) / 1152921504606846976⟩, ⟨(188859490304533879 : ℚ) / 288230376151711744, (755449348999901243 : ℚ) / 1152921504606846976⟩, ⟨(656197401041992033 : ℚ) / 1152921504606846976, (656202444818206609 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(274962531741908411 : ℚ) / 288230376151711744, (1099867001347322747 : ℚ) / 1152921504606846976⟩, ⟨(823142689599662293 : ℚ) / 1152921504606846976, (823154857725385733 : ℚ) / 1152921504606846976⟩, ⟨(310763531541006649 : ℚ) / 576460752303423488, (621532124190733409 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer26
  offsetRadius := (67731645017 : ℚ) / 72057594037927936
  inputRadius := (903868710238598359 : ℚ) / 576460752303423488
theorem tangent26_1_valid : DoubletonTangentSemantic.ResidualValid tangent26_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state28 : Doubleton 2 := { KAMCoreIIC0.Family.state28 with
  parameters := parameters
  remainderBox := ![⟨(-49101515 : ℚ) / 1152921504606846976, (6137689 : ℚ) / 144115188075855872⟩, ⟨(-17269083 : ℚ) / 576460752303423488, (34538167 : ℚ) / 1152921504606846976⟩, ⟨(-13147967 : ℚ) / 1152921504606846976, (13147967 : ℚ) / 1152921504606846976⟩] }
def step27 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step27 with
  input := state27
  output := state28 }
theorem step27_valid : step27.Valid := by
  refine ⟨KAMCoreIIC0.Family.step27_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step27_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step27_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step27_accepted : step27.Accepted :=
  ⟨KAMCoreIIC0.Family.step27_accepted.1,step27_valid,KAMCoreIIC0.Family.step27_accepted.2.2⟩
theorem transfer27_valid : DoubletonTangentSemantic.CenterBounds step27
    KAMCoreIIPrecise.transfer27 := KAMCoreIIPrecise.transfer27_valid

def tangent27_0 : DoubletonTangent 2 where
  step := step27
  inputBox := ![⟨(1179519835117930409 : ℚ) / 1152921504606846976, (589768519361513757 : ℚ) / 576460752303423488⟩, ⟨(-121500967790719263 : ℚ) / 144115188075855872, (-485997712992175449 : ℚ) / 576460752303423488⟩, ⟨(-2524153198955 : ℚ) / 1152921504606846976, (2524153198981 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1265105189726301595 : ℚ) / 1152921504606846976, (1265123988647234721 : ℚ) / 1152921504606846976⟩, ⟨(-972136221535032293 : ℚ) / 1152921504606846976, (-972123108704266597 : ℚ) / 1152921504606846976⟩, ⟨(-1262210481461 : ℚ) / 576460752303423488, (2524420962949 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer27
  offsetRadius := (561858331365 : ℚ) / 576460752303423488
  inputRadius := (1823430204787956697 : ℚ) / 1152921504606846976
theorem tangent27_0_valid : DoubletonTangentSemantic.ResidualValid tangent27_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent27_1 : DoubletonTangent 2 where
  step := step27
  inputBox := ![⟨(274962531741908411 : ℚ) / 288230376151711744, (1099867001347322747 : ℚ) / 1152921504606846976⟩, ⟨(823142689599662293 : ℚ) / 1152921504606846976, (823154857725385733 : ℚ) / 1152921504606846976⟩, ⟨(310763531541006649 : ℚ) / 576460752303423488, (621532124190733409 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1121917032503811889 : ℚ) / 1152921504606846976, (280483871359369175 : ℚ) / 288230376151711744⟩, ⟨(886018831478509715 : ℚ) / 1152921504606846976, (886031800897556005 : ℚ) / 1152921504606846976⟩, ⟨(584747658675027797 : ℚ) / 1152921504606846976, (292376361634284329 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer27
  offsetRadius := (561858331365 : ℚ) / 576460752303423488
  inputRadius := (1846005617129069305 : ℚ) / 1152921504606846976
theorem tangent27_1_valid : DoubletonTangentSemantic.ResidualValid tangent27_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state29 : Doubleton 2 := { KAMCoreIIC0.Family.state29 with
  parameters := parameters
  remainderBox := ![⟨(-26737823 : ℚ) / 576460752303423488, (26737821 : ℚ) / 576460752303423488⟩, ⟨(-36505755 : ℚ) / 1152921504606846976, (36505755 : ℚ) / 1152921504606846976⟩, ⟨(-12965867 : ℚ) / 1152921504606846976, (12965867 : ℚ) / 1152921504606846976⟩] }
def step28 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step28 with
  input := state28
  output := state29 }
theorem step28_valid : step28.Valid := by
  refine ⟨KAMCoreIIC0.Family.step28_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step28_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step28_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step28_accepted : step28.Accepted :=
  ⟨KAMCoreIIC0.Family.step28_accepted.1,step28_valid,KAMCoreIIC0.Family.step28_accepted.2.2⟩
theorem transfer28_valid : DoubletonTangentSemantic.CenterBounds step28
    KAMCoreIIPrecise.transfer28 := KAMCoreIIPrecise.transfer28_valid

def tangent28_0 : DoubletonTangent 2 where
  step := step28
  inputBox := ![⟨(1265105189726301595 : ℚ) / 1152921504606846976, (1265123988647234721 : ℚ) / 1152921504606846976⟩, ⟨(-972136221535032293 : ℚ) / 1152921504606846976, (-972123108704266597 : ℚ) / 1152921504606846976⟩, ⟨(-1262210481461 : ℚ) / 576460752303423488, (2524420962949 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(42453777127901887 : ℚ) / 36028797018963968, (1358541418386979151 : ℚ) / 1152921504606846976⟩, ⟨(-243502844895448377 : ℚ) / 288230376151711744, (-486998714104679437 : ℚ) / 576460752303423488⟩, ⟨(-2528865094147 : ℚ) / 1152921504606846976, (2528865094173 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer28
  offsetRadius := (36477435423 : ℚ) / 36028797018963968
  inputRadius := (1926874071846770855 : ℚ) / 1152921504606846976
theorem tangent28_0_valid : DoubletonTangentSemantic.ResidualValid tangent28_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent28_1 : DoubletonTangent 2 where
  step := step28
  inputBox := ![⟨(1121917032503811889 : ℚ) / 1152921504606846976, (280483871359369175 : ℚ) / 288230376151711744⟩, ⟨(886018831478509715 : ℚ) / 1152921504606846976, (886031800897556005 : ℚ) / 1152921504606846976⟩, ⟨(584747658675027797 : ℚ) / 1152921504606846976, (292376361634284329 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(571249538914063499 : ℚ) / 576460752303423488, (1142519253568571137 : ℚ) / 1152921504606846976⟩, ⟨(943952626790296005 : ℚ) / 1152921504606846976, (943966428868423075 : ℚ) / 1152921504606846976⟩, ⟨(547061899247579717 : ℚ) / 1152921504606846976, (136766741113208657 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer28
  offsetRadius := (36477435423 : ℚ) / 36028797018963968
  inputRadius := (1885006045354289833 : ℚ) / 1152921504606846976
theorem tangent28_1_valid : DoubletonTangentSemantic.ResidualValid tangent28_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state30 : Doubleton 2 := { KAMCoreIIC0.Family.state30 with
  parameters := parameters
  remainderBox := ![⟨(-58217101 : ℚ) / 1152921504606846976, (7277137 : ℚ) / 144115188075855872⟩, ⟨(-9630255 : ℚ) / 288230376151711744, (38521019 : ℚ) / 1152921504606846976⟩, ⟨(-12750749 : ℚ) / 1152921504606846976, (12750749 : ℚ) / 1152921504606846976⟩] }
def step29 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step29 with
  input := state29
  output := state30 }
theorem step29_valid : step29.Valid := by
  refine ⟨KAMCoreIIC0.Family.step29_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step29_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step29_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step29_accepted : step29.Accepted :=
  ⟨KAMCoreIIC0.Family.step29_accepted.1,step29_valid,KAMCoreIIC0.Family.step29_accepted.2.2⟩
theorem transfer29_valid : DoubletonTangentSemantic.CenterBounds step29
    KAMCoreIIPrecise.transfer29 := KAMCoreIIPrecise.transfer29_valid

def tangent29_0 : DoubletonTangent 2 where
  step := step29
  inputBox := ![⟨(42453777127901887 : ℚ) / 36028797018963968, (1358541418386979151 : ℚ) / 1152921504606846976⟩, ⟨(-243502844895448377 : ℚ) / 288230376151711744, (-486998714104679437 : ℚ) / 576460752303423488⟩, ⟨(-2528865094147 : ℚ) / 1152921504606846976, (2528865094173 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1459621162204691117 : ℚ) / 1152921504606846976, (729821816646084821 : ℚ) / 576460752303423488⟩, ⟨(-488806300997505273 : ℚ) / 576460752303423488, (-977597764054915713 : ℚ) / 1152921504606846976⟩, ⟨(-1270975129613 : ℚ) / 576460752303423488, (635487564813 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer29
  offsetRadius := (1214487251343 : ℚ) / 1152921504606846976
  inputRadius := (2044369171632854503 : ℚ) / 1152921504606846976
theorem tangent29_0_valid : DoubletonTangentSemantic.ResidualValid tangent29_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent29_1 : DoubletonTangent 2 where
  step := step29
  inputBox := ![⟨(571249538914063499 : ℚ) / 576460752303423488, (1142519253568571137 : ℚ) / 1152921504606846976⟩, ⟨(943952626790296005 : ℚ) / 1152921504606846976, (943966428868423075 : ℚ) / 1152921504606846976⟩, ⟨(547061899247579717 : ℚ) / 1152921504606846976, (136766741113208657 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1161455043525704595 : ℚ) / 1152921504606846976, (580738547761930745 : ℚ) / 576460752303423488⟩, ⟨(498530945725569573 : ℚ) / 576460752303423488, (997076558126269721 : ℚ) / 1152921504606846976⟩, ⟨(254745216757083085 : ℚ) / 576460752303423488, (254747751219594877 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer29
  offsetRadius := (1214487251343 : ℚ) / 1152921504606846976
  inputRadius := (962146170464354969 : ℚ) / 576460752303423488
theorem tangent29_1_valid : DoubletonTangentSemantic.ResidualValid tangent29_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
