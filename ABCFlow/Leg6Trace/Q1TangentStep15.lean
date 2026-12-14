/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState16
import ABCFlow.Leg6Data.Q1TangentState15
import ABCFlow.Leg6Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(-4472986588861 : ℚ) / 288230376151711744, (-8748464229489 : ℚ) / 576460752303423488⟩, ⟨(-19397706548037 : ℚ) / 1152921504606846976, (-9074284715801 : ℚ) / 576460752303423488⟩, ⟨(-54901637959 : ℚ) / 288230376151711744, (287587411975 : ℚ) / 1152921504606846976⟩], ![⟨(-28698578615337 : ℚ) / 288230376151711744, (-50047271549673 : ℚ) / 576460752303423488⟩, ⟨(55452873423675 : ℚ) / 288230376151711744, (124415964656193 : ℚ) / 576460752303423488⟩, ⟨(293063822430081 : ℚ) / 1152921504606846976, (166648832912049 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg6Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
