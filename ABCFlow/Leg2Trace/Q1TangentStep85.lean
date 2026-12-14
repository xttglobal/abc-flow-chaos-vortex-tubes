/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState86
import ABCFlow.Leg2Data.Q1TangentState85
import ABCFlow.Leg2Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(44892770438765 : ℚ) / 1152921504606846976, (31685572029201 : ℚ) / 576460752303423488⟩, ⟨(-199677394027139 : ℚ) / 576460752303423488, (-351822495343573 : ℚ) / 1152921504606846976⟩, ⟨(-447811406398927 : ℚ) / 1152921504606846976, (-199370654123487 : ℚ) / 576460752303423488⟩], ![⟨(94001699593653 : ℚ) / 1152921504606846976, (168957260539985 : ℚ) / 1152921504606846976⟩, ⟨(-1631022571647031 : ℚ) / 1152921504606846976, (-1451287310613285 : ℚ) / 1152921504606846976⟩, ⟨(-1571860026792067 : ℚ) / 1152921504606846976, (-683687885671065 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg2Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
