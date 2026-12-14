/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState6
import ABCFlow.Leg2Data.Q3TangentState5
import ABCFlow.Leg2Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-286205028295 : ℚ) / 576460752303423488, (-117461233343 : ℚ) / 288230376151711744⟩, ⟨(-1866919457947 : ℚ) / 1152921504606846976, (-1816550580409 : ℚ) / 1152921504606846976⟩, ⟨(917451280837 : ℚ) / 1152921504606846976, (1060512644827 : ℚ) / 1152921504606846976⟩], ![⟨(-91259618596983 : ℚ) / 288230376151711744, (-175721562720547 : ℚ) / 576460752303423488⟩, ⟨(-101482085194389 : ℚ) / 1152921504606846976, (-54909762128533 : ℚ) / 1152921504606846976⟩, ⟨(-95571058010119 : ℚ) / 1152921504606846976, (-73884710080287 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg2Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
