/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState102
import ABCFlow.Leg4Data.Q3TangentState101
import ABCFlow.Leg4Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-58841679159109 : ℚ) / 288230376151711744, (-108042207139831 : ℚ) / 576460752303423488⟩, ⟨(-1158027660779447 : ℚ) / 1152921504606846976, (-1072822943645861 : ℚ) / 1152921504606846976⟩, ⟨(-1217217431234759 : ℚ) / 1152921504606846976, (-142002307369431 : ℚ) / 144115188075855872⟩], ![⟨(-188786650494119 : ℚ) / 288230376151711744, (-670884979504465 : ℚ) / 1152921504606846976⟩, ⟨(-2023215331420471 : ℚ) / 576460752303423488, (-931036452520183 : ℚ) / 288230376151711744⟩, ⟨(-4148184376103143 : ℚ) / 1152921504606846976, (-1921639186128235 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg4Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
