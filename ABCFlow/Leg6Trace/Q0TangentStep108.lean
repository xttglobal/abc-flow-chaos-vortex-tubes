/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState109
import ABCFlow.Leg6Data.Q0TangentState108
import ABCFlow.Leg6Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-99119312046647 : ℚ) / 576460752303423488, (-84425536546229 : ℚ) / 576460752303423488⟩, ⟨(71949596381999 : ℚ) / 1152921504606846976, (1529674671929 : ℚ) / 18014398509481984⟩, ⟨(-44057771770061 : ℚ) / 288230376151711744, (-157255676715295 : ℚ) / 1152921504606846976⟩], ![⟨(702446948750235 : ℚ) / 1152921504606846976, (834637610271083 : ℚ) / 1152921504606846976⟩, ⟨(-10494513752915 : ℚ) / 9007199254740992, (-315164582669125 : ℚ) / 288230376151711744⟩, ⟨(-1213320268659 : ℚ) / 9007199254740992, (-6979234997671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg6Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
