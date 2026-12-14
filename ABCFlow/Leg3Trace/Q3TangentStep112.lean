/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState113
import ABCFlow.Leg3Data.Q3TangentState112
import ABCFlow.Leg3Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(42930914606353 : ℚ) / 1152921504606846976, (58918680626913 : ℚ) / 1152921504606846976⟩, ⟨(-214993204103727 : ℚ) / 1152921504606846976, (-2766671815779 : ℚ) / 18014398509481984⟩, ⟨(-145211801414801 : ℚ) / 576460752303423488, (-131647381213625 : ℚ) / 576460752303423488⟩], ![⟨(285533789499153 : ℚ) / 1152921504606846976, (355229011412653 : ℚ) / 1152921504606846976⟩, ⟨(-13599343468319 : ℚ) / 18014398509481984, (-174705354120785 : ℚ) / 288230376151711744⟩, ⟨(-1202962519447051 : ℚ) / 1152921504606846976, (-273895160052259 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg3Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
