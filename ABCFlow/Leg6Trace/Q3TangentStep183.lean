/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState184
import ABCFlow.Leg6Data.Q3TangentState183
import ABCFlow.Leg6Trace.Q3Step183

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step183 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step183
  inputBox := box183
  outputBox := box184
  tubeBox := ![![⟨(-63157006009055 : ℚ) / 144115188075855872, (-407331189725705 : ℚ) / 1152921504606846976⟩, ⟨(-281713033766609 : ℚ) / 1152921504606846976, (-90094742159611 : ℚ) / 576460752303423488⟩, ⟨(527848242877359 : ℚ) / 1152921504606846976, (622668537033205 : ℚ) / 1152921504606846976⟩], ![⟨(329284523583723 : ℚ) / 288230376151711744, (842592575613275 : ℚ) / 576460752303423488⟩, ⟨(168242702079039 : ℚ) / 288230376151711744, (1040460906929461 : ℚ) / 1152921504606846976⟩, ⟨(-977603260053747 : ℚ) / 576460752303423488, (-1563604273384649 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step183_accepted : step183.check = true := by
  apply step183.check_of_parts ABCFlow.Leg6Trace.Q3.step183_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
