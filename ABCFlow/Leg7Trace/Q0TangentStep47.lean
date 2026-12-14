/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState48
import ABCFlow.Leg7Data.Q0TangentState47
import ABCFlow.Leg7Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(107724035505555 : ℚ) / 1152921504606846976, (63137594947229 : ℚ) / 576460752303423488⟩, ⟨(-88680625423721 : ℚ) / 1152921504606846976, (-36876315612897 : ℚ) / 576460752303423488⟩, ⟨(9381812469949 : ℚ) / 144115188075855872, (88802214378469 : ℚ) / 1152921504606846976⟩], ![⟨(543997112413523 : ℚ) / 1152921504606846976, (644421887361281 : ℚ) / 1152921504606846976⟩, ⟨(-267846221937729 : ℚ) / 288230376151711744, (-126675559439499 : ℚ) / 144115188075855872⟩, ⟨(-167283827603403 : ℚ) / 1152921504606846976, (-28584650298279 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg7Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
