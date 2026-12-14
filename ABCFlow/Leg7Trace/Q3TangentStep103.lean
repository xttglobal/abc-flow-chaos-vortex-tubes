/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState104
import ABCFlow.Leg7Data.Q3TangentState103
import ABCFlow.Leg7Trace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-204677246791805 : ℚ) / 1152921504606846976, (-169621699184327 : ℚ) / 1152921504606846976⟩, ⟨(-1017079604073185 : ℚ) / 1152921504606846976, (-901007488376917 : ℚ) / 1152921504606846976⟩, ⟨(-1091935802230683 : ℚ) / 1152921504606846976, (-486499813297171 : ℚ) / 576460752303423488⟩], ![⟨(-616025181703081 : ℚ) / 1152921504606846976, (-477821507324491 : ℚ) / 1152921504606846976⟩, ⟨(-3657441421045031 : ℚ) / 1152921504606846976, (-100709820822863 : ℚ) / 36028797018963968⟩, ⟨(-1900743256977509 : ℚ) / 576460752303423488, (-3362772104914799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg7Trace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
