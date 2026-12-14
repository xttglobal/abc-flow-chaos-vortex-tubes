/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState24
import ABCFlow.Leg8Data.Q3TangentState23
import ABCFlow.Leg8Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3864291081457 : ℚ) / 1152921504606846976, (4378285711033 : ℚ) / 1152921504606846976⟩, ⟨(-602789975315 : ℚ) / 1152921504606846976, (-240270315603 : ℚ) / 576460752303423488⟩, ⟨(3748716119765 : ℚ) / 1152921504606846976, (4130609640631 : ℚ) / 1152921504606846976⟩], ![⟨(-43667903176575 : ℚ) / 1152921504606846976, (-34636618922181 : ℚ) / 1152921504606846976⟩, ⟨(-624311992932555 : ℚ) / 1152921504606846976, (-596944423325343 : ℚ) / 1152921504606846976⟩, ⟨(-36525993470629 : ℚ) / 72057594037927936, (-139682854396765 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg8Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
