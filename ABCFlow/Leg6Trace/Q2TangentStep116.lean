/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState117
import ABCFlow.Leg6Data.Q2TangentState116
import ABCFlow.Leg6Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(-655097104926205 : ℚ) / 1152921504606846976, (-285043322429891 : ℚ) / 576460752303423488⟩, ⟨(219400222373473 : ℚ) / 576460752303423488, (520495464679913 : ℚ) / 1152921504606846976⟩, ⟨(-126554338128099 : ℚ) / 288230376151711744, (-442419168672427 : ℚ) / 1152921504606846976⟩], ![⟨(2495929063899201 : ℚ) / 1152921504606846976, (1445014950001491 : ℚ) / 576460752303423488⟩, ⟨(-3071722910959577 : ℚ) / 1152921504606846976, (-1352254342220557 : ℚ) / 576460752303423488⟩, ⟨(1676006665173871 : ℚ) / 1152921504606846976, (2053666202028789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg6Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
