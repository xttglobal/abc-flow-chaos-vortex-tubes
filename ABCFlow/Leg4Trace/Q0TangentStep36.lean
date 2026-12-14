/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState37
import ABCFlow.Leg4Data.Q0TangentState36
import ABCFlow.Leg4Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(17057058234737 : ℚ) / 1152921504606846976, (9883878650629 : ℚ) / 576460752303423488⟩, ⟨(-4872989886633 : ℚ) / 576460752303423488, (-3982789303127 : ℚ) / 576460752303423488⟩, ⟨(1507004255583 : ℚ) / 144115188075855872, (13809468149149 : ℚ) / 1152921504606846976⟩], ![⟨(65206009365329 : ℚ) / 1152921504606846976, (80728879127099 : ℚ) / 1152921504606846976⟩, ⟨(-785902526411155 : ℚ) / 1152921504606846976, (-391807555477571 : ℚ) / 576460752303423488⟩, ⟨(-668057004379301 : ℚ) / 1152921504606846976, (-648415014832639 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg4Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
