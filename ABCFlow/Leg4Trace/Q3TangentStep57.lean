/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState58
import ABCFlow.Leg4Data.Q3TangentState57
import ABCFlow.Leg4Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(429801972627901 : ℚ) / 1152921504606846976, (488857457721807 : ℚ) / 1152921504606846976⟩, ⟨(-213060528491141 : ℚ) / 576460752303423488, (-184225875345123 : ℚ) / 576460752303423488⟩, ⟨(167446263269025 : ℚ) / 576460752303423488, (11974100917661 : ℚ) / 36028797018963968⟩], ![⟨(2330868868239027 : ℚ) / 1152921504606846976, (1332297121438331 : ℚ) / 576460752303423488⟩, ⟨(-2731731480823253 : ℚ) / 1152921504606846976, (-2411553368882795 : ℚ) / 1152921504606846976⟩, ⟨(107954372640833 : ℚ) / 72057594037927936, (2044309065563295 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg4Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
