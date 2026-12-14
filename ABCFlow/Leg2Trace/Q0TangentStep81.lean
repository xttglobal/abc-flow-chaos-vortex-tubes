/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState82
import ABCFlow.Leg2Data.Q0TangentState81
import ABCFlow.Leg2Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(103897263874229 : ℚ) / 1152921504606846976, (57880823262003 : ℚ) / 576460752303423488⟩, ⟨(-253070017708021 : ℚ) / 1152921504606846976, (-115690875029705 : ℚ) / 576460752303423488⟩, ⟨(-35058679785721 : ℚ) / 144115188075855872, (-123222002932613 : ℚ) / 576460752303423488⟩], ![⟨(341799600669043 : ℚ) / 1152921504606846976, (405394744433459 : ℚ) / 1152921504606846976⟩, ⟨(-1118489971908181 : ℚ) / 1152921504606846976, (-1049201542915401 : ℚ) / 1152921504606846976⟩, ⟨(-443721412063187 : ℚ) / 576460752303423488, (-738363743307583 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg2Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
