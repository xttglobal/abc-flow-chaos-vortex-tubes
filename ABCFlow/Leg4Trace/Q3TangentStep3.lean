/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState4
import ABCFlow.Leg4Data.Q3TangentState3
import ABCFlow.Leg4Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-76496473961 : ℚ) / 144115188075855872, (-568904989525 : ℚ) / 1152921504606846976⟩, ⟨(-827563732815 : ℚ) / 576460752303423488, (-99799858637 : ℚ) / 72057594037927936⟩, ⟨(2073590769 : ℚ) / 4503599627370496, (351365166467 : ℚ) / 576460752303423488⟩], ![⟨(-188580029547231 : ℚ) / 576460752303423488, (-186540711675249 : ℚ) / 576460752303423488⟩, ⟨(-9232605132187 : ℚ) / 1152921504606846976, (19686362875005 : ℚ) / 576460752303423488⟩, ⟨(-13968244459715 : ℚ) / 288230376151711744, (-39668968835889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg4Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
