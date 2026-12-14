/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState126
import ABCFlow.Leg3Data.Q1TangentState125
import ABCFlow.Leg3Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(52108210624465 : ℚ) / 144115188075855872, (489458332898897 : ℚ) / 1152921504606846976⟩, ⟨(149530539481613 : ℚ) / 576460752303423488, (370361333946949 : ℚ) / 1152921504606846976⟩, ⟨(-558541870521353 : ℚ) / 1152921504606846976, (-243468191690207 : ℚ) / 576460752303423488⟩], ![⟨(2044668768093983 : ℚ) / 1152921504606846976, (2429615133686211 : ℚ) / 1152921504606846976⟩, ⟨(195669695288765 : ℚ) / 144115188075855872, (1938406186170471 : ℚ) / 1152921504606846976⟩, ⟨(-1389073771497427 : ℚ) / 576460752303423488, (-2381975944892431 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg3Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
