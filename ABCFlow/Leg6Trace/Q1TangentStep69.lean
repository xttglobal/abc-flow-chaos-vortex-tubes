/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState70
import ABCFlow.Leg6Data.Q1TangentState69
import ABCFlow.Leg6Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(-27673065835713 : ℚ) / 288230376151711744, (-99775357162225 : ℚ) / 1152921504606846976⟩, ⟨(-34180701075843 : ℚ) / 288230376151711744, (-125399013040675 : ℚ) / 1152921504606846976⟩, ⟨(37135805111031 : ℚ) / 576460752303423488, (2747127436331 : ℚ) / 36028797018963968⟩], ![⟨(-242859279916089 : ℚ) / 288230376151711744, (-869238625797099 : ℚ) / 1152921504606846976⟩, ⟨(-355345120332031 : ℚ) / 288230376151711744, (-330240821546379 : ℚ) / 288230376151711744⟩, ⟨(666851377791795 : ℚ) / 1152921504606846976, (204018127207079 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg6Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
