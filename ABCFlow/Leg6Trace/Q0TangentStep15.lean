/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState16
import ABCFlow.Leg6Data.Q0TangentState15
import ABCFlow.Leg6Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(-8946858573299 : ℚ) / 576460752303423488, (-17498436329411 : ℚ) / 1152921504606846976⟩, ⟨(-19397451678691 : ℚ) / 1152921504606846976, (-18148420726021 : ℚ) / 1152921504606846976⟩, ⟨(-218222647649 : ℚ) / 1152921504606846976, (288691325227 : ℚ) / 1152921504606846976⟩], ![⟨(-114790921374949 : ℚ) / 1152921504606846976, (-100089854038287 : ℚ) / 1152921504606846976⟩, ⟨(221803733852951 : ℚ) / 1152921504606846976, (248821434896679 : ℚ) / 1152921504606846976⟩, ⟨(293054883718489 : ℚ) / 1152921504606846976, (333287178792565 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg6Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
