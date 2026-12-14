/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState47
import ABCFlow.Leg6Data.Q0TangentState46
import ABCFlow.Leg6Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(1866504762277 : ℚ) / 288230376151711744, (9453698324667 : ℚ) / 1152921504606846976⟩, ⟨(-24689012781567 : ℚ) / 1152921504606846976, (-23708030016485 : ℚ) / 1152921504606846976⟩, ⟨(13997190632283 : ℚ) / 1152921504606846976, (1989499940759 : ℚ) / 144115188075855872⟩], ![⟨(2480325594531 : ℚ) / 18014398509481984, (169912673853385 : ℚ) / 1152921504606846976⟩, ⟨(-13354875703459 : ℚ) / 1152921504606846976, (16748553089687 : ℚ) / 576460752303423488⟩, ⟨(247723216645677 : ℚ) / 576460752303423488, (514064351120755 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg6Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
