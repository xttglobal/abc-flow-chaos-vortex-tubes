/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState5
import ABCFlow.Leg6Data.Q0TangentState4
import ABCFlow.Leg6Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-12936596583367 : ℚ) / 1152921504606846976, (-1583223896209 : ℚ) / 144115188075855872⟩, ⟨(-6681375344809 : ℚ) / 1152921504606846976, (-5376648664021 : ℚ) / 1152921504606846976⟩, ⟨(519631300611 : ℚ) / 576460752303423488, (625988331123 : ℚ) / 576460752303423488⟩], ![⟨(-12714894912749 : ℚ) / 1152921504606846976, (-8619983573783 : ℚ) / 1152921504606846976⟩, ⟨(26624072789971 : ℚ) / 288230376151711744, (13605696768695 : ℚ) / 144115188075855872⟩, ⟨(13182211204207 : ℚ) / 288230376151711744, (66695220471265 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg6Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
