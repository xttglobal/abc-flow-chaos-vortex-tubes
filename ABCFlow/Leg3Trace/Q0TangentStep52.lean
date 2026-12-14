/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState53
import ABCFlow.Leg3Data.Q0TangentState52
import ABCFlow.Leg3Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(53919895559443 : ℚ) / 288230376151711744, (31443199321599 : ℚ) / 144115188075855872⟩, ⟨(-201765671487785 : ℚ) / 1152921504606846976, (-169518363860339 : ℚ) / 1152921504606846976⟩, ⟨(79955080188455 : ℚ) / 576460752303423488, (188203320145639 : ℚ) / 1152921504606846976⟩], ![⟨(1310030755943139 : ℚ) / 1152921504606846976, (1537663338504307 : ℚ) / 1152921504606846976⟩, ⟨(-1697539177946693 : ℚ) / 1152921504606846976, (-752672579459597 : ℚ) / 576460752303423488⟩, ⟨(698003938588865 : ℚ) / 1152921504606846976, (917660760199761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg3Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
