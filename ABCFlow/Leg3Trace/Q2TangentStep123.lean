/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState124
import ABCFlow.Leg3Data.Q2TangentState123
import ABCFlow.Leg3Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(309186456599699 : ℚ) / 1152921504606846976, (366383251260273 : ℚ) / 1152921504606846976⟩, ⟨(185224964144651 : ℚ) / 1152921504606846976, (122908642011907 : ℚ) / 576460752303423488⟩, ⟨(-440213170328239 : ℚ) / 1152921504606846976, (-384206594328619 : ℚ) / 1152921504606846976⟩], ![⟨(1523978138684493 : ℚ) / 1152921504606846976, (1825441797718109 : ℚ) / 1152921504606846976⟩, ⟨(1011292641580239 : ℚ) / 1152921504606846976, (662250676371923 : ℚ) / 576460752303423488⟩, ⟨(-543231369816745 : ℚ) / 288230376151711744, (-1858956796462727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg3Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
