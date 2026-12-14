/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState112
import ABCFlow.Leg6Data.Q3TangentState111
import ABCFlow.Leg6Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(-157811946008491 : ℚ) / 576460752303423488, (-8408407053165 : ℚ) / 36028797018963968⟩, ⟨(160698068792255 : ℚ) / 1152921504606846976, (202491714019453 : ℚ) / 1152921504606846976⟩, ⟨(-64148192309161 : ℚ) / 288230376151711744, (-27991803341949 : ℚ) / 144115188075855872⟩], ![⟨(1150070806344737 : ℚ) / 1152921504606846976, (170366753304507 : ℚ) / 144115188075855872⟩, ⟨(-26990229427819 : ℚ) / 18014398509481984, (-390881244602077 : ℚ) / 288230376151711744⟩, ⟨(329084199049917 : ℚ) / 1152921504606846976, (273862345510791 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg6Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
