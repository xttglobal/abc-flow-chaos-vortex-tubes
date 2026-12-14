/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState104
import ABCFlow.Leg6Data.Q0TangentState103
import ABCFlow.Leg6Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-91270762834831 : ℚ) / 1152921504606846976, (-39068660254431 : ℚ) / 576460752303423488⟩, ⟨(-8374751914543 : ℚ) / 1152921504606846976, (3377955649583 : ℚ) / 1152921504606846976⟩, ⟨(-111848391921857 : ℚ) / 1152921504606846976, (-105058277258221 : ℚ) / 1152921504606846976⟩], ![⟨(9651634996523 : ℚ) / 36028797018963968, (183505858261781 : ℚ) / 576460752303423488⟩, ⟨(-1110457284228841 : ℚ) / 1152921504606846976, (-1093146580484805 : ℚ) / 1152921504606846976⟩, ⟨(-645886407117997 : ℚ) / 1152921504606846976, (-567629894013477 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg6Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
