/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState36
import ABCFlow.Leg6Data.Q3TangentState35
import ABCFlow.Leg6Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14141516202457 : ℚ) / 1152921504606846976, (3876051668585 : ℚ) / 288230376151711744⟩, ⟨(-35334351582327 : ℚ) / 1152921504606846976, (-16489213470625 : ℚ) / 576460752303423488⟩, ⟨(-9713601886453 : ℚ) / 1152921504606846976, (-1698729462015 : ℚ) / 288230376151711744⟩], ![⟨(-15363587543835 : ℚ) / 288230376151711744, (-10849735609407 : ℚ) / 1152921504606846976⟩, ⟨(725357899171019 : ℚ) / 1152921504606846976, (829526809428117 : ℚ) / 1152921504606846976⟩, ⟨(995428768646889 : ℚ) / 1152921504606846976, (542363987351655 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg6Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
