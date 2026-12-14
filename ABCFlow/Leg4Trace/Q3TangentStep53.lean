/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState54
import ABCFlow.Leg4Data.Q3TangentState53
import ABCFlow.Leg4Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(119707359073979 : ℚ) / 576460752303423488, (139752443595459 : ℚ) / 576460752303423488⟩, ⟨(-113561220693709 : ℚ) / 576460752303423488, (-1490958978215 : ℚ) / 9007199254740992⟩, ⟨(45163121626989 : ℚ) / 288230376151711744, (26611237762429 : ℚ) / 144115188075855872⟩], ![⟨(640559542059095 : ℚ) / 576460752303423488, (188236726720899 : ℚ) / 144115188075855872⟩, ⟨(-830250670474777 : ℚ) / 576460752303423488, (-367344457744671 : ℚ) / 288230376151711744⟩, ⟨(356171470221121 : ℚ) / 576460752303423488, (931195062258729 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg4Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
