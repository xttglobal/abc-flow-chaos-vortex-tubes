/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState82
import ABCFlow.Leg7Data.Q3TangentState81
import ABCFlow.Leg7Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(142018372134567 : ℚ) / 1152921504606846976, (78197800329039 : ℚ) / 576460752303423488⟩, ⟨(-282115051545247 : ℚ) / 1152921504606846976, (-262445089767213 : ℚ) / 1152921504606846976⟩, ⟨(-148604273351057 : ℚ) / 576460752303423488, (-257712863374891 : ℚ) / 1152921504606846976⟩], ![⟨(454652041980915 : ℚ) / 1152921504606846976, (533850728622099 : ℚ) / 1152921504606846976⟩, ⟨(-597692838611519 : ℚ) / 576460752303423488, (-142969283361865 : ℚ) / 144115188075855872⟩, ⟨(-833905319085407 : ℚ) / 1152921504606846976, (-669409095058141 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg7Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
