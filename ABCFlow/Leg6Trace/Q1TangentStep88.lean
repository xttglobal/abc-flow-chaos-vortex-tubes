/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState89
import ABCFlow.Leg6Data.Q1TangentState88
import ABCFlow.Leg6Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-15142108433369 : ℚ) / 1152921504606846976, (-3665285559209 : ℚ) / 288230376151711744⟩, ⟨(-60619666962065 : ℚ) / 1152921504606846976, (-60216413670069 : ℚ) / 1152921504606846976⟩, ⟨(-65088377318941 : ℚ) / 1152921504606846976, (-30843847211899 : ℚ) / 576460752303423488⟩], ![⟨(-7379525627687 : ℚ) / 1152921504606846976, (2671357831823 : ℚ) / 576460752303423488⟩, ⟨(-490210524850161 : ℚ) / 576460752303423488, (-478449624674035 : ℚ) / 576460752303423488⟩, ⟨(-54995190235039 : ℚ) / 72057594037927936, (-421847262315897 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg6Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
