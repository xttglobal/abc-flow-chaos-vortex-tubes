/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState11
import ABCFlow.Leg3Data.Q3TangentState10
import ABCFlow.Leg3Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(157079063597 : ℚ) / 1152921504606846976, (333502574183 : ℚ) / 1152921504606846976⟩, ⟨(-303296477497 : ℚ) / 288230376151711744, (-1062421534809 : ℚ) / 1152921504606846976⟩, ⟨(1178620322019 : ℚ) / 1152921504606846976, (38109324635 : ℚ) / 36028797018963968⟩], ![⟨(-260884402640169 : ℚ) / 1152921504606846976, (-58664823457561 : ℚ) / 288230376151711744⟩, ⟨(-270815545045347 : ℚ) / 1152921504606846976, (-3750198686805 : ℚ) / 18014398509481984⟩, ⟨(-57891445785765 : ℚ) / 288230376151711744, (-101355411159943 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg3Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
