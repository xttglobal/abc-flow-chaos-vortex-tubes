/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState110
import ABCFlow.Leg7Data.Q1TangentState109
import ABCFlow.Leg7Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-13576536964459 : ℚ) / 576460752303423488, (-537646468423 : ℚ) / 1152921504606846976⟩, ⟨(-121090547744995 : ℚ) / 288230376151711744, (-412535601886645 : ℚ) / 1152921504606846976⟩, ⟨(-546230043669897 : ℚ) / 1152921504606846976, (-474591143978167 : ℚ) / 1152921504606846976⟩], ![⟨(31922295596757 : ℚ) / 1152921504606846976, (4031703174291 : ℚ) / 36028797018963968⟩, ⟨(-1737740277602371 : ℚ) / 1152921504606846976, (-1467299486285853 : ℚ) / 1152921504606846976⟩, ⟨(-1898363358313977 : ℚ) / 1152921504606846976, (-1642050321416409 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg7Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
