/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState21
import ABCFlow.Leg4Data.Q3TangentState20
import ABCFlow.Leg4Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2039181443623 : ℚ) / 1152921504606846976, (1156773651229 : ℚ) / 576460752303423488⟩, ⟨(-284730464921 : ℚ) / 1152921504606846976, (-269261569505 : ℚ) / 1152921504606846976⟩, ⟨(2162898580357 : ℚ) / 1152921504606846976, (593817871227 : ℚ) / 288230376151711744⟩], ![⟨(-37600437818857 : ℚ) / 576460752303423488, (-63745955739243 : ℚ) / 1152921504606846976⟩, ⟨(-16913792726467 : ℚ) / 36028797018963968, (-256732735274271 : ℚ) / 576460752303423488⟩, ⟨(-254192157988831 : ℚ) / 576460752303423488, (-3759009273813 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg4Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
