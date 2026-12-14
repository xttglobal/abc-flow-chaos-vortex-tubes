/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState81
import ABCFlow.Leg8Data.Q3TangentState80
import ABCFlow.Leg8Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(33630924829653 : ℚ) / 288230376151711744, (9246538403603 : ℚ) / 72057594037927936⟩, ⟨(-66450109872623 : ℚ) / 288230376151711744, (-247287599623347 : ℚ) / 1152921504606846976⟩, ⟨(-140565687028709 : ℚ) / 576460752303423488, (-121987493822435 : ℚ) / 576460752303423488⟩], ![⟨(414290742356115 : ℚ) / 1152921504606846976, (484942293774271 : ℚ) / 1152921504606846976⟩, ⟨(-67345369971671 : ℚ) / 72057594037927936, (-516236273932419 : ℚ) / 576460752303423488⟩, ⟨(-375781668287115 : ℚ) / 576460752303423488, (-603980781029773 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg8Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
