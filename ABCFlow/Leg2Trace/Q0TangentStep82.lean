/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState83
import ABCFlow.Leg2Data.Q0TangentState82
import ABCFlow.Leg2Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(91694001311905 : ℚ) / 1152921504606846976, (104509522361215 : ℚ) / 1152921504606846976⟩, ⟨(-34986759200411 : ℚ) / 144115188075855872, (-126316645636291 : ℚ) / 576460752303423488⟩, ⟨(-158276498079627 : ℚ) / 576460752303423488, (-140003137470013 : ℚ) / 576460752303423488⟩], ![⟨(142935424904021 : ℚ) / 576460752303423488, (347967904419695 : ℚ) / 1152921504606846976⟩, ⟨(-1204803017536693 : ℚ) / 1152921504606846976, (-277739187703465 : ℚ) / 288230376151711744⟩, ⟨(-518632397477493 : ℚ) / 576460752303423488, (-879814893295237 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg2Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
