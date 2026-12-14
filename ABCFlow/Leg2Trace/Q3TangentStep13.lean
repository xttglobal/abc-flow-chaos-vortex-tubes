/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState14
import ABCFlow.Leg2Data.Q3TangentState13
import ABCFlow.Leg2Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(740071761761 : ℚ) / 1152921504606846976, (934508879215 : ℚ) / 1152921504606846976⟩, ⟨(-852093548671 : ℚ) / 1152921504606846976, (-707308551553 : ℚ) / 1152921504606846976⟩, ⟨(1432890080479 : ℚ) / 1152921504606846976, (759795777593 : ℚ) / 576460752303423488⟩], ![⟨(-46886544273247 : ℚ) / 288230376151711744, (-164056289634959 : ℚ) / 1152921504606846976⟩, ⟨(-351060972721551 : ℚ) / 1152921504606846976, (-324184882537533 : ℚ) / 1152921504606846976⟩, ⟨(-9875455433955 : ℚ) / 36028797018963968, (-143897800716735 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg2Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
