/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState33
import ABCFlow.Leg8Data.Q2TangentState32
import ABCFlow.Leg8Trace.Q2Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(12510383860251 : ℚ) / 1152921504606846976, (14389835192183 : ℚ) / 1152921504606846976⟩, ⟨(-5481108862931 : ℚ) / 1152921504606846976, (-1098009326407 : ℚ) / 288230376151711744⟩, ⟨(4762020390491 : ℚ) / 576460752303423488, (10712522444125 : ℚ) / 1152921504606846976⟩], ![⟨(15857045652575 : ℚ) / 576460752303423488, (42936904480047 : ℚ) / 1152921504606846976⟩, ⟨(-789045200507279 : ℚ) / 1152921504606846976, (-776506570728091 : ℚ) / 1152921504606846976⟩, ⟨(-697738771136467 : ℚ) / 1152921504606846976, (-694423267729621 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg8Trace.Q2.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
