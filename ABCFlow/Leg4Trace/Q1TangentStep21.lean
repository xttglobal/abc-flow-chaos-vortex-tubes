/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState22
import ABCFlow.Leg4Data.Q1TangentState21
import ABCFlow.Leg4Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(578460676523 : ℚ) / 288230376151711744, (2622007387163 : ℚ) / 1152921504606846976⟩, ⟨(-313722408759 : ℚ) / 1152921504606846976, (-70190035239 : ℚ) / 288230376151711744⟩, ⟨(1187828987425 : ℚ) / 576460752303423488, (1306304425623 : ℚ) / 576460752303423488⟩], ![⟨(-64902577853831 : ℚ) / 1152921504606846976, (-54556536355919 : ℚ) / 1152921504606846976⟩, ⟨(-284124720295283 : ℚ) / 576460752303423488, (-540587898132189 : ℚ) / 1152921504606846976⟩, ⟨(-534400690775457 : ℚ) / 1152921504606846976, (-507510325773239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg4Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
