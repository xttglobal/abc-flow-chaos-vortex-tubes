/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState3
import ABCFlow.Leg2Trace.Q3TangentStep1
import ABCFlow.Leg2Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-363089203803 : ℚ) / 576460752303423488, (-347218849037 : ℚ) / 576460752303423488⟩, ⟨(-463588132095 : ℚ) / 288230376151711744, (-883897761761 : ℚ) / 576460752303423488⟩, ⟨(208583413351 : ℚ) / 576460752303423488, (314345722787 : ℚ) / 576460752303423488⟩], ![⟨(-47369740576319 : ℚ) / 144115188075855872, (-376929288753855 : ℚ) / 1152921504606846976⟩, ⟨(1171068380047 : ℚ) / 36028797018963968, (86060649823023 : ℚ) / 1152921504606846976⟩, ⟨(-39235651271293 : ℚ) / 1152921504606846976, (-25209793665613 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg2Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
