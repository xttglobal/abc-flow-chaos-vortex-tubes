/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock0
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state11 : Doubleton 2 := { KAMCoreIIC0.Family.state11 with
  parameters := parameters
  remainderBox := ![⟨(-7245807 : ℚ) / 1152921504606846976, (7245805 : ℚ) / 1152921504606846976⟩, ⟨(-1895557 : ℚ) / 288230376151711744, (7582225 : ℚ) / 1152921504606846976⟩, ⟨(-7048773 : ℚ) / 1152921504606846976, (7048775 : ℚ) / 1152921504606846976⟩] }
def step10 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step10 with
  input := state10
  output := state11 }
theorem step10_valid : step10.Valid := by
  refine ⟨KAMCoreIIC0.Family.step10_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step10_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step10_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step10_accepted : step10.Accepted :=
  ⟨KAMCoreIIC0.Family.step10_accepted.1,step10_valid,KAMCoreIIC0.Family.step10_accepted.2.2⟩
theorem transfer10_valid : DoubletonTangentSemantic.CenterBounds step10
    KAMCoreIIPrecise.transfer10 := KAMCoreIIPrecise.transfer10_valid

def tangent10_0 : DoubletonTangent 2 where
  step := step10
  inputBox := ![⟨(1131692161003539175 : ℚ) / 1152921504606846976, (1131694924343351243 : ℚ) / 1152921504606846976⟩, ⟨(-1102935868389025241 : ℚ) / 1152921504606846976, (-551466545577545175 : ℚ) / 576460752303423488⟩, ⟨(-164142184483 : ℚ) / 144115188075855872, (656568737949 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1048571743125182077 : ℚ) / 1152921504606846976, (1048574730169319827 : ℚ) / 1152921504606846976⟩, ⟨(-1071382539802812437 : ℚ) / 1152921504606846976, (-535689722044032993 : ℚ) / 576460752303423488⟩, ⟨(-1434547072927 : ℚ) / 1152921504606846976, (1434547073033 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer10
  offsetRadius := (1003029123759 : ℚ) / 1152921504606846976
  inputRadius := (909840002435894179 : ℚ) / 576460752303423488
theorem tangent10_0_valid : DoubletonTangentSemantic.ResidualValid tangent10_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent10_1 : DoubletonTangent 2 where
  step := step10
  inputBox := ![⟨(248955097295603925 : ℚ) / 288230376151711744, (995823054898789125 : ℚ) / 1152921504606846976⟩, ⟨(-250276206708543617 : ℚ) / 1152921504606846976, (-250273525296647297 : ℚ) / 1152921504606846976⟩, ⟨(994539876420461407 : ℚ) / 1152921504606846976, (62158900386386205 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(464021724051438713 : ℚ) / 576460752303423488, (928046320122967319 : ℚ) / 1152921504606846976⟩, ⟨(-3283607177468241 : ℚ) / 18014398509481984, (-105073940233499129 : ℚ) / 576460752303423488⟩, ⟨(481933822420473535 : ℚ) / 576460752303423488, (240967599749934679 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer10
  offsetRadius := (1003029123759 : ℚ) / 1152921504606846976
  inputRadius := (849712704496842687 : ℚ) / 576460752303423488
theorem tangent10_1_valid : DoubletonTangentSemantic.ResidualValid tangent10_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state12 : Doubleton 2 := { KAMCoreIIC0.Family.state12 with
  parameters := parameters
  remainderBox := ![⟨(-7769425 : ℚ) / 1152921504606846976, (485589 : ℚ) / 72057594037927936⟩, ⟨(-4171717 : ℚ) / 576460752303423488, (1042929 : ℚ) / 144115188075855872⟩, ⟨(-7584027 : ℚ) / 1152921504606846976, (1896007 : ℚ) / 288230376151711744⟩] }
def step11 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step11 with
  input := state11
  output := state12 }
theorem step11_valid : step11.Valid := by
  refine ⟨KAMCoreIIC0.Family.step11_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step11_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step11_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step11_accepted : step11.Accepted :=
  ⟨KAMCoreIIC0.Family.step11_accepted.1,step11_valid,KAMCoreIIC0.Family.step11_accepted.2.2⟩
theorem transfer11_valid : DoubletonTangentSemantic.CenterBounds step11
    KAMCoreIIPrecise.transfer11 := KAMCoreIIPrecise.transfer11_valid

def tangent11_0 : DoubletonTangent 2 where
  step := step11
  inputBox := ![⟨(1048571743125182077 : ℚ) / 1152921504606846976, (1048574730169319827 : ℚ) / 1152921504606846976⟩, ⟨(-1071382539802812437 : ℚ) / 1152921504606846976, (-535689722044032993 : ℚ) / 576460752303423488⟩, ⟨(-1434547072927 : ℚ) / 1152921504606846976, (1434547073033 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(953861912988368155 : ℚ) / 1152921504606846976, (476932551208633665 : ℚ) / 576460752303423488⟩, ⟨(-1030181571268658055 : ℚ) / 1152921504606846976, (-1030178183794256545 : ℚ) / 1152921504606846976⟩, ⟨(-192379265267 : ℚ) / 144115188075855872, (769517061131 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer11
  offsetRadius := (123136937063 : ℚ) / 144115188075855872
  inputRadius := (1797241185858143247 : ℚ) / 1152921504606846976
theorem tangent11_0_valid : DoubletonTangentSemantic.ResidualValid tangent11_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent11_1 : DoubletonTangent 2 where
  step := step11
  inputBox := ![⟨(464021724051438713 : ℚ) / 576460752303423488, (928046320122967319 : ℚ) / 1152921504606846976⟩, ⟨(-3283607177468241 : ℚ) / 18014398509481984, (-105073940233499129 : ℚ) / 576460752303423488⟩, ⟨(481933822420473535 : ℚ) / 576460752303423488, (240967599749934679 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(855477634161102161 : ℚ) / 1152921504606846976, (106935086664878901 : ℚ) / 144115188075855872⟩, ⟨(-164026987350318925 : ℚ) / 1152921504606846976, (-82011867980421585 : ℚ) / 576460752303423488⟩, ⟨(464939964456114797 : ℚ) / 576460752303423488, (929882876068527339 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer11
  offsetRadius := (123136937063 : ℚ) / 144115188075855872
  inputRadius := (1681169492809945235 : ℚ) / 1152921504606846976
theorem tangent11_1_valid : DoubletonTangentSemantic.ResidualValid tangent11_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state13 : Doubleton 2 := { KAMCoreIIC0.Family.state13 with
  parameters := parameters
  remainderBox := ![⟨(-8262927 : ℚ) / 1152921504606846976, (4131463 : ℚ) / 576460752303423488⟩, ⟨(-9022437 : ℚ) / 1152921504606846976, (9022435 : ℚ) / 1152921504606846976⟩, ⟨(-8078899 : ℚ) / 1152921504606846976, (8078899 : ℚ) / 1152921504606846976⟩] }
def step12 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step12 with
  input := state12
  output := state13 }
theorem step12_valid : step12.Valid := by
  refine ⟨KAMCoreIIC0.Family.step12_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step12_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step12_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step12_accepted : step12.Accepted :=
  ⟨KAMCoreIIC0.Family.step12_accepted.1,step12_valid,KAMCoreIIC0.Family.step12_accepted.2.2⟩
theorem transfer12_valid : DoubletonTangentSemantic.CenterBounds step12
    KAMCoreIIPrecise.transfer12 := KAMCoreIIPrecise.transfer12_valid

def tangent12_0 : DoubletonTangent 2 where
  step := step12
  inputBox := ![⟨(953861912988368155 : ℚ) / 1152921504606846976, (476932551208633665 : ℚ) / 576460752303423488⟩, ⟨(-1030181571268658055 : ℚ) / 1152921504606846976, (-1030178183794256545 : ℚ) / 1152921504606846976⟩, ⟨(-192379265267 : ℚ) / 144115188075855872, (769517061131 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(851801123918466439 : ℚ) / 1152921504606846976, (212951121673442121 : ℚ) / 288230376151711744⟩, ⟨(-978690653706762843 : ℚ) / 1152921504606846976, (-978687022544928289 : ℚ) / 1152921504606846976⟩, ⟨(-1625117833853 : ℚ) / 1152921504606846976, (1625117833957 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer12
  offsetRadius := (963452504581 : ℚ) / 1152921504606846976
  inputRadius := (441839616382960395 : ℚ) / 288230376151711744
theorem tangent12_0_valid : DoubletonTangentSemantic.ResidualValid tangent12_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent12_1 : DoubletonTangent 2 where
  step := step12
  inputBox := ![⟨(855477634161102161 : ℚ) / 1152921504606846976, (106935086664878901 : ℚ) / 144115188075855872⟩, ⟨(-164026987350318925 : ℚ) / 1152921504606846976, (-82011867980421585 : ℚ) / 576460752303423488⟩, ⟨(464939964456114797 : ℚ) / 576460752303423488, (929882876068527339 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(780010016496080363 : ℚ) / 1152921504606846976, (780013237035003865 : ℚ) / 1152921504606846976⟩, ⟨(-114749905647054361 : ℚ) / 1152921504606846976, (-114746426114826717 : ℚ) / 1152921504606846976⟩, ⟨(27924852913524459 : ℚ) / 36028797018963968, (893598400189547631 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer12
  offsetRadius := (963452504581 : ℚ) / 1152921504606846976
  inputRadius := (830842494982233557 : ℚ) / 576460752303423488
theorem tangent12_1_valid : DoubletonTangentSemantic.ResidualValid tangent12_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state14 : Doubleton 2 := { KAMCoreIIC0.Family.state14 with
  parameters := parameters
  remainderBox := ![⟨(-4677721 : ℚ) / 576460752303423488, (9355441 : ℚ) / 1152921504606846976⟩, ⟨(-9522621 : ℚ) / 1152921504606846976, (9522619 : ℚ) / 1152921504606846976⟩, ⟨(-8505687 : ℚ) / 1152921504606846976, (8505689 : ℚ) / 1152921504606846976⟩] }
def step13 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step13 with
  input := state13
  output := state14 }
theorem step13_valid : step13.Valid := by
  refine ⟨KAMCoreIIC0.Family.step13_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step13_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step13_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step13_accepted : step13.Accepted :=
  ⟨KAMCoreIIC0.Family.step13_accepted.1,step13_valid,KAMCoreIIC0.Family.step13_accepted.2.2⟩
theorem transfer13_valid : DoubletonTangentSemantic.CenterBounds step13
    KAMCoreIIPrecise.transfer13 := KAMCoreIIPrecise.transfer13_valid

def tangent13_0 : DoubletonTangent 2 where
  step := step13
  inputBox := ![⟨(851801123918466439 : ℚ) / 1152921504606846976, (212951121673442121 : ℚ) / 288230376151711744⟩, ⟨(-978690653706762843 : ℚ) / 1152921504606846976, (-978687022544928289 : ℚ) / 1152921504606846976⟩, ⟨(-1625117833853 : ℚ) / 1152921504606846976, (1625117833957 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(403030191322944729 : ℚ) / 576460752303423488, (806064154714371689 : ℚ) / 1152921504606846976⟩, ⟨(-917006310052542887 : ℚ) / 1152921504606846976, (-229250625650005707 : ℚ) / 288230376151711744⟩, ⟨(-846714806693 : ℚ) / 576460752303423488, (423357403361 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer13
  offsetRadius := (469681554709 : ℚ) / 576460752303423488
  inputRadius := (54116715346715755 : ℚ) / 36028797018963968
theorem tangent13_0_valid : DoubletonTangentSemantic.ResidualValid tangent13_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent13_1 : DoubletonTangent 2 where
  step := step13
  inputBox := ![⟨(780010016496080363 : ℚ) / 1152921504606846976, (780013237035003865 : ℚ) / 1152921504606846976⟩, ⟨(-114749905647054361 : ℚ) / 1152921504606846976, (-114746426114826717 : ℚ) / 1152921504606846976⟩, ⟨(27924852913524459 : ℚ) / 36028797018963968, (893598400189547631 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(758872760484791521 : ℚ) / 1152921504606846976, (758876370763527981 : ℚ) / 1152921504606846976⟩, ⟨(-16275196502574011 : ℚ) / 288230376151711744, (-65097140337569377 : ℚ) / 1152921504606846976⟩, ⟨(856385939940053431 : ℚ) / 1152921504606846976, (428194587747810063 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer13
  offsetRadius := (469681554709 : ℚ) / 576460752303423488
  inputRadius := (1642645736287994625 : ℚ) / 1152921504606846976
theorem tangent13_1_valid : DoubletonTangentSemantic.ResidualValid tangent13_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state15 : Doubleton 2 := { KAMCoreIIC0.Family.state15 with
  parameters := parameters
  remainderBox := ![⟨(-5618589 : ℚ) / 576460752303423488, (5618589 : ℚ) / 576460752303423488⟩, ⟨(-4919273 : ℚ) / 576460752303423488, (4919273 : ℚ) / 576460752303423488⟩, ⟨(-4425799 : ℚ) / 576460752303423488, (553225 : ℚ) / 72057594037927936⟩] }
def step14 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step14 with
  input := state14
  output := state15 }
theorem step14_valid : step14.Valid := by
  refine ⟨KAMCoreIIC0.Family.step14_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step14_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step14_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step14_accepted : step14.Accepted :=
  ⟨KAMCoreIIC0.Family.step14_accepted.1,step14_valid,KAMCoreIIC0.Family.step14_accepted.2.2⟩
theorem transfer14_valid : DoubletonTangentSemantic.CenterBounds step14
    KAMCoreIIPrecise.transfer14 := KAMCoreIIPrecise.transfer14_valid

def tangent14_0 : DoubletonTangent 2 where
  step := step14
  inputBox := ![⟨(403030191322944729 : ℚ) / 576460752303423488, (806064154714371689 : ℚ) / 1152921504606846976⟩, ⟨(-917006310052542887 : ℚ) / 1152921504606846976, (-229250625650005707 : ℚ) / 288230376151711744⟩, ⟨(-846714806693 : ℚ) / 576460752303423488, (423357403361 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(50595067416416643 : ℚ) / 72057594037927936, (404762785320961845 : ℚ) / 576460752303423488⟩, ⟨(-423071476536768023 : ℚ) / 576460752303423488, (-846139050493693541 : ℚ) / 1152921504606846976⟩, ⟨(-1746374927173 : ℚ) / 1152921504606846976, (873187463597 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer14
  offsetRadius := (457113889309 : ℚ) / 576460752303423488
  inputRadius := (1692415238569217653 : ℚ) / 1152921504606846976
theorem tangent14_0_valid : DoubletonTangentSemantic.ResidualValid tangent14_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent14_1 : DoubletonTangent 2 where
  step := step14
  inputBox := ![⟨(758872760484791521 : ℚ) / 1152921504606846976, (758876370763527981 : ℚ) / 1152921504606846976⟩, ⟨(-16275196502574011 : ℚ) / 288230376151711744, (-65097140337569377 : ℚ) / 1152921504606846976⟩, ⟨(856385939940053431 : ℚ) / 1152921504606846976, (428194587747810063 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(49231322793061143 : ℚ) / 72057594037927936, (787705464827785419 : ℚ) / 1152921504606846976⟩, ⟨(-2197581162674415 : ℚ) / 144115188075855872, (-8788456115671361 : ℚ) / 576460752303423488⟩, ⟨(102462949929861243 : ℚ) / 144115188075855872, (819706937472344967 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer14
  offsetRadius := (457113889309 : ℚ) / 576460752303423488
  inputRadius := (812847324080572207 : ℚ) / 576460752303423488
theorem tangent14_1_valid : DoubletonTangentSemantic.ResidualValid tangent14_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state16 : Doubleton 2 := { KAMCoreIIC0.Family.state16 with
  parameters := parameters
  remainderBox := ![⟨(-6694121 : ℚ) / 576460752303423488, (13388241 : ℚ) / 1152921504606846976⟩, ⟨(-11212597 : ℚ) / 1152921504606846976, (5606299 : ℚ) / 576460752303423488⟩, ⟨(-9177193 : ℚ) / 1152921504606846976, (4588597 : ℚ) / 576460752303423488⟩] }
def step15 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step15 with
  input := state15
  output := state16 }
theorem step15_valid : step15.Valid := by
  refine ⟨KAMCoreIIC0.Family.step15_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step15_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step15_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step15_accepted : step15.Accepted :=
  ⟨KAMCoreIIC0.Family.step15_accepted.1,step15_valid,KAMCoreIIC0.Family.step15_accepted.2.2⟩
theorem transfer15_valid : DoubletonTangentSemantic.CenterBounds step15
    KAMCoreIIPrecise.transfer15 := KAMCoreIIPrecise.transfer15_valid

def tangent15_0 : DoubletonTangent 2 where
  step := step15
  inputBox := ![⟨(50595067416416643 : ℚ) / 72057594037927936, (404762785320961845 : ℚ) / 576460752303423488⟩, ⟨(-423071476536768023 : ℚ) / 576460752303423488, (-846139050493693541 : ℚ) / 1152921504606846976⟩, ⟨(-1746374927173 : ℚ) / 1152921504606846976, (873187463597 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(808276462531450253 : ℚ) / 1152921504606846976, (101035219538242509 : ℚ) / 144115188075855872⟩, ⟨(-865870935962483459 : ℚ) / 1152921504606846976, (-432933263621990769 : ℚ) / 576460752303423488⟩, ⟨(-893717161287 : ℚ) / 576460752303423488, (1787434322575 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer15
  offsetRadius := (444755586695 : ℚ) / 576460752303423488
  inputRadius := (1651688512341576935 : ℚ) / 1152921504606846976
theorem tangent15_0_valid : DoubletonTangentSemantic.ResidualValid tangent15_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent15_1 : DoubletonTangent 2 where
  step := step15
  inputBox := ![⟨(49231322793061143 : ℚ) / 72057594037927936, (787705464827785419 : ℚ) / 1152921504606846976⟩, ⟨(-2197581162674415 : ℚ) / 144115188075855872, (-8788456115671361 : ℚ) / 576460752303423488⟩, ⟨(102462949929861243 : ℚ) / 144115188075855872, (819706937472344967 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(203758445520740163 : ℚ) / 288230376151711744, (815038854260904447 : ℚ) / 1152921504606846976⟩, ⟨(28988678018554003 : ℚ) / 1152921504606846976, (7248225843929659 : ℚ) / 288230376151711744⟩, ⟨(784812813452716645 : ℚ) / 1152921504606846976, (392408117343934985 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer15
  offsetRadius := (444755586695 : ℚ) / 576460752303423488
  inputRadius := (806153768525227141 : ℚ) / 576460752303423488
theorem tangent15_1_valid : DoubletonTangentSemantic.ResidualValid tangent15_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state17 : Doubleton 2 := { KAMCoreIIC0.Family.state17 with
  parameters := parameters
  remainderBox := ![⟨(-7870165 : ℚ) / 576460752303423488, (1967541 : ℚ) / 144115188075855872⟩, ⟨(-13101125 : ℚ) / 1152921504606846976, (13101125 : ℚ) / 1152921504606846976⟩, ⟨(-9468097 : ℚ) / 1152921504606846976, (4734049 : ℚ) / 576460752303423488⟩] }
def step16 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step16 with
  input := state16
  output := state17 }
theorem step16_valid : step16.Valid := by
  refine ⟨KAMCoreIIC0.Family.step16_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step16_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step16_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step16_accepted : step16.Accepted :=
  ⟨KAMCoreIIC0.Family.step16_accepted.1,step16_valid,KAMCoreIIC0.Family.step16_accepted.2.2⟩
theorem transfer16_valid : DoubletonTangentSemantic.CenterBounds step16
    KAMCoreIIPrecise.transfer16 := KAMCoreIIPrecise.transfer16_valid

def tangent16_0 : DoubletonTangent 2 where
  step := step16
  inputBox := ![⟨(808276462531450253 : ℚ) / 1152921504606846976, (101035219538242509 : ℚ) / 144115188075855872⟩, ⟨(-865870935962483459 : ℚ) / 1152921504606846976, (-432933263621990769 : ℚ) / 576460752303423488⟩, ⟨(-893717161287 : ℚ) / 576460752303423488, (1787434322575 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(805954261036367771 : ℚ) / 1152921504606846976, (805960428783742571 : ℚ) / 1152921504606846976⟩, ⟨(-227998189587132861 : ℚ) / 288230376151711744, (-911987656943151915 : ℚ) / 1152921504606846976⟩, ⟨(-1820357508129 : ℚ) / 1152921504606846976, (910178754065 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer16
  offsetRadius := (433333560329 : ℚ) / 576460752303423488
  inputRadius := (1611993247547920477 : ℚ) / 1152921504606846976
theorem tangent16_0_valid : DoubletonTangentSemantic.ResidualValid tangent16_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent16_1 : DoubletonTangent 2 where
  step := step16
  inputBox := ![⟨(203758445520740163 : ℚ) / 288230376151711744, (815038854260904447 : ℚ) / 1152921504606846976⟩, ⟨(28988678018554003 : ℚ) / 1152921504606846976, (7248225843929659 : ℚ) / 288230376151711744⟩, ⟨(784812813452716645 : ℚ) / 1152921504606846976, (392408117343934985 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(841565350537347079 : ℚ) / 1152921504606846976, (841571268619537713 : ℚ) / 1152921504606846976⟩, ⟨(84011800059659527 : ℚ) / 1152921504606846976, (84016696762713181 : ℚ) / 1152921504606846976⟩, ⟨(752599927832033905 : ℚ) / 1152921504606846976, (752603420123035369 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer16
  offsetRadius := (433333560329 : ℚ) / 576460752303423488
  inputRadius := (1603680193056944023 : ℚ) / 1152921504606846976
theorem tangent16_1_valid : DoubletonTangentSemantic.ResidualValid tangent16_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state18 : Doubleton 2 := { KAMCoreIIC0.Family.state18 with
  parameters := parameters
  remainderBox := ![⟨(-9134219 : ℚ) / 576460752303423488, (4567109 : ℚ) / 288230376151711744⟩, ⟨(-7511319 : ℚ) / 576460752303423488, (7511319 : ℚ) / 576460752303423488⟩, ⟨(-4869951 : ℚ) / 576460752303423488, (76093 : ℚ) / 9007199254740992⟩] }
def step17 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step17 with
  input := state17
  output := state18 }
theorem step17_valid : step17.Valid := by
  refine ⟨KAMCoreIIC0.Family.step17_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step17_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step17_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step17_accepted : step17.Accepted :=
  ⟨KAMCoreIIC0.Family.step17_accepted.1,step17_valid,KAMCoreIIC0.Family.step17_accepted.2.2⟩
theorem transfer17_valid : DoubletonTangentSemantic.CenterBounds step17
    KAMCoreIIPrecise.transfer17 := KAMCoreIIPrecise.transfer17_valid

def tangent17_0 : DoubletonTangent 2 where
  step := step17
  inputBox := ![⟨(805954261036367771 : ℚ) / 1152921504606846976, (805960428783742571 : ℚ) / 1152921504606846976⟩, ⟨(-227998189587132861 : ℚ) / 288230376151711744, (-911987656943151915 : ℚ) / 1152921504606846976⟩, ⟨(-1820357508129 : ℚ) / 1152921504606846976, (910178754065 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(100763721983974977 : ℚ) / 144115188075855872, (806116881789351953 : ℚ) / 1152921504606846976⟩, ⟨(-236391211433407411 : ℚ) / 288230376151711744, (-945559049838938673 : ℚ) / 1152921504606846976⟩, ⟨(-1851369757597 : ℚ) / 1152921504606846976, (925684878803 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer17
  offsetRadius := (435978622209 : ℚ) / 576460752303423488
  inputRadius := (393956570351868413 : ℚ) / 288230376151711744
theorem tangent17_0_valid : DoubletonTangentSemantic.ResidualValid tangent17_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent17_1 : DoubletonTangent 2 where
  step := step17
  inputBox := ![⟨(841565350537347079 : ℚ) / 1152921504606846976, (841571268619537713 : ℚ) / 1152921504606846976⟩, ⟨(84011800059659527 : ℚ) / 1152921504606846976, (84016696762713181 : ℚ) / 1152921504606846976⟩, ⟨(752599927832033905 : ℚ) / 1152921504606846976, (752603420123035369 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(216956420050607033 : ℚ) / 288230376151711744, (867832511515201385 : ℚ) / 1152921504606846976⟩, ⟨(147068352218813931 : ℚ) / 1152921504606846976, (147073927462522993 : ℚ) / 1152921504606846976⟩, ⟨(361742473794237971 : ℚ) / 576460752303423488, (361744255420880953 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer17
  offsetRadius := (435978622209 : ℚ) / 576460752303423488
  inputRadius := (1600653525216405821 : ℚ) / 1152921504606846976
theorem tangent17_1_valid : DoubletonTangentSemantic.ResidualValid tangent17_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state19 : Doubleton 2 := { KAMCoreIIC0.Family.state19 with
  parameters := parameters
  remainderBox := ![⟨(-10472483 : ℚ) / 576460752303423488, (20944965 : ℚ) / 1152921504606846976⟩, ⟨(-66229 : ℚ) / 4503599627370496, (8477313 : ℚ) / 576460752303423488⟩, ⟨(-165047 : ℚ) / 18014398509481984, (5281505 : ℚ) / 576460752303423488⟩] }
def step18 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step18 with
  input := state18
  output := state19 }
theorem step18_valid : step18.Valid := by
  refine ⟨KAMCoreIIC0.Family.step18_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step18_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step18_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step18_accepted : step18.Accepted :=
  ⟨KAMCoreIIC0.Family.step18_accepted.1,step18_valid,KAMCoreIIC0.Family.step18_accepted.2.2⟩
theorem transfer18_valid : DoubletonTangentSemantic.CenterBounds step18
    KAMCoreIIPrecise.transfer18 := KAMCoreIIPrecise.transfer18_valid

def tangent18_0 : DoubletonTangent 2 where
  step := step18
  inputBox := ![⟨(100763721983974977 : ℚ) / 144115188075855872, (806116881789351953 : ℚ) / 1152921504606846976⟩, ⟨(-236391211433407411 : ℚ) / 288230376151711744, (-945559049838938673 : ℚ) / 1152921504606846976⟩, ⟨(-1851369757597 : ℚ) / 1152921504606846976, (925684878803 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(202937931441574905 : ℚ) / 288230376151711744, (811759817970555133 : ℚ) / 1152921504606846976⟩, ⟨(-483830442244123619 : ℚ) / 576460752303423488, (-967654396486423379 : ℚ) / 1152921504606846976⟩, ⟨(-497536231297 : ℚ) / 288230376151711744, (248768115651 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer18
  offsetRadius := (441823908615 : ℚ) / 576460752303423488
  inputRadius := (1545651893266628365 : ℚ) / 1152921504606846976
theorem tangent18_0_valid : DoubletonTangentSemantic.ResidualValid tangent18_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent18_1 : DoubletonTangent 2 where
  step := step18
  inputBox := ![⟨(216956420050607033 : ℚ) / 288230376151711744, (867832511515201385 : ℚ) / 1152921504606846976⟩, ⟨(147068352218813931 : ℚ) / 1152921504606846976, (147073927462522993 : ℚ) / 1152921504606846976⟩, ⟨(361742473794237971 : ℚ) / 576460752303423488, (361744255420880953 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(55883903411170363 : ℚ) / 72057594037927936, (447075125881032217 : ℚ) / 576460752303423488⟩, ⟨(54177079169637975 : ℚ) / 288230376151711744, (216714574287847487 : ℚ) / 1152921504606846976⟩, ⟨(737198128224519823 : ℚ) / 1152921504606846976, (737201974169283111 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer18
  offsetRadius := (441823908615 : ℚ) / 576460752303423488
  inputRadius := (1603682052506412485 : ℚ) / 1152921504606846976
theorem tangent18_1_valid : DoubletonTangentSemantic.ResidualValid tangent18_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state20 : Doubleton 2 := { KAMCoreIIC0.Family.state20 with
  parameters := parameters
  remainderBox := ![⟨(-23697987 : ℚ) / 1152921504606846976, (23697985 : ℚ) / 1152921504606846976⟩, ⟨(-18872301 : ℚ) / 1152921504606846976, (18872303 : ℚ) / 1152921504606846976⟩, ⟨(-2846825 : ℚ) / 288230376151711744, (5693651 : ℚ) / 576460752303423488⟩] }
def step19 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step19 with
  input := state19
  output := state20 }
theorem step19_valid : step19.Valid := by
  refine ⟨KAMCoreIIC0.Family.step19_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step19_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step19_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step19_accepted : step19.Accepted :=
  ⟨KAMCoreIIC0.Family.step19_accepted.1,step19_valid,KAMCoreIIC0.Family.step19_accepted.2.2⟩
theorem transfer19_valid : DoubletonTangentSemantic.CenterBounds step19
    KAMCoreIIPrecise.transfer19 := KAMCoreIIPrecise.transfer19_valid

def tangent19_0 : DoubletonTangent 2 where
  step := step19
  inputBox := ![⟨(202937931441574905 : ℚ) / 288230376151711744, (811759817970555133 : ℚ) / 1152921504606846976⟩, ⟨(-483830442244123619 : ℚ) / 576460752303423488, (-967654396486423379 : ℚ) / 1152921504606846976⟩, ⟨(-497536231297 : ℚ) / 288230376151711744, (248768115651 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(825075350457914171 : ℚ) / 1152921504606846976, (51567778716425287 : ℚ) / 72057594037927936⟩, ⟨(-7658011683086427 : ℚ) / 9007199254740992, (-122527289126459995 : ℚ) / 144115188075855872⟩, ⟨(-266241875467 : ℚ) / 144115188075855872, (2129935003765 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer19
  offsetRadius := (224452385029 : ℚ) / 288230376151711744
  inputRadius := (1523807977940358811 : ℚ) / 1152921504606846976
theorem tangent19_0_valid : DoubletonTangentSemantic.ResidualValid tangent19_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent19_1 : DoubletonTangent 2 where
  step := step19
  inputBox := ![⟨(55883903411170363 : ℚ) / 72057594037927936, (447075125881032217 : ℚ) / 576460752303423488⟩, ⟨(54177079169637975 : ℚ) / 288230376151711744, (216714574287847487 : ℚ) / 1152921504606846976⟩, ⟨(737198128224519823 : ℚ) / 1152921504606846976, (737201974169283111 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(57540446149764765 : ℚ) / 72057594037927936, (460327968715480705 : ℚ) / 576460752303423488⟩, ⟨(291355576529400869 : ℚ) / 1152921504606846976, (72840631367439335 : ℚ) / 288230376151711744⟩, ⟨(93686242183899855 : ℚ) / 144115188075855872, (749494073214796429 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer19
  offsetRadius := (224452385029 : ℚ) / 288230376151711744
  inputRadius := (1612850046676800505 : ℚ) / 1152921504606846976
theorem tangent19_1_valid : DoubletonTangentSemantic.ResidualValid tangent19_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
