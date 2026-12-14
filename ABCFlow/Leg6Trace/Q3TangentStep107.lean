/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState108
import ABCFlow.Leg6Data.Q3TangentState107
import ABCFlow.Leg6Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-42217184811975 : ℚ) / 288230376151711744, (-71953977075439 : ℚ) / 576460752303423488⟩, ⟨(49794947232277 : ℚ) / 1152921504606846976, (71811543158409 : ℚ) / 1152921504606846976⟩, ⟨(-39363742948839 : ℚ) / 288230376151711744, (-141936897621667 : ℚ) / 1152921504606846976⟩], ![⟨(298480880438439 : ℚ) / 576460752303423488, (354719693202031 : ℚ) / 576460752303423488⟩, ⟨(-1269988063238547 : ℚ) / 1152921504606846976, (-603209730737165 : ℚ) / 576460752303423488⟩, ⟨(-35395540221821 : ℚ) / 144115188075855872, (-76177109302485 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg6Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
