/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState11
import ABCFlow.Leg4Data.Q0TangentState10
import ABCFlow.Leg4Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(18215909751 : ℚ) / 144115188075855872, (155958287045 : ℚ) / 576460752303423488⟩, ⟨(-571383995913 : ℚ) / 576460752303423488, (-250330030721 : ℚ) / 288230376151711744⟩, ⟨(1105977363299 : ℚ) / 1152921504606846976, (143025905935 : ℚ) / 144115188075855872⟩], ![⟨(-261071646217915 : ℚ) / 1152921504606846976, (-234974900840805 : ℚ) / 1152921504606846976⟩, ⟨(-270119121971523 : ℚ) / 1152921504606846976, (-239208465801697 : ℚ) / 1152921504606846976⟩, ⟨(-58089782028379 : ℚ) / 288230376151711744, (-203469275606743 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg4Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
