/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState71
import ABCFlow.Leg6Data.Q0TangentState70
import ABCFlow.Leg6Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(-1565167708169 : ℚ) / 18014398509481984, (-88703206332585 : ℚ) / 1152921504606846976⟩, ⟨(-125797898763157 : ℚ) / 1152921504606846976, (-114327208836927 : ℚ) / 1152921504606846976⟩, ⟨(30344792797781 : ℚ) / 576460752303423488, (37315091510495 : ℚ) / 576460752303423488⟩], ![⟨(-873249674122087 : ℚ) / 1152921504606846976, (-382968167744655 : ℚ) / 576460752303423488⟩, ⟨(-1325113912350989 : ℚ) / 1152921504606846976, (-1223682372652903 : ℚ) / 1152921504606846976⟩, ⟨(259679061389003 : ℚ) / 576460752303423488, (335288444940947 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg6Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
