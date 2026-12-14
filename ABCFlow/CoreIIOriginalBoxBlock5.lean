/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock4
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state51 : Doubleton 2 := { KAMCoreIIC0.Family.state51 with
  parameters := parameters
  remainderBox := ![⟨(-370988693 : ℚ) / 1152921504606846976, (185494341 : ℚ) / 576460752303423488⟩, ⟨(-10519231 : ℚ) / 144115188075855872, (42076923 : ℚ) / 576460752303423488⟩, ⟨(-9843859 : ℚ) / 576460752303423488, (2460965 : ℚ) / 144115188075855872⟩] }
def step50 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step50 with
  input := state50
  output := state51 }
theorem step50_valid : step50.Valid := by
  refine ⟨KAMCoreIIC0.Family.step50_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step50_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step50_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step50_accepted : step50.Accepted :=
  ⟨KAMCoreIIC0.Family.step50_accepted.1,step50_valid,KAMCoreIIC0.Family.step50_accepted.2.2⟩
theorem transfer50_valid : DoubletonTangentSemantic.CenterBounds step50
    KAMCoreIIPrecise.transfer50 := KAMCoreIIPrecise.transfer50_valid

def tangent50_0 : DoubletonTangent 2 where
  step := step50
  inputBox := ![⟨(6627823219499160385 : ℚ) / 1152921504606846976, (1657000135689277165 : ℚ) / 288230376151711744⟩, ⟨(-525256121356611221 : ℚ) / 576460752303423488, (-525225917352126973 : ℚ) / 576460752303423488⟩, ⟨(-6022885168301 : ℚ) / 576460752303423488, (6022885168313 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3577542153242006041 : ℚ) / 576460752303423488, (3577641623836591651 : ℚ) / 576460752303423488⟩, ⟨(-64944277886548103 : ℚ) / 72057594037927936, (-1039042658986303843 : ℚ) / 1152921504606846976⟩, ⟨(-13761701446747 : ℚ) / 1152921504606846976, (6880850723385 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer50
  offsetRadius := (1799389425151 : ℚ) / 576460752303423488
  inputRadius := (2221145935512386497 : ℚ) / 288230376151711744
theorem tangent50_0_valid : DoubletonTangentSemantic.ResidualValid tangent50_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent50_1 : DoubletonTangent 2 where
  step := step50
  inputBox := ![⟨(413642450105911589 : ℚ) / 288230376151711744, (1654712480365256795 : ℚ) / 1152921504606846976⟩, ⟨(1375727179210305013 : ℚ) / 1152921504606846976, (687882904684716069 : ℚ) / 576460752303423488⟩, ⟨(1815191197131535 : ℚ) / 18014398509481984, (29045748890605695 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1711786651730806879 : ℚ) / 1152921504606846976, (1711943356482685871 : ℚ) / 1152921504606846976⟩, ⟨(1364848234439225307 : ℚ) / 1152921504606846976, (682444195777949845 : ℚ) / 576460752303423488⟩, ⟨(109713924207893183 : ℚ) / 1152921504606846976, (109725527860791909 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer50
  offsetRadius := (1799389425151 : ℚ) / 576460752303423488
  inputRadius := (2686691133065853721 : ℚ) / 1152921504606846976
theorem tangent50_1_valid : DoubletonTangentSemantic.ResidualValid tangent50_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state52 : Doubleton 2 := { KAMCoreIIC0.Family.state52 with
  parameters := parameters
  remainderBox := ![⟨(-50608945 : ℚ) / 144115188075855872, (404871547 : ℚ) / 1152921504606846976⟩, ⟨(-10792791 : ℚ) / 144115188075855872, (86342327 : ℚ) / 1152921504606846976⟩, ⟨(-21031513 : ℚ) / 1152921504606846976, (21031515 : ℚ) / 1152921504606846976⟩] }
def step51 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step51 with
  input := state51
  output := state52 }
theorem step51_valid : step51.Valid := by
  refine ⟨KAMCoreIIC0.Family.step51_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step51_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step51_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step51_accepted : step51.Accepted :=
  ⟨KAMCoreIIC0.Family.step51_accepted.1,step51_valid,KAMCoreIIC0.Family.step51_accepted.2.2⟩
theorem transfer51_valid : DoubletonTangentSemantic.CenterBounds step51
    KAMCoreIIPrecise.transfer51 := KAMCoreIIPrecise.transfer51_valid

def tangent51_0 : DoubletonTangent 2 where
  step := step51
  inputBox := ![⟨(3577542153242006041 : ℚ) / 576460752303423488, (3577641623836591651 : ℚ) / 576460752303423488⟩, ⟨(-64944277886548103 : ℚ) / 72057594037927936, (-1039042658986303843 : ℚ) / 1152921504606846976⟩, ⟨(-13761701446747 : ℚ) / 1152921504606846976, (6880850723385 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3859305375646764649 : ℚ) / 576460752303423488, (7718833954750557157 : ℚ) / 1152921504606846976⟩, ⟨(-1026019690674568229 : ℚ) / 1152921504606846976, (-1025947901292645813 : ℚ) / 1152921504606846976⟩, ⟨(-7884059181293 : ℚ) / 576460752303423488, (15768118362601 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer51
  offsetRadius := (956506986127 : ℚ) / 288230376151711744
  inputRadius := (2389445909023102139 : ℚ) / 288230376151711744
theorem tangent51_0_valid : DoubletonTangentSemantic.ResidualValid tangent51_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent51_1 : DoubletonTangent 2 where
  step := step51
  inputBox := ![⟨(1711786651730806879 : ℚ) / 1152921504606846976, (1711943356482685871 : ℚ) / 1152921504606846976⟩, ⟨(1364848234439225307 : ℚ) / 1152921504606846976, (682444195777949845 : ℚ) / 576460752303423488⟩, ⟨(109713924207893183 : ℚ) / 1152921504606846976, (109725527860791909 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(221852255129347353 : ℚ) / 144115188075855872, (1774989983242703271 : ℚ) / 1152921504606846976⟩, ⟨(42236609283678559 : ℚ) / 36028797018963968, (42237913761536429 : ℚ) / 36028797018963968⟩, ⟨(103874084451245931 : ℚ) / 1152921504606846976, (103886641927763317 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer51
  offsetRadius := (956506986127 : ℚ) / 288230376151711744
  inputRadius := (2741843605529968341 : ℚ) / 1152921504606846976
theorem tangent51_1_valid : DoubletonTangentSemantic.ResidualValid tangent51_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state53 : Doubleton 2 := { KAMCoreIIC0.Family.state53 with
  parameters := parameters
  remainderBox := ![⟨(-441373385 : ℚ) / 1152921504606846976, (441373371 : ℚ) / 1152921504606846976⟩, ⟨(-88653699 : ℚ) / 1152921504606846976, (88653699 : ℚ) / 1152921504606846976⟩, ⟨(-2817121 : ℚ) / 144115188075855872, (11268485 : ℚ) / 576460752303423488⟩] }
def step52 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step52 with
  input := state52
  output := state53 }
theorem step52_valid : step52.Valid := by
  refine ⟨KAMCoreIIC0.Family.step52_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step52_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step52_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step52_accepted : step52.Accepted :=
  ⟨KAMCoreIIC0.Family.step52_accepted.1,step52_valid,KAMCoreIIC0.Family.step52_accepted.2.2⟩
theorem transfer52_valid : DoubletonTangentSemantic.CenterBounds step52
    KAMCoreIIPrecise.transfer52 := KAMCoreIIPrecise.transfer52_valid

def tangent52_0 : DoubletonTangent 2 where
  step := step52
  inputBox := ![⟨(3859305375646764649 : ℚ) / 576460752303423488, (7718833954750557157 : ℚ) / 1152921504606846976⟩, ⟨(-1026019690674568229 : ℚ) / 1152921504606846976, (-1025947901292645813 : ℚ) / 1152921504606846976⟩, ⟨(-7884059181293 : ℚ) / 576460752303423488, (15768118362601 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(8319942902794784029 : ℚ) / 1152921504606846976, (1040024164377243413 : ℚ) / 144115188075855872⟩, ⟨(-1011373000461713157 : ℚ) / 1152921504606846976, (-505647160414918813 : ℚ) / 576460752303423488⟩, ⟨(-18118105870145 : ℚ) / 1152921504606846976, (18118105870159 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer52
  offsetRadius := (4069644551289 : ℚ) / 1152921504606846976
  inputRadius := (10281613245844923739 : ℚ) / 1152921504606846976
theorem tangent52_0_valid : DoubletonTangentSemantic.ResidualValid tangent52_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent52_1 : DoubletonTangent 2 where
  step := step52
  inputBox := ![⟨(221852255129347353 : ℚ) / 144115188075855872, (1774989983242703271 : ℚ) / 1152921504606846976⟩, ⟨(42236609283678559 : ℚ) / 36028797018963968, (42237913761536429 : ℚ) / 36028797018963968⟩, ⟨(103874084451245931 : ℚ) / 1152921504606846976, (103886641927763317 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1844102324707631111 : ℚ) / 1152921504606846976, (922145398074151509 : ℚ) / 576460752303423488⟩, ⟨(668035261073524375 : ℚ) / 576460752303423488, (1336113972328989583 : ℚ) / 1152921504606846976⟩, ⟨(24653855027622477 : ℚ) / 288230376151711744, (49314529330063047 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer52
  offsetRadius := (4069644551289 : ℚ) / 1152921504606846976
  inputRadius := (2803314931063135437 : ℚ) / 1152921504606846976
theorem tangent52_1_valid : DoubletonTangentSemantic.ResidualValid tangent52_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state54 : Doubleton 2 := { KAMCoreIIC0.Family.state54 with
  parameters := parameters
  remainderBox := ![⟨(-240334131 : ℚ) / 576460752303423488, (60083531 : ℚ) / 144115188075855872⟩, ⟨(-91128517 : ℚ) / 1152921504606846976, (91128517 : ℚ) / 1152921504606846976⟩, ⟨(-12126027 : ℚ) / 576460752303423488, (24252057 : ℚ) / 1152921504606846976⟩] }
def step53 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step53 with
  input := state53
  output := state54 }
theorem step53_valid : step53.Valid := by
  refine ⟨KAMCoreIIC0.Family.step53_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step53_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step53_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step53_accepted : step53.Accepted :=
  ⟨KAMCoreIIC0.Family.step53_accepted.1,step53_valid,KAMCoreIIC0.Family.step53_accepted.2.2⟩
theorem transfer53_valid : DoubletonTangentSemantic.CenterBounds step53
    KAMCoreIIPrecise.transfer53 := KAMCoreIIPrecise.transfer53_valid

def tangent53_0 : DoubletonTangent 2 where
  step := step53
  inputBox := ![⟨(8319942902794784029 : ℚ) / 1152921504606846976, (1040024164377243413 : ℚ) / 144115188075855872⟩, ⟨(-1011373000461713157 : ℚ) / 1152921504606846976, (-505647160414918813 : ℚ) / 576460752303423488⟩, ⟨(-18118105870145 : ℚ) / 1152921504606846976, (18118105870159 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4480204193375804023 : ℚ) / 576460752303423488, (4480344644438497263 : ℚ) / 576460752303423488⟩, ⟨(-995304082176151469 : ℚ) / 1152921504606846976, (-995217461793407893 : ℚ) / 1152921504606846976⟩, ⟨(-5218754830279 : ℚ) / 288230376151711744, (20875019321123 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer53
  offsetRadius := (4330426982173 : ℚ) / 1152921504606846976
  inputRadius := (5529361683277089625 : ℚ) / 576460752303423488
theorem tangent53_0_valid : DoubletonTangentSemantic.ResidualValid tangent53_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent53_1 : DoubletonTangent 2 where
  step := step53
  inputBox := ![⟨(1844102324707631111 : ℚ) / 1152921504606846976, (922145398074151509 : ℚ) / 576460752303423488⟩, ⟨(668035261073524375 : ℚ) / 576460752303423488, (1336113972328989583 : ℚ) / 1152921504606846976⟩, ⟨(24653855027622477 : ℚ) / 288230376151711744, (49314529330063047 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(480003776089851539 : ℚ) / 288230376151711744, (60006921167935849 : ℚ) / 36028797018963968⟩, ⟨(1318525919947996335 : ℚ) / 1152921504606846976, (82410701548182643 : ℚ) / 72057594037927936⟩, ⟨(46952467370927643 : ℚ) / 576460752303423488, (46959901666561757 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer53
  offsetRadius := (4330426982173 : ℚ) / 1152921504606846976
  inputRadius := (2871969142761491065 : ℚ) / 1152921504606846976
theorem tangent53_1_valid : DoubletonTangentSemantic.ResidualValid tangent53_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state55 : Doubleton 2 := { KAMCoreIIC0.Family.state55 with
  parameters := parameters
  remainderBox := ![⟨(-522861401 : ℚ) / 1152921504606846976, (261430693 : ℚ) / 576460752303423488⟩, ⟨(-93777737 : ℚ) / 1152921504606846976, (93777737 : ℚ) / 1152921504606846976⟩, ⟨(-26181967 : ℚ) / 1152921504606846976, (26181971 : ℚ) / 1152921504606846976⟩] }
def step54 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step54 with
  input := state54
  output := state55 }
theorem step54_valid : step54.Valid := by
  refine ⟨KAMCoreIIC0.Family.step54_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step54_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step54_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step54_accepted : step54.Accepted :=
  ⟨KAMCoreIIC0.Family.step54_accepted.1,step54_valid,KAMCoreIIC0.Family.step54_accepted.2.2⟩
theorem transfer54_valid : DoubletonTangentSemantic.CenterBounds step54
    KAMCoreIIPrecise.transfer54 := KAMCoreIIPrecise.transfer54_valid

def tangent54_0 : DoubletonTangent 2 where
  step := step54
  inputBox := ![⟨(4480204193375804023 : ℚ) / 576460752303423488, (4480344644438497263 : ℚ) / 576460752303423488⟩, ⟨(-995304082176151469 : ℚ) / 1152921504606846976, (-995217461793407893 : ℚ) / 1152921504606846976⟩, ⟨(-5218754830279 : ℚ) / 288230376151711744, (20875019321123 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(301281672882170795 : ℚ) / 36028797018963968, (9641328564896641209 : ℚ) / 1152921504606846976⟩, ⟨(-977952315609068637 : ℚ) / 1152921504606846976, (-977856534257046093 : ℚ) / 1152921504606846976⟩, ⟨(-24114326832099 : ℚ) / 1152921504606846976, (12057163416057 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer54
  offsetRadius := (4609059062191 : ℚ) / 1152921504606846976
  inputRadius := (2972866199538213397 : ℚ) / 288230376151711744
theorem tangent54_0_valid : DoubletonTangentSemantic.ResidualValid tangent54_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent54_1 : DoubletonTangent 2 where
  step := step54
  inputBox := ![⟨(480003776089851539 : ℚ) / 288230376151711744, (60006921167935849 : ℚ) / 36028797018963968⟩, ⟨(1318525919947996335 : ℚ) / 1152921504606846976, (82410701548182643 : ℚ) / 72057594037927936⟩, ⟨(46952467370927643 : ℚ) / 576460752303423488, (46959901666561757 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2002850690541495375 : ℚ) / 1152921504606846976, (1001538207657398803 : ℚ) / 576460752303423488⟩, ⟨(1299119449303320863 : ℚ) / 1152921504606846976, (1299166782782915945 : ℚ) / 1152921504606846976⟩, ⟨(44856918231406373 : ℚ) / 576460752303423488, (22432527500823565 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer54
  offsetRadius := (4609059062191 : ℚ) / 1152921504606846976
  inputRadius := (737160503029858841 : ℚ) / 288230376151711744
theorem tangent54_1_valid : DoubletonTangentSemantic.ResidualValid tangent54_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state56 : Doubleton 2 := { KAMCoreIIC0.Family.state56 with
  parameters := parameters
  remainderBox := ![⟨(-568055621 : ℚ) / 1152921504606846976, (568055605 : ℚ) / 1152921504606846976⟩, ⟨(-48307373 : ℚ) / 576460752303423488, (96614745 : ℚ) / 1152921504606846976⟩, ⟨(-28425783 : ℚ) / 1152921504606846976, (7106447 : ℚ) / 288230376151711744⟩] }
def step55 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step55 with
  input := state55
  output := state56 }
theorem step55_valid : step55.Valid := by
  refine ⟨KAMCoreIIC0.Family.step55_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step55_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step55_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step55_accepted : step55.Accepted :=
  ⟨KAMCoreIIC0.Family.step55_accepted.1,step55_valid,KAMCoreIIC0.Family.step55_accepted.2.2⟩
theorem transfer55_valid : DoubletonTangentSemantic.CenterBounds step55
    KAMCoreIIPrecise.transfer55 := KAMCoreIIPrecise.transfer55_valid

def tangent55_0 : DoubletonTangent 2 where
  step := step55
  inputBox := ![⟨(301281672882170795 : ℚ) / 36028797018963968, (9641328564896641209 : ℚ) / 1152921504606846976⟩, ⟨(-977952315609068637 : ℚ) / 1152921504606846976, (-977856534257046093 : ℚ) / 1152921504606846976⟩, ⟨(-24114326832099 : ℚ) / 1152921504606846976, (12057163416057 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(10362307955604909455 : ℚ) / 1152921504606846976, (647666321180388855 : ℚ) / 72057594037927936⟩, ⟨(-959456403269600357 : ℚ) / 1152921504606846976, (-239837512641988965 : ℚ) / 288230376151711744⟩, ⟨(-13962823835099 : ℚ) / 576460752303423488, (6981411917553 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer55
  offsetRadius := (2453031915303 : ℚ) / 576460752303423488
  inputRadius := (1597716700807197151 : ℚ) / 144115188075855872
theorem tangent55_0_valid : DoubletonTangentSemantic.ResidualValid tangent55_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent55_1 : DoubletonTangent 2 where
  step := step55
  inputBox := ![⟨(2002850690541495375 : ℚ) / 1152921504606846976, (1001538207657398803 : ℚ) / 576460752303423488⟩, ⟨(1299119449303320863 : ℚ) / 1152921504606846976, (1299166782782915945 : ℚ) / 1152921504606846976⟩, ⟨(44856918231406373 : ℚ) / 576460752303423488, (22432527500823565 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2092800727256091525 : ℚ) / 1152921504606846976, (2093047325549937415 : ℚ) / 1152921504606846976⟩, ⟨(639014366851964087 : ℚ) / 576460752303423488, (639039149440825511 : ℚ) / 576460752303423488⟩, ⟨(86017401172203397 : ℚ) / 1152921504606846976, (21508821355185863 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer55
  offsetRadius := (2453031915303 : ℚ) / 576460752303423488
  inputRadius := (379263151617530995 : ℚ) / 144115188075855872
theorem tangent55_1_valid : DoubletonTangentSemantic.ResidualValid tangent55_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state57 : Doubleton 2 := { KAMCoreIIC0.Family.state57 with
  parameters := parameters
  remainderBox := ![⟨(-77034599 : ℚ) / 144115188075855872, (77034597 : ℚ) / 144115188075855872⟩, ⟨(-99703969 : ℚ) / 1152921504606846976, (3115749 : ℚ) / 36028797018963968⟩, ⟨(-30940983 : ℚ) / 1152921504606846976, (7735247 : ℚ) / 288230376151711744⟩] }
def step56 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step56 with
  input := state56
  output := state57 }
theorem step56_valid : step56.Valid := by
  refine ⟨KAMCoreIIC0.Family.step56_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step56_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step56_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step56_accepted : step56.Accepted :=
  ⟨KAMCoreIIC0.Family.step56_accepted.1,step56_valid,KAMCoreIIC0.Family.step56_accepted.2.2⟩
theorem transfer56_valid : DoubletonTangentSemantic.CenterBounds step56
    KAMCoreIIPrecise.transfer56 := KAMCoreIIPrecise.transfer56_valid

def tangent56_0 : DoubletonTangent 2 where
  step := step56
  inputBox := ![⟨(10362307955604909455 : ℚ) / 1152921504606846976, (647666321180388855 : ℚ) / 72057594037927936⟩, ⟨(-959456403269600357 : ℚ) / 1152921504606846976, (-239837512641988965 : ℚ) / 288230376151711744⟩, ⟨(-13962823835099 : ℚ) / 576460752303423488, (6981411917553 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(11124219638865818121 : ℚ) / 1152921504606846976, (11124615384857984319 : ℚ) / 1152921504606846976⟩, ⟨(-234987715081904025 : ℚ) / 288230376151711744, (-939832316183753735 : ℚ) / 1152921504606846976⟩, ⟨(-16207445637639 : ℚ) / 576460752303423488, (32414891275301 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer56
  offsetRadius := (5221736346671 : ℚ) / 1152921504606846976
  inputRadius := (6865386950610842327 : ℚ) / 576460752303423488
theorem tangent56_0_valid : DoubletonTangentSemantic.ResidualValid tangent56_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent56_1 : DoubletonTangent 2 where
  step := step56
  inputBox := ![⟨(2092800727256091525 : ℚ) / 1152921504606846976, (2093047325549937415 : ℚ) / 1152921504606846976⟩, ⟨(639014366851964087 : ℚ) / 576460752303423488, (639039149440825511 : ℚ) / 576460752303423488⟩, ⟨(86017401172203397 : ℚ) / 1152921504606846976, (21508821355185863 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2189929426432696239 : ℚ) / 1152921504606846976, (1095099240423751957 : ℚ) / 576460752303423488⟩, ⟨(1255422810242152109 : ℚ) / 1152921504606846976, (1255474841583154075 : ℚ) / 1152921504606846976⟩, ⟨(82794782100324479 : ℚ) / 1152921504606846976, (41407259644336995 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer56
  offsetRadius := (5221736346671 : ℚ) / 1152921504606846976
  inputRadius := (3129021496724503157 : ℚ) / 1152921504606846976
theorem tangent56_1_valid : DoubletonTangentSemantic.ResidualValid tangent56_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state58 : Doubleton 2 := { KAMCoreIIC0.Family.state58 with
  parameters := parameters
  remainderBox := ![⟨(-333802709 : ℚ) / 576460752303423488, (83450675 : ℚ) / 144115188075855872⟩, ⟨(-103096367 : ℚ) / 1152921504606846976, (103096367 : ℚ) / 1152921504606846976⟩, ⟨(-33836129 : ℚ) / 1152921504606846976, (33836135 : ℚ) / 1152921504606846976⟩] }
def step57 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step57 with
  input := state57
  output := state58 }
theorem step57_valid : step57.Valid := by
  refine ⟨KAMCoreIIC0.Family.step57_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step57_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step57_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step57_accepted : step57.Accepted :=
  ⟨KAMCoreIIC0.Family.step57_accepted.1,step57_valid,KAMCoreIIC0.Family.step57_accepted.2.2⟩
theorem transfer57_valid : DoubletonTangentSemantic.CenterBounds step57
    KAMCoreIIPrecise.transfer57 := KAMCoreIIPrecise.transfer57_valid

def tangent57_0 : DoubletonTangent 2 where
  step := step57
  inputBox := ![⟨(11124219638865818121 : ℚ) / 1152921504606846976, (11124615384857984319 : ℚ) / 1152921504606846976⟩, ⟨(-234987715081904025 : ℚ) / 288230376151711744, (-939832316183753735 : ℚ) / 1152921504606846976⟩, ⟨(-16207445637639 : ℚ) / 576460752303423488, (32414891275301 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(745366194853549461 : ℚ) / 72057594037927936, (745393889491981379 : ℚ) / 72057594037927936⟩, ⟨(-459781717462157991 : ℚ) / 576460752303423488, (-459715426497468135 : ℚ) / 576460752303423488⟩, ⟨(-18853157673501 : ℚ) / 576460752303423488, (2356644709189 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer57
  offsetRadius := (5556063457227 : ℚ) / 1152921504606846976
  inputRadius := (14738937508245368607 : ℚ) / 1152921504606846976
theorem tangent57_0_valid : DoubletonTangentSemantic.ResidualValid tangent57_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent57_1 : DoubletonTangent 2 where
  step := step57
  inputBox := ![⟨(2189929426432696239 : ℚ) / 1152921504606846976, (1095099240423751957 : ℚ) / 576460752303423488⟩, ⟨(1255422810242152109 : ℚ) / 1152921504606846976, (1255474841583154075 : ℚ) / 1152921504606846976⟩, ⟨(82794782100324479 : ℚ) / 1152921504606846976, (41407259644336995 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2294145035536426235 : ℚ) / 1152921504606846976, (2294438173033956287 : ℚ) / 1152921504606846976⟩, ⟨(1231458659844874015 : ℚ) / 1152921504606846976, (615756712452005731 : ℚ) / 576460752303423488⟩, ⟨(20007184032536401 : ℚ) / 288230376151711744, (80050611241315629 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer57
  offsetRadius := (5556063457227 : ℚ) / 1152921504606846976
  inputRadius := (3233893086804412835 : ℚ) / 1152921504606846976
theorem tangent57_1_valid : DoubletonTangentSemantic.ResidualValid tangent57_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state59 : Doubleton 2 := { KAMCoreIIC0.Family.state59 with
  parameters := parameters
  remainderBox := ![⟨(-721973971 : ℚ) / 1152921504606846976, (721973951 : ℚ) / 1152921504606846976⟩, ⟨(-106782105 : ℚ) / 1152921504606846976, (106782107 : ℚ) / 1152921504606846976⟩, ⟨(-37146987 : ℚ) / 1152921504606846976, (37146993 : ℚ) / 1152921504606846976⟩] }
def step58 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step58 with
  input := state58
  output := state59 }
theorem step58_valid : step58.Valid := by
  refine ⟨KAMCoreIIC0.Family.step58_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step58_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step58_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step58_accepted : step58.Accepted :=
  ⟨KAMCoreIIC0.Family.step58_accepted.1,step58_valid,KAMCoreIIC0.Family.step58_accepted.2.2⟩
theorem transfer58_valid : DoubletonTangentSemantic.CenterBounds step58
    KAMCoreIIPrecise.transfer58 := KAMCoreIIPrecise.transfer58_valid

def tangent58_0 : DoubletonTangent 2 where
  step := step58
  inputBox := ![⟨(745366194853549461 : ℚ) / 72057594037927936, (745393889491981379 : ℚ) / 72057594037927936⟩, ⟨(-459781717462157991 : ℚ) / 576460752303423488, (-459715426497468135 : ℚ) / 576460752303423488⟩, ⟨(-18853157673501 : ℚ) / 576460752303423488, (2356644709189 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(12765293669457450959 : ℚ) / 1152921504606846976, (12765789338348606555 : ℚ) / 1152921504606846976⟩, ⟨(-898413495886589379 : ℚ) / 1152921504606846976, (-449132395497317829 : ℚ) / 576460752303423488⟩, ⟨(-10986300399483 : ℚ) / 288230376151711744, (21972600798977 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer58
  offsetRadius := (5909461725185 : ℚ) / 1152921504606846976
  inputRadius := (7902698387116198109 : ℚ) / 576460752303423488
theorem tangent58_0_valid : DoubletonTangentSemantic.ResidualValid tangent58_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent58_1 : DoubletonTangent 2 where
  step := step58
  inputBox := ![⟨(2294145035536426235 : ℚ) / 1152921504606846976, (2294438173033956287 : ℚ) / 1152921504606846976⟩, ⟨(1231458659844874015 : ℚ) / 1152921504606846976, (615756712452005731 : ℚ) / 576460752303423488⟩, ⟨(20007184032536401 : ℚ) / 288230376151711744, (80050611241315629 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(300645939367929839 : ℚ) / 144115188075855872, (1202743191838816415 : ℚ) / 576460752303423488⟩, ⟨(1206278811838458207 : ℚ) / 1152921504606846976, (1206336612130558047 : ℚ) / 1152921504606846976⟩, ⟨(19426303875706879 : ℚ) / 288230376151711744, (77729563466598897 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer58
  offsetRadius := (5909461725185 : ℚ) / 1152921504606846976
  inputRadius := (1674501956249793823 : ℚ) / 576460752303423488
theorem tangent58_1_valid : DoubletonTangentSemantic.ResidualValid tangent58_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state60 : Doubleton 2 := { KAMCoreIIC0.Family.state60 with
  parameters := parameters
  remainderBox := ![⟨(-779329853 : ℚ) / 1152921504606846976, (779329833 : ℚ) / 1152921504606846976⟩, ⟨(-110850859 : ℚ) / 1152921504606846976, (110850863 : ℚ) / 1152921504606846976⟩, ⟨(-10235903 : ℚ) / 288230376151711744, (20471809 : ℚ) / 576460752303423488⟩] }
def step59 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step59 with
  input := state59
  output := state60 }
theorem step59_valid : step59.Valid := by
  refine ⟨KAMCoreIIC0.Family.step59_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step59_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step59_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step59_accepted : step59.Accepted :=
  ⟨KAMCoreIIC0.Family.step59_accepted.1,step59_valid,KAMCoreIIC0.Family.step59_accepted.2.2⟩
theorem transfer59_valid : DoubletonTangentSemantic.CenterBounds step59
    KAMCoreIIPrecise.transfer59 := KAMCoreIIPrecise.transfer59_valid

def tangent59_0 : DoubletonTangent 2 where
  step := step59
  inputBox := ![⟨(12765293669457450959 : ℚ) / 1152921504606846976, (12765789338348606555 : ℚ) / 1152921504606846976⟩, ⟨(-898413495886589379 : ℚ) / 1152921504606846976, (-449132395497317829 : ℚ) / 576460752303423488⟩, ⟨(-10986300399483 : ℚ) / 288230376151711744, (21972600798977 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(13639295972940839727 : ℚ) / 1152921504606846976, (3409962452944141921 : ℚ) / 288230376151711744⟩, ⟨(-109576428226840579 : ℚ) / 144115188075855872, (-438222093519916829 : ℚ) / 576460752303423488⟩, ⟨(-51336979968737 : ℚ) / 1152921504606846976, (25668489984385 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer59
  offsetRadius := (6310296855973 : ℚ) / 1152921504606846976
  inputRadius := (16927810257442572659 : ℚ) / 1152921504606846976
theorem tangent59_0_valid : DoubletonTangentSemantic.ResidualValid tangent59_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent59_1 : DoubletonTangent 2 where
  step := step59
  inputBox := ![⟨(300645939367929839 : ℚ) / 144115188075855872, (1202743191838816415 : ℚ) / 576460752303423488⟩, ⟨(1206278811838458207 : ℚ) / 1152921504606846976, (1206336612130558047 : ℚ) / 1152921504606846976⟩, ⟨(19426303875706879 : ℚ) / 288230376151711744, (77729563466598897 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1261246488231852597 : ℚ) / 576460752303423488, (2522839230796089001 : ℚ) / 1152921504606846976⟩, ⟨(1180010071155209601 : ℚ) / 1152921504606846976, (1180071258413680669 : ℚ) / 1152921504606846976⟩, ⟨(75812737757087633 : ℚ) / 1152921504606846976, (4739997905156369 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer59
  offsetRadius := (6310296855973 : ℚ) / 1152921504606846976
  inputRadius := (868591036640913427 : ℚ) / 288230376151711744
theorem tangent59_1_valid : DoubletonTangentSemantic.ResidualValid tangent59_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
