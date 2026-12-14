/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState72
import ABCFlow.Leg2Data.Q0TangentState71
import ABCFlow.Leg2Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(259092556489359 : ℚ) / 1152921504606846976, (297475762351305 : ℚ) / 1152921504606846976⟩, ⟨(-145601841360763 : ℚ) / 576460752303423488, (-31942444275423 : ℚ) / 144115188075855872⟩, ⟨(48478265562197 : ℚ) / 1152921504606846976, (48376689660321 : ℚ) / 576460752303423488⟩], ![⟨(1297985081248477 : ℚ) / 1152921504606846976, (193316595600129 : ℚ) / 144115188075855872⟩, ⟨(-1808160499947861 : ℚ) / 1152921504606846976, (-1558286607757563 : ℚ) / 1152921504606846976⟩, ⟨(698570410914989 : ℚ) / 1152921504606846976, (483823059122473 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg2Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
