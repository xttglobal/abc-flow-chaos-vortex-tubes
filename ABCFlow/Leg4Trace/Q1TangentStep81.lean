/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState82
import ABCFlow.Leg4Data.Q1TangentState81
import ABCFlow.Leg4Trace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(123898309253435 : ℚ) / 1152921504606846976, (135342139718853 : ℚ) / 1152921504606846976⟩, ⟨(-58033298959947 : ℚ) / 288230376151711744, (-217367117780117 : ℚ) / 1152921504606846976⟩, ⟨(-239911336335467 : ℚ) / 1152921504606846976, (-207015956881925 : ℚ) / 1152921504606846976⟩], ![⟨(50452391963775 : ℚ) / 144115188075855872, (469123725241591 : ℚ) / 1152921504606846976⟩, ⟨(-241816842444687 : ℚ) / 288230376151711744, (-116743879369659 : ℚ) / 144115188075855872⟩, ⟨(-159130584007373 : ℚ) / 288230376151711744, (-250313414227967 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg4Trace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
