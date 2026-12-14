/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState53
import ABCFlow.Leg6Data.Q2TangentState52
import ABCFlow.Leg6Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(-13275708315041 : ℚ) / 1152921504606846976, (-4194973423177 : ℚ) / 576460752303423488⟩, ⟨(-2655038453363 : ℚ) / 72057594037927936, (-37701447262677 : ℚ) / 1152921504606846976⟩, ⟨(14852929885097 : ℚ) / 576460752303423488, (33888455095571 : ℚ) / 1152921504606846976⟩], ![⟨(-10073042779097 : ℚ) / 576460752303423488, (1616123942581 : ℚ) / 72057594037927936⟩, ⟨(-81561859477717 : ℚ) / 288230376151711744, (-262346486342345 : ℚ) / 1152921504606846976⟩, ⟨(129163990198631 : ℚ) / 288230376151711744, (540282086743547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg6Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
