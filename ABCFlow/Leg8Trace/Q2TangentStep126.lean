/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState127
import ABCFlow.Leg8Data.Q2TangentState126
import ABCFlow.Leg8Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(583609193322681 : ℚ) / 1152921504606846976, (328056654651781 : ℚ) / 576460752303423488⟩, ⟨(440448823863071 : ℚ) / 1152921504606846976, (508948785049617 : ℚ) / 1152921504606846976⟩, ⟨(-736779984329671 : ℚ) / 1152921504606846976, (-332583233119539 : ℚ) / 576460752303423488⟩], ![⟨(600310967921965 : ℚ) / 288230376151711744, (2733587068192569 : ℚ) / 1152921504606846976⟩, ⟨(956296929791161 : ℚ) / 576460752303423488, (2222537234603079 : ℚ) / 1152921504606846976⟩, ⟨(-771008829948019 : ℚ) / 288230376151711744, (-1371682788105841 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg8Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
