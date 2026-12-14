/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState180
import ABCFlow.Leg6Data.Q0TangentState179
import ABCFlow.Leg6Trace.Q0Step179

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step179 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step179
  inputBox := box179
  outputBox := box180
  tubeBox := ![![⟨(-69225391980567 : ℚ) / 288230376151711744, (-222686920852559 : ℚ) / 1152921504606846976⟩, ⟨(-3132305723 : ℚ) / 288230376151711744, (34749052011627 : ℚ) / 576460752303423488⟩, ⟨(401912712881229 : ℚ) / 1152921504606846976, (438428971168533 : ℚ) / 1152921504606846976⟩], ![⟨(768263591619017 : ℚ) / 1152921504606846976, (241316891753153 : ℚ) / 288230376151711744⟩, ⟨(-6075287845715 : ℚ) / 72057594037927936, (138597162674261 : ℚ) / 1152921504606846976⟩, ⟨(-632874707030955 : ℚ) / 576460752303423488, (-1088257351224153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step179_accepted : step179.check = true := by
  apply step179.check_of_parts ABCFlow.Leg6Trace.Q0.step179_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
