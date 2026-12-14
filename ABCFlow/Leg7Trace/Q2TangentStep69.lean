/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState70
import ABCFlow.Leg7Data.Q2TangentState69
import ABCFlow.Leg7Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(230745656122633 : ℚ) / 576460752303423488, (526327393084123 : ℚ) / 1152921504606846976⟩, ⟨(-508765442991235 : ℚ) / 1152921504606846976, (-223764957107187 : ℚ) / 576460752303423488⟩, ⟨(242018378719321 : ℚ) / 1152921504606846976, (2446140213667 : ℚ) / 9007199254740992⟩], ![⟨(2295217315298255 : ℚ) / 1152921504606846976, (2677738644469397 : ℚ) / 1152921504606846976⟩, ⟨(-2970165808651335 : ℚ) / 1152921504606846976, (-80945310188901 : ℚ) / 36028797018963968⟩, ⟨(849338732938537 : ℚ) / 576460752303423488, (2068451551946187 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg7Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
