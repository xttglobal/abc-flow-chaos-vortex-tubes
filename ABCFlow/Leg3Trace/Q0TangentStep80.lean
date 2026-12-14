/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState81
import ABCFlow.Leg3Data.Q0TangentState80
import ABCFlow.Leg3Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(55003698635399 : ℚ) / 576460752303423488, (120819736373843 : ℚ) / 1152921504606846976⟩, ⟨(-216855403404611 : ℚ) / 1152921504606846976, (-201845856635283 : ℚ) / 1152921504606846976⟩, ⟨(-229319144830267 : ℚ) / 1152921504606846976, (-199042587373099 : ℚ) / 1152921504606846976⟩], ![⟨(100597511798335 : ℚ) / 288230376151711744, (470473719567149 : ℚ) / 1152921504606846976⟩, ⟨(-1043676444091603 : ℚ) / 1152921504606846976, (-500539617830237 : ℚ) / 576460752303423488⟩, ⟨(-722939717655555 : ℚ) / 1152921504606846976, (-580206070245621 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg3Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
