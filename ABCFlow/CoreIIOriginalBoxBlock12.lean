/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock11
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state121 : Doubleton 2 := { KAMCoreIIC0.Family.state121 with
  parameters := parameters
  remainderBox := ![⟨(-903618949 : ℚ) / 288230376151711744, (112952367 : ℚ) / 36028797018963968⟩, ⟨(-4091781671 : ℚ) / 1152921504606846976, (1022945403 : ℚ) / 288230376151711744⟩, ⟨(-647255623 : ℚ) / 1152921504606846976, (647255633 : ℚ) / 1152921504606846976⟩] }
def step120 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step120 with
  input := state120
  output := state121 }
theorem step120_valid : step120.Valid := by
  refine ⟨KAMCoreIIC0.Family.step120_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step120_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step120_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step120_accepted : step120.Accepted :=
  ⟨KAMCoreIIC0.Family.step120_accepted.1,step120_valid,KAMCoreIIC0.Family.step120_accepted.2.2⟩
theorem transfer120_valid : DoubletonTangentSemantic.CenterBounds step120
    KAMCoreIIPrecise.transfer120 := KAMCoreIIPrecise.transfer120_valid

def tangent120_0 : DoubletonTangent 2 where
  step := step120
  inputBox := ![⟨(9958599320517483895 : ℚ) / 1152921504606846976, (2492401091705151913 : ℚ) / 288230376151711744⟩, ⟨(-76889123534216281 : ℚ) / 144115188075855872, (-299699503396791943 : ℚ) / 576460752303423488⟩, ⟨(-359825962665173 : ℚ) / 288230376151711744, (1439303850660849 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(10103055264085772743 : ℚ) / 1152921504606846976, (5057789780563134289 : ℚ) / 576460752303423488⟩, ⟨(-329742283009761825 : ℚ) / 576460752303423488, (-642598570617321455 : ℚ) / 1152921504606846976⟩, ⟨(-1336507843033539 : ℚ) / 1152921504606846976, (334126960758419 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer120
  offsetRadius := (1218112651615 : ℚ) / 288230376151711744
  inputRadius := (5885157458542490031 : ℚ) / 576460752303423488
theorem tangent120_0_valid : DoubletonTangentSemantic.ResidualValid tangent120_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent120_1 : DoubletonTangent 2 where
  step := step120
  inputBox := ![⟨(1589799883919157215 : ℚ) / 576460752303423488, (3181932444460525779 : ℚ) / 1152921504606846976⟩, ⟨(155185854106603981 : ℚ) / 1152921504606846976, (158209449782766207 : ℚ) / 1152921504606846976⟩, ⟨(143410370174132247 : ℚ) / 1152921504606846976, (143965870472142701 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3249954914116746625 : ℚ) / 1152921504606846976, (3252585403272801751 : ℚ) / 1152921504606846976⟩, ⟨(10305968215478201 : ℚ) / 72057594037927936, (168145809254347457 : ℚ) / 1152921504606846976⟩, ⟨(132673533478331331 : ℚ) / 1152921504606846976, (133190607938581301 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer120
  offsetRadius := (1218112651615 : ℚ) / 288230376151711744
  inputRadius := (3756818603934822861 : ℚ) / 1152921504606846976
theorem tangent120_1_valid : DoubletonTangentSemantic.ResidualValid tangent120_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state122 : Doubleton 2 := { KAMCoreIIC0.Family.state122 with
  parameters := parameters
  remainderBox := ![⟨(-507280271 : ℚ) / 144115188075855872, (4058242109 : ℚ) / 1152921504606846976⟩, ⟨(-1093969261 : ℚ) / 288230376151711744, (4375876979 : ℚ) / 1152921504606846976⟩, ⟨(-151169751 : ℚ) / 288230376151711744, (604679013 : ℚ) / 1152921504606846976⟩] }
def step121 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step121 with
  input := state121
  output := state122 }
theorem step121_valid : step121.Valid := by
  refine ⟨KAMCoreIIC0.Family.step121_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step121_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step121_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step121_accepted : step121.Accepted :=
  ⟨KAMCoreIIC0.Family.step121_accepted.1,step121_valid,KAMCoreIIC0.Family.step121_accepted.2.2⟩
theorem transfer121_valid : DoubletonTangentSemantic.CenterBounds step121
    KAMCoreIIPrecise.transfer121 := KAMCoreIIPrecise.transfer121_valid

def tangent121_0 : DoubletonTangent 2 where
  step := step121
  inputBox := ![⟨(10103055264085772743 : ℚ) / 1152921504606846976, (5057789780563134289 : ℚ) / 576460752303423488⟩, ⟨(-329742283009761825 : ℚ) / 576460752303423488, (-642598570617321455 : ℚ) / 1152921504606846976⟩, ⟨(-1336507843033539 : ℚ) / 1152921504606846976, (334126960758419 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(5125299452837702539 : ℚ) / 576460752303423488, (10264899205562853305 : ℚ) / 1152921504606846976⟩, ⟨(-352178630492282009 : ℚ) / 576460752303423488, (-686305199886891013 : ℚ) / 1152921504606846976⟩, ⟨(-622609621332583 : ℚ) / 576460752303423488, (311304810666323 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer121
  offsetRadius := (2432106857331 : ℚ) / 576460752303423488
  inputRadius := (11731688385945345719 : ℚ) / 1152921504606846976
theorem tangent121_0_valid : DoubletonTangentSemantic.ResidualValid tangent121_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent121_1 : DoubletonTangent 2 where
  step := step121
  inputBox := ![⟨(3249954914116746625 : ℚ) / 1152921504606846976, (3252585403272801751 : ℚ) / 1152921504606846976⟩, ⟨(10305968215478201 : ℚ) / 72057594037927936, (168145809254347457 : ℚ) / 1152921504606846976⟩, ⟨(132673533478331331 : ℚ) / 1152921504606846976, (133190607938581301 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1663283518104906647 : ℚ) / 576460752303423488, (208096575148276163 : ℚ) / 72057594037927936⟩, ⟨(175710063762278029 : ℚ) / 1152921504606846976, (44796509026858857 : ℚ) / 288230376151711744⟩, ⟨(15390827338840455 : ℚ) / 144115188075855872, (123609621336110577 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer121
  offsetRadius := (2432106857331 : ℚ) / 576460752303423488
  inputRadius := (3771209588369710687 : ℚ) / 1152921504606846976
theorem tangent121_1_valid : DoubletonTangentSemantic.ResidualValid tangent121_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state123 : Doubleton 2 := { KAMCoreIIC0.Family.state123 with
  parameters := parameters
  remainderBox := ![⟨(-2284394369 : ℚ) / 576460752303423488, (4568788673 : ℚ) / 1152921504606846976⟩, ⟨(-4654296609 : ℚ) / 1152921504606846976, (1163574135 : ℚ) / 288230376151711744⟩, ⟨(-141755999 : ℚ) / 288230376151711744, (141756001 : ℚ) / 288230376151711744⟩] }
def step122 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step122 with
  input := state122
  output := state123 }
theorem step122_valid : step122.Valid := by
  refine ⟨KAMCoreIIC0.Family.step122_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step122_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step122_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step122_accepted : step122.Accepted :=
  ⟨KAMCoreIIC0.Family.step122_accepted.1,step122_valid,KAMCoreIIC0.Family.step122_accepted.2.2⟩
theorem transfer122_valid : DoubletonTangentSemantic.CenterBounds step122
    KAMCoreIIPrecise.transfer122 := KAMCoreIIPrecise.transfer122_valid

def tangent122_0 : DoubletonTangent 2 where
  step := step122
  inputBox := ![⟨(5125299452837702539 : ℚ) / 576460752303423488, (10264899205562853305 : ℚ) / 1152921504606846976⟩, ⟨(-352178630492282009 : ℚ) / 576460752303423488, (-686305199886891013 : ℚ) / 1152921504606846976⟩, ⟨(-622609621332583 : ℚ) / 576460752303423488, (311304810666323 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(10402008556753976191 : ℚ) / 1152921504606846976, (1302294494914760637 : ℚ) / 144115188075855872⟩, ⟨(-748211408294930963 : ℚ) / 1152921504606846976, (-729017294930073911 : ℚ) / 1152921504606846976⟩, ⟨(-291057902893335 : ℚ) / 288230376151711744, (1164231611573441 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer122
  offsetRadius := (2432134588241 : ℚ) / 576460752303423488
  inputRadius := (5854699047259483195 : ℚ) / 576460752303423488
theorem tangent122_0_valid : DoubletonTangentSemantic.ResidualValid tangent122_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent122_1 : DoubletonTangent 2 where
  step := step122
  inputBox := ![⟨(1663283518104906647 : ℚ) / 576460752303423488, (208096575148276163 : ℚ) / 72057594037927936⟩, ⟨(175710063762278029 : ℚ) / 1152921504606846976, (44796509026858857 : ℚ) / 288230376151711744⟩, ⟨(15390827338840455 : ℚ) / 144115188075855872, (123609621336110577 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3410117656978382329 : ℚ) / 1152921504606846976, (853374047052009351 : ℚ) / 288230376151711744⟩, ⟨(187102519608103537 : ℚ) / 1152921504606846976, (95399804848600195 : ℚ) / 576460752303423488⟩, ⟨(114641887633816843 : ℚ) / 1152921504606846976, (115094728012517999 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer122
  offsetRadius := (2432134588241 : ℚ) / 576460752303423488
  inputRadius := (3795947708838924197 : ℚ) / 1152921504606846976
theorem tangent122_1_valid : DoubletonTangentSemantic.ResidualValid tangent122_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state124 : Doubleton 2 := { KAMCoreIIC0.Family.state124 with
  parameters := parameters
  remainderBox := ![⟨(-5147472701 : ℚ) / 1152921504606846976, (5147472627 : ℚ) / 1152921504606846976⟩, ⟨(-2459261509 : ℚ) / 576460752303423488, (76851921 : ℚ) / 18014398509481984⟩, ⟨(-533722909 : ℚ) / 1152921504606846976, (533722917 : ℚ) / 1152921504606846976⟩] }
def step123 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step123 with
  input := state123
  output := state124 }
theorem step123_valid : step123.Valid := by
  refine ⟨KAMCoreIIC0.Family.step123_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step123_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step123_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step123_accepted : step123.Accepted :=
  ⟨KAMCoreIIC0.Family.step123_accepted.1,step123_valid,KAMCoreIIC0.Family.step123_accepted.2.2⟩
theorem transfer123_valid : DoubletonTangentSemantic.CenterBounds step123
    KAMCoreIIPrecise.transfer123 := KAMCoreIIPrecise.transfer123_valid

def tangent123_0 : DoubletonTangent 2 where
  step := step123
  inputBox := ![⟨(10402008556753976191 : ℚ) / 1152921504606846976, (1302294494914760637 : ℚ) / 144115188075855872⟩, ⟨(-748211408294930963 : ℚ) / 1152921504606846976, (-729017294930073911 : ℚ) / 1152921504606846976⟩, ⟨(-291057902893335 : ℚ) / 288230376151711744, (1164231611573441 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5279063534319438043 : ℚ) / 576460752303423488, (10576797874271604905 : ℚ) / 1152921504606846976⟩, ⟨(-789201364568607467 : ℚ) / 1152921504606846976, (-384462112894462927 : ℚ) / 576460752303423488⟩, ⟨(-273099618253705 : ℚ) / 288230376151711744, (1092398473014923 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer123
  offsetRadius := (4874648403961 : ℚ) / 1152921504606846976
  inputRadius := (11707982429420856555 : ℚ) / 1152921504606846976
theorem tangent123_0_valid : DoubletonTangentSemantic.ResidualValid tangent123_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent123_1 : DoubletonTangent 2 where
  step := step123
  inputBox := ![⟨(3410117656978382329 : ℚ) / 1152921504606846976, (853374047052009351 : ℚ) / 288230376151711744⟩, ⟨(187102519608103537 : ℚ) / 1152921504606846976, (95399804848600195 : ℚ) / 576460752303423488⟩, ⟨(114641887633816843 : ℚ) / 1152921504606846976, (115094728012517999 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(109408764298793045 : ℚ) / 36028797018963968, (3504913097376707325 : ℚ) / 1152921504606846976⟩, ⟨(198477782490988629 : ℚ) / 1152921504606846976, (101192364267484279 : ℚ) / 576460752303423488⟩, ⟨(26774536411250813 : ℚ) / 288230376151711744, (53762155512794005 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer123
  offsetRadius := (4874648403961 : ℚ) / 1152921504606846976
  inputRadius := (1916426139369319507 : ℚ) / 576460752303423488
theorem tangent123_1_valid : DoubletonTangentSemantic.ResidualValid tangent123_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state125 : Doubleton 2 := { KAMCoreIIC0.Family.state125 with
  parameters := parameters
  remainderBox := ![⟨(-5792438757 : ℚ) / 1152921504606846976, (5792438675 : ℚ) / 1152921504606846976⟩, ⟨(-5154985557 : ℚ) / 1152921504606846976, (5154985479 : ℚ) / 1152921504606846976⟩, ⟨(-252136673 : ℚ) / 576460752303423488, (504273353 : ℚ) / 1152921504606846976⟩] }
def step124 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step124 with
  input := state124
  output := state125 }
theorem step124_valid : step124.Valid := by
  refine ⟨KAMCoreIIC0.Family.step124_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step124_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step124_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step124_accepted : step124.Accepted :=
  ⟨KAMCoreIIC0.Family.step124_accepted.1,step124_valid,KAMCoreIIC0.Family.step124_accepted.2.2⟩
theorem transfer124_valid : DoubletonTangentSemantic.CenterBounds step124
    KAMCoreIIPrecise.transfer124 := KAMCoreIIPrecise.transfer124_valid

def tangent124_0 : DoubletonTangent 2 where
  step := step124
  inputBox := ![⟨(5279063534319438043 : ℚ) / 576460752303423488, (10576797874271604905 : ℚ) / 1152921504606846976⟩, ⟨(-789201364568607467 : ℚ) / 1152921504606846976, (-384462112894462927 : ℚ) / 576460752303423488⟩, ⟨(-273099618253705 : ℚ) / 288230376151711744, (1092398473014923 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(10719876256213193713 : ℚ) / 1152921504606846976, (10741139058336870483 : ℚ) / 1152921504606846976⟩, ⟨(-825249517240037797 : ℚ) / 1152921504606846976, (-50250272202387211 : ℚ) / 72057594037927936⟩, ⟨(-514332568571299 : ℚ) / 576460752303423488, (514332568571347 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer124
  offsetRadius := (2448697517939 : ℚ) / 576460752303423488
  inputRadius := (11732113431462586505 : ℚ) / 1152921504606846976
theorem tangent124_0_valid : DoubletonTangentSemantic.ResidualValid tangent124_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent124_1 : DoubletonTangent 2 where
  step := step124
  inputBox := ![⟨(109408764298793045 : ℚ) / 36028797018963968, (3504913097376707325 : ℚ) / 1152921504606846976⟩, ⟨(198477782490988629 : ℚ) / 1152921504606846976, (101192364267484279 : ℚ) / 576460752303423488⟩, ⟨(26774536411250813 : ℚ) / 288230376151711744, (53762155512794005 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3599647709452678441 : ℚ) / 1152921504606846976, (3603986761067720917 : ℚ) / 1152921504606846976⟩, ⟨(52296186604229433 : ℚ) / 288230376151711744, (53319875032760935 : ℚ) / 288230376151711744⟩, ⟨(25095989898318357 : ℚ) / 288230376151711744, (50393274518666083 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer124
  offsetRadius := (2448697517939 : ℚ) / 576460752303423488
  inputRadius := (3883618998212332809 : ℚ) / 1152921504606846976
theorem tangent124_1_valid : DoubletonTangentSemantic.ResidualValid tangent124_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state126 : Doubleton 2 := { KAMCoreIIC0.Family.state126 with
  parameters := parameters
  remainderBox := ![⟨(-3248917097 : ℚ) / 576460752303423488, (6497834101 : ℚ) / 1152921504606846976⟩, ⟨(-5349630543 : ℚ) / 1152921504606846976, (5349630461 : ℚ) / 1152921504606846976⟩, ⟨(-59781623 : ℚ) / 144115188075855872, (478252991 : ℚ) / 1152921504606846976⟩] }
def step125 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step125 with
  input := state125
  output := state126 }
theorem step125_valid : step125.Valid := by
  refine ⟨KAMCoreIIC0.Family.step125_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step125_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step125_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step125_accepted : step125.Accepted :=
  ⟨KAMCoreIIC0.Family.step125_accepted.1,step125_valid,KAMCoreIIC0.Family.step125_accepted.2.2⟩
theorem transfer125_valid : DoubletonTangentSemantic.CenterBounds step125
    KAMCoreIIPrecise.transfer125 := KAMCoreIIPrecise.transfer125_valid

def tangent125_0 : DoubletonTangent 2 where
  step := step125
  inputBox := ![⟨(10719876256213193713 : ℚ) / 1152921504606846976, (10741139058336870483 : ℚ) / 1152921504606846976⟩, ⟨(-825249517240037797 : ℚ) / 1152921504606846976, (-50250272202387211 : ℚ) / 72057594037927936⟩, ⟨(-514332568571299 : ℚ) / 576460752303423488, (514332568571347 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(10888212644708613485 : ℚ) / 1152921504606846976, (10912311601956120799 : ℚ) / 1152921504606846976⟩, ⟨(-854212556233321751 : ℚ) / 1152921504606846976, (-832172288205735353 : ℚ) / 1152921504606846976⟩, ⟨(-486036567543741 : ℚ) / 576460752303423488, (486036567543781 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer125
  offsetRadius := (1233610134347 : ℚ) / 288230376151711744
  inputRadius := (11786339946645382143 : ℚ) / 1152921504606846976
theorem tangent125_0_valid : DoubletonTangentSemantic.ResidualValid tangent125_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent125_1 : DoubletonTangent 2 where
  step := step125
  inputBox := ![⟨(3599647709452678441 : ℚ) / 1152921504606846976, (3603986761067720917 : ℚ) / 1152921504606846976⟩, ⟨(52296186604229433 : ℚ) / 288230376151711744, (53319875032760935 : ℚ) / 288230376151711744⟩, ⟨(25095989898318357 : ℚ) / 288230376151711744, (50393274518666083 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3705658909196389759 : ℚ) / 1152921504606846976, (463818999555240267 : ℚ) / 144115188075855872⟩, ⟨(109272558622466679 : ℚ) / 576460752303423488, (27849308033390263 : ℚ) / 144115188075855872⟩, ⟨(94398133835546097 : ℚ) / 1152921504606846976, (94779893850305307 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer125
  offsetRadius := (1233610134347 : ℚ) / 288230376151711744
  inputRadius := (3949686060501340817 : ℚ) / 1152921504606846976
theorem tangent125_1_valid : DoubletonTangentSemantic.ResidualValid tangent125_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state127 : Doubleton 2 := { KAMCoreIIC0.Family.state127 with
  parameters := parameters
  remainderBox := ![⟨(-7253387549 : ℚ) / 1152921504606846976, (1813346861 : ℚ) / 288230376151711744⟩, ⟨(-2744667103 : ℚ) / 576460752303423488, (1372333531 : ℚ) / 288230376151711744⟩, ⟨(-455211179 : ℚ) / 1152921504606846976, (227605593 : ℚ) / 576460752303423488⟩] }
def step126 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step126 with
  input := state126
  output := state127 }
theorem step126_valid : step126.Valid := by
  refine ⟨KAMCoreIIC0.Family.step126_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step126_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step126_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step126_accepted : step126.Accepted :=
  ⟨KAMCoreIIC0.Family.step126_accepted.1,step126_valid,KAMCoreIIC0.Family.step126_accepted.2.2⟩
theorem transfer126_valid : DoubletonTangentSemantic.CenterBounds step126
    KAMCoreIIPrecise.transfer126 := KAMCoreIIPrecise.transfer126_valid

def tangent126_0 : DoubletonTangent 2 where
  step := step126
  inputBox := ![⟨(10888212644708613485 : ℚ) / 1152921504606846976, (10912311601956120799 : ℚ) / 1152921504606846976⟩, ⟨(-854212556233321751 : ℚ) / 1152921504606846976, (-832172288205735353 : ℚ) / 1152921504606846976⟩, ⟨(-486036567543741 : ℚ) / 576460752303423488, (486036567543781 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1382999663283100279 : ℚ) / 144115188075855872, (1386391827971034263 : ℚ) / 144115188075855872⟩, ⟨(-218521320173455119 : ℚ) / 288230376151711744, (-851477001831714459 : ℚ) / 1152921504606846976⟩, ⟨(-460873777176799 : ℚ) / 576460752303423488, (230436888588421 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer126
  offsetRadius := (2493748502195 : ℚ) / 576460752303423488
  inputRadius := (2968713224053079653 : ℚ) / 288230376151711744
theorem tangent126_0_valid : DoubletonTangentSemantic.ResidualValid tangent126_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent126_1 : DoubletonTangent 2 where
  step := step126
  inputBox := ![⟨(3705658909196389759 : ℚ) / 1152921504606846976, (463818999555240267 : ℚ) / 144115188075855872⟩, ⟨(109272558622466679 : ℚ) / 576460752303423488, (27849308033390263 : ℚ) / 144115188075855872⟩, ⟨(94398133835546097 : ℚ) / 1152921504606846976, (94779893850305307 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3818540692816373469 : ℚ) / 1152921504606846976, (3824027362205238817 : ℚ) / 1152921504606846976⟩, ⟨(112949909401534479 : ℚ) / 576460752303423488, (230260172088363143 : ℚ) / 1152921504606846976⟩, ⟨(89048517844284061 : ℚ) / 1152921504606846976, (44705936361230119 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer126
  offsetRadius := (2493748502195 : ℚ) / 576460752303423488
  inputRadius := (2016051296504689337 : ℚ) / 576460752303423488
theorem tangent126_1_valid : DoubletonTangentSemantic.ResidualValid tangent126_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state128 : Doubleton 2 := { KAMCoreIIC0.Family.state128 with
  parameters := parameters
  remainderBox := ![⟨(-8044997227 : ℚ) / 1152921504606846976, (8044997109 : ℚ) / 1152921504606846976⟩, ⟨(-2781428065 : ℚ) / 576460752303423488, (5562856049 : ℚ) / 1152921504606846976⟩, ⟨(-217396425 : ℚ) / 576460752303423488, (54349107 : ℚ) / 144115188075855872⟩] }
def step127 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step127 with
  input := state127
  output := state128 }
theorem step127_valid : step127.Valid := by
  refine ⟨KAMCoreIIC0.Family.step127_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step127_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step127_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step127_accepted : step127.Accepted :=
  ⟨KAMCoreIIC0.Family.step127_accepted.1,step127_valid,KAMCoreIIC0.Family.step127_accepted.2.2⟩
theorem transfer127_valid : DoubletonTangentSemantic.CenterBounds step127
    KAMCoreIIPrecise.transfer127 := KAMCoreIIPrecise.transfer127_valid

def tangent127_0 : DoubletonTangent 2 where
  step := step127
  inputBox := ![⟨(1382999663283100279 : ℚ) / 144115188075855872, (1386391827971034263 : ℚ) / 144115188075855872⟩, ⟨(-218521320173455119 : ℚ) / 288230376151711744, (-851477001831714459 : ℚ) / 1152921504606846976⟩, ⟨(-460873777176799 : ℚ) / 576460752303423488, (230436888588421 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(11247770306704645483 : ℚ) / 1152921504606846976, (11278090197383381435 : ℚ) / 1152921504606846976⟩, ⟨(-441606868145132545 : ℚ) / 576460752303423488, (-860310651961368403 : ℚ) / 1152921504606846976⟩, ⟨(-219218506844699 : ℚ) / 288230376151711744, (876874027378907 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer127
  offsetRadius := (5058393252181 : ℚ) / 1152921504606846976
  inputRadius := (12002144282975710635 : ℚ) / 1152921504606846976
theorem tangent127_0_valid : DoubletonTangentSemantic.ResidualValid tangent127_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent127_1 : DoubletonTangent 2 where
  step := step127
  inputBox := ![⟨(3818540692816373469 : ℚ) / 1152921504606846976, (3824027362205238817 : ℚ) / 1152921504606846976⟩, ⟨(112949909401534479 : ℚ) / 576460752303423488, (230260172088363143 : ℚ) / 1152921504606846976⟩, ⟨(89048517844284061 : ℚ) / 1152921504606846976, (44705936361230119 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3937266016976658103 : ℚ) / 1152921504606846976, (3943374627063866677 : ℚ) / 1152921504606846976⟩, ⟨(57665979807736637 : ℚ) / 288230376151711744, (235082777923559715 : ℚ) / 1152921504606846976⟩, ⟨(84249781882843349 : ℚ) / 1152921504606846976, (84596854574349281 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer127
  offsetRadius := (5058393252181 : ℚ) / 1152921504606846976
  inputRadius := (4131576699308515335 : ℚ) / 1152921504606846976
theorem tangent127_1_valid : DoubletonTangentSemantic.ResidualValid tangent127_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state129 : Doubleton 2 := { KAMCoreIIC0.Family.state129 with
  parameters := parameters
  remainderBox := ![⟨(-4427654311 : ℚ) / 576460752303423488, (8855308491 : ℚ) / 1152921504606846976⟩, ⟨(-5562256699 : ℚ) / 1152921504606846976, (2781128309 : ℚ) / 576460752303423488⟩, ⟨(-416575593 : ℚ) / 1152921504606846976, (208287799 : ℚ) / 576460752303423488⟩] }
def step128 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step128 with
  input := state128
  output := state129 }
theorem step128_valid : step128.Valid := by
  refine ⟨KAMCoreIIC0.Family.step128_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step128_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step128_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step128_accepted : step128.Accepted :=
  ⟨KAMCoreIIC0.Family.step128_accepted.1,step128_valid,KAMCoreIIC0.Family.step128_accepted.2.2⟩
theorem transfer128_valid : DoubletonTangentSemantic.CenterBounds step128
    KAMCoreIIPrecise.transfer128 := KAMCoreIIPrecise.transfer128_valid

def tangent128_0 : DoubletonTangent 2 where
  step := step128
  inputBox := ![⟨(11247770306704645483 : ℚ) / 1152921504606846976, (11278090197383381435 : ℚ) / 1152921504606846976⟩, ⟨(-441606868145132545 : ℚ) / 576460752303423488, (-860310651961368403 : ℚ) / 1152921504606846976⟩, ⟨(-219218506844699 : ℚ) / 288230376151711744, (876874027378907 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5719723076663169791 : ℚ) / 576460752303423488, (11473022253897941835 : ℚ) / 1152921504606846976⟩, ⟨(-880475132476771757 : ℚ) / 1152921504606846976, (-857583167224917789 : ℚ) / 1152921504606846976⟩, ⟨(-836664404710171 : ℚ) / 1152921504606846976, (418332202355133 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer128
  offsetRadius := (1286763191005 : ℚ) / 288230376151711744
  inputRadius := (12168806840246103535 : ℚ) / 1152921504606846976
theorem tangent128_0_valid : DoubletonTangentSemantic.ResidualValid tangent128_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent128_1 : DoubletonTangent 2 where
  step := step128
  inputBox := ![⟨(3937266016976658103 : ℚ) / 1152921504606846976, (3943374627063866677 : ℚ) / 1152921504606846976⟩, ⟨(57665979807736637 : ℚ) / 288230376151711744, (235082777923559715 : ℚ) / 1152921504606846976⟩, ⟨(84249781882843349 : ℚ) / 1152921504606846976, (84596854574349281 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4060336587058199939 : ℚ) / 1152921504606846976, (2033540923482144481 : ℚ) / 576460752303423488⟩, ⟨(116189019220923233 : ℚ) / 576460752303423488, (118398275839903891 : ℚ) / 576460752303423488⟩, ⟨(39960261427410543 : ℚ) / 576460752303423488, (626977664110135 : ℚ) / 9007199254740992⟩]
  transfer := KAMCoreIIPrecise.transfer128
  offsetRadius := (1286763191005 : ℚ) / 288230376151711744
  inputRadius := (4247597542731033679 : ℚ) / 1152921504606846976
theorem tangent128_1_valid : DoubletonTangentSemantic.ResidualValid tangent128_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state130 : Doubleton 2 := { KAMCoreIIC0.Family.state130 with
  parameters := parameters
  remainderBox := ![⟨(-4832549929 : ℚ) / 576460752303423488, (2416274929 : ℚ) / 288230376151711744⟩, ⟨(-2741688403 : ℚ) / 576460752303423488, (2741688363 : ℚ) / 576460752303423488⟩, ⟨(-100042073 : ℚ) / 288230376151711744, (400168297 : ℚ) / 1152921504606846976⟩] }
def step129 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step129 with
  input := state129
  output := state130 }
theorem step129_valid : step129.Valid := by
  refine ⟨KAMCoreIIC0.Family.step129_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step129_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step129_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step129_accepted : step129.Accepted :=
  ⟨KAMCoreIIC0.Family.step129_accepted.1,step129_valid,KAMCoreIIC0.Family.step129_accepted.2.2⟩
theorem transfer129_valid : DoubletonTangentSemantic.CenterBounds step129
    KAMCoreIIPrecise.transfer129 := KAMCoreIIPrecise.transfer129_valid

def tangent129_0 : DoubletonTangent 2 where
  step := step129
  inputBox := ![⟨(5719723076663169791 : ℚ) / 576460752303423488, (11473022253897941835 : ℚ) / 1152921504606846976⟩, ⟨(-880475132476771757 : ℚ) / 1152921504606846976, (-857583167224917789 : ℚ) / 1152921504606846976⟩, ⟨(-836664404710171 : ℚ) / 1152921504606846976, (418332202355133 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(11637975012988861917 : ℚ) / 1152921504606846976, (11674802737465405477 : ℚ) / 1152921504606846976⟩, ⟨(-865384173062523243 : ℚ) / 1152921504606846976, (-210706406723997779 : ℚ) / 288230376151711744⟩, ⟨(-800319609510083 : ℚ) / 1152921504606846976, (800319609510163 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer129
  offsetRadius := (656642784955 : ℚ) / 144115188075855872
  inputRadius := (3093708409906894259 : ℚ) / 288230376151711744
theorem tangent129_0_valid : DoubletonTangentSemantic.ResidualValid tangent129_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent129_1 : DoubletonTangent 2 where
  step := step129
  inputBox := ![⟨(4060336587058199939 : ℚ) / 1152921504606846976, (2033540923482144481 : ℚ) / 576460752303423488⟩, ⟨(116189019220923233 : ℚ) / 576460752303423488, (118398275839903891 : ℚ) / 576460752303423488⟩, ⟨(39960261427410543 : ℚ) / 576460752303423488, (626977664110135 : ℚ) / 9007199254740992⟩]
  outputBox := ![⟨(4185787794009170071 : ℚ) / 1152921504606846976, (2096584623289328895 : ℚ) / 576460752303423488⟩, ⟨(28843171159493551 : ℚ) / 144115188075855872, (29387683699950099 : ℚ) / 144115188075855872⟩, ⟨(75979916846700951 : ℚ) / 1152921504606846976, (76299602859196543 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer129
  offsetRadius := (656642784955 : ℚ) / 144115188075855872
  inputRadius := (547381125709569925 : ℚ) / 144115188075855872
theorem tangent129_1_valid : DoubletonTangentSemantic.ResidualValid tangent129_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
