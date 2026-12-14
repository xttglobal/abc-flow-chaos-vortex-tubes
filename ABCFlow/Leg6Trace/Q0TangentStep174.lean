/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState175
import ABCFlow.Leg6Data.Q0TangentState174
import ABCFlow.Leg6Trace.Q0Step174

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step174 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step174
  inputBox := box174
  outputBox := box175
  tubeBox := ![![⟨(-121153322491837 : ℚ) / 1152921504606846976, (-11551857316081 : ℚ) / 144115188075855872⟩, ⟨(132428352545941 : ℚ) / 576460752303423488, (165234203108777 : ℚ) / 576460752303423488⟩, ⟨(208428328660951 : ℚ) / 576460752303423488, (230843102679277 : ℚ) / 576460752303423488⟩], ![⟨(434488633601823 : ℚ) / 1152921504606846976, (522187530237433 : ℚ) / 1152921504606846976⟩, ⟨(-849267586040771 : ℚ) / 1152921504606846976, (-323466590761581 : ℚ) / 576460752303423488⟩, ⟨(-576182681821705 : ℚ) / 576460752303423488, (-1030332454424343 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step174_accepted : step174.check = true := by
  apply step174.check_of_parts ABCFlow.Leg6Trace.Q0.step174_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
