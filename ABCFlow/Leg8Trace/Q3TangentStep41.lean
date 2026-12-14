/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState42
import ABCFlow.Leg8Data.Q3TangentState41
import ABCFlow.Leg8Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(46729210912595 : ℚ) / 1152921504606846976, (54533291852143 : ℚ) / 1152921504606846976⟩, ⟨(-16510728459511 : ℚ) / 576460752303423488, (-13653951654933 : ℚ) / 576460752303423488⟩, ⟨(31912556872093 : ℚ) / 1152921504606846976, (18643321290677 : ℚ) / 576460752303423488⟩], ![⟨(107014744531273 : ℚ) / 576460752303423488, (254936611784121 : ℚ) / 1152921504606846976⟩, ⟨(-832351986239529 : ℚ) / 1152921504606846976, (-411035996578397 : ℚ) / 576460752303423488⟩, ⟨(-499346345305241 : ℚ) / 1152921504606846976, (-446825766659207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg8Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
