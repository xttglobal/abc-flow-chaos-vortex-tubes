/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState108
import ABCFlow.Leg6Data.Q0TangentState107
import ABCFlow.Leg6Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-169502086886261 : ℚ) / 1152921504606846976, (-144447359597099 : ℚ) / 1152921504606846976⟩, ⟨(50428977694617 : ℚ) / 1152921504606846976, (72528362975387 : ℚ) / 1152921504606846976⟩, ⟨(-157751027767677 : ℚ) / 1152921504606846976, (-142152041170823 : ℚ) / 1152921504606846976⟩], ![⟨(148978905098765 : ℚ) / 288230376151711744, (354101706322821 : ℚ) / 576460752303423488⟩, ⟨(-316515289548377 : ℚ) / 288230376151711744, (-601238639619177 : ℚ) / 576460752303423488⟩, ⟨(-279957618625825 : ℚ) / 1152921504606846976, (-37339903576349 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg6Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
