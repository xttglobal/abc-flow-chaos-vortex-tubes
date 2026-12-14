/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState42
import ABCFlow.Leg7Data.Q3TangentState41
import ABCFlow.Leg7Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(42343290735593 : ℚ) / 1152921504606846976, (49354457830701 : ℚ) / 1152921504606846976⟩, ⟨(-29086507572827 : ℚ) / 1152921504606846976, (-24056480393431 : ℚ) / 1152921504606846976⟩, ⟨(28693312607085 : ℚ) / 1152921504606846976, (33444101584163 : ℚ) / 1152921504606846976⟩], ![⟨(199320772298855 : ℚ) / 1152921504606846976, (29680810118267 : ℚ) / 144115188075855872⟩, ⟨(-897081587723203 : ℚ) / 1152921504606846976, (-889131714818153 : ℚ) / 1152921504606846976⟩, ⟨(-296755903431185 : ℚ) / 576460752303423488, (-543849351753403 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg7Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
