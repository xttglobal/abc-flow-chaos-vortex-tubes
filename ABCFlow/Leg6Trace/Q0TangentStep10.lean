/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState11
import ABCFlow.Leg6Data.Q0TangentState10
import ABCFlow.Leg6Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(-15686403597253 : ℚ) / 1152921504606846976, (-7572958607621 : ℚ) / 576460752303423488⟩, ⟨(-13512392596961 : ℚ) / 1152921504606846976, (-12396165775431 : ℚ) / 1152921504606846976⟩, ⟨(1350750517639 : ℚ) / 1152921504606846976, (723181506729 : ℚ) / 576460752303423488⟩], ![⟨(-53532575953261 : ℚ) / 1152921504606846976, (-22282800371659 : ℚ) / 576460752303423488⟩, ⟨(139256016642689 : ℚ) / 1152921504606846976, (150390666301383 : ℚ) / 1152921504606846976⟩, ⟨(151701357383227 : ℚ) / 1152921504606846976, (173849773138645 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg6Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
