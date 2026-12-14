/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState130
import ABCFlow.Leg4Data.Q1TangentState129
import ABCFlow.Leg4Trace.Q1Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(626904049794787 : ℚ) / 1152921504606846976, (80321643779051 : ℚ) / 144115188075855872⟩, ⟨(489270630310585 : ℚ) / 1152921504606846976, (502974368379419 : ℚ) / 1152921504606846976⟩, ⟨(-2830857574501 : ℚ) / 4503599627370496, (-707992904226179 : ℚ) / 1152921504606846976⟩], ![⟨(2546500497593477 : ℚ) / 1152921504606846976, (331440776406079 : ℚ) / 144115188075855872⟩, ⟨(1036427142277849 : ℚ) / 576460752303423488, (1081273686694945 : ℚ) / 576460752303423488⟩, ⟨(-3002656904410813 : ℚ) / 1152921504606846976, (-2888777636077391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg4Trace.Q1.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
