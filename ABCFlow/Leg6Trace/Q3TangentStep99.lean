/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState100
import ABCFlow.Leg6Data.Q3TangentState99
import ABCFlow.Leg6Trace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-50163909728869 : ℚ) / 1152921504606846976, (-21670572052623 : ℚ) / 576460752303423488⟩, ⟨(-39842517322341 : ℚ) / 1152921504606846976, (-33653392773355 : ℚ) / 1152921504606846976⟩, ⟨(-91959770770737 : ℚ) / 1152921504606846976, (-22216174354797 : ℚ) / 288230376151711744⟩], ![⟨(159788662108117 : ℚ) / 1152921504606846976, (190429822510141 : ℚ) / 1152921504606846976⟩, ⟨(-1084467747155423 : ℚ) / 1152921504606846976, (-270038173310659 : ℚ) / 288230376151711744⟩, ⟨(-214683386730405 : ℚ) / 288230376151711744, (-816354875191933 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg6Trace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
