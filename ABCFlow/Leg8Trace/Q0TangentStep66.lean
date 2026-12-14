/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState67
import ABCFlow.Leg8Data.Q0TangentState66
import ABCFlow.Leg8Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(546471671300435 : ℚ) / 1152921504606846976, (608688261934141 : ℚ) / 1152921504606846976⟩, ⟨(-292038529321605 : ℚ) / 576460752303423488, (-526205890040837 : ℚ) / 1152921504606846976⟩, ⟨(176201914271997 : ℚ) / 576460752303423488, (52357980002259 : ℚ) / 144115188075855872⟩], ![⟨(1345944468220901 : ℚ) / 576460752303423488, (1522333411037087 : ℚ) / 576460752303423488⟩, ⟨(-3301645592416947 : ℚ) / 1152921504606846976, (-1478377596282335 : ℚ) / 576460752303423488⟩, ⟨(1075305733476289 : ℚ) / 576460752303423488, (2480533907926457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg8Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
