/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState127
import ABCFlow.Leg7Data.Q1TangentState126
import ABCFlow.Leg7Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(528298968996973 : ℚ) / 1152921504606846976, (78138083686271 : ℚ) / 144115188075855872⟩, ⟨(377802751630447 : ℚ) / 1152921504606846976, (472469694678181 : ℚ) / 1152921504606846976⟩, ⟨(-711868387873145 : ℚ) / 1152921504606846976, (-307847225975345 : ℚ) / 576460752303423488⟩], ![⟨(2250313844891585 : ℚ) / 1152921504606846976, (2703479162077449 : ℚ) / 1152921504606846976⟩, ⟨(1712056290681221 : ℚ) / 1152921504606846976, (1074520221555373 : ℚ) / 576460752303423488⟩, ⟨(-3079503659199659 : ℚ) / 1152921504606846976, (-1305107987516943 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg7Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
