/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState136
import ABCFlow.Leg6Data.Q3TangentState135
import ABCFlow.Leg6Trace.Q3Step135

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step135 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step135
  inputBox := box135
  outputBox := box136
  tubeBox := ![![⟨(-89100370695029 : ℚ) / 288230376151711744, (-317648491150559 : ℚ) / 1152921504606846976⟩, ⟨(331927670665751 : ℚ) / 1152921504606846976, (358823540701741 : ℚ) / 1152921504606846976⟩, ⟨(2446933637689 : ℚ) / 36028797018963968, (70444425355253 : ℚ) / 576460752303423488⟩], ![⟨(58360405544977 : ℚ) / 72057594037927936, (1137546521053395 : ℚ) / 1152921504606846976⟩, ⟨(-1592517978790239 : ℚ) / 1152921504606846976, (-43912529404977 : ℚ) / 36028797018963968⟩, ⟨(54186128906889 : ℚ) / 288230376151711744, (57347476602301 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step135_accepted : step135.check = true := by
  apply step135.check_of_parts ABCFlow.Leg6Trace.Q3.step135_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
