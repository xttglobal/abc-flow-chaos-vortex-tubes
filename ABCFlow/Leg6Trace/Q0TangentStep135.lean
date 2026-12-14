/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState136
import ABCFlow.Leg6Data.Q0TangentState135
import ABCFlow.Leg6Trace.Q0Step135

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step135 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step135
  inputBox := box135
  outputBox := box136
  tubeBox := ![![⟨(-354832071277815 : ℚ) / 1152921504606846976, (-316336220803609 : ℚ) / 1152921504606846976⟩, ⟨(331164325974893 : ℚ) / 1152921504606846976, (357737697494119 : ℚ) / 1152921504606846976⟩, ⟨(79996037386013 : ℚ) / 1152921504606846976, (71179023613379 : ℚ) / 576460752303423488⟩], ![⟨(230388084233921 : ℚ) / 288230376151711744, (561476271601513 : ℚ) / 576460752303423488⟩, ⟨(-1576801022029787 : ℚ) / 1152921504606846976, (-1391888018354745 : ℚ) / 1152921504606846976⟩, ⟨(13223121104889 : ℚ) / 72057594037927936, (451079409379539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step135_accepted : step135.check = true := by
  apply step135.check_of_parts ABCFlow.Leg6Trace.Q0.step135_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
