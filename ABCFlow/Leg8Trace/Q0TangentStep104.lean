/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState105
import ABCFlow.Leg8Data.Q0TangentState104
import ABCFlow.Leg8Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-66132274807251 : ℚ) / 576460752303423488, (-49769986536069 : ℚ) / 576460752303423488⟩, ⟨(-47527285206885 : ℚ) / 72057594037927936, (-658785963053649 : ℚ) / 1152921504606846976⟩, ⟨(-25825510928537 : ℚ) / 36028797018963968, (-721019795790457 : ℚ) / 1152921504606846976⟩], ![⟨(-166964249085575 : ℚ) / 576460752303423488, (-215996686550963 : ℚ) / 1152921504606846976⟩, ⟨(-2584411578508797 : ℚ) / 1152921504606846976, (-1114485853073481 : ℚ) / 576460752303423488⟩, ⟨(-2715173618000455 : ℚ) / 1152921504606846976, (-2354389992535511 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg8Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
