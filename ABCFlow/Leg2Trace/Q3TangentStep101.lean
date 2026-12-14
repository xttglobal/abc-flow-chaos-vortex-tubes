/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState102
import ABCFlow.Leg2Data.Q3TangentState101
import ABCFlow.Leg2Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-190799194798665 : ℚ) / 1152921504606846976, (-163872221574691 : ℚ) / 1152921504606846976⟩, ⟨(-28507847259729 : ℚ) / 36028797018963968, (-817344498829977 : ℚ) / 1152921504606846976⟩, ⟨(-60920112957265 : ℚ) / 72057594037927936, (-439548554549037 : ℚ) / 576460752303423488⟩], ![⟨(-322719632336331 : ℚ) / 576460752303423488, (-528381884687893 : ℚ) / 1152921504606846976⟩, ⟨(-1779824191702727 : ℚ) / 576460752303423488, (-3175173215919787 : ℚ) / 1152921504606846976⟩, ⟨(-1845417766135231 : ℚ) / 576460752303423488, (-1654382302224837 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg2Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
