/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState124
import ABCFlow.Leg7Data.Q0TangentState123
import ABCFlow.Leg7Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(168388688662789 : ℚ) / 576460752303423488, (402743526537665 : ℚ) / 1152921504606846976⟩, ⟨(85605187759277 : ℚ) / 576460752303423488, (121768497439619 : ℚ) / 576460752303423488⟩, ⟨(-249477002353339 : ℚ) / 576460752303423488, (-217417686636777 : ℚ) / 576460752303423488⟩], ![⟨(1435904983550675 : ℚ) / 1152921504606846976, (1739508856877923 : ℚ) / 1152921504606846976⟩, ⟨(832671747704545 : ℚ) / 1152921504606846976, (1156794775751583 : ℚ) / 1152921504606846976⟩, ⟨(-263925466218459 : ℚ) / 144115188075855872, (-1793101062315621 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg7Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
