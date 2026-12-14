/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState16
import ABCFlow.Leg8Data.Q3TangentState15
import ABCFlow.Leg8Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1293860603855 : ℚ) / 1152921504606846976, (47814648851 : ℚ) / 36028797018963968⟩, ⟨(-349563389731 : ℚ) / 576460752303423488, (-283803422713 : ℚ) / 576460752303423488⟩, ⟨(926418436085 : ℚ) / 576460752303423488, (1996803565797 : ℚ) / 1152921504606846976⟩], ![⟨(-73095378607809 : ℚ) / 576460752303423488, (-988444168687 : ℚ) / 9007199254740992⟩, ⟨(-202344891850025 : ℚ) / 576460752303423488, (-377699978179375 : ℚ) / 1152921504606846976⟩, ⟨(-372110358810775 : ℚ) / 1152921504606846976, (-344376674348267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg8Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
