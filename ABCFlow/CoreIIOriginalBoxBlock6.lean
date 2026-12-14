/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock5
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state61 : Doubleton 2 := { KAMCoreIIC0.Family.state61 with
  parameters := parameters
  remainderBox := ![⟨(-839428249 : ℚ) / 1152921504606846976, (839428227 : ℚ) / 1152921504606846976⟩, ⟨(-28820913 : ℚ) / 288230376151711744, (14410457 : ℚ) / 144115188075855872⟩, ⟨(-45309643 : ℚ) / 1152921504606846976, (22654825 : ℚ) / 576460752303423488⟩] }
def step60 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step60 with
  input := state60
  output := state61 }
theorem step60_valid : step60.Valid := by
  refine ⟨KAMCoreIIC0.Family.step60_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step60_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step60_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step60_accepted : step60.Accepted :=
  ⟨KAMCoreIIC0.Family.step60_accepted.1,step60_valid,KAMCoreIIC0.Family.step60_accepted.2.2⟩
theorem transfer60_valid : DoubletonTangentSemantic.CenterBounds step60
    KAMCoreIIPrecise.transfer60 := KAMCoreIIPrecise.transfer60_valid

def tangent60_0 : DoubletonTangent 2 where
  step := step60
  inputBox := ![⟨(13639295972940839727 : ℚ) / 1152921504606846976, (3409962452944141921 : ℚ) / 288230376151711744⟩, ⟨(-109576428226840579 : ℚ) / 144115188075855872, (-438222093519916829 : ℚ) / 576460752303423488⟩, ⟨(-51336979968737 : ℚ) / 1152921504606846976, (25668489984385 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(14543077183819291753 : ℚ) / 1152921504606846976, (7271847558638206813 : ℚ) / 576460752303423488⟩, ⟨(-427129413591240641 : ℚ) / 576460752303423488, (-854070399457271389 : ℚ) / 1152921504606846976⟩, ⟨(-7509559413359 : ℚ) / 144115188075855872, (7509559413363 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer60
  offsetRadius := (1682549470535 : ℚ) / 288230376151711744
  inputRadius := (9050973174146215995 : ℚ) / 576460752303423488
theorem tangent60_0_valid : DoubletonTangentSemantic.ResidualValid tangent60_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent60_1 : DoubletonTangent 2 where
  step := step60
  inputBox := ![⟨(1261246488231852597 : ℚ) / 576460752303423488, (2522839230796089001 : ℚ) / 1152921504606846976⟩, ⟨(1180010071155209601 : ℚ) / 1152921504606846976, (1180071258413680669 : ℚ) / 1152921504606846976⟩, ⟨(75812737757087633 : ℚ) / 1152921504606846976, (4739997905156369 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(330669541220914939 : ℚ) / 144115188075855872, (1322865787813746813 : ℚ) / 576460752303423488⟩, ⟨(576381722534553381 : ℚ) / 576460752303423488, (1152828402220398679 : ℚ) / 1152921504606846976⟩, ⟨(74341448141090337 : ℚ) / 1152921504606846976, (74372031349702025 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer60
  offsetRadius := (1682549470535 : ℚ) / 288230376151711744
  inputRadius := (3609620224044311527 : ℚ) / 1152921504606846976
theorem tangent60_1_valid : DoubletonTangentSemantic.ResidualValid tangent60_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state62 : Doubleton 2 := { KAMCoreIIC0.Family.state62 with
  parameters := parameters
  remainderBox := ![⟨(-901991021 : ℚ) / 1152921504606846976, (450995499 : ℚ) / 576460752303423488⟩, ⟨(-120109505 : ℚ) / 1152921504606846976, (30027377 : ℚ) / 288230376151711744⟩, ⟨(-393227 : ℚ) / 9007199254740992, (25166531 : ℚ) / 576460752303423488⟩] }
def step61 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step61 with
  input := state61
  output := state62 }
theorem step61_valid : step61.Valid := by
  refine ⟨KAMCoreIIC0.Family.step61_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step61_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step61_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step61_accepted : step61.Accepted :=
  ⟨KAMCoreIIC0.Family.step61_accepted.1,step61_valid,KAMCoreIIC0.Family.step61_accepted.2.2⟩
theorem transfer61_valid : DoubletonTangentSemantic.CenterBounds step61
    KAMCoreIIPrecise.transfer61 := KAMCoreIIPrecise.transfer61_valid

def tangent61_0 : DoubletonTangent 2 where
  step := step61
  inputBox := ![⟨(14543077183819291753 : ℚ) / 1152921504606846976, (7271847558638206813 : ℚ) / 576460752303423488⟩, ⟨(-427129413591240641 : ℚ) / 576460752303423488, (-854070399457271389 : ℚ) / 1152921504606846976⟩, ⟨(-7509559413359 : ℚ) / 144115188075855872, (7509559413363 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(7735010576272772511 : ℚ) / 576460752303423488, (15470709316746211905 : ℚ) / 1152921504606846976⟩, ⟨(-831449710013104933 : ℚ) / 1152921504606846976, (-831237235472692081 : ℚ) / 1152921504606846976⟩, ⟨(-8796900376509 : ℚ) / 144115188075855872, (70375203012129 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer61
  offsetRadius := (7166778266471 : ℚ) / 1152921504606846976
  inputRadius := (19321276811703380691 : ℚ) / 1152921504606846976
theorem tangent61_0_valid : DoubletonTangentSemantic.ResidualValid tangent61_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent61_1 : DoubletonTangent 2 where
  step := step61
  inputBox := ![⟨(330669541220914939 : ℚ) / 144115188075855872, (1322865787813746813 : ℚ) / 576460752303423488⟩, ⟨(576381722534553381 : ℚ) / 576460752303423488, (1152828402220398679 : ℚ) / 1152921504606846976⟩, ⟨(74341448141090337 : ℚ) / 1152921504606846976, (74372031349702025 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2772694660506423343 : ℚ) / 1152921504606846976, (346637550261475467 : ℚ) / 144115188075855872⟩, ⟨(1124635278879159455 : ℚ) / 1152921504606846976, (70294025694231691 : ℚ) / 72057594037927936⟩, ⟨(73281671742451463 : ℚ) / 1152921504606846976, (73316153945261867 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer61
  offsetRadius := (7166778266471 : ℚ) / 1152921504606846976
  inputRadius := (3754009270107539735 : ℚ) / 1152921504606846976
theorem tangent61_1_valid : DoubletonTangentSemantic.ResidualValid tangent61_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state63 : Doubleton 2 := { KAMCoreIIC0.Family.state63 with
  parameters := parameters
  remainderBox := ![⟨(-60408437 : ℚ) / 72057594037927936, (966534967 : ℚ) / 1152921504606846976⟩, ⟨(-62683667 : ℚ) / 576460752303423488, (62683669 : ℚ) / 576460752303423488⟩, ⟨(-56082387 : ℚ) / 1152921504606846976, (28041197 : ℚ) / 576460752303423488⟩] }
def step62 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step62 with
  input := state62
  output := state63 }
theorem step62_valid : step62.Valid := by
  refine ⟨KAMCoreIIC0.Family.step62_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step62_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step62_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step62_accepted : step62.Accepted :=
  ⟨KAMCoreIIC0.Family.step62_accepted.1,step62_valid,KAMCoreIIC0.Family.step62_accepted.2.2⟩
theorem transfer62_valid : DoubletonTangentSemantic.CenterBounds step62
    KAMCoreIIPrecise.transfer62 := KAMCoreIIPrecise.transfer62_valid

def tangent62_0 : DoubletonTangent 2 where
  step := step62
  inputBox := ![⟨(7735010576272772511 : ℚ) / 576460752303423488, (15470709316746211905 : ℚ) / 1152921504606846976⟩, ⟨(-831449710013104933 : ℚ) / 1152921504606846976, (-831237235472692081 : ℚ) / 1152921504606846976⟩, ⟨(-8796900376509 : ℚ) / 144115188075855872, (70375203012129 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4102861427024732155 : ℚ) / 288230376151711744, (4103052576878667711 : ℚ) / 288230376151711744⟩, ⟨(-101034054508810019 : ℚ) / 144115188075855872, (-404016466340595445 : ℚ) / 576460752303423488⟩, ⟨(-2576601070301 : ℚ) / 36028797018963968, (41225617124851 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer62
  offsetRadius := (7616664564007 : ℚ) / 1152921504606846976
  inputRadius := (5144141006085574943 : ℚ) / 288230376151711744
theorem tangent62_0_valid : DoubletonTangentSemantic.ResidualValid tangent62_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent62_1 : DoubletonTangent 2 where
  step := step62
  inputBox := ![⟨(2772694660506423343 : ℚ) / 1152921504606846976, (346637550261475467 : ℚ) / 144115188075855872⟩, ⟨(1124635278879159455 : ℚ) / 1152921504606846976, (70294025694231691 : ℚ) / 72057594037927936⟩, ⟨(73281671742451463 : ℚ) / 1152921504606846976, (73316153945261867 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1451557679171559117 : ℚ) / 576460752303423488, (1451776466261790815 : ℚ) / 576460752303423488⟩, ⟨(68481858306510509 : ℚ) / 72057594037927936, (136972931563645893 : ℚ) / 144115188075855872⟩, ⟨(72621786208397257 : ℚ) / 1152921504606846976, (36330391921349477 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer62
  offsetRadius := (7616664564007 : ℚ) / 1152921504606846976
  inputRadius := (3906287650213938907 : ℚ) / 1152921504606846976
theorem tangent62_1_valid : DoubletonTangentSemantic.ResidualValid tangent62_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state64 : Doubleton 2 := { KAMCoreIIC0.Family.state64 with
  parameters := parameters
  remainderBox := ![⟨(-516202025 : ℚ) / 576460752303423488, (1032404023 : ℚ) / 1152921504606846976⟩, ⟨(-16363923 : ℚ) / 144115188075855872, (130911387 : ℚ) / 1152921504606846976⟩, ⟨(-31319175 : ℚ) / 576460752303423488, (62638357 : ℚ) / 1152921504606846976⟩] }
def step63 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step63 with
  input := state63
  output := state64 }
theorem step63_valid : step63.Valid := by
  refine ⟨KAMCoreIIC0.Family.step63_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step63_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step63_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step63_accepted : step63.Accepted :=
  ⟨KAMCoreIIC0.Family.step63_accepted.1,step63_valid,KAMCoreIIC0.Family.step63_accepted.2.2⟩
theorem transfer63_valid : DoubletonTangentSemantic.CenterBounds step63
    KAMCoreIIPrecise.transfer63 := KAMCoreIIPrecise.transfer63_valid

def tangent63_0 : DoubletonTangent 2 where
  step := step63
  inputBox := ![⟨(4102861427024732155 : ℚ) / 288230376151711744, (4103052576878667711 : ℚ) / 288230376151711744⟩, ⟨(-101034054508810019 : ℚ) / 144115188075855872, (-404016466340595445 : ℚ) / 576460752303423488⟩, ⟨(-2576601070301 : ℚ) / 36028797018963968, (41225617124851 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2169553333220535983 : ℚ) / 144115188075855872, (17357273777834796439 : ℚ) / 1152921504606846976⟩, ⟨(-784812342835295237 : ℚ) / 1152921504606846976, (-784542831894077791 : ℚ) / 1152921504606846976⟩, ⟨(-96510595118087 : ℚ) / 1152921504606846976, (48255297559085 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer63
  offsetRadius := (2018839646101 : ℚ) / 288230376151711744
  inputRadius := (10927738909187774461 : ℚ) / 576460752303423488
theorem tangent63_0_valid : DoubletonTangentSemantic.ResidualValid tangent63_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent63_1 : DoubletonTangent 2 where
  step := step63
  inputBox := ![⟨(1451557679171559117 : ℚ) / 576460752303423488, (1451776466261790815 : ℚ) / 576460752303423488⟩, ⟨(68481858306510509 : ℚ) / 72057594037927936, (136972931563645893 : ℚ) / 144115188075855872⟩, ⟨(72621786208397257 : ℚ) / 1152921504606846976, (36330391921349477 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1517437278028565371 : ℚ) / 576460752303423488, (3035345054574557061 : ℚ) / 1152921504606846976⟩, ⟨(133257846252701531 : ℚ) / 144115188075855872, (66633842087030135 : ℚ) / 72057594037927936⟩, ⟨(9043149347976727 : ℚ) / 144115188075855872, (72389390517870959 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer63
  offsetRadius := (2018839646101 : ℚ) / 288230376151711744
  inputRadius := (4064675323988250027 : ℚ) / 1152921504606846976
theorem tangent63_1_valid : DoubletonTangentSemantic.ResidualValid tangent63_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state65 : Doubleton 2 := { KAMCoreIIC0.Family.state65 with
  parameters := parameters
  remainderBox := ![⟨(-549420675 : ℚ) / 576460752303423488, (1098841321 : ℚ) / 1152921504606846976⟩, ⟨(-8545421 : ℚ) / 72057594037927936, (136726741 : ℚ) / 1152921504606846976⟩, ⟨(-70019509 : ℚ) / 1152921504606846976, (70019517 : ℚ) / 1152921504606846976⟩] }
def step64 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step64 with
  input := state64
  output := state65 }
theorem step64_valid : step64.Valid := by
  refine ⟨KAMCoreIIC0.Family.step64_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step64_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step64_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step64_accepted : step64.Accepted :=
  ⟨KAMCoreIIC0.Family.step64_accepted.1,step64_valid,KAMCoreIIC0.Family.step64_accepted.2.2⟩
theorem transfer64_valid : DoubletonTangentSemantic.CenterBounds step64
    KAMCoreIIPrecise.transfer64 := KAMCoreIIPrecise.transfer64_valid

def tangent64_0 : DoubletonTangent 2 where
  step := step64
  inputBox := ![⟨(2169553333220535983 : ℚ) / 144115188075855872, (17357273777834796439 : ℚ) / 1152921504606846976⟩, ⟨(-784812342835295237 : ℚ) / 1152921504606846976, (-784542831894077791 : ℚ) / 1152921504606846976⟩, ⟨(-96510595118087 : ℚ) / 1152921504606846976, (48255297559085 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4572932407600689827 : ℚ) / 288230376151711744, (9146332476682987387 : ℚ) / 576460752303423488⟩, ⟨(-761154905131073757 : ℚ) / 1152921504606846976, (-47553287331916783 : ℚ) / 72057594037927936⟩, ⟨(-14089606904669 : ℚ) / 144115188075855872, (28179213809369 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer64
  offsetRadius := (8537129917633 : ℚ) / 1152921504606846976
  inputRadius := (23142293751596886501 : ℚ) / 1152921504606846976
theorem tangent64_0_valid : DoubletonTangentSemantic.ResidualValid tangent64_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent64_1 : DoubletonTangent 2 where
  step := step64
  inputBox := ![⟨(1517437278028565371 : ℚ) / 576460752303423488, (3035345054574557061 : ℚ) / 1152921504606846976⟩, ⟨(133257846252701531 : ℚ) / 144115188075855872, (66633842087030135 : ℚ) / 72057594037927936⟩, ⟨(9043149347976727 : ℚ) / 144115188075855872, (72389390517870959 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3165872931970686881 : ℚ) / 1152921504606846976, (3166377112890136487 : ℚ) / 1152921504606846976⟩, ⟨(1035767926719106913 : ℚ) / 1152921504606846976, (517925981113819861 : ℚ) / 576460752303423488⟩, ⟨(9053279901084043 : ℚ) / 144115188075855872, (2264886415668613 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer64
  offsetRadius := (8537129917633 : ℚ) / 1152921504606846976
  inputRadius := (1056704207341105789 : ℚ) / 288230376151711744
theorem tangent64_1_valid : DoubletonTangentSemantic.ResidualValid tangent64_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state66 : Doubleton 2 := { KAMCoreIIC0.Family.state66 with
  parameters := parameters
  remainderBox := ![⟨(-1164889617 : ℚ) / 1152921504606846976, (291222397 : ℚ) / 288230376151711744⟩, ⟨(-142694811 : ℚ) / 1152921504606846976, (142694815 : ℚ) / 1152921504606846976⟩, ⟨(-78229087 : ℚ) / 1152921504606846976, (39114547 : ℚ) / 576460752303423488⟩] }
def step65 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step65 with
  input := state65
  output := state66 }
theorem step65_valid : step65.Valid := by
  refine ⟨KAMCoreIIC0.Family.step65_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step65_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step65_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step65_accepted : step65.Accepted :=
  ⟨KAMCoreIIC0.Family.step65_accepted.1,step65_valid,KAMCoreIIC0.Family.step65_accepted.2.2⟩
theorem transfer65_valid : DoubletonTangentSemantic.CenterBounds step65
    KAMCoreIIPrecise.transfer65 := KAMCoreIIPrecise.transfer65_valid

def tangent65_0 : DoubletonTangent 2 where
  step := step65
  inputBox := ![⟨(4572932407600689827 : ℚ) / 288230376151711744, (9146332476682987387 : ℚ) / 576460752303423488⟩, ⟨(-761154905131073757 : ℚ) / 1152921504606846976, (-47553287331916783 : ℚ) / 72057594037927936⟩, ⟨(-14089606904669 : ℚ) / 144115188075855872, (28179213809369 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(9600950489321783625 : ℚ) / 576460752303423488, (4800732380741900269 : ℚ) / 288230376151711744⟩, ⟨(-737389255552313199 : ℚ) / 1152921504606846976, (-184262949565486495 : ℚ) / 288230376151711744⟩, ⟨(-131145951918403 : ℚ) / 1152921504606846976, (32786487979635 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer65
  offsetRadius := (8994962895383 : ℚ) / 1152921504606846976
  inputRadius := (6104434936231695307 : ℚ) / 288230376151711744
theorem tangent65_0_valid : DoubletonTangentSemantic.ResidualValid tangent65_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent65_1 : DoubletonTangent 2 where
  step := step65
  inputBox := ![⟨(3165872931970686881 : ℚ) / 1152921504606846976, (3166377112890136487 : ℚ) / 1152921504606846976⟩, ⟨(1035767926719106913 : ℚ) / 1152921504606846976, (517925981113819861 : ℚ) / 576460752303423488⟩, ⟨(9053279901084043 : ℚ) / 144115188075855872, (2264886415668613 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(1646838455999177483 : ℚ) / 576460752303423488, (3294215103738500785 : ℚ) / 1152921504606846976⟩, ⟨(15701628467728803 : ℚ) / 18014398509481984, (125624231109337499 : ℚ) / 144115188075855872⟩, ⟨(72825087323879733 : ℚ) / 1152921504606846976, (72881892988264539 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer65
  offsetRadius := (8994962895383 : ℚ) / 1152921504606846976
  inputRadius := (2194884415545842171 : ℚ) / 576460752303423488
theorem tangent65_1_valid : DoubletonTangentSemantic.ResidualValid tangent65_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state67 : Doubleton 2 := { KAMCoreIIC0.Family.state67 with
  parameters := parameters
  remainderBox := ![⟨(-614696153 : ℚ) / 576460752303423488, (307348069 : ℚ) / 288230376151711744⟩, ⟨(-148579283 : ℚ) / 1152921504606846976, (18572411 : ℚ) / 144115188075855872⟩, ⟨(-43600979 : ℚ) / 576460752303423488, (43600983 : ℚ) / 576460752303423488⟩] }
def step66 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step66 with
  input := state66
  output := state67 }
theorem step66_valid : step66.Valid := by
  refine ⟨KAMCoreIIC0.Family.step66_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step66_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step66_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step66_accepted : step66.Accepted :=
  ⟨KAMCoreIIC0.Family.step66_accepted.1,step66_valid,KAMCoreIIC0.Family.step66_accepted.2.2⟩
theorem transfer66_valid : DoubletonTangentSemantic.CenterBounds step66
    KAMCoreIIPrecise.transfer66 := KAMCoreIIPrecise.transfer66_valid

def tangent66_0 : DoubletonTangent 2 where
  step := step66
  inputBox := ![⟨(9600950489321783625 : ℚ) / 576460752303423488, (4800732380741900269 : ℚ) / 288230376151711744⟩, ⟨(-737389255552313199 : ℚ) / 1152921504606846976, (-184262949565486495 : ℚ) / 288230376151711744⟩, ⟨(-131145951918403 : ℚ) / 1152921504606846976, (32786487979635 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(5017392276704516299 : ℚ) / 288230376151711744, (20070694838154297383 : ℚ) / 1152921504606846976⟩, ⟨(-713611846537527639 : ℚ) / 1152921504606846976, (-356618810478353475 : ℚ) / 576460752303423488⟩, ⟨(-151725636787929 : ℚ) / 1152921504606846976, (75862818394025 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer66
  offsetRadius := (9440585626947 : ℚ) / 1152921504606846976
  inputRadius := (12829534748828976331 : ℚ) / 576460752303423488
theorem tangent66_0_valid : DoubletonTangentSemantic.ResidualValid tangent66_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent66_1 : DoubletonTangent 2 where
  step := step66
  inputBox := ![⟨(1646838455999177483 : ℚ) / 576460752303423488, (3294215103738500785 : ℚ) / 1152921504606846976⟩, ⟨(15701628467728803 : ℚ) / 18014398509481984, (125624231109337499 : ℚ) / 144115188075855872⟩, ⟨(72825087323879733 : ℚ) / 1152921504606846976, (72881892988264539 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3415573231753596101 : ℚ) / 1152921504606846976, (427018154415892043 : ℚ) / 144115188075855872⟩, ⟨(973566532996918177 : ℚ) / 1152921504606846976, (243415468568674859 : ℚ) / 288230376151711744⟩, ⟨(73482066461560785 : ℚ) / 1152921504606846976, (2298320753784695 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer66
  offsetRadius := (9440585626947 : ℚ) / 1152921504606846976
  inputRadius := (568753226875024607 : ℚ) / 144115188075855872
theorem tangent66_1_valid : DoubletonTangentSemantic.ResidualValid tangent66_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state68 : Doubleton 2 := { KAMCoreIIC0.Family.state68 with
  parameters := parameters
  remainderBox := ![⟨(-645541969 : ℚ) / 576460752303423488, (1291083907 : ℚ) / 1152921504606846976⟩, ⟨(-154184811 : ℚ) / 1152921504606846976, (154184815 : ℚ) / 1152921504606846976⟩, ⟨(-97012329 : ℚ) / 1152921504606846976, (48506169 : ℚ) / 576460752303423488⟩] }
def step67 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step67 with
  input := state67
  output := state68 }
theorem step67_valid : step67.Valid := by
  refine ⟨KAMCoreIIC0.Family.step67_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step67_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step67_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step67_accepted : step67.Accepted :=
  ⟨KAMCoreIIC0.Family.step67_accepted.1,step67_valid,KAMCoreIIC0.Family.step67_accepted.2.2⟩
theorem transfer67_valid : DoubletonTangentSemantic.CenterBounds step67
    KAMCoreIIPrecise.transfer67 := KAMCoreIIPrecise.transfer67_valid

def tangent67_0 : DoubletonTangent 2 where
  step := step67
  inputBox := ![⟨(5017392276704516299 : ℚ) / 288230376151711744, (20070694838154297383 : ℚ) / 1152921504606846976⟩, ⟨(-713611846537527639 : ℚ) / 1152921504606846976, (-356618810478353475 : ℚ) / 576460752303423488⟩, ⟨(-151725636787929 : ℚ) / 1152921504606846976, (75862818394025 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(20875996168872665289 : ℚ) / 1152921504606846976, (10438610810268996925 : ℚ) / 576460752303423488⟩, ⟨(-689930002612839095 : ℚ) / 1152921504606846976, (-344759217824596671 : ℚ) / 576460752303423488⟩, ⟨(-174698717263573 : ℚ) / 1152921504606846976, (174698717263643 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer67
  offsetRadius := (2466152808125 : ℚ) / 288230376151711744
  inputRadius := (13420221782998653839 : ℚ) / 576460752303423488
theorem tangent67_0_valid : DoubletonTangentSemantic.ResidualValid tangent67_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent67_1 : DoubletonTangent 2 where
  step := step67
  inputBox := ![⟨(3415573231753596101 : ℚ) / 1152921504606846976, (427018154415892043 : ℚ) / 144115188075855872⟩, ⟨(973566532996918177 : ℚ) / 1152921504606846976, (243415468568674859 : ℚ) / 288230376151711744⟩, ⟨(73482066461560785 : ℚ) / 1152921504606846976, (2298320753784695 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(882165765079839433 : ℚ) / 288230376151711744, (1764634028958564507 : ℚ) / 576460752303423488⟩, ⟨(941878466446007693 : ℚ) / 1152921504606846976, (941979461639418291 : ℚ) / 1152921504606846976⟩, ⟨(4644535729217559 : ℚ) / 72057594037927936, (37192473087694679 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer67
  offsetRadius := (2466152808125 : ℚ) / 288230376151711744
  inputRadius := (4703595811007055387 : ℚ) / 1152921504606846976
theorem tangent67_1_valid : DoubletonTangentSemantic.ResidualValid tangent67_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state69 : Doubleton 2 := { KAMCoreIIC0.Family.state69 with
  parameters := parameters
  remainderBox := ![⟨(-1348590531 : ℚ) / 1152921504606846976, (1348590499 : ℚ) / 1152921504606846976⟩, ⟨(-19906171 : ℚ) / 144115188075855872, (79624685 : ℚ) / 576460752303423488⟩, ⟨(-107897189 : ℚ) / 1152921504606846976, (53948599 : ℚ) / 576460752303423488⟩] }
def step68 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step68 with
  input := state68
  output := state69 }
theorem step68_valid : step68.Valid := by
  refine ⟨KAMCoreIIC0.Family.step68_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step68_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step68_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step68_accepted : step68.Accepted :=
  ⟨KAMCoreIIC0.Family.step68_accepted.1,step68_valid,KAMCoreIIC0.Family.step68_accepted.2.2⟩
theorem transfer68_valid : DoubletonTangentSemantic.CenterBounds step68
    KAMCoreIIPrecise.transfer68 := KAMCoreIIPrecise.transfer68_valid

def tangent68_0 : DoubletonTangent 2 where
  step := step68
  inputBox := ![⟨(20875996168872665289 : ℚ) / 1152921504606846976, (10438610810268996925 : ℚ) / 576460752303423488⟩, ⟨(-689930002612839095 : ℚ) / 1152921504606846976, (-344759217824596671 : ℚ) / 576460752303423488⟩, ⟨(-174698717263573 : ℚ) / 1152921504606846976, (174698717263643 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(10800947964308646529 : ℚ) / 576460752303423488, (1350201363737407181 : ℚ) / 72057594037927936⟩, ⟨(-83308136113860397 : ℚ) / 144115188075855872, (-333008456906664967 : ℚ) / 576460752303423488⟩, ⟨(-12550690485113 : ℚ) / 72057594037927936, (200811047761701 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer68
  offsetRadius := (5128409257315 : ℚ) / 576460752303423488
  inputRadius := (1745855655091502149 : ℚ) / 72057594037927936
theorem tangent68_0_valid : DoubletonTangentSemantic.ResidualValid tangent68_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent68_1 : DoubletonTangent 2 where
  step := step68
  inputBox := ![⟨(882165765079839433 : ℚ) / 288230376151711744, (1764634028958564507 : ℚ) / 576460752303423488⟩, ⟨(941878466446007693 : ℚ) / 1152921504606846976, (941979461639418291 : ℚ) / 1152921504606846976⟩, ⟨(4644535729217559 : ℚ) / 72057594037927936, (37192473087694679 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3629997950452547473 : ℚ) / 1152921504606846976, (3630634431897869697 : ℚ) / 1152921504606846976⟩, ⟨(910006946465724263 : ℚ) / 1152921504606846976, (910113316954065301 : ℚ) / 1152921504606846976⟩, ⟨(75204909929626001 : ℚ) / 1152921504606846976, (75286486604010563 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer68
  offsetRadius := (5128409257315 : ℚ) / 576460752303423488
  inputRadius := (4846136506783984373 : ℚ) / 1152921504606846976
theorem tangent68_1_valid : DoubletonTangentSemantic.ResidualValid tangent68_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state70 : Doubleton 2 := { KAMCoreIIC0.Family.state70 with
  parameters := parameters
  remainderBox := ![⟨(-350135041 : ℚ) / 288230376151711744, (1400540131 : ℚ) / 1152921504606846976⟩, ⟨(-82127587 : ℚ) / 576460752303423488, (164255175 : ℚ) / 1152921504606846976⟩, ⟨(-14955925 : ℚ) / 144115188075855872, (7477963 : ℚ) / 72057594037927936⟩] }
def step69 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step69 with
  input := state69
  output := state70 }
theorem step69_valid : step69.Valid := by
  refine ⟨KAMCoreIIC0.Family.step69_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step69_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step69_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step69_accepted : step69.Accepted :=
  ⟨KAMCoreIIC0.Family.step69_accepted.1,step69_valid,KAMCoreIIC0.Family.step69_accepted.2.2⟩
theorem transfer69_valid : DoubletonTangentSemantic.CenterBounds step69
    KAMCoreIIPrecise.transfer69 := KAMCoreIIPrecise.transfer69_valid

def tangent69_0 : DoubletonTangent 2 where
  step := step69
  inputBox := ![⟨(10800947964308646529 : ℚ) / 576460752303423488, (1350201363737407181 : ℚ) / 72057594037927936⟩, ⟨(-83308136113860397 : ℚ) / 144115188075855872, (-333008456906664967 : ℚ) / 576460752303423488⟩, ⟨(-12550690485113 : ℚ) / 72057594037927936, (200811047761701 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(22228494462647383967 : ℚ) / 1152921504606846976, (2778739919361837819 : ℚ) / 144115188075855872⟩, ⟨(-160839065010696325 : ℚ) / 288230376151711744, (-642871140363503219 : ℚ) / 1152921504606846976⟩, ⟨(-229627759119719 : ℚ) / 1152921504606846976, (28703469889931 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer69
  offsetRadius := (10606578230243 : ℚ) / 1152921504606846976
  inputRadius := (14454736688072373223 : ℚ) / 576460752303423488
theorem tangent69_0_valid : DoubletonTangentSemantic.ResidualValid tangent69_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent69_1 : DoubletonTangent 2 where
  step := step69
  inputBox := ![⟨(3629997950452547473 : ℚ) / 1152921504606846976, (3630634431897869697 : ℚ) / 1152921504606846976⟩, ⟨(910006946465724263 : ℚ) / 1152921504606846976, (910113316954065301 : ℚ) / 1152921504606846976⟩, ⟨(75204909929626001 : ℚ) / 1152921504606846976, (75286486604010563 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3716753688700636583 : ℚ) / 1152921504606846976, (1858709703012378953 : ℚ) / 576460752303423488⟩, ⟨(439088025129424223 : ℚ) / 576460752303423488, (878287799348095679 : ℚ) / 1152921504606846976⟩, ⟨(76024378832553219 : ℚ) / 1152921504606846976, (76116006737872863 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer69
  offsetRadius := (10606578230243 : ℚ) / 1152921504606846976
  inputRadius := (1243288799599735263 : ℚ) / 288230376151711744
theorem tangent69_1_valid : DoubletonTangentSemantic.ResidualValid tangent69_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
