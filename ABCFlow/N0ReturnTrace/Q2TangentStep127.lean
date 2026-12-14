/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState128
import ABCFlow.N0ReturnData.Q2TangentState127
import ABCFlow.N0ReturnTrace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(598681578397041 : ℚ) / 1152921504606846976, (614004415636965 : ℚ) / 1152921504606846976⟩, ⟨(463483376545135 : ℚ) / 1152921504606846976, (476788699646729 : ℚ) / 1152921504606846976⟩, ⟨(-344466703919557 : ℚ) / 576460752303423488, (-672677651395731 : ℚ) / 1152921504606846976⟩], ![⟨(1310820036535791 : ℚ) / 576460752303423488, (339949498966707 : ℚ) / 144115188075855872⟩, ⟨(1064982444352129 : ℚ) / 576460752303423488, (1106757281658527 : ℚ) / 576460752303423488⟩, ⟨(-3066748857959299 : ℚ) / 1152921504606846976, (-2961256827713115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.N0ReturnTrace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
