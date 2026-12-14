/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState113
import ABCFlow.Leg2Data.Q0TangentState112
import ABCFlow.Leg2Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(2976604267151 : ℚ) / 72057594037927936, (64407579927195 : ℚ) / 1152921504606846976⟩, ⟨(-219233656838665 : ℚ) / 1152921504606846976, (-179907969100827 : ℚ) / 1152921504606846976⟩, ⟨(-150226413710899 : ℚ) / 576460752303423488, (-273040582126309 : ℚ) / 1152921504606846976⟩], ![⟨(146983958991153 : ℚ) / 576460752303423488, (363465569884047 : ℚ) / 1152921504606846976⟩, ⟨(-831583210727273 : ℚ) / 1152921504606846976, (-331897889693163 : ℚ) / 576460752303423488⟩, ⟨(-1172013384618267 : ℚ) / 1152921504606846976, (-1070714364043133 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg2Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
