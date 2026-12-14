/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState166
import ABCFlow.Leg6Data.Q0TangentState165
import ABCFlow.Leg6Trace.Q0Step165

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step165 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step165
  inputBox := box165
  outputBox := box166
  tubeBox := ![![⟨(68359959930939 : ℚ) / 576460752303423488, (185937067364233 : ℚ) / 1152921504606846976⟩, ⟨(956633074442343 : ℚ) / 1152921504606846976, (556161179586715 : ℚ) / 576460752303423488⟩, ⟨(1040293123916103 : ℚ) / 1152921504606846976, (300978647631737 : ℚ) / 288230376151711744⟩], ![⟨(-122606351822909 : ℚ) / 576460752303423488, (-3185779915193 : ℚ) / 36028797018963968⟩, ⟨(-2839654846904631 : ℚ) / 1152921504606846976, (-1207714461113475 : ℚ) / 576460752303423488⟩, ⟨(-2847528357493631 : ℚ) / 1152921504606846976, (-1206342118206615 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step165_accepted : step165.check = true := by
  apply step165.check_of_parts ABCFlow.Leg6Trace.Q0.step165_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
