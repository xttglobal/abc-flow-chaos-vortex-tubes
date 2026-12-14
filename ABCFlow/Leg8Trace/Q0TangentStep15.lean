/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState16
import ABCFlow.Leg8Data.Q0TangentState15
import ABCFlow.Leg8Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1294150114795 : ℚ) / 1152921504606846976, (1530464852283 : ℚ) / 1152921504606846976⟩, ⟨(-349332159259 : ℚ) / 576460752303423488, (-567106379805 : ℚ) / 1152921504606846976⟩, ⟨(1853651621701 : ℚ) / 1152921504606846976, (998861491627 : ℚ) / 576460752303423488⟩], ![⟨(-146273633409963 : ℚ) / 1152921504606846976, (-63303904544935 : ℚ) / 576460752303423488⟩, ⟨(-404580009802237 : ℚ) / 1152921504606846976, (-377623163290495 : ℚ) / 1152921504606846976⟩, ⟨(-371913520978069 : ℚ) / 1152921504606846976, (-344191819476471 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg8Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
