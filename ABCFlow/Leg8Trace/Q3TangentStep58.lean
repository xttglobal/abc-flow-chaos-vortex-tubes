/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState59
import ABCFlow.Leg8Data.Q3TangentState58
import ABCFlow.Leg8Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(591505571072345 : ℚ) / 1152921504606846976, (328054212562987 : ℚ) / 576460752303423488⟩, ⟨(-584197917568155 : ℚ) / 1152921504606846976, (-32476475873837 : ℚ) / 72057594037927936⟩, ⟨(227646000532779 : ℚ) / 576460752303423488, (506890869655067 : ℚ) / 1152921504606846976⟩], ![⟨(382758998545081 : ℚ) / 144115188075855872, (1704527863501729 : ℚ) / 576460752303423488⟩, ⟨(-1736455317409493 : ℚ) / 576460752303423488, (-1565323513598663 : ℚ) / 576460752303423488⟩, ⟨(1178081792456617 : ℚ) / 576460752303423488, (2683577495409957 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg8Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
