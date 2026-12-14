/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState120
import ABCFlow.Leg6Data.Q1TangentState119
import ABCFlow.Leg6Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(-453854946723251 : ℚ) / 576460752303423488, (-408710338601323 : ℚ) / 576460752303423488⟩, ⟨(684635065289065 : ℚ) / 1152921504606846976, (387858499576505 : ℚ) / 576460752303423488⟩, ⟨(-347181563318561 : ℚ) / 576460752303423488, (-626565877006435 : ℚ) / 1152921504606846976⟩], ![⟨(3599560200832947 : ℚ) / 1152921504606846976, (2010211428915317 : ℚ) / 576460752303423488⟩, ⟨(-4195058675579703 : ℚ) / 1152921504606846976, (-3778009212344715 : ℚ) / 1152921504606846976⟩, ⟨(2759951948594095 : ℚ) / 1152921504606846976, (3164884584699355 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg6Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
