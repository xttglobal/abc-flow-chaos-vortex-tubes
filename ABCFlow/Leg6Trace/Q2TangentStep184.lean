/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState185
import ABCFlow.Leg6Data.Q2TangentState184
import ABCFlow.Leg6Trace.Q2Step184

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step184 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step184
  inputBox := box184
  outputBox := box185
  tubeBox := ![![⟨(-146867535825507 : ℚ) / 288230376151711744, (-237620711553423 : ℚ) / 576460752303423488⟩, ⟨(-186137829125641 : ℚ) / 576460752303423488, (-259033348982661 : ℚ) / 1152921504606846976⟩, ⟨(587285313072055 : ℚ) / 1152921504606846976, (698631313756059 : ℚ) / 1152921504606846976⟩], ![⟨(1520833281355093 : ℚ) / 1152921504606846976, (971321196286319 : ℚ) / 576460752303423488⟩, ⟨(459017081762225 : ℚ) / 576460752303423488, (666166812308649 : ℚ) / 576460752303423488⟩, ⟨(-2214629966789535 : ℚ) / 1152921504606846976, (-1762567729895897 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step184_accepted : step184.check = true := by
  apply step184.check_of_parts ABCFlow.Leg6Trace.Q2.step184_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
