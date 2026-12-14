/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState33
import ABCFlow.Leg6Data.Q1TangentState32
import ABCFlow.Leg6Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(8886661812607 : ℚ) / 1152921504606846976, (11400756954683 : ℚ) / 1152921504606846976⟩, ⟨(-20640120677345 : ℚ) / 576460752303423488, (-39576221626409 : ℚ) / 1152921504606846976⟩, ⟨(-1084901559671 : ℚ) / 72057594037927936, (-3772411081721 : ℚ) / 288230376151711744⟩], ![⟨(-51444830972611 : ℚ) / 288230376151711744, (-19826882777779 : ℚ) / 144115188075855872⟩, ⟨(253506204393907 : ℚ) / 288230376151711744, (543205674711167 : ℚ) / 576460752303423488⟩, ⟨(624072048452115 : ℚ) / 576460752303423488, (1314839766837143 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg6Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
