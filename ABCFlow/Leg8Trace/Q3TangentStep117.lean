/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState118
import ABCFlow.Leg8Data.Q3TangentState117
import ABCFlow.Leg8Trace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(74336633046751 : ℚ) / 576460752303423488, (89227305253977 : ℚ) / 576460752303423488⟩, ⟨(-16572460001253 : ℚ) / 288230376151711744, (-22067740951401 : ℚ) / 1152921504606846976⟩, ⟨(-309493161994031 : ℚ) / 1152921504606846976, (-147505316215377 : ℚ) / 576460752303423488⟩], ![⟨(640747666573983 : ℚ) / 1152921504606846976, (767934465363135 : ℚ) / 1152921504606846976⟩, ⟨(-74273008587547 : ℚ) / 576460752303423488, (4286777785691 : ℚ) / 144115188075855872⟩, ⟨(-1186976172866777 : ℚ) / 1152921504606846976, (-1098597924704683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg8Trace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
