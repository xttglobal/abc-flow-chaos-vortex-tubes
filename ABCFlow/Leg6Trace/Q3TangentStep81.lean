/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState82
import ABCFlow.Leg6Data.Q3TangentState81
import ABCFlow.Leg6Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(-22003502877763 : ℚ) / 1152921504606846976, (-9542075605243 : ℚ) / 576460752303423488⟩, ⟨(-15090758455683 : ℚ) / 288230376151711744, (-1847191564223 : ℚ) / 36028797018963968⟩, ⟨(-18736978805773 : ℚ) / 576460752303423488, (-31600365230019 : ℚ) / 1152921504606846976⟩], ![⟨(-67643574216975 : ℚ) / 576460752303423488, (-51953601601797 : ℚ) / 576460752303423488⟩, ⟨(-421679655036313 : ℚ) / 576460752303423488, (-832359137001421 : ℚ) / 1152921504606846976⟩, ⟨(-570696034964529 : ℚ) / 1152921504606846976, (-251136573962549 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg6Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
