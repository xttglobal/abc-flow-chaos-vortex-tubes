/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState164
import ABCFlow.Leg6Data.Q3TangentState163
import ABCFlow.Leg6Trace.Q3Step163

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step163 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step163
  inputBox := box163
  outputBox := box164
  tubeBox := ![![⟨(224393760067061 : ℚ) / 1152921504606846976, (34346332363467 : ℚ) / 144115188075855872⟩, ⟨(308749482788167 : ℚ) / 288230376151711744, (703889366652193 : ℚ) / 576460752303423488⟩, ⟨(667044636184785 : ℚ) / 576460752303423488, (1511016937305941 : ℚ) / 1152921504606846976⟩], ![⟨(-488496340878655 : ℚ) / 1152921504606846976, (-167571871645393 : ℚ) / 576460752303423488⟩, ⟨(-1795949524392203 : ℚ) / 576460752303423488, (-3115045178949127 : ℚ) / 1152921504606846976⟩, ⟨(-3608787331136811 : ℚ) / 1152921504606846976, (-1563521631904145 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step163_accepted : step163.check = true := by
  apply step163.check_of_parts ABCFlow.Leg6Trace.Q3.step163_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
