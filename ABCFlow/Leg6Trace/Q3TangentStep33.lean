/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState34
import ABCFlow.Leg6Data.Q3TangentState33
import ABCFlow.Leg6Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11020125354749 : ℚ) / 1152921504606846976, (3292444949849 : ℚ) / 288230376151711744⟩, ⟨(-9910770849395 : ℚ) / 288230376151711744, (-37512399315637 : ℚ) / 1152921504606846976⟩, ⟨(-7583605739785 : ℚ) / 576460752303423488, (-12460131148961 : ℚ) / 1152921504606846976⟩], ![⟨(-159412666720829 : ℚ) / 1152921504606846976, (-108943539530741 : ℚ) / 1152921504606846976⟩, ⟨(924726775151073 : ℚ) / 1152921504606846976, (1016415411533227 : ℚ) / 1152921504606846976⟩, ⟨(291987493382019 : ℚ) / 288230376151711744, (625276704089445 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg6Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
