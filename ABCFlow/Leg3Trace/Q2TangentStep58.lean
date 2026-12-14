/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState59
import ABCFlow.Leg3Data.Q2TangentState58
import ABCFlow.Leg3Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(242748456403257 : ℚ) / 576460752303423488, (269224120922401 : ℚ) / 576460752303423488⟩, ⟨(-479894622202473 : ℚ) / 1152921504606846976, (-53367097256801 : ℚ) / 144115188075855872⟩, ⟨(374530468896651 : ℚ) / 1152921504606846976, (416911346955459 : ℚ) / 1152921504606846976⟩], ![⟨(1507872325380601 : ℚ) / 576460752303423488, (3357371918953033 : ℚ) / 1152921504606846976⟩, ⟨(-3422474994279563 : ℚ) / 1152921504606846976, (-1542681483968917 : ℚ) / 576460752303423488⟩, ⟨(1163417577870557 : ℚ) / 576460752303423488, (1324880432946753 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg3Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
