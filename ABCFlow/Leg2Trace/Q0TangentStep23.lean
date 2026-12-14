/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState24
import ABCFlow.Leg2Data.Q0TangentState23
import ABCFlow.Leg2Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(847569873501 : ℚ) / 288230376151711744, (960531003559 : ℚ) / 288230376151711744⟩, ⟨(-132215597641 : ℚ) / 288230376151711744, (-210125059871 : ℚ) / 576460752303423488⟩, ⟨(1645395311879 : ℚ) / 576460752303423488, (3626211866815 : ℚ) / 1152921504606846976⟩], ![⟨(-2742329276923 : ℚ) / 72057594037927936, (-34852972743571 : ℚ) / 1152921504606846976⟩, ⟨(-621294218398437 : ℚ) / 1152921504606846976, (-594326646460521 : ℚ) / 1152921504606846976⟩, ⟨(-581070452566775 : ℚ) / 1152921504606846976, (-555726451623759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg2Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
