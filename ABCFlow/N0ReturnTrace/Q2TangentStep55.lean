/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState56
import ABCFlow.N0ReturnData.Q2TangentState55
import ABCFlow.N0ReturnTrace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(193562697631175 : ℚ) / 576460752303423488, (110942181953089 : ℚ) / 288230376151711744⟩, ⟨(-23551336774813 : ℚ) / 72057594037927936, (-322774010345003 : ℚ) / 1152921504606846976⟩, ⟨(293746025195135 : ℚ) / 1152921504606846976, (338975849460365 : ℚ) / 1152921504606846976⟩], ![⟨(528524151491019 : ℚ) / 288230376151711744, (2435348476859131 : ℚ) / 1152921504606846976⟩, ⟨(-2512093574272629 : ℚ) / 1152921504606846976, (-2212471592842645 : ℚ) / 1152921504606846976⟩, ⟨(730732413054071 : ℚ) / 576460752303423488, (1763837733307881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.N0ReturnTrace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
