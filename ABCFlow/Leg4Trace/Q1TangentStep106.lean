/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState107
import ABCFlow.Leg4Data.Q1TangentState106
import ABCFlow.Leg4Trace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-56454760689163 : ℚ) / 576460752303423488, (-83014366075255 : ℚ) / 1152921504606846976⟩, ⟨(-354359511390639 : ℚ) / 576460752303423488, (-153325117355671 : ℚ) / 288230376151711744⟩, ⟨(-384784051213801 : ℚ) / 576460752303423488, (-167821049290351 : ℚ) / 288230376151711744⟩], ![⟨(-294250754546395 : ℚ) / 1152921504606846976, (-183760377909917 : ℚ) / 1152921504606846976⟩, ⟨(-2463725392512429 : ℚ) / 1152921504606846976, (-2118197660108533 : ℚ) / 1152921504606846976⟩, ⟨(-2598816449622729 : ℚ) / 1152921504606846976, (-1124848846103385 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg4Trace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
