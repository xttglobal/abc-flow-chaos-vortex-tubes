/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState62
import ABCFlow.Leg8Data.Q3TangentState61
import ABCFlow.Leg8Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(721446033727641 : ℚ) / 1152921504606846976, (756562198516079 : ℚ) / 1152921504606846976⟩, ⟨(-351482760373205 : ℚ) / 576460752303423488, (-661690281512911 : ℚ) / 1152921504606846976⟩, ⟨(554014956830791 : ℚ) / 1152921504606846976, (579882559484259 : ℚ) / 1152921504606846976⟩], ![⟨(3731838541414575 : ℚ) / 1152921504606846976, (3918810483675339 : ℚ) / 1152921504606846976⟩, ⟨(-4066572768062547 : ℚ) / 1152921504606846976, (-3851690184985385 : ℚ) / 1152921504606846976⟩, ⟨(756028963083739 : ℚ) / 288230376151711744, (100486823076429 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg8Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
