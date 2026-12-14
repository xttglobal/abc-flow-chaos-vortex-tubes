/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState54
import ABCFlow.Leg6Data.Q2TangentState53
import ABCFlow.Leg6Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(-9476779679561 : ℚ) / 576460752303423488, (-13264323191199 : ℚ) / 1152921504606846976⟩, ⟨(-48209414098441 : ℚ) / 1152921504606846976, (-42472114858571 : ℚ) / 1152921504606846976⟩, ⟨(16939062976271 : ℚ) / 576460752303423488, (9687873447667 : ℚ) / 288230376151711744⟩], ![⟨(-73795975334607 : ℚ) / 1152921504606846976, (-19574977792565 : ℚ) / 1152921504606846976⟩, ⟨(-49660143463255 : ℚ) / 144115188075855872, (-325642938807423 : ℚ) / 1152921504606846976⟩, ⟨(539871933758727 : ℚ) / 1152921504606846976, (142871247194099 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg6Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
