/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState61
import ABCFlow.Leg4Data.Q1TangentState60
import ABCFlow.Leg4Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(9287744847267 : ℚ) / 18014398509481984, (325373570279257 : ℚ) / 576460752303423488⟩, ⟨(-593083446594983 : ℚ) / 1152921504606846976, (-534966522471277 : ℚ) / 1152921504606846976⟩, ⟨(234276048024937 : ℚ) / 576460752303423488, (514376829999277 : ℚ) / 1152921504606846976⟩], ![⟨(1608305785694845 : ℚ) / 576460752303423488, (1767439119898671 : ℚ) / 576460752303423488⟩, ⟨(-3620257313742829 : ℚ) / 1152921504606846976, (-3296222930475025 : ℚ) / 1152921504606846976⟩, ⟨(1294223649363967 : ℚ) / 576460752303423488, (1447470169685369 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg4Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
