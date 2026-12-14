/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState117
import ABCFlow.Leg8Data.Q3TangentState116
import ABCFlow.Leg8Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(31603030841707 : ℚ) / 288230376151711744, (38164752311243 : ℚ) / 288230376151711744⟩, ⟨(-104477329050947 : ℚ) / 1152921504606846976, (-30973839614529 : ℚ) / 576460752303423488⟩, ⟨(-74789684155553 : ℚ) / 288230376151711744, (-292003351730817 : ℚ) / 1152921504606846976⟩], ![⟨(556063533484593 : ℚ) / 1152921504606846976, (166592929579281 : ℚ) / 288230376151711744⟩, ⟨(-148862407093915 : ℚ) / 576460752303423488, (-30844569808011 : ℚ) / 288230376151711744⟩, ⟨(-562813978970659 : ℚ) / 576460752303423488, (-266852250644067 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg8Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
