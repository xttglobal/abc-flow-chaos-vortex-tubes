/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock13
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state141 : Doubleton 2 := { KAMCoreIIC0.Family.state141 with
  parameters := parameters
  remainderBox := ![⟨(-13994691497 : ℚ) / 1152921504606846976, (3498672825 : ℚ) / 288230376151711744⟩, ⟨(-5933925321 : ℚ) / 1152921504606846976, (1483481309 : ℚ) / 288230376151711744⟩, ⟨(-548838283 : ℚ) / 1152921504606846976, (137209571 : ℚ) / 288230376151711744⟩] }
def step140 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step140 with
  input := state140
  output := state141 }
theorem step140_valid : step140.Valid := by
  refine ⟨KAMCoreIIC0.Family.step140_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step140_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step140_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step140_accepted : step140.Accepted :=
  ⟨KAMCoreIIC0.Family.step140_accepted.1,step140_valid,KAMCoreIIC0.Family.step140_accepted.2.2⟩
theorem transfer140_valid : DoubletonTangentSemantic.CenterBounds step140
    KAMCoreIIPrecise.transfer140 := KAMCoreIIPrecise.transfer140_valid

def tangent140_0 : DoubletonTangent 2 where
  step := step140
  inputBox := ![⟨(3218390490140521749 : ℚ) / 288230376151711744, (12927884824873414265 : ℚ) / 1152921504606846976⟩, ⟨(-886703404225836041 : ℚ) / 1152921504606846976, (-863183837947461031 : ℚ) / 1152921504606846976⟩, ⟨(-518084078569921 : ℚ) / 576460752303423488, (129521019642525 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(6386169470415913441 : ℚ) / 576460752303423488, (12826470112778591337 : ℚ) / 1152921504606846976⟩, ⟨(-114318591919317151 : ℚ) / 144115188075855872, (-890244041841451845 : ℚ) / 1152921504606846976⟩, ⟨(-1054947436824625 : ℚ) / 1152921504606846976, (131868429603109 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer140
  offsetRadius := (1628460149835 : ℚ) / 288230376151711744
  inputRadius := (15026961339407920945 : ℚ) / 1152921504606846976
theorem tangent140_0_valid : DoubletonTangentSemantic.ResidualValid tangent140_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent140_1 : DoubletonTangent 2 where
  step := step140
  inputBox := ![⟨(1228839740692764527 : ℚ) / 288230376151711744, (2463094886764143061 : ℚ) / 576460752303423488⟩, ⟨(243898919064917615 : ℚ) / 1152921504606846976, (248470262345246939 : ℚ) / 1152921504606846976⟩, ⟨(91256924959947899 : ℚ) / 1152921504606846976, (91696723325096455 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4871186150528399303 : ℚ) / 1152921504606846976, (4881980873312994241 : ℚ) / 1152921504606846976⟩, ⟨(125110134518146547 : ℚ) / 576460752303423488, (254947941540379439 : ℚ) / 1152921504606846976⟩, ⟨(46063983241376533 : ℚ) / 576460752303423488, (92578715797795529 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer140
  offsetRadius := (1628460149835 : ℚ) / 288230376151711744
  inputRadius := (2859453937600023399 : ℚ) / 576460752303423488
theorem tangent140_1_valid : DoubletonTangentSemantic.ResidualValid tangent140_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state142 : Doubleton 2 := { KAMCoreIIC0.Family.state142 with
  parameters := parameters
  remainderBox := ![⟨(-13923019745 : ℚ) / 1152921504606846976, (435094361 : ℚ) / 36028797018963968⟩, ⟨(-6138286755 : ℚ) / 1152921504606846976, (3069143333 : ℚ) / 576460752303423488⟩, ⟨(-278378435 : ℚ) / 576460752303423488, (278378435 : ℚ) / 576460752303423488⟩] }
def step141 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step141 with
  input := state141
  output := state142 }
theorem step141_valid : step141.Valid := by
  refine ⟨KAMCoreIIC0.Family.step141_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step141_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step141_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step141_accepted : step141.Accepted :=
  ⟨KAMCoreIIC0.Family.step141_accepted.1,step141_valid,KAMCoreIIC0.Family.step141_accepted.2.2⟩
theorem transfer141_valid : DoubletonTangentSemantic.CenterBounds step141
    KAMCoreIIPrecise.transfer141 := KAMCoreIIPrecise.transfer141_valid

def tangent141_0 : DoubletonTangent 2 where
  step := step141
  inputBox := ![⟨(6386169470415913441 : ℚ) / 576460752303423488, (12826470112778591337 : ℚ) / 1152921504606846976⟩, ⟨(-114318591919317151 : ℚ) / 144115188075855872, (-890244041841451845 : ℚ) / 1152921504606846976⟩, ⟨(-1054947436824625 : ℚ) / 1152921504606846976, (131868429603109 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(12614341770003878591 : ℚ) / 1152921504606846976, (12668214983062131957 : ℚ) / 1152921504606846976⟩, ⟨(-943952611409933999 : ℚ) / 1152921504606846976, (-229705025075472645 : ℚ) / 288230376151711744⟩, ⟨(-1067106285213105 : ℚ) / 1152921504606846976, (1067106285213145 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer141
  offsetRadius := (6503040548437 : ℚ) / 1152921504606846976
  inputRadius := (7503374005731937327 : ℚ) / 576460752303423488
theorem tangent141_0_valid : DoubletonTangentSemantic.ResidualValid tangent141_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent141_1 : DoubletonTangent 2 where
  step := step141
  inputBox := ![⟨(4871186150528399303 : ℚ) / 1152921504606846976, (4881980873312994241 : ℚ) / 1152921504606846976⟩, ⟨(125110134518146547 : ℚ) / 576460752303423488, (254947941540379439 : ℚ) / 1152921504606846976⟩, ⟨(46063983241376533 : ℚ) / 576460752303423488, (92578715797795529 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4800112568760783377 : ℚ) / 1152921504606846976, (4810856918962877185 : ℚ) / 1152921504606846976⟩, ⟨(256925817126644067 : ℚ) / 1152921504606846976, (16363637224568157 : ℚ) / 72057594037927936⟩, ⟨(92416189952300723 : ℚ) / 1152921504606846976, (92875071640432073 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer141
  offsetRadius := (6503040548437 : ℚ) / 1152921504606846976
  inputRadius := (5704745759248181265 : ℚ) / 1152921504606846976
theorem tangent141_1_valid : DoubletonTangentSemantic.ResidualValid tangent141_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state143 : Doubleton 2 := { KAMCoreIIC0.Family.state143 with
  parameters := parameters
  remainderBox := ![⟨(-3457752945 : ℚ) / 288230376151711744, (6915505797 : ℚ) / 576460752303423488⟩, ⟨(-3174201785 : ℚ) / 576460752303423488, (6348403479 : ℚ) / 1152921504606846976⟩, ⟨(-561382805 : ℚ) / 1152921504606846976, (561382805 : ℚ) / 1152921504606846976⟩] }
def step142 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step142 with
  input := state142
  output := state143 }
theorem step142_valid : step142.Valid := by
  refine ⟨KAMCoreIIC0.Family.step142_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step142_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step142_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step142_accepted : step142.Accepted :=
  ⟨KAMCoreIIC0.Family.step142_accepted.1,step142_valid,KAMCoreIIC0.Family.step142_accepted.2.2⟩
theorem transfer142_valid : DoubletonTangentSemantic.CenterBounds step142
    KAMCoreIIPrecise.transfer142 := KAMCoreIIPrecise.transfer142_valid

def tangent142_0 : DoubletonTangent 2 where
  step := step142
  inputBox := ![⟨(12614341770003878591 : ℚ) / 1152921504606846976, (12668214983062131957 : ℚ) / 1152921504606846976⟩, ⟨(-943952611409933999 : ℚ) / 1152921504606846976, (-229705025075472645 : ℚ) / 288230376151711744⟩, ⟨(-1067106285213105 : ℚ) / 1152921504606846976, (1067106285213145 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(6201171467664094795 : ℚ) / 576460752303423488, (6227945204567632703 : ℚ) / 576460752303423488⟩, ⟨(-974383795506114665 : ℚ) / 1152921504606846976, (-948399700884363771 : ℚ) / 1152921504606846976⟩, ⟨(-536516905504459 : ℚ) / 576460752303423488, (536516905504421 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer142
  offsetRadius := (1614479896629 : ℚ) / 288230376151711744
  inputRadius := (932024201249628099 : ℚ) / 72057594037927936
theorem tangent142_0_valid : DoubletonTangentSemantic.ResidualValid tangent142_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent142_1 : DoubletonTangent 2 where
  step := step142
  inputBox := ![⟨(4800112568760783377 : ℚ) / 1152921504606846976, (4810856918962877185 : ℚ) / 1152921504606846976⟩, ⟨(256925817126644067 : ℚ) / 1152921504606846976, (16363637224568157 : ℚ) / 72057594037927936⟩, ⟨(92416189952300723 : ℚ) / 1152921504606846976, (92875071640432073 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2351753234901969511 : ℚ) / 576460752303423488, (4714185879325774587 : ℚ) / 1152921504606846976⟩, ⟨(264068733727353443 : ℚ) / 1152921504606846976, (269130353413778759 : ℚ) / 1152921504606846976⟩, ⟨(92182686768480931 : ℚ) / 1152921504606846976, (5790433647764285 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer142
  offsetRadius := (1614479896629 : ℚ) / 288230376151711744
  inputRadius := (5656038898955250467 : ℚ) / 1152921504606846976
theorem tangent142_1_valid : DoubletonTangentSemantic.ResidualValid tangent142_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state144 : Doubleton 2 := { KAMCoreIIC0.Family.state144 with
  parameters := parameters
  remainderBox := ![⟨(-6860769539 : ℚ) / 576460752303423488, (13721538899 : ℚ) / 1152921504606846976⟩, ⟨(-204979123 : ℚ) / 36028797018963968, (1639832961 : ℚ) / 288230376151711744⟩, ⟨(-70411741 : ℚ) / 144115188075855872, (563293927 : ℚ) / 1152921504606846976⟩] }
def step143 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step143 with
  input := state143
  output := state144 }
theorem step143_valid : step143.Valid := by
  refine ⟨KAMCoreIIC0.Family.step143_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step143_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step143_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step143_accepted : step143.Accepted :=
  ⟨KAMCoreIIC0.Family.step143_accepted.1,step143_valid,KAMCoreIIC0.Family.step143_accepted.2.2⟩
theorem transfer143_valid : DoubletonTangentSemantic.CenterBounds step143
    KAMCoreIIPrecise.transfer143 := KAMCoreIIPrecise.transfer143_valid

def tangent143_0 : DoubletonTangent 2 where
  step := step143
  inputBox := ![⟨(6201171467664094795 : ℚ) / 576460752303423488, (6227945204567632703 : ℚ) / 576460752303423488⟩, ⟨(-974383795506114665 : ℚ) / 1152921504606846976, (-948399700884363771 : ℚ) / 1152921504606846976⟩, ⟨(-536516905504459 : ℚ) / 576460752303423488, (536516905504421 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(12141241076776160885 : ℚ) / 1152921504606846976, (12194405239645669047 : ℚ) / 1152921504606846976⟩, ⟨(-1005243367325968859 : ℚ) / 1152921504606846976, (-978403776972287263 : ℚ) / 1152921504606846976⟩, ⟨(-1073952463778007 : ℚ) / 1152921504606846976, (268488115944477 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer143
  offsetRadius := (6380297028569 : ℚ) / 1152921504606846976
  inputRadius := (14747872571980052593 : ℚ) / 1152921504606846976
theorem tangent143_0_valid : DoubletonTangentSemantic.ResidualValid tangent143_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent143_1 : DoubletonTangent 2 where
  step := step143
  inputBox := ![⟨(2351753234901969511 : ℚ) / 576460752303423488, (4714185879325774587 : ℚ) / 1152921504606846976⟩, ⟨(264068733727353443 : ℚ) / 1152921504606846976, (269130353413778759 : ℚ) / 1152921504606846976⟩, ⟨(92182686768480931 : ℚ) / 1152921504606846976, (5790433647764285 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(572946770724172593 : ℚ) / 144115188075855872, (1148544044430309667 : ℚ) / 288230376151711744⟩, ⟨(135832106437100907 : ℚ) / 576460752303423488, (8652989928164163 : ℚ) / 36028797018963968⟩, ⟨(91555603569174771 : ℚ) / 1152921504606846976, (5751431134457285 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer143
  offsetRadius := (6380297028569 : ℚ) / 1152921504606846976
  inputRadius := (2787292688139178889 : ℚ) / 576460752303423488
theorem tangent143_1_valid : DoubletonTangentSemantic.ResidualValid tangent143_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state145 : Doubleton 2 := { KAMCoreIIC0.Family.state145 with
  parameters := parameters
  remainderBox := ![⟨(-3400171873 : ℚ) / 288230376151711744, (6800343661 : ℚ) / 576460752303423488⟩, ⟨(-1691538663 : ℚ) / 288230376151711744, (3383077279 : ℚ) / 576460752303423488⟩, ⟨(-281721535 : ℚ) / 576460752303423488, (281721535 : ℚ) / 576460752303423488⟩] }
def step144 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step144 with
  input := state144
  output := state145 }
theorem step144_valid : step144.Valid := by
  refine ⟨KAMCoreIIC0.Family.step144_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step144_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step144_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step144_accepted : step144.Accepted :=
  ⟨KAMCoreIIC0.Family.step144_accepted.1,step144_valid,KAMCoreIIC0.Family.step144_accepted.2.2⟩
theorem transfer144_valid : DoubletonTangentSemantic.CenterBounds step144
    KAMCoreIIPrecise.transfer144 := KAMCoreIIPrecise.transfer144_valid

def tangent144_0 : DoubletonTangent 2 where
  step := step144
  inputBox := ![⟨(12141241076776160885 : ℚ) / 1152921504606846976, (12194405239645669047 : ℚ) / 1152921504606846976⟩, ⟨(-1005243367325968859 : ℚ) / 1152921504606846976, (-978403776972287263 : ℚ) / 1152921504606846976⟩, ⟨(-1073952463778007 : ℚ) / 1152921504606846976, (268488115944477 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(5918795834403272747 : ℚ) / 576460752303423488, (5945168752598673041 : ℚ) / 576460752303423488⟩, ⟨(-258967550016141881 : ℚ) / 288230376151711744, (-1008191554775536607 : ℚ) / 1152921504606846976⟩, ⟨(-1071611858554767 : ℚ) / 1152921504606846976, (535805929277377 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer144
  offsetRadius := (3136779090219 : ℚ) / 576460752303423488
  inputRadius := (453772649760686109 : ℚ) / 36028797018963968
theorem tangent144_0_valid : DoubletonTangentSemantic.ResidualValid tangent144_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent144_1 : DoubletonTangent 2 where
  step := step144
  inputBox := ![⟨(572946770724172593 : ℚ) / 144115188075855872, (1148544044430309667 : ℚ) / 288230376151711744⟩, ⟨(135832106437100907 : ℚ) / 576460752303423488, (8652989928164163 : ℚ) / 36028797018963968⟩, ⟨(91555603569174771 : ℚ) / 1152921504606846976, (5751431134457285 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(1110795009758811027 : ℚ) / 288230376151711744, (2226848449551368499 : ℚ) / 576460752303423488⟩, ⟨(279665436733889645 : ℚ) / 1152921504606846976, (142531683965142927 : ℚ) / 576460752303423488⟩, ⟨(22675151548921717 : ℚ) / 288230376151711744, (91169311946122159 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer144
  offsetRadius := (3136779090219 : ℚ) / 576460752303423488
  inputRadius := (5463522544908351799 : ℚ) / 1152921504606846976
theorem tangent144_1_valid : DoubletonTangentSemantic.ResidualValid tangent144_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state146 : Doubleton 2 := { KAMCoreIIC0.Family.state146 with
  parameters := parameters
  remainderBox := ![⟨(-13473340157 : ℚ) / 1152921504606846976, (3368334999 : ℚ) / 288230376151711744⟩, ⟨(-1741745511 : ℚ) / 288230376151711744, (3483490973 : ℚ) / 576460752303423488⟩, ⟨(-140700365 : ℚ) / 288230376151711744, (281400731 : ℚ) / 576460752303423488⟩] }
def step145 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step145 with
  input := state145
  output := state146 }
theorem step145_valid : step145.Valid := by
  refine ⟨KAMCoreIIC0.Family.step145_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step145_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step145_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step145_accepted : step145.Accepted :=
  ⟨KAMCoreIIC0.Family.step145_accepted.1,step145_valid,KAMCoreIIC0.Family.step145_accepted.2.2⟩
theorem transfer145_valid : DoubletonTangentSemantic.CenterBounds step145
    KAMCoreIIPrecise.transfer145 := KAMCoreIIPrecise.transfer145_valid

def tangent145_0 : DoubletonTangent 2 where
  step := step145
  inputBox := ![⟨(5918795834403272747 : ℚ) / 576460752303423488, (5945168752598673041 : ℚ) / 576460752303423488⟩, ⟨(-258967550016141881 : ℚ) / 288230376151711744, (-1008191554775536607 : ℚ) / 1152921504606846976⟩, ⟨(-1071611858554767 : ℚ) / 1152921504606846976, (535805929277377 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(11499047487527087503 : ℚ) / 1152921504606846976, (2887839472016160307 : ℚ) / 288230376151711744⟩, ⟨(-1065551320516528303 : ℚ) / 1152921504606846976, (-129632296440554763 : ℚ) / 144115188075855872⟩, ⟨(-533968850446675 : ℚ) / 576460752303423488, (533968850446717 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer145
  offsetRadius := (3071069530589 : ℚ) / 576460752303423488
  inputRadius := (3560217391964764263 : ℚ) / 288230376151711744
theorem tangent145_0_valid : DoubletonTangentSemantic.ResidualValid tangent145_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent145_1 : DoubletonTangent 2 where
  step := step145
  inputBox := ![⟨(1110795009758811027 : ℚ) / 288230376151711744, (2226848449551368499 : ℚ) / 576460752303423488⟩, ⟨(279665436733889645 : ℚ) / 1152921504606846976, (142531683965142927 : ℚ) / 576460752303423488⟩, ⟨(22675151548921717 : ℚ) / 288230376151711744, (91169311946122159 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4285634040540634529 : ℚ) / 1152921504606846976, (4296061652230475361 : ℚ) / 1152921504606846976⟩, ⟨(287951630148007323 : ℚ) / 1152921504606846976, (146755597932595149 : ℚ) / 576460752303423488⟩, ⟨(44894956856782779 : ℚ) / 576460752303423488, (45129602247225443 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer145
  offsetRadius := (3071069530589 : ℚ) / 576460752303423488
  inputRadius := (5326949639703279553 : ℚ) / 1152921504606846976
theorem tangent145_1_valid : DoubletonTangentSemantic.ResidualValid tangent145_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state147 : Doubleton 2 := { KAMCoreIIC0.Family.state147 with
  parameters := parameters
  remainderBox := ![⟨(-6672343985 : ℚ) / 576460752303423488, (3336171955 : ℚ) / 288230376151711744⟩, ⟨(-7160056759 : ℚ) / 1152921504606846976, (3580028329 : ℚ) / 576460752303423488⟩, ⟨(-562481123 : ℚ) / 1152921504606846976, (140620281 : ℚ) / 288230376151711744⟩] }
def step146 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step146 with
  input := state146
  output := state147 }
theorem step146_valid : step146.Valid := by
  refine ⟨KAMCoreIIC0.Family.step146_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step146_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step146_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step146_accepted : step146.Accepted :=
  ⟨KAMCoreIIC0.Family.step146_accepted.1,step146_valid,KAMCoreIIC0.Family.step146_accepted.2.2⟩
theorem transfer146_valid : DoubletonTangentSemantic.CenterBounds step146
    KAMCoreIIPrecise.transfer146 := KAMCoreIIPrecise.transfer146_valid

def tangent146_0 : DoubletonTangent 2 where
  step := step146
  inputBox := ![⟨(11499047487527087503 : ℚ) / 1152921504606846976, (2887839472016160307 : ℚ) / 288230376151711744⟩, ⟨(-1065551320516528303 : ℚ) / 1152921504606846976, (-129632296440554763 : ℚ) / 144115188075855872⟩, ⟨(-533968850446675 : ℚ) / 576460752303423488, (533968850446717 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(11133766248969485885 : ℚ) / 1152921504606846976, (11185643159552771415 : ℚ) / 1152921504606846976⟩, ⟨(-1093521422791504237 : ℚ) / 1152921504606846976, (-66515439234092429 : ℚ) / 72057594037927936⟩, ⟨(-1064945067749227 : ℚ) / 1152921504606846976, (532472533874695 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer146
  offsetRadius := (5990891909123 : ℚ) / 1152921504606846976
  inputRadius := (3479811327515437759 : ℚ) / 288230376151711744
theorem tangent146_0_valid : DoubletonTangentSemantic.ResidualValid tangent146_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent146_1 : DoubletonTangent 2 where
  step := step146
  inputBox := ![⟨(4285634040540634529 : ℚ) / 1152921504606846976, (4296061652230475361 : ℚ) / 1152921504606846976⟩, ⟨(287951630148007323 : ℚ) / 1152921504606846976, (146755597932595149 : ℚ) / 576460752303423488⟩, ⟨(44894956856782779 : ℚ) / 576460752303423488, (45129602247225443 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4114471632853402159 : ℚ) / 1152921504606846976, (2062404898547497221 : ℚ) / 576460752303423488⟩, ⟨(296331989173937789 : ℚ) / 1152921504606846976, (302047029285864905 : ℚ) / 1152921504606846976⟩, ⟨(88978932295107167 : ℚ) / 1152921504606846976, (89448917277747263 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer146
  offsetRadius := (5990891909123 : ℚ) / 1152921504606846976
  inputRadius := (5169484035763811125 : ℚ) / 1152921504606846976
theorem tangent146_1_valid : DoubletonTangentSemantic.ResidualValid tangent146_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state148 : Doubleton 2 := { KAMCoreIIC0.Family.state148 with
  parameters := parameters
  remainderBox := ![⟨(-6609852693 : ℚ) / 576460752303423488, (13219705247 : ℚ) / 1152921504606846976⟩, ⟨(-7339843897 : ℚ) / 1152921504606846976, (7339843795 : ℚ) / 1152921504606846976⟩, ⟨(-281708541 : ℚ) / 576460752303423488, (281708541 : ℚ) / 576460752303423488⟩] }
def step147 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step147 with
  input := state147
  output := state148 }
theorem step147_valid : step147.Valid := by
  refine ⟨KAMCoreIIC0.Family.step147_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step147_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step147_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step147_accepted : step147.Accepted :=
  ⟨KAMCoreIIC0.Family.step147_accepted.1,step147_valid,KAMCoreIIC0.Family.step147_accepted.2.2⟩
theorem transfer147_valid : DoubletonTangentSemantic.CenterBounds step147
    KAMCoreIIPrecise.transfer147 := KAMCoreIIPrecise.transfer147_valid

def tangent147_0 : DoubletonTangent 2 where
  step := step147
  inputBox := ![⟨(11133766248969485885 : ℚ) / 1152921504606846976, (11185643159552771415 : ℚ) / 1152921504606846976⟩, ⟨(-1093521422791504237 : ℚ) / 1152921504606846976, (-66515439234092429 : ℚ) / 72057594037927936⟩, ⟨(-1064945067749227 : ℚ) / 1152921504606846976, (532472533874695 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(10749868132378031545 : ℚ) / 1152921504606846976, (10801331550845199709 : ℚ) / 1152921504606846976⟩, ⟨(-1118965084926017167 : ℚ) / 1152921504606846976, (-544482328187262649 : ℚ) / 576460752303423488⟩, ⟨(-1064332977501649 : ℚ) / 1152921504606846976, (1064332977501827 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer147
  offsetRadius := (2912604419793 : ℚ) / 576460752303423488
  inputRadius := (13567946395947728865 : ℚ) / 1152921504606846976
theorem tangent147_0_valid : DoubletonTangentSemantic.ResidualValid tangent147_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent147_1 : DoubletonTangent 2 where
  step := step147
  inputBox := ![⟨(4114471632853402159 : ℚ) / 1152921504606846976, (2062404898547497221 : ℚ) / 576460752303423488⟩, ⟨(296331989173937789 : ℚ) / 1152921504606846976, (302047029285864905 : ℚ) / 1152921504606846976⟩, ⟨(88978932295107167 : ℚ) / 1152921504606846976, (89448917277747263 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3933254473095928427 : ℚ) / 1152921504606846976, (1971753353654583939 : ℚ) / 576460752303423488⟩, ⟨(38069918991376767 : ℚ) / 144115188075855872, (38802408093493529 : ℚ) / 144115188075855872⟩, ⟨(88394078895284913 : ℚ) / 1152921504606846976, (88865670729322625 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer147
  offsetRadius := (2912604419793 : ℚ) / 576460752303423488
  inputRadius := (4996123239989189031 : ℚ) / 1152921504606846976
theorem tangent147_1_valid : DoubletonTangentSemantic.ResidualValid tangent147_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state149 : Doubleton 2 := { KAMCoreIIC0.Family.state149 with
  parameters := parameters
  remainderBox := ![⟨(-6551211215 : ℚ) / 576460752303423488, (13102422303 : ℚ) / 1152921504606846976⟩, ⟨(-937551951 : ℚ) / 144115188075855872, (7500415505 : ℚ) / 1152921504606846976⟩, ⟨(-141538657 : ℚ) / 288230376151711744, (566154627 : ℚ) / 1152921504606846976⟩] }
def step148 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step148 with
  input := state148
  output := state149 }
theorem step148_valid : step148.Valid := by
  refine ⟨KAMCoreIIC0.Family.step148_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step148_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step148_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step148_accepted : step148.Accepted :=
  ⟨KAMCoreIIC0.Family.step148_accepted.1,step148_valid,KAMCoreIIC0.Family.step148_accepted.2.2⟩
theorem transfer148_valid : DoubletonTangentSemantic.CenterBounds step148
    KAMCoreIIPrecise.transfer148 := KAMCoreIIPrecise.transfer148_valid

def tangent148_0 : DoubletonTangent 2 where
  step := step148
  inputBox := ![⟨(10749868132378031545 : ℚ) / 1152921504606846976, (10801331550845199709 : ℚ) / 1152921504606846976⟩, ⟨(-1118965084926017167 : ℚ) / 1152921504606846976, (-544482328187262649 : ℚ) / 576460752303423488⟩, ⟨(-1064332977501649 : ℚ) / 1152921504606846976, (1064332977501827 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2588746864478302709 : ℚ) / 288230376151711744, (5203035871161105253 : ℚ) / 576460752303423488⟩, ⟨(-285259897287698791 : ℚ) / 288230376151711744, (-555196299758245151 : ℚ) / 576460752303423488⟩, ⟨(-266804336196663 : ℚ) / 288230376151711744, (266804336196709 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer148
  offsetRadius := (1412610958875 : ℚ) / 288230376151711744
  inputRadius := (6599481326605940849 : ℚ) / 576460752303423488
theorem tangent148_0_valid : DoubletonTangentSemantic.ResidualValid tangent148_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent148_1 : DoubletonTangent 2 where
  step := step148
  inputBox := ![⟨(3933254473095928427 : ℚ) / 1152921504606846976, (1971753353654583939 : ℚ) / 576460752303423488⟩, ⟨(38069918991376767 : ℚ) / 144115188075855872, (38802408093493529 : ℚ) / 144115188075855872⟩, ⟨(88394078895284913 : ℚ) / 1152921504606846976, (88865670729322625 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3745407918599375203 : ℚ) / 1152921504606846976, (938895182429642477 : ℚ) / 288230376151711744⟩, ⟨(19521600127205717 : ℚ) / 72057594037927936, (79583758921935717 : ℚ) / 288230376151711744⟩, ⟨(88130194253570209 : ℚ) / 1152921504606846976, (22151197603998753 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer148
  offsetRadius := (1412610958875 : ℚ) / 288230376151711744
  inputRadius := (1202959291127873105 : ℚ) / 288230376151711744
theorem tangent148_1_valid : DoubletonTangentSemantic.ResidualValid tangent148_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state150 : Doubleton 2 := { KAMCoreIIC0.Family.state150 with
  parameters := parameters
  remainderBox := ![⟨(-3248883761 : ℚ) / 288230376151711744, (812220933 : ℚ) / 72057594037927936⟩, ⟨(-7635697423 : ℚ) / 1152921504606846976, (7635697319 : ℚ) / 1152921504606846976⟩, ⟨(-571176929 : ℚ) / 1152921504606846976, (17849279 : ℚ) / 36028797018963968⟩] }
def step149 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step149 with
  input := state149
  output := state150 }
theorem step149_valid : step149.Valid := by
  refine ⟨KAMCoreIIC0.Family.step149_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step149_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step149_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step149_accepted : step149.Accepted :=
  ⟨KAMCoreIIC0.Family.step149_accepted.1,step149_valid,KAMCoreIIC0.Family.step149_accepted.2.2⟩
theorem transfer149_valid : DoubletonTangentSemantic.CenterBounds step149
    KAMCoreIIPrecise.transfer149 := KAMCoreIIPrecise.transfer149_valid

def tangent149_0 : DoubletonTangent 2 where
  step := step149
  inputBox := ![⟨(2588746864478302709 : ℚ) / 288230376151711744, (5203035871161105253 : ℚ) / 576460752303423488⟩, ⟨(-285259897287698791 : ℚ) / 288230376151711744, (-555196299758245151 : ℚ) / 576460752303423488⟩, ⟨(-266804336196663 : ℚ) / 288230376151711744, (266804336196709 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(9955943577358817031 : ℚ) / 1152921504606846976, (10006692100873355613 : ℚ) / 1152921504606846976⟩, ⟨(-1158900691042771861 : ℚ) / 1152921504606846976, (-563855618519173269 : ℚ) / 576460752303423488⟩, ⟨(-1074420571526963 : ℚ) / 1152921504606846976, (1074420571527127 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer149
  offsetRadius := (1367906394757 : ℚ) / 288230376151711744
  inputRadius := (3205879188119417755 : ℚ) / 288230376151711744
theorem tangent149_0_valid : DoubletonTangentSemantic.ResidualValid tangent149_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent149_1 : DoubletonTangent 2 where
  step := step149
  inputBox := ![⟨(3745407918599375203 : ℚ) / 1152921504606846976, (938895182429642477 : ℚ) / 288230376151711744⟩, ⟨(19521600127205717 : ℚ) / 72057594037927936, (79583758921935717 : ℚ) / 288230376151711744⟩, ⟨(88130194253570209 : ℚ) / 1152921504606846976, (22151197603998753 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(444262853116231571 : ℚ) / 144115188075855872, (3564204649437792547 : ℚ) / 1152921504606846976⟩, ⟨(19961258721150827 : ℚ) / 72057594037927936, (325478870176265473 : ℚ) / 1152921504606846976⟩, ⟨(88253878985332501 : ℚ) / 1152921504606846976, (22183311653431395 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer149
  offsetRadius := (1367906394757 : ℚ) / 288230376151711744
  inputRadius := (72208049295904673 : ℚ) / 18014398509481984
theorem tangent149_1_valid : DoubletonTangentSemantic.ResidualValid tangent149_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
