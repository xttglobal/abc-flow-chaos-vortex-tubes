/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState70
import ABCFlow.Leg7Data.Q3TangentState69
import ABCFlow.Leg7Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(462517906568857 : ℚ) / 1152921504606846976, (263727627567439 : ℚ) / 576460752303423488⟩, ⟨(-254922885641141 : ℚ) / 576460752303423488, (-448520972482469 : ℚ) / 1152921504606846976⟩, ⟨(242923932982021 : ℚ) / 1152921504606846976, (314099309981793 : ℚ) / 1152921504606846976⟩], ![⟨(2308074976269295 : ℚ) / 1152921504606846976, (2692211496099453 : ℚ) / 1152921504606846976⟩, ⟨(-1492283867626955 : ℚ) / 576460752303423488, (-2603155352299617 : ℚ) / 1152921504606846976⟩, ⟨(1707485935279921 : ℚ) / 1152921504606846976, (2078834809423311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg7Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
