/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState53
import ABCFlow.Leg6Data.Q0TangentState52
import ABCFlow.Leg6Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(-3314129468733 : ℚ) / 288230376151711744, (-4186479213371 : ℚ) / 576460752303423488⟩, ⟨(-42470399573223 : ℚ) / 1152921504606846976, (-18846946111109 : ℚ) / 576460752303423488⟩, ⟨(29694387594885 : ℚ) / 1152921504606846976, (2117105532199 : ℚ) / 72057594037927936⟩], ![⟨(-19214934506333 : ℚ) / 1152921504606846976, (13331693894617 : ℚ) / 576460752303423488⟩, ⟨(-325279250860253 : ℚ) / 1152921504606846976, (-130752959421665 : ℚ) / 576460752303423488⟩, ⟨(516238765856031 : ℚ) / 1152921504606846976, (269853806162131 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg6Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
