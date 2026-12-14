/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState22
import ABCFlow.Leg8Data.Q1TangentState21
import ABCFlow.Leg8Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(3014136746055 : ℚ) / 1152921504606846976, (3414616138343 : ℚ) / 1152921504606846976⟩, ⟨(-201012516443 : ℚ) / 576460752303423488, (-180198692787 : ℚ) / 576460752303423488⟩, ⟨(3099872355923 : ℚ) / 1152921504606846976, (3408280788187 : ℚ) / 1152921504606846976⟩], ![⟨(-31288102852513 : ℚ) / 576460752303423488, (-51949616597533 : ℚ) / 1152921504606846976⟩, ⟨(-570317279707011 : ℚ) / 1152921504606846976, (-542340603739691 : ℚ) / 1152921504606846976⟩, ⟨(-534108575095223 : ℚ) / 1152921504606846976, (-507203940813111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg8Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
