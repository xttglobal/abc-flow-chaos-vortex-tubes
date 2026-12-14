/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState77
import ABCFlow.Leg6Data.Q0TangentState76
import ABCFlow.Leg6Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(-43998645963061 : ℚ) / 1152921504606846976, (-36834071999091 : ℚ) / 1152921504606846976⟩, ⟨(-18567839776981 : ℚ) / 288230376151711744, (-68482835529353 : ℚ) / 1152921504606846976⟩, ⟨(-5493574552039 : ℚ) / 1152921504606846976, (2058202178701 : ℚ) / 576460752303423488⟩], ![⟨(-351181778000567 : ℚ) / 1152921504606846976, (-283222044494021 : ℚ) / 1152921504606846976⟩, ⟨(-897287862855393 : ℚ) / 1152921504606846976, (-853307815357727 : ℚ) / 1152921504606846976⟩, ⟨(-202212067517109 : ℚ) / 1152921504606846976, (-47894664955895 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg6Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
