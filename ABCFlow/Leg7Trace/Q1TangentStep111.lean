/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState112
import ABCFlow.Leg7Data.Q1TangentState111
import ABCFlow.Leg7Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(8507299653805 : ℚ) / 576460752303423488, (19821556039543 : ℚ) / 576460752303423488⟩, ⟨(-184410075071583 : ℚ) / 576460752303423488, (-155477878974551 : ℚ) / 576460752303423488⟩, ⟨(-440081190497039 : ℚ) / 1152921504606846976, (-194066978050893 : ℚ) / 576460752303423488⟩], ![⟨(93295254129847 : ℚ) / 576460752303423488, (269071877599325 : ℚ) / 1152921504606846976⟩, ⟨(-1318051043015091 : ℚ) / 1152921504606846976, (-1095852654856973 : ℚ) / 1152921504606846976⟩, ⟨(-773107452671583 : ℚ) / 576460752303423488, (-680940908066201 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg7Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
