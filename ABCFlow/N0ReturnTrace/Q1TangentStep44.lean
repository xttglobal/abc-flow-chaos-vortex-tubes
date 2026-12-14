/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState45
import ABCFlow.N0ReturnData.Q1TangentState44
import ABCFlow.N0ReturnTrace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(8803195376161 : ℚ) / 144115188075855872, (41223997655941 : ℚ) / 576460752303423488⟩, ⟨(-54906873487565 : ℚ) / 1152921504606846976, (-22781560400881 : ℚ) / 576460752303423488⟩, ⟨(48606328002427 : ℚ) / 1152921504606846976, (7160712335791 : ℚ) / 144115188075855872⟩], ![⟨(357660377064039 : ℚ) / 1152921504606846976, (424352608739229 : ℚ) / 1152921504606846976⟩, ⟨(-888277344099529 : ℚ) / 1152921504606846976, (-858037168246191 : ℚ) / 1152921504606846976⟩, ⟨(-309171981669631 : ℚ) / 1152921504606846976, (-231086939860705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.N0ReturnTrace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
