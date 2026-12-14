/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState75
import ABCFlow.Leg6Data.Q0TangentState74
import ABCFlow.Leg6Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(-59285610431707 : ℚ) / 1152921504606846976, (-24957187767259 : ℚ) / 576460752303423488⟩, ⟨(-43512970792753 : ℚ) / 576460752303423488, (-78639714976755 : ℚ) / 1152921504606846976⟩, ⟨(12556101193917 : ℚ) / 1152921504606846976, (24231875199791 : ℚ) / 1152921504606846976⟩], ![⟨(-61803464074451 : ℚ) / 144115188075855872, (-203229908929929 : ℚ) / 576460752303423488⟩, ⟨(-248911461413719 : ℚ) / 288230376151711744, (-925401745769559 : ℚ) / 1152921504606846976⟩, ⟨(-1866278292845 : ℚ) / 1152921504606846976, (15672089654717 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg6Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
