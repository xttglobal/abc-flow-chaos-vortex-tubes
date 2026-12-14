/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState34
import ABCFlow.Leg3Data.Q0TangentState33
import ABCFlow.Leg3Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11775332898573 : ℚ) / 1152921504606846976, (6786626170733 : ℚ) / 576460752303423488⟩, ⟨(-2795086159871 : ℚ) / 576460752303423488, (-2252967432741 : ℚ) / 576460752303423488⟩, ⟨(8764490971885 : ℚ) / 1152921504606846976, (4950984613003 : ℚ) / 576460752303423488⟩], ![⟨(20696750698837 : ℚ) / 576460752303423488, (53808101772139 : ℚ) / 1152921504606846976⟩, ⟨(-788164882438013 : ℚ) / 1152921504606846976, (-48654477701961 : ℚ) / 72057594037927936⟩, ⟨(-344520065269651 : ℚ) / 576460752303423488, (-85280740050731 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg3Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
