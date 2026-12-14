/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState70
import ABCFlow.Leg8Data.Q3TangentState69
import ABCFlow.Leg8Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(192711696978369 : ℚ) / 576460752303423488, (442509096623495 : ℚ) / 1152921504606846976⟩, ⟨(-428593178645899 : ℚ) / 1152921504606846976, (-187157035835717 : ℚ) / 576460752303423488⟩, ⟨(167893715640421 : ℚ) / 1152921504606846976, (232787301957309 : ℚ) / 1152921504606846976⟩], ![⟨(452689401250875 : ℚ) / 288230376151711744, (2135337974650267 : ℚ) / 1152921504606846976⟩, ⟨(-600439937064163 : ℚ) / 288230376151711744, (-2075526632123871 : ℚ) / 1152921504606846976⟩, ⟨(1253652883391225 : ℚ) / 1152921504606846976, (394683986264945 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg8Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
