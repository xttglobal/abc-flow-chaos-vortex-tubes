/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock12
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state131 : Doubleton 2 := { KAMCoreIIC0.Family.state131 with
  parameters := parameters
  remainderBox := ![⟨(-1306821415 : ℚ) / 144115188075855872, (10454571167 : ℚ) / 1152921504606846976⟩, ⟨(-1331579225 : ℚ) / 288230376151711744, (5326316823 : ℚ) / 1152921504606846976⟩, ⟨(-99339417 : ℚ) / 288230376151711744, (198678837 : ℚ) / 576460752303423488⟩] }
def step130 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step130 with
  input := state130
  output := state131 }
theorem step130_valid : step130.Valid := by
  refine ⟨KAMCoreIIC0.Family.step130_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step130_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step130_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step130_accepted : step130.Accepted :=
  ⟨KAMCoreIIC0.Family.step130_accepted.1,step130_valid,KAMCoreIIC0.Family.step130_accepted.2.2⟩
theorem transfer130_valid : DoubletonTangentSemantic.CenterBounds step130
    KAMCoreIIPrecise.transfer130 := KAMCoreIIPrecise.transfer130_valid

def tangent130_0 : DoubletonTangent 2 where
  step := step130
  inputBox := ![⟨(11637975012988861917 : ℚ) / 1152921504606846976, (11674802737465405477 : ℚ) / 1152921504606846976⟩, ⟨(-865384173062523243 : ℚ) / 1152921504606846976, (-210706406723997779 : ℚ) / 288230376151711744⟩, ⟨(-800319609510083 : ℚ) / 1152921504606846976, (800319609510163 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(11841034312393988241 : ℚ) / 1152921504606846976, (11881028711859979751 : ℚ) / 1152921504606846976⟩, ⟨(-209526613242351793 : ℚ) / 288230376151711744, (-816203038092740727 : ℚ) / 1152921504606846976⟩, ⟨(-395668459896413 : ℚ) / 576460752303423488, (98917114974113 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer130
  offsetRadius := (5382416313411 : ℚ) / 1152921504606846976
  inputRadius := (12617972451659879987 : ℚ) / 1152921504606846976
theorem tangent130_0_valid : DoubletonTangentSemantic.ResidualValid tangent130_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent130_1 : DoubletonTangent 2 where
  step := step130
  inputBox := ![⟨(4185787794009170071 : ℚ) / 1152921504606846976, (2096584623289328895 : ℚ) / 576460752303423488⟩, ⟨(28843171159493551 : ℚ) / 144115188075855872, (29387683699950099 : ℚ) / 144115188075855872⟩, ⟨(75979916846700951 : ℚ) / 1152921504606846976, (76299602859196543 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2155606323743588769 : ℚ) / 576460752303423488, (4319214244636545973 : ℚ) / 1152921504606846976⟩, ⟨(225647261001948633 : ℚ) / 1152921504606846976, (57469730225397705 : ℚ) / 288230376151711744⟩, ⟨(18660057792782299 : ℚ) / 288230376151711744, (74957951947921361 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer130
  offsetRadius := (5382416313411 : ℚ) / 1152921504606846976
  inputRadius := (4524039809977674779 : ℚ) / 1152921504606846976
theorem tangent130_1_valid : DoubletonTangentSemantic.ResidualValid tangent130_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state132 : Doubleton 2 := { KAMCoreIIC0.Family.state132 with
  parameters := parameters
  remainderBox := ![⟨(-5602241131 : ℚ) / 576460752303423488, (11204482099 : ℚ) / 1152921504606846976⟩, ⟨(-5094780789 : ℚ) / 1152921504606846976, (5094780715 : ℚ) / 1152921504606846976⟩, ⟨(-407727835 : ℚ) / 1152921504606846976, (407727841 : ℚ) / 1152921504606846976⟩] }
def step131 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step131 with
  input := state131
  output := state132 }
theorem step131_valid : step131.Valid := by
  refine ⟨KAMCoreIIC0.Family.step131_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step131_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step131_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step131_accepted : step131.Accepted :=
  ⟨KAMCoreIIC0.Family.step131_accepted.1,step131_valid,KAMCoreIIC0.Family.step131_accepted.2.2⟩
theorem transfer131_valid : DoubletonTangentSemantic.CenterBounds step131
    KAMCoreIIPrecise.transfer131 := KAMCoreIIPrecise.transfer131_valid

def tangent131_0 : DoubletonTangent 2 where
  step := step131
  inputBox := ![⟨(11841034312393988241 : ℚ) / 1152921504606846976, (11881028711859979751 : ℚ) / 1152921504606846976⟩, ⟨(-209526613242351793 : ℚ) / 288230376151711744, (-816203038092740727 : ℚ) / 1152921504606846976⟩, ⟨(-395668459896413 : ℚ) / 576460752303423488, (98917114974113 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(1505602369168615661 : ℚ) / 144115188075855872, (1510977169094998065 : ℚ) / 144115188075855872⟩, ⟨(-24980792070174515 : ℚ) / 36028797018963968, (-194610719321627971 : ℚ) / 288230376151711744⟩, ⟨(-808582206474345 : ℚ) / 1152921504606846976, (101072775809299 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer131
  offsetRadius := (5519958848291 : ℚ) / 1152921504606846976
  inputRadius := (12893456369991015957 : ℚ) / 1152921504606846976
theorem tangent131_0_valid : DoubletonTangentSemantic.ResidualValid tangent131_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent131_1 : DoubletonTangent 2 where
  step := step131
  inputBox := ![⟨(2155606323743588769 : ℚ) / 576460752303423488, (4319214244636545973 : ℚ) / 1152921504606846976⟩, ⟨(225647261001948633 : ℚ) / 1152921504606846976, (57469730225397705 : ℚ) / 288230376151711744⟩, ⟨(18660057792782299 : ℚ) / 288230376151711744, (74957951947921361 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2216901059856978775 : ℚ) / 576460752303423488, (4442392748149214185 : ℚ) / 1152921504606846976⟩, ⟨(108568548088704375 : ℚ) / 576460752303423488, (110592630633156317 : ℚ) / 576460752303423488⟩, ⟨(75747418481770911 : ℚ) / 1152921504606846976, (76073842581024159 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer131
  offsetRadius := (5519958848291 : ℚ) / 1152921504606846976
  inputRadius := (1169853515074082819 : ℚ) / 288230376151711744
theorem tangent131_1_valid : DoubletonTangentSemantic.ResidualValid tangent131_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state133 : Doubleton 2 := { KAMCoreIIC0.Family.state133 with
  parameters := parameters
  remainderBox := ![⟨(-11896638339 : ℚ) / 1152921504606846976, (11896638165 : ℚ) / 1152921504606846976⟩, ⟨(-4852602653 : ℚ) / 1152921504606846976, (4852602583 : ℚ) / 1152921504606846976⟩, ⟨(-420397023 : ℚ) / 1152921504606846976, (105099257 : ℚ) / 288230376151711744⟩] }
def step132 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step132 with
  input := state132
  output := state133 }
theorem step132_valid : step132.Valid := by
  refine ⟨KAMCoreIIC0.Family.step132_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step132_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step132_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step132_accepted : step132.Accepted :=
  ⟨KAMCoreIIC0.Family.step132_accepted.1,step132_valid,KAMCoreIIC0.Family.step132_accepted.2.2⟩
theorem transfer132_valid : DoubletonTangentSemantic.CenterBounds step132
    KAMCoreIIPrecise.transfer132 := KAMCoreIIPrecise.transfer132_valid

def tangent132_0 : DoubletonTangent 2 where
  step := step132
  inputBox := ![⟨(1505602369168615661 : ℚ) / 144115188075855872, (1510977169094998065 : ℚ) / 144115188075855872⟩, ⟨(-24980792070174515 : ℚ) / 36028797018963968, (-194610719321627971 : ℚ) / 288230376151711744⟩, ⟨(-808582206474345 : ℚ) / 1152921504606846976, (101072775809299 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(6121992799175203547 : ℚ) / 576460752303423488, (6144876285147409809 : ℚ) / 576460752303423488⟩, ⟨(-759347014194066227 : ℚ) / 1152921504606846976, (-369704285418728153 : ℚ) / 576460752303423488⟩, ⟨(-415126282649649 : ℚ) / 576460752303423488, (830252565299325 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer132
  offsetRadius := (2828927804157 : ℚ) / 576460752303423488
  inputRadius := (1649219696622188949 : ℚ) / 144115188075855872
theorem tangent132_0_valid : DoubletonTangentSemantic.ResidualValid tangent132_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent132_1 : DoubletonTangent 2 where
  step := step132
  inputBox := ![⟨(2216901059856978775 : ℚ) / 576460752303423488, (4442392748149214185 : ℚ) / 1152921504606846976⟩, ⟨(108568548088704375 : ℚ) / 576460752303423488, (110592630633156317 : ℚ) / 576460752303423488⟩, ⟨(75747418481770911 : ℚ) / 1152921504606846976, (76073842581024159 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4550403527571078751 : ℚ) / 1152921504606846976, (4559537825104990637 : ℚ) / 1152921504606846976⟩, ⟨(207864570470451939 : ℚ) / 1152921504606846976, (211720879988127421 : ℚ) / 1152921504606846976⟩, ⟨(77225648676219185 : ℚ) / 1152921504606846976, (38781379169956947 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer132
  offsetRadius := (2828927804157 : ℚ) / 576460752303423488
  inputRadius := (2420578784678914037 : ℚ) / 576460752303423488
theorem tangent132_1_valid : DoubletonTangentSemantic.ResidualValid tangent132_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state134 : Doubleton 2 := { KAMCoreIIC0.Family.state134 with
  parameters := parameters
  remainderBox := ![⟨(-6257293991 : ℚ) / 576460752303423488, (12514587801 : ℚ) / 1152921504606846976⟩, ⟨(-4934021085 : ℚ) / 1152921504606846976, (2467010507 : ℚ) / 576460752303423488⟩, ⟨(-27200797 : ℚ) / 72057594037927936, (435212757 : ℚ) / 1152921504606846976⟩] }
def step133 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step133 with
  input := state133
  output := state134 }
theorem step133_valid : step133.Valid := by
  refine ⟨KAMCoreIIC0.Family.step133_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step133_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step133_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step133_accepted : step133.Accepted :=
  ⟨KAMCoreIIC0.Family.step133_accepted.1,step133_valid,KAMCoreIIC0.Family.step133_accepted.2.2⟩
theorem transfer133_valid : DoubletonTangentSemantic.CenterBounds step133
    KAMCoreIIPrecise.transfer133 := KAMCoreIIPrecise.transfer133_valid

def tangent133_0 : DoubletonTangent 2 where
  step := step133
  inputBox := ![⟨(6121992799175203547 : ℚ) / 576460752303423488, (6144876285147409809 : ℚ) / 576460752303423488⟩, ⟨(-759347014194066227 : ℚ) / 1152921504606846976, (-369704285418728153 : ℚ) / 576460752303423488⟩, ⟨(-415126282649649 : ℚ) / 576460752303423488, (830252565299325 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(12431780953738790665 : ℚ) / 1152921504606846976, (12480015794234103301 : ℚ) / 1152921504606846976⟩, ⟨(-385109852174113553 : ℚ) / 576460752303423488, (-187488812131817051 : ℚ) / 288230376151711744⟩, ⟨(-856085365372867 : ℚ) / 1152921504606846976, (13376333833951 : ℚ) / 18014398509481984⟩]
  transfer := KAMCoreIIPrecise.transfer133
  offsetRadius := (5808617223881 : ℚ) / 1152921504606846976
  inputRadius := (6754947804484745661 : ℚ) / 576460752303423488
theorem tangent133_0_valid : DoubletonTangentSemantic.ResidualValid tangent133_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent133_1 : DoubletonTangent 2 where
  step := step133
  inputBox := ![⟨(4550403527571078751 : ℚ) / 1152921504606846976, (4559537825104990637 : ℚ) / 1152921504606846976⟩, ⟨(207864570470451939 : ℚ) / 1152921504606846976, (211720879988127421 : ℚ) / 1152921504606846976⟩, ⟨(77225648676219185 : ℚ) / 1152921504606846976, (38781379169956947 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(291100164049274937 : ℚ) / 72057594037927936, (4667222381904723653 : ℚ) / 1152921504606846976⟩, ⟨(212179914386817435 : ℚ) / 1152921504606846976, (216101698744791249 : ℚ) / 1152921504606846976⟩, ⟨(39522352822446657 : ℚ) / 576460752303423488, (39697198662439905 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer133
  offsetRadius := (5808617223881 : ℚ) / 1152921504606846976
  inputRadius := (2502220218814695771 : ℚ) / 576460752303423488
theorem tangent133_1_valid : DoubletonTangentSemantic.ResidualValid tangent133_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state135 : Doubleton 2 := { KAMCoreIIC0.Family.state135 with
  parameters := parameters
  remainderBox := ![⟨(-1630512033 : ℚ) / 144115188075855872, (6522048037 : ℚ) / 576460752303423488⟩, ⟨(-5027225307 : ℚ) / 1152921504606846976, (2513612617 : ℚ) / 576460752303423488⟩, ⟨(-451858233 : ℚ) / 1152921504606846976, (225929119 : ℚ) / 576460752303423488⟩] }
def step134 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step134 with
  input := state134
  output := state135 }
theorem step134_valid : step134.Valid := by
  refine ⟨KAMCoreIIC0.Family.step134_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step134_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step134_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step134_accepted : step134.Accepted :=
  ⟨KAMCoreIIC0.Family.step134_accepted.1,step134_valid,KAMCoreIIC0.Family.step134_accepted.2.2⟩
theorem transfer134_valid : DoubletonTangentSemantic.CenterBounds step134
    KAMCoreIIPrecise.transfer134 := KAMCoreIIPrecise.transfer134_valid

def tangent134_0 : DoubletonTangent 2 where
  step := step134
  inputBox := ![⟨(12431780953738790665 : ℚ) / 1152921504606846976, (12480015794234103301 : ℚ) / 1152921504606846976⟩, ⟨(-385109852174113553 : ℚ) / 576460752303423488, (-187488812131817051 : ℚ) / 288230376151711744⟩, ⟨(-856085365372867 : ℚ) / 1152921504606846976, (13376333833951 : ℚ) / 18014398509481984⟩]
  outputBox := ![⟨(12600359303094850045 : ℚ) / 1152921504606846976, (12650705365467586075 : ℚ) / 1152921504606846976⟩, ⟨(-48945559840666005 : ℚ) / 72057594037927936, (-762490288286626611 : ℚ) / 1152921504606846976⟩, ⟨(-885433362119889 : ℚ) / 1152921504606846976, (885433362119827 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer134
  offsetRadius := (5959655735043 : ℚ) / 1152921504606846976
  inputRadius := (3457145641724295625 : ℚ) / 288230376151711744
theorem tangent134_0_valid : DoubletonTangentSemantic.ResidualValid tangent134_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent134_1 : DoubletonTangent 2 where
  step := step134
  inputBox := ![⟨(291100164049274937 : ℚ) / 72057594037927936, (4667222381904723653 : ℚ) / 1152921504606846976⟩, ⟨(212179914386817435 : ℚ) / 1152921504606846976, (216101698744791249 : ℚ) / 1152921504606846976⟩, ⟨(39522352822446657 : ℚ) / 576460752303423488, (39697198662439905 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4751838021130216193 : ℚ) / 1152921504606846976, (4761873953822152115 : ℚ) / 1152921504606846976⟩, ⟨(54184504004906957 : ℚ) / 288230376151711744, (27591853208822035 : ℚ) / 144115188075855872⟩, ⟨(81142794050196775 : ℚ) / 1152921504606846976, (10188338276600093 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer134
  offsetRadius := (5959655735043 : ℚ) / 1152921504606846976
  inputRadius := (5163770181660737953 : ℚ) / 1152921504606846976
theorem tangent134_1_valid : DoubletonTangentSemantic.ResidualValid tangent134_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state136 : Doubleton 2 := { KAMCoreIIC0.Family.state136 with
  parameters := parameters
  remainderBox := ![⟨(-3368672419 : ℚ) / 288230376151711744, (13474689481 : ℚ) / 1152921504606846976⟩, ⟨(-5134598035 : ℚ) / 1152921504606846976, (641824745 : ℚ) / 144115188075855872⟩, ⟨(-469715789 : ℚ) / 1152921504606846976, (469715793 : ℚ) / 1152921504606846976⟩] }
def step135 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step135 with
  input := state135
  output := state136 }
theorem step135_valid : step135.Valid := by
  refine ⟨KAMCoreIIC0.Family.step135_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step135_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step135_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step135_accepted : step135.Accepted :=
  ⟨KAMCoreIIC0.Family.step135_accepted.1,step135_valid,KAMCoreIIC0.Family.step135_accepted.2.2⟩
theorem transfer135_valid : DoubletonTangentSemantic.CenterBounds step135
    KAMCoreIIPrecise.transfer135 := KAMCoreIIPrecise.transfer135_valid

def tangent135_0 : DoubletonTangent 2 where
  step := step135
  inputBox := ![⟨(12600359303094850045 : ℚ) / 1152921504606846976, (12650705365467586075 : ℚ) / 1152921504606846976⟩, ⟨(-48945559840666005 : ℚ) / 72057594037927936, (-762490288286626611 : ℚ) / 1152921504606846976⟩, ⟨(-885433362119889 : ℚ) / 1152921504606846976, (885433362119827 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(398164592041621395 : ℚ) / 36028797018963968, (6396663390915125443 : ℚ) / 576460752303423488⟩, ⟨(-798509409888432723 : ℚ) / 1152921504606846976, (-12147474221582461 : ℚ) / 18014398509481984⟩, ⟨(-229296538861597 : ℚ) / 288230376151711744, (917186155446343 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer135
  offsetRadius := (3052008431549 : ℚ) / 576460752303423488
  inputRadius := (7067981418970286689 : ℚ) / 576460752303423488
theorem tangent135_0_valid : DoubletonTangentSemantic.ResidualValid tangent135_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent135_1 : DoubletonTangent 2 where
  step := step135
  inputBox := ![⟨(4751838021130216193 : ℚ) / 1152921504606846976, (4761873953822152115 : ℚ) / 1152921504606846976⟩, ⟨(54184504004906957 : ℚ) / 288230376151711744, (27591853208822035 : ℚ) / 144115188075855872⟩, ⟨(81142794050196775 : ℚ) / 1152921504606846976, (10188338276600093 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(4829553209529496893 : ℚ) / 1152921504606846976, (4839927941120713135 : ℚ) / 1152921504606846976⟩, ⟨(221590711667954249 : ℚ) / 1152921504606846976, (112837005703339289 : ℚ) / 576460752303423488⟩, ⟨(83420638755158525 : ℚ) / 1152921504606846976, (20949985418720725 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer135
  offsetRadius := (3052008431549 : ℚ) / 576460752303423488
  inputRadius := (5313230895406744691 : ℚ) / 1152921504606846976
theorem tangent135_1_valid : DoubletonTangentSemantic.ResidualValid tangent135_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state137 : Doubleton 2 := { KAMCoreIIC0.Family.state137 with
  parameters := parameters
  remainderBox := ![⟨(-6897943563 : ℚ) / 576460752303423488, (13795886927 : ℚ) / 1152921504606846976⟩, ⟨(-5257231357 : ℚ) / 1152921504606846976, (328576955 : ℚ) / 72057594037927936⟩, ⟨(-488073501 : ℚ) / 1152921504606846976, (244036753 : ℚ) / 576460752303423488⟩] }
def step136 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step136 with
  input := state136
  output := state137 }
theorem step136_valid : step136.Valid := by
  refine ⟨KAMCoreIIC0.Family.step136_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step136_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step136_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step136_accepted : step136.Accepted :=
  ⟨KAMCoreIIC0.Family.step136_accepted.1,step136_valid,KAMCoreIIC0.Family.step136_accepted.2.2⟩
theorem transfer136_valid : DoubletonTangentSemantic.CenterBounds step136
    KAMCoreIIPrecise.transfer136 := KAMCoreIIPrecise.transfer136_valid

def tangent136_0 : DoubletonTangent 2 where
  step := step136
  inputBox := ![⟨(398164592041621395 : ℚ) / 36028797018963968, (6396663390915125443 : ℚ) / 576460752303423488⟩, ⟨(-798509409888432723 : ℚ) / 1152921504606846976, (-12147474221582461 : ℚ) / 18014398509481984⟩, ⟨(-229296538861597 : ℚ) / 288230376151711744, (917186155446343 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(12846063475172901161 : ℚ) / 1152921504606846976, (6449699549177311263 : ℚ) / 576460752303423488⟩, ⟨(-816588681508431809 : ℚ) / 1152921504606846976, (-397511162524148307 : ℚ) / 576460752303423488⟩, ⟨(-237455976399465 : ℚ) / 288230376151711744, (949823905597911 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer136
  offsetRadius := (1558800371743 : ℚ) / 288230376151711744
  inputRadius := (14417526030843484543 : ℚ) / 1152921504606846976
theorem tangent136_0_valid : DoubletonTangentSemantic.ResidualValid tangent136_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent136_1 : DoubletonTangent 2 where
  step := step136
  inputBox := ![⟨(4829553209529496893 : ℚ) / 1152921504606846976, (4839927941120713135 : ℚ) / 1152921504606846976⟩, ⟨(221590711667954249 : ℚ) / 1152921504606846976, (112837005703339289 : ℚ) / 576460752303423488⟩, ⟨(83420638755158525 : ℚ) / 1152921504606846976, (20949985418720725 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(4887387063632599337 : ℚ) / 1152921504606846976, (4898015074899012135 : ℚ) / 1152921504606846976⟩, ⟨(226746037068643583 : ℚ) / 1152921504606846976, (230928176177504063 : ℚ) / 1152921504606846976⟩, ⟨(42870274037433421 : ℚ) / 576460752303423488, (43067888642907131 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer136
  offsetRadius := (1558800371743 : ℚ) / 288230376151711744
  inputRadius := (5446800818099288705 : ℚ) / 1152921504606846976
theorem tangent136_1_valid : DoubletonTangentSemantic.ResidualValid tangent136_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state138 : Doubleton 2 := { KAMCoreIIC0.Family.state138 with
  parameters := parameters
  remainderBox := ![⟨(-1749934785 : ℚ) / 144115188075855872, (6999739039 : ℚ) / 576460752303423488⟩, ⟨(-5399014851 : ℚ) / 1152921504606846976, (5399014773 : ℚ) / 1152921504606846976⟩, ⟨(-506187249 : ℚ) / 1152921504606846976, (506187253 : ℚ) / 1152921504606846976⟩] }
def step137 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step137 with
  input := state137
  output := state138 }
theorem step137_valid : step137.Valid := by
  refine ⟨KAMCoreIIC0.Family.step137_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step137_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step137_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step137_accepted : step137.Accepted :=
  ⟨KAMCoreIIC0.Family.step137_accepted.1,step137_valid,KAMCoreIIC0.Family.step137_accepted.2.2⟩
theorem transfer137_valid : DoubletonTangentSemantic.CenterBounds step137
    KAMCoreIIPrecise.transfer137 := KAMCoreIIPrecise.transfer137_valid

def tangent137_0 : DoubletonTangent 2 where
  step := step137
  inputBox := ![⟨(12846063475172901161 : ℚ) / 1152921504606846976, (6449699549177311263 : ℚ) / 576460752303423488⟩, ⟨(-816588681508431809 : ℚ) / 1152921504606846976, (-397511162524148307 : ℚ) / 576460752303423488⟩, ⟨(-237455976399465 : ℚ) / 288230376151711744, (949823905597911 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(12906995564538643035 : ℚ) / 1152921504606846976, (3240284459654133897 : ℚ) / 288230376151711744⟩, ⟨(-837414746753533597 : ℚ) / 1152921504606846976, (-815275085417555485 : ℚ) / 1152921504606846976⟩, ⟨(-981909321622811 : ℚ) / 1152921504606846976, (490954660811511 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer137
  offsetRadius := (3173445474299 : ℚ) / 576460752303423488
  inputRadius := (14659042367659417367 : ℚ) / 1152921504606846976
theorem tangent137_0_valid : DoubletonTangentSemantic.ResidualValid tangent137_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent137_1 : DoubletonTangent 2 where
  step := step137
  inputBox := ![⟨(4887387063632599337 : ℚ) / 1152921504606846976, (4898015074899012135 : ℚ) / 1152921504606846976⟩, ⟨(226746037068643583 : ℚ) / 1152921504606846976, (230928176177504063 : ℚ) / 1152921504606846976⟩, ⟨(42870274037433421 : ℚ) / 576460752303423488, (43067888642907131 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4922386036422510523 : ℚ) / 1152921504606846976, (4933175480370066203 : ℚ) / 1152921504606846976⟩, ⟨(232187477199064977 : ℚ) / 1152921504606846976, (118241949027196893 : ℚ) / 576460752303423488⟩, ⟨(10991824087796791 : ℚ) / 144115188075855872, (11043228103542423 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer137
  offsetRadius := (3173445474299 : ℚ) / 576460752303423488
  inputRadius := (5558721380159856365 : ℚ) / 1152921504606846976
theorem tangent137_1_valid : DoubletonTangentSemantic.ResidualValid tangent137_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state139 : Doubleton 2 := { KAMCoreIIC0.Family.state139 with
  parameters := parameters
  remainderBox := ![⟨(-7040021071 : ℚ) / 576460752303423488, (3520010485 : ℚ) / 288230376151711744⟩, ⟨(-5560645551 : ℚ) / 1152921504606846976, (5560645471 : ℚ) / 1152921504606846976⟩, ⟨(-523019499 : ℚ) / 1152921504606846976, (523019501 : ℚ) / 1152921504606846976⟩] }
def step138 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step138 with
  input := state138
  output := state139 }
theorem step138_valid : step138.Valid := by
  refine ⟨KAMCoreIIC0.Family.step138_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step138_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step138_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step138_accepted : step138.Accepted :=
  ⟨KAMCoreIIC0.Family.step138_accepted.1,step138_valid,KAMCoreIIC0.Family.step138_accepted.2.2⟩
theorem transfer138_valid : DoubletonTangentSemantic.CenterBounds step138
    KAMCoreIIPrecise.transfer138 := KAMCoreIIPrecise.transfer138_valid

def tangent138_0 : DoubletonTangent 2 where
  step := step138
  inputBox := ![⟨(12906995564538643035 : ℚ) / 1152921504606846976, (3240284459654133897 : ℚ) / 288230376151711744⟩, ⟨(-837414746753533597 : ℚ) / 1152921504606846976, (-815275085417555485 : ℚ) / 1152921504606846976⟩, ⟨(-981909321622811 : ℚ) / 1152921504606846976, (490954660811511 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(12917662282925773983 : ℚ) / 1152921504606846976, (6486060712169812371 : ℚ) / 576460752303423488⟩, ⟨(-860870891761075821 : ℚ) / 1152921504606846976, (-838077311948937917 : ℚ) / 1152921504606846976⟩, ⟨(-1011345324984541 : ℚ) / 1152921504606846976, (505672662492437 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer138
  offsetRadius := (6433436816275 : ℚ) / 1152921504606846976
  inputRadius := (14847689940444526609 : ℚ) / 1152921504606846976
theorem tangent138_0_valid : DoubletonTangentSemantic.ResidualValid tangent138_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent138_1 : DoubletonTangent 2 where
  step := step138
  inputBox := ![⟨(4922386036422510523 : ℚ) / 1152921504606846976, (4933175480370066203 : ℚ) / 1152921504606846976⟩, ⟨(232187477199064977 : ℚ) / 1152921504606846976, (118241949027196893 : ℚ) / 576460752303423488⟩, ⟨(10991824087796791 : ℚ) / 144115188075855872, (11043228103542423 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(4932218796633088553 : ℚ) / 1152921504606846976, (4943073550228758045 : ℚ) / 1152921504606846976⟩, ⟨(14868851259145739 : ℚ) / 72057594037927936, (15145521525152013 : ℚ) / 72057594037927936⟩, ⟨(44912700451781671 : ℚ) / 576460752303423488, (90251790649129779 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer138
  offsetRadius := (6433436816275 : ℚ) / 1152921504606846976
  inputRadius := (5643898971245521359 : ℚ) / 1152921504606846976
theorem tangent138_1_valid : DoubletonTangentSemantic.ResidualValid tangent138_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state140 : Doubleton 2 := { KAMCoreIIC0.Family.state140 with
  parameters := parameters
  remainderBox := ![⟨(-7023077849 : ℚ) / 576460752303423488, (7023077749 : ℚ) / 576460752303423488⟩, ⟨(-2870014413 : ℚ) / 576460752303423488, (5740028743 : ℚ) / 1152921504606846976⟩, ⟨(-67186851 : ℚ) / 144115188075855872, (268747405 : ℚ) / 576460752303423488⟩] }
def step139 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step139 with
  input := state139
  output := state140 }
theorem step139_valid : step139.Valid := by
  refine ⟨KAMCoreIIC0.Family.step139_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step139_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step139_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step139_accepted : step139.Accepted :=
  ⟨KAMCoreIIC0.Family.step139_accepted.1,step139_valid,KAMCoreIIC0.Family.step139_accepted.2.2⟩
theorem transfer139_valid : DoubletonTangentSemantic.CenterBounds step139
    KAMCoreIIPrecise.transfer139 := KAMCoreIIPrecise.transfer139_valid

def tangent139_0 : DoubletonTangent 2 where
  step := step139
  inputBox := ![⟨(12917662282925773983 : ℚ) / 1152921504606846976, (6486060712169812371 : ℚ) / 576460752303423488⟩, ⟨(-860870891761075821 : ℚ) / 1152921504606846976, (-838077311948937917 : ℚ) / 1152921504606846976⟩, ⟨(-1011345324984541 : ℚ) / 1152921504606846976, (505672662492437 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3218390490140521749 : ℚ) / 288230376151711744, (12927884824873414265 : ℚ) / 1152921504606846976⟩, ⟨(-886703404225836041 : ℚ) / 1152921504606846976, (-863183837947461031 : ℚ) / 1152921504606846976⟩, ⟨(-518084078569921 : ℚ) / 576460752303423488, (129521019642525 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer139
  offsetRadius := (3245077580165 : ℚ) / 576460752303423488
  inputRadius := (3743197758800763985 : ℚ) / 288230376151711744
theorem tangent139_0_valid : DoubletonTangentSemantic.ResidualValid tangent139_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent139_1 : DoubletonTangent 2 where
  step := step139
  inputBox := ![⟨(4932218796633088553 : ℚ) / 1152921504606846976, (4943073550228758045 : ℚ) / 1152921504606846976⟩, ⟨(14868851259145739 : ℚ) / 72057594037927936, (15145521525152013 : ℚ) / 72057594037927936⟩, ⟨(44912700451781671 : ℚ) / 576460752303423488, (90251790649129779 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1228839740692764527 : ℚ) / 288230376151711744, (2463094886764143061 : ℚ) / 576460752303423488⟩, ⟨(243898919064917615 : ℚ) / 1152921504606846976, (248470262345246939 : ℚ) / 1152921504606846976⟩, ⟨(91256924959947899 : ℚ) / 1152921504606846976, (91696723325096455 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer139
  offsetRadius := (3245077580165 : ℚ) / 576460752303423488
  inputRadius := (5698218843930412993 : ℚ) / 1152921504606846976
theorem tangent139_1_valid : DoubletonTangentSemantic.ResidualValid tangent139_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
