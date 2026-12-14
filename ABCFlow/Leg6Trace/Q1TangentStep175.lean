/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState176
import ABCFlow.Leg6Data.Q1TangentState175
import ABCFlow.Leg6Trace.Q1Step175

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step175 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step175
  inputBox := box175
  outputBox := box176
  tubeBox := ![![⟨(-72839401252461 : ℚ) / 576460752303423488, (-115275353356353 : ℚ) / 1152921504606846976⟩, ⟨(107003937639767 : ℚ) / 576460752303423488, (277809334738827 : ℚ) / 1152921504606846976⟩, ⟨(400182340961611 : ℚ) / 1152921504606846976, (436572623330815 : ℚ) / 1152921504606846976⟩], ![⟨(491081623865331 : ℚ) / 1152921504606846976, (587214585919281 : ℚ) / 1152921504606846976⟩, ⟨(-176411386532687 : ℚ) / 288230376151711744, (-503096318552091 : ℚ) / 1152921504606846976⟩, ⟨(-1114205516517887 : ℚ) / 1152921504606846976, (-1012623626638775 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step175_accepted : step175.check = true := by
  apply step175.check_of_parts ABCFlow.Leg6Trace.Q1.step175_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
