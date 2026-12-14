/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState127
import ABCFlow.Leg3Data.Q3TangentState126
import ABCFlow.Leg3Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(239912200469947 : ℚ) / 576460752303423488, (540925115654939 : ℚ) / 1152921504606846976⟩, ⟨(361716329823755 : ℚ) / 1152921504606846976, (209882139777863 : ℚ) / 576460752303423488⟩, ⟨(-607972639424891 : ℚ) / 1152921504606846976, (-547880742188589 : ℚ) / 1152921504606846976⟩], ![⟨(2369198407134277 : ℚ) / 1152921504606846976, (1351419124862009 : ℚ) / 576460752303423488⟩, ⟨(942377806922899 : ℚ) / 576460752303423488, (2197522673429591 : ℚ) / 1152921504606846976⟩, ⟨(-3052271780567851 : ℚ) / 1152921504606846976, (-338908243599415 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg3Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
