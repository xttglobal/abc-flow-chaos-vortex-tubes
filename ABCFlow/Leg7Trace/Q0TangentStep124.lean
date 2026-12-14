/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState125
import ABCFlow.Leg7Data.Q0TangentState124
import ABCFlow.Leg7Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(98125710695463 : ℚ) / 288230376151711744, (234212280345681 : ℚ) / 576460752303423488⟩, ⟨(234164365652399 : ℚ) / 1152921504606846976, (157056736415319 : ℚ) / 576460752303423488⟩, ⟨(-70150147076677 : ℚ) / 144115188075855872, (-30374620660405 : ℚ) / 72057594037927936⟩], ![⟨(1669579434384107 : ℚ) / 1152921504606846976, (1010165219933161 : ℚ) / 576460752303423488⟩, ⟨(1098015938517533 : ℚ) / 1152921504606846976, (91230170833135 : ℚ) / 72057594037927936⟩, ⟨(-2392990353336093 : ℚ) / 1152921504606846976, (-2023705748909707 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg7Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
