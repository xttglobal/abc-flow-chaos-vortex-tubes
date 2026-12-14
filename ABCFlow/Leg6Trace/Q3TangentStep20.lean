/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState21
import ABCFlow.Leg6Data.Q3TangentState20
import ABCFlow.Leg6Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(-8646758126107 : ℚ) / 576460752303423488, (-4137688800457 : ℚ) / 288230376151711744⟩, ⟨(-6704486110955 : ℚ) / 288230376151711744, (-12558726627697 : ℚ) / 576460752303423488⟩, ⟨(-5182833239183 : ℚ) / 1152921504606846976, (-3786303973549 : ℚ) / 1152921504606846976⟩], ![⟨(-207475615439323 : ℚ) / 1152921504606846976, (-93284462715489 : ℚ) / 576460752303423488⟩, ⟨(414798883085597 : ℚ) / 1152921504606846976, (475157484229135 : ℚ) / 1152921504606846976⟩, ⟨(69582382123685 : ℚ) / 144115188075855872, (631765526713005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg6Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
