/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState52
import ABCFlow.Leg6Data.Q0TangentState51
import ABCFlow.Leg6Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(-1047864171839 : ℚ) / 144115188075855872, (-1047294030307 : ℚ) / 288230376151711744⟩, ⟨(-37700701107373 : ℚ) / 1152921504606846976, (-8442850588685 : ℚ) / 288230376151711744⟩, ⟨(1632225940331 : ℚ) / 72057594037927936, (29702761984497 : ℚ) / 1152921504606846976⟩], ![⟨(13085869439053 : ℚ) / 576460752303423488, (64801080124155 : ℚ) / 1152921504606846976⟩, ⟨(-262024872158989 : ℚ) / 1152921504606846976, (-204548784601339 : ℚ) / 1152921504606846976⟩, ⟨(500363908365317 : ℚ) / 1152921504606846976, (64568732307889 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg6Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
