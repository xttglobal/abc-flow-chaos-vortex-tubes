/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState31
import ABCFlow.Leg8Data.Q3TangentState30
import ABCFlow.Leg8Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(37168853675 : ℚ) / 4503599627370496, (2725523118385 : ℚ) / 288230376151711744⟩, ⟨(-1749716066785 : ℚ) / 576460752303423488, (-691373511459 : ℚ) / 288230376151711744⟩, ⟨(7613603902975 : ℚ) / 1152921504606846976, (8502546955305 : ℚ) / 1152921504606846976⟩], ![⟨(6402829305877 : ℚ) / 576460752303423488, (5516745712629 : ℚ) / 288230376151711744⟩, ⟨(-383926590452995 : ℚ) / 576460752303423488, (-375351695319715 : ℚ) / 576460752303423488⟩, ⟨(-696425158281409 : ℚ) / 1152921504606846976, (-342766693204441 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg8Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
