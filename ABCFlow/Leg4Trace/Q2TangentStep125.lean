/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState126
import ABCFlow.Leg4Data.Q2TangentState125
import ABCFlow.Leg4Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(49053697832207 : ℚ) / 144115188075855872, (465355717469517 : ℚ) / 1152921504606846976⟩, ⟨(252114003207163 : ℚ) / 1152921504606846976, (163953758092617 : ℚ) / 576460752303423488⟩, ⟨(-554260266229339 : ℚ) / 1152921504606846976, (-241046353471685 : ℚ) / 576460752303423488⟩], ![⟨(1600882403852733 : ℚ) / 1152921504606846976, (1928695958294459 : ℚ) / 1152921504606846976⟩, ⟨(556249723297939 : ℚ) / 576460752303423488, (180729378968267 : ℚ) / 144115188075855872⟩, ⟨(-1142156198255909 : ℚ) / 576460752303423488, (-970855821502505 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg4Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
