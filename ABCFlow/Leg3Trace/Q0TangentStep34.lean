/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState35
import ABCFlow.Leg3Data.Q0TangentState34
import ABCFlow.Leg3Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(6783838055419 : ℚ) / 576460752303423488, (7834027436149 : ℚ) / 576460752303423488⟩, ⟨(-6893763080349 : ℚ) / 1152921504606846976, (-698210703557 : ℚ) / 144115188075855872⟩, ⟨(9898062576599 : ℚ) / 1152921504606846976, (11231198604061 : ℚ) / 1152921504606846976⟩], ![⟨(53579136665605 : ℚ) / 1152921504606846976, (33833008662775 : ℚ) / 576460752303423488⟩, ⟨(-198263811207817 : ℚ) / 288230376151711744, (-785480414340907 : ℚ) / 1152921504606846976⟩, ⟨(-170673051726965 : ℚ) / 288230376151711744, (-167781304305243 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg3Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
