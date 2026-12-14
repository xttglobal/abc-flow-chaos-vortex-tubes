/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState98
import ABCFlow.N0ReturnData.Q0TangentState97
import ABCFlow.N0ReturnTrace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-128163881339401 : ℚ) / 576460752303423488, (-122314313201851 : ℚ) / 576460752303423488⟩, ⟨(-602814090743767 : ℚ) / 576460752303423488, (-589149774202201 : ℚ) / 576460752303423488⟩, ⟨(-313946579092151 : ℚ) / 288230376151711744, (-1232758380790981 : ℚ) / 1152921504606846976⟩], ![⟨(-53483993807181 : ℚ) / 72057594037927936, (-824970272645657 : ℚ) / 1152921504606846976⟩, ⟨(-2163446217821967 : ℚ) / 576460752303423488, (-4205395573065323 : ℚ) / 1152921504606846976⟩, ⟨(-1094517588733283 : ℚ) / 288230376151711744, (-4267923513124859 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.N0ReturnTrace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
