/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState99
import ABCFlow.Leg3Data.Q0TangentState98
import ABCFlow.Leg3Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-221963240117363 : ℚ) / 1152921504606846976, (-6691825426499 : ℚ) / 36028797018963968⟩, ⟨(-1053467770466369 : ℚ) / 1152921504606846976, (-7862269298679 : ℚ) / 9007199254740992⟩, ⟨(-4301590577071 : ℚ) / 4503599627370496, (-16557722672887 : ℚ) / 18014398509481984⟩], ![⟨(-838470153951465 : ℚ) / 1152921504606846976, (-786791326575609 : ℚ) / 1152921504606846976⟩, ⟨(-2131430414373215 : ℚ) / 576460752303423488, (-31645997070767 : ℚ) / 9007199254740992⟩, ⟨(-4329390718550821 : ℚ) / 1152921504606846976, (-258993636656733 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg3Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
