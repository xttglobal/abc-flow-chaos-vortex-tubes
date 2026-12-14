/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState89
import ABCFlow.Leg6Data.Q2TangentState88
import ABCFlow.Leg6Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-7569390719293 : ℚ) / 576460752303423488, (-3665075559935 : ℚ) / 288230376151711744⟩, ⟨(-15163913241757 : ℚ) / 288230376151711744, (-1882797176685 : ℚ) / 36028797018963968⟩, ⟨(-32551059662093 : ℚ) / 576460752303423488, (-30848646484681 : ℚ) / 576460752303423488⟩], ![⟨(-7491609161863 : ℚ) / 1152921504606846976, (2630511142139 : ℚ) / 576460752303423488⟩, ⟨(-245305521006595 : ℚ) / 288230376151711744, (-239415315991717 : ℚ) / 288230376151711744⟩, ⟨(-440243855596773 : ℚ) / 576460752303423488, (-211043705654067 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg6Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
