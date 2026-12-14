/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState95
import ABCFlow.Leg8Data.Q0TangentState94
import ABCFlow.Leg8Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-118683319636137 : ℚ) / 576460752303423488, (-201159651870167 : ℚ) / 1152921504606846976⟩, ⟨(-1241327474670643 : ℚ) / 1152921504606846976, (-1142812158897019 : ℚ) / 1152921504606846976⟩, ⟨(-319809470643563 : ℚ) / 288230376151711744, (-1180125768004807 : ℚ) / 1152921504606846976⟩], ![⟨(-790131614116775 : ℚ) / 1152921504606846976, (-1328683342663 : ℚ) / 2251799813685248⟩, ⟨(-2099814577912243 : ℚ) / 576460752303423488, (-963118694312347 : ℚ) / 288230376151711744⟩, ⟨(-2089943604660889 : ℚ) / 576460752303423488, (-3821821024253813 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg8Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
