/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState80
import ABCFlow.Leg2Data.Q0TangentState79
import ABCFlow.Leg2Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(62828356657487 : ℚ) / 576460752303423488, (137737085581999 : ℚ) / 1152921504606846976⟩, ⟨(-215778756789113 : ℚ) / 1152921504606846976, (-204090931936851 : ℚ) / 1152921504606846976⟩, ⟨(-215089142245253 : ℚ) / 1152921504606846976, (-22997004678765 : ℚ) / 144115188075855872⟩], ![⟨(113439636144053 : ℚ) / 288230376151711744, (528701385284241 : ℚ) / 1152921504606846976⟩, ⟨(-508690733458371 : ℚ) / 576460752303423488, (-994208693586799 : ℚ) / 1152921504606846976⟩, ⟨(-607773757751425 : ℚ) / 1152921504606846976, (-231989010597077 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg2Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
