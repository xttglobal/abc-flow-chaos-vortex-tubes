/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState85
import ABCFlow.Leg6Data.Q2TangentState84
import ABCFlow.Leg6Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(-4115729575191 : ℚ) / 288230376151711744, (-15100332143045 : ℚ) / 1152921504606846976⟩, ⟨(-29692312653199 : ℚ) / 576460752303423488, (-59074337538431 : ℚ) / 1152921504606846976⟩, ⟨(-51095671575867 : ℚ) / 1152921504606846976, (-23260951464633 : ℚ) / 576460752303423488⟩], ![⟨(-32961589984551 : ℚ) / 576460752303423488, (-46096483832857 : ℚ) / 1152921504606846976⟩, ⟨(-893940627191327 : ℚ) / 1152921504606846976, (-872704127384947 : ℚ) / 1152921504606846976⟩, ⟨(-364985259174897 : ℚ) / 576460752303423488, (-338162828008145 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg6Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
