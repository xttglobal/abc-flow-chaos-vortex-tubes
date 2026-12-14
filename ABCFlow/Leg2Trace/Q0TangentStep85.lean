/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState86
import ABCFlow.Leg2Data.Q0TangentState85
import ABCFlow.Leg2Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(44687246040017 : ℚ) / 1152921504606846976, (63169393503195 : ℚ) / 1152921504606846976⟩, ⟨(-199716624151413 : ℚ) / 576460752303423488, (-21992431086899 : ℚ) / 72057594037927936⟩, ⟨(-27991036084183 : ℚ) / 72057594037927936, (-49848203264855 : ℚ) / 144115188075855872⟩], ![⟨(92612549708031 : ℚ) / 1152921504606846976, (83632316450711 : ℚ) / 576460752303423488⟩, ⟨(-1625014034848211 : ℚ) / 1152921504606846976, (-361479067123667 : ℚ) / 288230376151711744⟩, ⟨(-782666720728495 : ℚ) / 576460752303423488, (-1361625716566793 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg2Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
