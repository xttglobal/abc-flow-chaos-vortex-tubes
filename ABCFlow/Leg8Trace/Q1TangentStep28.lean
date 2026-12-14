/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState29
import ABCFlow.Leg8Data.Q1TangentState28
import ABCFlow.Leg8Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(3649616187923 : ℚ) / 576460752303423488, (4165603659941 : ℚ) / 576460752303423488⟩, ⟨(-1087702807665 : ℚ) / 576460752303423488, (-423171362557 : ℚ) / 288230376151711744⟩, ⟨(1540913245067 : ℚ) / 288230376151711744, (3422594934415 : ℚ) / 576460752303423488⟩], ![⟨(-3889183104887 : ℚ) / 1152921504606846976, (4249034653837 : ℚ) / 1152921504606846976⟩, ⟨(-735937107017617 : ℚ) / 1152921504606846976, (-714750308150407 : ℚ) / 1152921504606846976⟩, ⟨(-169562424070431 : ℚ) / 288230376151711744, (-5166432062569 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg8Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
