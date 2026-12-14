/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState9
import ABCFlow.Leg4Data.Q0TangentState8
import ABCFlow.Leg4Trace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-165757923959 : ℚ) / 1152921504606846976, (-12785337629 : ℚ) / 1152921504606846976⟩, ⟨(-1407053462813 : ℚ) / 1152921504606846976, (-1276858145771 : ℚ) / 1152921504606846976⟩, ⟨(256853391021 : ℚ) / 288230376151711744, (1077909913685 : ℚ) / 1152921504606846976⟩], ![⟨(-77828035354891 : ℚ) / 288230376151711744, (-286294675138633 : ℚ) / 1152921504606846976⟩, ⟨(-210924949685851 : ℚ) / 1152921504606846976, (-87052717470595 : ℚ) / 576460752303423488⟩, ⟨(-175160726780967 : ℚ) / 1152921504606846976, (-146952068396825 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg4Trace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
