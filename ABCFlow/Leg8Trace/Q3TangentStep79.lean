/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState80
import ABCFlow.Leg8Data.Q3TangentState79
import ABCFlow.Leg8Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(73352602108705 : ℚ) / 576460752303423488, (160895169767215 : ℚ) / 1152921504606846976⟩, ⟨(-247908853554277 : ℚ) / 1152921504606846976, (-117484054347191 : ℚ) / 576460752303423488⟩, ⟨(-244533831649031 : ℚ) / 1152921504606846976, (-208582363895945 : ℚ) / 1152921504606846976⟩], ![⟨(472834142532853 : ℚ) / 1152921504606846976, (550905459106841 : ℚ) / 1152921504606846976⟩, ⟨(-259975612386501 : ℚ) / 288230376151711744, (-1018025605529933 : ℚ) / 1152921504606846976⟩, ⟨(-611223747442311 : ℚ) / 1152921504606846976, (-463197446205695 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg8Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
