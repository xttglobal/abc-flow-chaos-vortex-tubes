/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState59
import ABCFlow.Leg3Data.Q3TangentState58
import ABCFlow.Leg3Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(121379243941781 : ℚ) / 288230376151711744, (67316254197705 : ℚ) / 144115188075855872⟩, ⟨(-239951538761693 : ℚ) / 576460752303423488, (-426897400015511 : ℚ) / 1152921504606846976⟩, ⟨(374538249315843 : ℚ) / 1152921504606846976, (416970364992069 : ℚ) / 1152921504606846976⟩], ![⟨(1511794582519385 : ℚ) / 576460752303423488, (3366461731152705 : ℚ) / 1152921504606846976⟩, ⟨(-26800694117829 : ℚ) / 9007199254740992, (-1546115907198867 : ℚ) / 576460752303423488⟩, ⟨(2332379158098837 : ℚ) / 1152921504606846976, (2656327816387545 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg3Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
