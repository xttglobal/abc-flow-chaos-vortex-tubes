/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock16
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state171 : Doubleton 2 := { KAMCoreIIC0.Family.state171 with
  parameters := parameters
  remainderBox := ![⟨(-7670539465 : ℚ) / 576460752303423488, (7670539487 : ℚ) / 576460752303423488⟩, ⟨(-3805439713 : ℚ) / 1152921504606846976, (3805439663 : ℚ) / 1152921504606846976⟩, ⟨(-1676383187 : ℚ) / 1152921504606846976, (1676383183 : ℚ) / 1152921504606846976⟩] }
def step170 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step170 with
  input := state170
  output := state171 }
theorem step170_valid : step170.Valid := by
  refine ⟨KAMCoreIIC0.Family.step170_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step170_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step170_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step170_accepted : step170.Accepted :=
  ⟨KAMCoreIIC0.Family.step170_accepted.1,step170_valid,KAMCoreIIC0.Family.step170_accepted.2.2⟩
theorem transfer170_valid : DoubletonTangentSemantic.CenterBounds step170
    KAMCoreIIPrecise.transfer170 := KAMCoreIIPrecise.transfer170_valid

def tangent170_0 : DoubletonTangent 2 where
  step := step170
  inputBox := ![⟨(6683092140315713943 : ℚ) / 1152921504606846976, (3371989090860161259 : ℚ) / 576460752303423488⟩, ⟨(-553537407556221951 : ℚ) / 1152921504606846976, (-537401281803176557 : ℚ) / 1152921504606846976⟩, ⟨(-1423952629104697 : ℚ) / 576460752303423488, (2847905258209697 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3299985209974919431 : ℚ) / 576460752303423488, (3330460107559299389 : ℚ) / 576460752303423488⟩, ⟨(-259338768441304939 : ℚ) / 576460752303423488, (-503330710809976095 : ℚ) / 1152921504606846976⟩, ⟨(-3082263461991067 : ℚ) / 1152921504606846976, (3082263461991389 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer170
  offsetRadius := (3670703936779 : ℚ) / 1152921504606846976
  inputRadius := (9432857507827432407 : ℚ) / 1152921504606846976
theorem tangent170_0_valid : DoubletonTangentSemantic.ResidualValid tangent170_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent170_1 : DoubletonTangent 2 where
  step := step170
  inputBox := ![⟨(1593912638158403399 : ℚ) / 1152921504606846976, (1606022610155913379 : ℚ) / 1152921504606846976⟩, ⟨(198535250214143759 : ℚ) / 1152921504606846976, (201735636867330927 : ℚ) / 1152921504606846976⟩, ⟨(222958353392776737 : ℚ) / 1152921504606846976, (56063281066775529 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1548359763356398881 : ℚ) / 1152921504606846976, (1560487372099924347 : ℚ) / 1152921504606846976⟩, ⟨(194765490769014543 : ℚ) / 1152921504606846976, (197816087846225585 : ℚ) / 1152921504606846976⟩, ⟨(60274037354427275 : ℚ) / 288230376151711744, (242497542787841337 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer170
  offsetRadius := (3670703936779 : ℚ) / 1152921504606846976
  inputRadius := (2274837698860290965 : ℚ) / 1152921504606846976
theorem tangent170_1_valid : DoubletonTangentSemantic.ResidualValid tangent170_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state172 : Doubleton 2 := { KAMCoreIIC0.Family.state172 with
  parameters := parameters
  remainderBox := ![⟨(-3832078387 : ℚ) / 288230376151711744, (1916039199 : ℚ) / 144115188075855872⟩, ⟨(-3645381191 : ℚ) / 1152921504606846976, (455672643 : ℚ) / 144115188075855872⟩, ⟨(-908451079 : ℚ) / 576460752303423488, (908451077 : ℚ) / 576460752303423488⟩] }
def step171 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step171 with
  input := state171
  output := state172 }
theorem step171_valid : step171.Valid := by
  refine ⟨KAMCoreIIC0.Family.step171_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step171_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step171_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step171_accepted : step171.Accepted :=
  ⟨KAMCoreIIC0.Family.step171_accepted.1,step171_valid,KAMCoreIIC0.Family.step171_accepted.2.2⟩
theorem transfer171_valid : DoubletonTangentSemantic.CenterBounds step171
    KAMCoreIIPrecise.transfer171 := KAMCoreIIPrecise.transfer171_valid

def tangent171_0 : DoubletonTangent 2 where
  step := step171
  inputBox := ![⟨(3299985209974919431 : ℚ) / 576460752303423488, (3330460107559299389 : ℚ) / 576460752303423488⟩, ⟨(-259338768441304939 : ℚ) / 576460752303423488, (-503330710809976095 : ℚ) / 1152921504606846976⟩, ⟨(-3082263461991067 : ℚ) / 1152921504606846976, (3082263461991389 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3254664357080972587 : ℚ) / 576460752303423488, (3285110527013922743 : ℚ) / 576460752303423488⟩, ⟨(-60810093799462693 : ℚ) / 144115188075855872, (-471810201345563553 : ℚ) / 1152921504606846976⟩, ⟨(-834784693760481 : ℚ) / 288230376151711744, (3339138775042273 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer171
  offsetRadius := (3646932871509 : ℚ) / 1152921504606846976
  inputRadius := (9398777187767044359 : ℚ) / 1152921504606846976
theorem tangent171_0_valid : DoubletonTangentSemantic.ResidualValid tangent171_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent171_1 : DoubletonTangent 2 where
  step := step171
  inputBox := ![⟨(1548359763356398881 : ℚ) / 1152921504606846976, (1560487372099924347 : ℚ) / 1152921504606846976⟩, ⟨(194765490769014543 : ℚ) / 1152921504606846976, (197816087846225585 : ℚ) / 1152921504606846976⟩, ⟨(60274037354427275 : ℚ) / 288230376151711744, (242497542787841337 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(751204820863359063 : ℚ) / 576460752303423488, (1514531291253094349 : ℚ) / 1152921504606846976⟩, ⟨(193357336496820619 : ℚ) / 1152921504606846976, (196281578405288399 : ℚ) / 1152921504606846976⟩, ⟨(260980654227744241 : ℚ) / 1152921504606846976, (262498894835756549 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer171
  offsetRadius := (3646932871509 : ℚ) / 1152921504606846976
  inputRadius := (1117283285628085907 : ℚ) / 576460752303423488
theorem tangent171_1_valid : DoubletonTangentSemantic.ResidualValid tangent171_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state173 : Doubleton 2 := { KAMCoreIIC0.Family.state173 with
  parameters := parameters
  remainderBox := ![⟨(-15287640007 : ℚ) / 1152921504606846976, (3821910013 : ℚ) / 288230376151711744⟩, ⟨(-3516264647 : ℚ) / 1152921504606846976, (1758132301 : ℚ) / 576460752303423488⟩, ⟨(-492555047 : ℚ) / 288230376151711744, (1970220185 : ℚ) / 1152921504606846976⟩] }
def step172 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step172 with
  input := state172
  output := state173 }
theorem step172_valid : step172.Valid := by
  refine ⟨KAMCoreIIC0.Family.step172_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step172_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step172_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step172_accepted : step172.Accepted :=
  ⟨KAMCoreIIC0.Family.step172_accepted.1,step172_valid,KAMCoreIIC0.Family.step172_accepted.2.2⟩
theorem transfer172_valid : DoubletonTangentSemantic.CenterBounds step172
    KAMCoreIIPrecise.transfer172 := KAMCoreIIPrecise.transfer172_valid

def tangent172_0 : DoubletonTangent 2 where
  step := step172
  inputBox := ![⟨(3254664357080972587 : ℚ) / 576460752303423488, (3285110527013922743 : ℚ) / 576460752303423488⟩, ⟨(-60810093799462693 : ℚ) / 144115188075855872, (-471810201345563553 : ℚ) / 1152921504606846976⟩, ⟨(-834784693760481 : ℚ) / 288230376151711744, (3339138775042273 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3205562832636258301 : ℚ) / 576460752303423488, (6471846804644509013 : ℚ) / 1152921504606846976⟩, ⟨(-228443879228300991 : ℚ) / 576460752303423488, (-442772822726953063 : ℚ) / 1152921504606846976⟩, ⟨(-1809744266661945 : ℚ) / 576460752303423488, (904872133331067 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer172
  offsetRadius := (3622902182053 : ℚ) / 1152921504606846976
  inputRadius := (4681574867866163937 : ℚ) / 576460752303423488
theorem tangent172_0_valid : DoubletonTangentSemantic.ResidualValid tangent172_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent172_1 : DoubletonTangent 2 where
  step := step172
  inputBox := ![⟨(751204820863359063 : ℚ) / 576460752303423488, (1514531291253094349 : ℚ) / 1152921504606846976⟩, ⟨(193357336496820619 : ℚ) / 1152921504606846976, (196281578405288399 : ℚ) / 1152921504606846976⟩, ⟨(260980654227744241 : ℚ) / 1152921504606846976, (262498894835756549 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1455813189849184553 : ℚ) / 1152921504606846976, (1467906783234065245 : ℚ) / 1152921504606846976⟩, ⟨(194656003112289659 : ℚ) / 1152921504606846976, (49369779631024429 : ℚ) / 288230376151711744⟩, ⟨(282685448518122619 : ℚ) / 1152921504606846976, (142165598288389365 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer172
  offsetRadius := (3622902182053 : ℚ) / 1152921504606846976
  inputRadius := (2195946059590443419 : ℚ) / 1152921504606846976
theorem tangent172_1_valid : DoubletonTangentSemantic.ResidualValid tangent172_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state174 : Doubleton 2 := { KAMCoreIIC0.Family.state174 with
  parameters := parameters
  remainderBox := ![⟨(-7610423825 : ℚ) / 576460752303423488, (15220847697 : ℚ) / 1152921504606846976⟩, ⟨(-3420236915 : ℚ) / 1152921504606846976, (3420236873 : ℚ) / 1152921504606846976⟩, ⟨(-1068220125 : ℚ) / 576460752303423488, (267055031 : ℚ) / 144115188075855872⟩] }
def step173 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step173 with
  input := state173
  output := state174 }
theorem step173_valid : step173.Valid := by
  refine ⟨KAMCoreIIC0.Family.step173_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step173_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step173_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step173_accepted : step173.Accepted :=
  ⟨KAMCoreIIC0.Family.step173_accepted.1,step173_valid,KAMCoreIIC0.Family.step173_accepted.2.2⟩
theorem transfer173_valid : DoubletonTangentSemantic.CenterBounds step173
    KAMCoreIIPrecise.transfer173 := KAMCoreIIPrecise.transfer173_valid

def tangent173_0 : DoubletonTangent 2 where
  step := step173
  inputBox := ![⟨(3205562832636258301 : ℚ) / 576460752303423488, (6471846804644509013 : ℚ) / 1152921504606846976⟩, ⟨(-228443879228300991 : ℚ) / 576460752303423488, (-442772822726953063 : ℚ) / 1152921504606846976⟩, ⟨(-1809744266661945 : ℚ) / 576460752303423488, (904872133331067 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(6305306579880599041 : ℚ) / 1152921504606846976, (795718736948005375 : ℚ) / 144115188075855872⟩, ⟨(-429799427817965519 : ℚ) / 1152921504606846976, (-416111902294001723 : ℚ) / 1152921504606846976⟩, ⟨(-3923496116254869 : ℚ) / 1152921504606846976, (245218507265955 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer173
  offsetRadius := (449775201291 : ℚ) / 144115188075855872
  inputRadius := (4662615227530311197 : ℚ) / 576460752303423488
theorem tangent173_0_valid : DoubletonTangentSemantic.ResidualValid tangent173_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent173_1 : DoubletonTangent 2 where
  step := step173
  inputBox := ![⟨(1455813189849184553 : ℚ) / 1152921504606846976, (1467906783234065245 : ℚ) / 1152921504606846976⟩, ⟨(194656003112289659 : ℚ) / 1152921504606846976, (49369779631024429 : ℚ) / 288230376151711744⟩, ⟨(282685448518122619 : ℚ) / 1152921504606846976, (142165598288389365 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(704161224206114015 : ℚ) / 576460752303423488, (1420367327566788183 : ℚ) / 1152921504606846976⟩, ⟨(99516890082785415 : ℚ) / 576460752303423488, (201782802561431795 : ℚ) / 1152921504606846976⟩, ⟨(306223931307637585 : ℚ) / 1152921504606846976, (154003965197212037 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer173
  offsetRadius := (449775201291 : ℚ) / 144115188075855872
  inputRadius := (2158537722636388009 : ℚ) / 1152921504606846976
theorem tangent173_1_valid : DoubletonTangentSemantic.ResidualValid tangent173_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state175 : Doubleton 2 := { KAMCoreIIC0.Family.state175 with
  parameters := parameters
  remainderBox := ![⟨(-7564813015 : ℚ) / 576460752303423488, (7564813039 : ℚ) / 576460752303423488⟩, ⟨(-3359427505 : ℚ) / 1152921504606846976, (419928433 : ℚ) / 144115188075855872⟩, ⟨(-2315069485 : ℚ) / 1152921504606846976, (2315069483 : ℚ) / 1152921504606846976⟩] }
def step174 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step174 with
  input := state174
  output := state175 }
theorem step174_valid : step174.Valid := by
  refine ⟨KAMCoreIIC0.Family.step174_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step174_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step174_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step174_accepted : step174.Accepted :=
  ⟨KAMCoreIIC0.Family.step174_accepted.1,step174_valid,KAMCoreIIC0.Family.step174_accepted.2.2⟩
theorem transfer174_valid : DoubletonTangentSemantic.CenterBounds step174
    KAMCoreIIPrecise.transfer174 := KAMCoreIIPrecise.transfer174_valid

def tangent174_0 : DoubletonTangent 2 where
  step := step174
  inputBox := ![⟨(6305306579880599041 : ℚ) / 1152921504606846976, (795718736948005375 : ℚ) / 144115188075855872⟩, ⟨(-429799427817965519 : ℚ) / 1152921504606846976, (-416111902294001723 : ℚ) / 1152921504606846976⟩, ⟨(-3923496116254869 : ℚ) / 1152921504606846976, (245218507265955 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(6191801034411888513 : ℚ) / 1152921504606846976, (6251866568673639331 : ℚ) / 1152921504606846976⟩, ⟨(-101271996380594541 : ℚ) / 288230376151711744, (-97923071044832351 : ℚ) / 288230376151711744⟩, ⟨(-4250148472490943 : ℚ) / 1152921504606846976, (4250148472491395 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer174
  offsetRadius := (893123581599 : ℚ) / 288230376151711744
  inputRadius := (9284461149670347283 : ℚ) / 1152921504606846976
theorem tangent174_0_valid : DoubletonTangentSemantic.ResidualValid tangent174_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent174_1 : DoubletonTangent 2 where
  step := step174
  inputBox := ![⟨(704161224206114015 : ℚ) / 576460752303423488, (1420367327566788183 : ℚ) / 1152921504606846976⟩, ⟨(99516890082785415 : ℚ) / 576460752303423488, (201782802561431795 : ℚ) / 1152921504606846976⟩, ⟨(306223931307637585 : ℚ) / 1152921504606846976, (154003965197212037 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(84980803384098227 : ℚ) / 72057594037927936, (685834858227515257 : ℚ) / 576460752303423488⟩, ⟨(103439551838942705 : ℚ) / 576460752303423488, (209582859752865537 : ℚ) / 1152921504606846976⟩, ⟨(82879133540889763 : ℚ) / 288230376151711744, (333449067076088257 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer174
  offsetRadius := (893123581599 : ℚ) / 288230376151711744
  inputRadius := (2121970183590508709 : ℚ) / 1152921504606846976
theorem tangent174_1_valid : DoubletonTangentSemantic.ResidualValid tangent174_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state176 : Doubleton 2 := { KAMCoreIIC0.Family.state176 with
  parameters := parameters
  remainderBox := ![⟨(-15015460189 : ℚ) / 1152921504606846976, (15015460239 : ℚ) / 1152921504606846976⟩, ⟨(-1667883095 : ℚ) / 576460752303423488, (3335766151 : ℚ) / 1152921504606846976⟩, ⟨(-2504567013 : ℚ) / 1152921504606846976, (2504567011 : ℚ) / 1152921504606846976⟩] }
def step175 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step175 with
  input := state175
  output := state176 }
theorem step175_valid : step175.Valid := by
  refine ⟨KAMCoreIIC0.Family.step175_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step175_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step175_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step175_accepted : step175.Accepted :=
  ⟨KAMCoreIIC0.Family.step175_accepted.1,step175_valid,KAMCoreIIC0.Family.step175_accepted.2.2⟩
theorem transfer175_valid : DoubletonTangentSemantic.CenterBounds step175
    KAMCoreIIPrecise.transfer175 := KAMCoreIIPrecise.transfer175_valid

def tangent175_0 : DoubletonTangent 2 where
  step := step175
  inputBox := ![⟨(6191801034411888513 : ℚ) / 1152921504606846976, (6251866568673639331 : ℚ) / 1152921504606846976⟩, ⟨(-101271996380594541 : ℚ) / 288230376151711744, (-97923071044832351 : ℚ) / 288230376151711744⟩, ⟨(-4250148472490943 : ℚ) / 1152921504606846976, (4250148472491395 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(6070521516624816885 : ℚ) / 1152921504606846976, (6130115445112581691 : ℚ) / 1152921504606846976⟩, ⟨(-382605641932696087 : ℚ) / 1152921504606846976, (-184679714063642211 : ℚ) / 576460752303423488⟩, ⟨(-2298361579956097 : ℚ) / 576460752303423488, (2298361579956341 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer175
  offsetRadius := (3545511341309 : ℚ) / 1152921504606846976
  inputRadius := (2310115275690314871 : ℚ) / 288230376151711744
theorem tangent175_0_valid : DoubletonTangentSemantic.ResidualValid tangent175_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent175_1 : DoubletonTangent 2 where
  step := step175
  inputBox := ![⟨(84980803384098227 : ℚ) / 72057594037927936, (685834858227515257 : ℚ) / 576460752303423488⟩, ⟨(103439551838942705 : ℚ) / 576460752303423488, (209582859752865537 : ℚ) / 1152921504606846976⟩, ⟨(82879133540889763 : ℚ) / 288230376151711744, (333449067076088257 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1309684987921204557 : ℚ) / 1152921504606846976, (82598486698622497 : ℚ) / 72057594037927936⟩, ⟨(218571128606497153 : ℚ) / 1152921504606846976, (221260110908729757 : ℚ) / 1152921504606846976⟩, ⟨(179175469536755367 : ℚ) / 576460752303423488, (360441050534973705 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer175
  offsetRadius := (3545511341309 : ℚ) / 1152921504606846976
  inputRadius := (521484320418443843 : ℚ) / 288230376151711744
theorem tangent175_1_valid : DoubletonTangentSemantic.ResidualValid tangent175_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state177 : Doubleton 2 := { KAMCoreIIC0.Family.state177 with
  parameters := parameters
  remainderBox := ![⟨(-14879753343 : ℚ) / 1152921504606846976, (14879753393 : ℚ) / 1152921504606846976⟩, ⟨(-1675400797 : ℚ) / 576460752303423488, (3350801557 : ℚ) / 1152921504606846976⟩, ⟨(-2702228551 : ℚ) / 1152921504606846976, (2702228549 : ℚ) / 1152921504606846976⟩] }
def step176 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step176 with
  input := state176
  output := state177 }
theorem step176_valid : step176.Valid := by
  refine ⟨KAMCoreIIC0.Family.step176_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step176_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step176_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step176_accepted : step176.Accepted :=
  ⟨KAMCoreIIC0.Family.step176_accepted.1,step176_valid,KAMCoreIIC0.Family.step176_accepted.2.2⟩
theorem transfer176_valid : DoubletonTangentSemantic.CenterBounds step176
    KAMCoreIIPrecise.transfer176 := KAMCoreIIPrecise.transfer176_valid

def tangent176_0 : DoubletonTangent 2 where
  step := step176
  inputBox := ![⟨(6070521516624816885 : ℚ) / 1152921504606846976, (6130115445112581691 : ℚ) / 1152921504606846976⟩, ⟨(-382605641932696087 : ℚ) / 1152921504606846976, (-184679714063642211 : ℚ) / 576460752303423488⟩, ⟨(-2298361579956097 : ℚ) / 576460752303423488, (2298361579956341 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5941362652131380599 : ℚ) / 1152921504606846976, (6000396693204217679 : ℚ) / 1152921504606846976⟩, ⟨(-181095419641249469 : ℚ) / 576460752303423488, (-174473330776939323 : ℚ) / 576460752303423488⟩, ⟨(-4958232048233009 : ℚ) / 1152921504606846976, (2479116024116773 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer176
  offsetRadius := (1758522965269 : ℚ) / 576460752303423488
  inputRadius := (4596509665101906013 : ℚ) / 576460752303423488
theorem tangent176_0_valid : DoubletonTangentSemantic.ResidualValid tangent176_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent176_1 : DoubletonTangent 2 where
  step := step176
  inputBox := ![⟨(1309684987921204557 : ℚ) / 1152921504606846976, (82598486698622497 : ℚ) / 72057594037927936⟩, ⟨(218571128606497153 : ℚ) / 1152921504606846976, (221260110908729757 : ℚ) / 1152921504606846976⟩, ⟨(179175469536755367 : ℚ) / 576460752303423488, (360441050534973705 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1258066282273151653 : ℚ) / 1152921504606846976, (1269854116711335069 : ℚ) / 1152921504606846976⟩, ⟨(234435462500405323 : ℚ) / 1152921504606846976, (29642683521990103 : ℚ) / 144115188075855872⟩, ⟨(386338970626604733 : ℚ) / 1152921504606846976, (388593437176858259 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer176
  offsetRadius := (1758522965269 : ℚ) / 576460752303423488
  inputRadius := (1025098120343583257 : ℚ) / 576460752303423488
theorem tangent176_1_valid : DoubletonTangentSemantic.ResidualValid tangent176_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state178 : Doubleton 2 := { KAMCoreIIC0.Family.state178 with
  parameters := parameters
  remainderBox := ![⟨(-14723743939 : ℚ) / 1152921504606846976, (3680935997 : ℚ) / 288230376151711744⟩, ⟨(-106411959 : ℚ) / 36028797018963968, (3405182653 : ℚ) / 1152921504606846976⟩, ⟨(-1451903065 : ℚ) / 576460752303423488, (2903806129 : ℚ) / 1152921504606846976⟩] }
def step177 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step177 with
  input := state177
  output := state178 }
theorem step177_valid : step177.Valid := by
  refine ⟨KAMCoreIIC0.Family.step177_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step177_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step177_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step177_accepted : step177.Accepted :=
  ⟨KAMCoreIIC0.Family.step177_accepted.1,step177_valid,KAMCoreIIC0.Family.step177_accepted.2.2⟩
theorem transfer177_valid : DoubletonTangentSemantic.CenterBounds step177
    KAMCoreIIPrecise.transfer177 := KAMCoreIIPrecise.transfer177_valid

def tangent177_0 : DoubletonTangent 2 where
  step := step177
  inputBox := ![⟨(5941362652131380599 : ℚ) / 1152921504606846976, (6000396693204217679 : ℚ) / 1152921504606846976⟩, ⟨(-181095419641249469 : ℚ) / 576460752303423488, (-174473330776939323 : ℚ) / 576460752303423488⟩, ⟨(-4958232048233009 : ℚ) / 1152921504606846976, (2479116024116773 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2902100340853526549 : ℚ) / 576460752303423488, (2931295720963834047 : ℚ) / 576460752303423488⟩, ⟨(-343672443919511613 : ℚ) / 1152921504606846976, (-330280957129796799 : ℚ) / 1152921504606846976⟩, ⟨(-5326924265804893 : ℚ) / 1152921504606846976, (2663462132902735 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer177
  offsetRadius := (3486949817863 : ℚ) / 1152921504606846976
  inputRadius := (9142088316087670935 : ℚ) / 1152921504606846976
theorem tangent177_0_valid : DoubletonTangentSemantic.ResidualValid tangent177_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent177_1 : DoubletonTangent 2 where
  step := step177
  inputBox := ![⟨(1258066282273151653 : ℚ) / 1152921504606846976, (1269854116711335069 : ℚ) / 1152921504606846976⟩, ⟨(234435462500405323 : ℚ) / 1152921504606846976, (29642683521990103 : ℚ) / 144115188075855872⟩, ⟨(386338970626604733 : ℚ) / 1152921504606846976, (388593437176858259 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1204613209766739581 : ℚ) / 1152921504606846976, (608141097782725951 : ℚ) / 576460752303423488⟩, ⟨(127339353434115523 : ℚ) / 576460752303423488, (257434111799124551 : ℚ) / 1152921504606846976⟩, ⟨(103719533337472503 : ℚ) / 288230376151711744, (208650103701806167 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer177
  offsetRadius := (3486949817863 : ℚ) / 1152921504606846976
  inputRadius := (1007283100680032711 : ℚ) / 576460752303423488
theorem tangent177_1_valid : DoubletonTangentSemantic.ResidualValid tangent177_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state179 : Doubleton 2 := { KAMCoreIIC0.Family.state179 with
  parameters := parameters
  remainderBox := ![⟨(-14548556939 : ℚ) / 1152921504606846976, (3637139247 : ℚ) / 288230376151711744⟩, ⟨(-1749080899 : ℚ) / 576460752303423488, (874540441 : ℚ) / 288230376151711744⟩, ⟨(-3103588223 : ℚ) / 1152921504606846976, (1551794111 : ℚ) / 576460752303423488⟩] }
def step178 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step178 with
  input := state178
  output := state179 }
theorem step178_valid : step178.Valid := by
  refine ⟨KAMCoreIIC0.Family.step178_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step178_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step178_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step178_accepted : step178.Accepted :=
  ⟨KAMCoreIIC0.Family.step178_accepted.1,step178_valid,KAMCoreIIC0.Family.step178_accepted.2.2⟩
theorem transfer178_valid : DoubletonTangentSemantic.CenterBounds step178
    KAMCoreIIPrecise.transfer178 := KAMCoreIIPrecise.transfer178_valid

def tangent178_0 : DoubletonTangent 2 where
  step := step178
  inputBox := ![⟨(2902100340853526549 : ℚ) / 576460752303423488, (2931295720963834047 : ℚ) / 576460752303423488⟩, ⟨(-343672443919511613 : ℚ) / 1152921504606846976, (-330280957129796799 : ℚ) / 1152921504606846976⟩, ⟨(-5326924265804893 : ℚ) / 1152921504606846976, (2663462132902735 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(88420202766782875 : ℚ) / 18014398509481984, (5716561207486751601 : ℚ) / 1152921504606846976⟩, ⟨(-40859038119183301 : ℚ) / 144115188075855872, (-313187583167560175 : ℚ) / 1152921504606846976⟩, ⟨(-711517231246931 : ℚ) / 144115188075855872, (5692137849976055 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer178
  offsetRadius := (3455128359601 : ℚ) / 1152921504606846976
  inputRadius := (9087779347327411039 : ℚ) / 1152921504606846976
theorem tangent178_0_valid : DoubletonTangentSemantic.ResidualValid tangent178_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent178_1 : DoubletonTangent 2 where
  step := step178
  inputBox := ![⟨(1204613209766739581 : ℚ) / 1152921504606846976, (608141097782725951 : ℚ) / 576460752303423488⟩, ⟨(127339353434115523 : ℚ) / 576460752303423488, (257434111799124551 : ℚ) / 1152921504606846976⟩, ⟨(103719533337472503 : ℚ) / 288230376151711744, (208650103701806167 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1149114528288925883 : ℚ) / 1152921504606846976, (1160649652594266583 : ℚ) / 1152921504606846976⟩, ⟨(279304456348920407 : ℚ) / 1152921504606846976, (282141010803816429 : ℚ) / 1152921504606846976⟩, ⟨(443130823631360853 : ℚ) / 1152921504606846976, (445718907963740851 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer178
  offsetRadius := (3455128359601 : ℚ) / 1152921504606846976
  inputRadius := (989463704838729921 : ℚ) / 576460752303423488
theorem tangent178_1_valid : DoubletonTangentSemantic.ResidualValid tangent178_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state180 : Doubleton 2 := { KAMCoreIIC0.Family.state180 with
  parameters := parameters
  remainderBox := ![⟨(-3594333113 : ℚ) / 288230376151711744, (7188666251 : ℚ) / 576460752303423488⟩, ⟨(-1813448299 : ℚ) / 576460752303423488, (3626896565 : ℚ) / 1152921504606846976⟩, ⟨(-3294132543 : ℚ) / 1152921504606846976, (3294132543 : ℚ) / 1152921504606846976⟩] }
def step179 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step179 with
  input := state179
  output := state180 }
theorem step179_valid : step179.Valid := by
  refine ⟨KAMCoreIIC0.Family.step179_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step179_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step179_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step179_accepted : step179.Accepted :=
  ⟨KAMCoreIIC0.Family.step179_accepted.1,step179_valid,KAMCoreIIC0.Family.step179_accepted.2.2⟩
theorem transfer179_valid : DoubletonTangentSemantic.CenterBounds step179
    KAMCoreIIPrecise.transfer179 := KAMCoreIIPrecise.transfer179_valid

def tangent179_0 : DoubletonTangent 2 where
  step := step179
  inputBox := ![⟨(88420202766782875 : ℚ) / 18014398509481984, (5716561207486751601 : ℚ) / 1152921504606846976⟩, ⟨(-40859038119183301 : ℚ) / 144115188075855872, (-313187583167560175 : ℚ) / 1152921504606846976⟩, ⟨(-711517231246931 : ℚ) / 144115188075855872, (5692137849976055 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5513845024384326187 : ℚ) / 1152921504606846976, (696350406279800551 : ℚ) / 144115188075855872⟩, ⟨(-155803370375652511 : ℚ) / 576460752303423488, (-148746934708144117 : ℚ) / 576460752303423488⟩, ⟨(-3020142876928215 : ℚ) / 576460752303423488, (6040285753857079 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer179
  offsetRadius := (3421703027153 : ℚ) / 1152921504606846976
  inputRadius := (2257669446193229675 : ℚ) / 288230376151711744
theorem tangent179_0_valid : DoubletonTangentSemantic.ResidualValid tangent179_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent179_1 : DoubletonTangent 2 where
  step := step179
  inputBox := ![⟨(1149114528288925883 : ℚ) / 1152921504606846976, (1160649652594266583 : ℚ) / 1152921504606846976⟩, ⟨(279304456348920407 : ℚ) / 1152921504606846976, (282141010803816429 : ℚ) / 1152921504606846976⟩, ⟨(443130823631360853 : ℚ) / 1152921504606846976, (445718907963740851 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(546537336274039389 : ℚ) / 576460752303423488, (1104479337735358267 : ℚ) / 1152921504606846976⟩, ⟨(308021925521840807 : ℚ) / 1152921504606846976, (310969029347884849 : ℚ) / 1152921504606846976⟩, ⟨(117509540750590783 : ℚ) / 288230376151711744, (472784481214587953 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer179
  offsetRadius := (3421703027153 : ℚ) / 1152921504606846976
  inputRadius := (242908854497107145 : ℚ) / 144115188075855872
theorem tangent179_1_valid : DoubletonTangentSemantic.ResidualValid tangent179_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
