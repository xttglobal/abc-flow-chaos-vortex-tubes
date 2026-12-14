/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState64
import ABCFlow.Leg6Data.Q0TangentState63
import ABCFlow.Leg6Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(-60720404615519 : ℚ) / 576460752303423488, (-109720587012419 : ℚ) / 1152921504606846976⟩, ⟨(-152691450681091 : ℚ) / 1152921504606846976, (-70621712851053 : ℚ) / 576460752303423488⟩, ⟨(109724173788041 : ℚ) / 1152921504606846976, (117587391600823 : ℚ) / 1152921504606846976⟩], ![⟨(-1057081294382441 : ℚ) / 1152921504606846976, (-471033952410485 : ℚ) / 576460752303423488⟩, ⟨(-1521207456179815 : ℚ) / 1152921504606846976, (-43697365392307 : ℚ) / 36028797018963968⟩, ⟨(281399233049657 : ℚ) / 288230376151711744, (593692823976199 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg6Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
