/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState85
import ABCFlow.Leg4Data.Q3TangentState84
import ABCFlow.Leg4Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(22681388272771 : ℚ) / 288230376151711744, (103597255260241 : ℚ) / 1152921504606846976⟩, ⟨(-153550999952769 : ℚ) / 576460752303423488, (-275840422228687 : ℚ) / 1152921504606846976⟩, ⟨(-349090256466567 : ℚ) / 1152921504606846976, (-77340449183287 : ℚ) / 288230376151711744⟩], ![⟨(129757156468733 : ℚ) / 576460752303423488, (316521897369737 : ℚ) / 1152921504606846976⟩, ⟨(-148193145154527 : ℚ) / 144115188075855872, (-1083949805568015 : ℚ) / 1152921504606846976⟩, ⟨(-265439794714379 : ℚ) / 288230376151711744, (-452717883301387 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg4Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
