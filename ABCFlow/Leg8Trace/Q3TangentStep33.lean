/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState34
import ABCFlow.Leg8Data.Q3TangentState33
import ABCFlow.Leg8Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(3594767138493 : ℚ) / 288230376151711744, (16570412501615 : ℚ) / 1152921504606846976⟩, ⟨(-3394772554053 : ℚ) / 576460752303423488, (-5472660081369 : ℚ) / 1152921504606846976⟩, ⟨(10705175776587 : ℚ) / 1152921504606846976, (12089814419471 : ℚ) / 1152921504606846976⟩], ![⟨(42898195665143 : ℚ) / 1152921504606846976, (3470748058899 : ℚ) / 72057594037927936⟩, ⟨(-199268272294431 : ℚ) / 288230376151711744, (-393374930394755 : ℚ) / 576460752303423488⟩, ⟨(-695956718573453 : ℚ) / 1152921504606846976, (-344749069361871 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg8Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
