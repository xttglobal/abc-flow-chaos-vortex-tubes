/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState94
import ABCFlow.Leg4Data.Q1TangentState93
import ABCFlow.Leg4Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-63608277681149 : ℚ) / 576460752303423488, (-92290023093937 : ℚ) / 1152921504606846976⟩, ⟨(-932097458121733 : ℚ) / 1152921504606846976, (-831710359163925 : ℚ) / 1152921504606846976⟩, ⟨(-964060741627211 : ℚ) / 1152921504606846976, (-867077897134779 : ℚ) / 1152921504606846976⟩], ![⟨(-117170136592591 : ℚ) / 288230376151711744, (-11159797129633 : ℚ) / 36028797018963968⟩, ⟨(-3249051630382861 : ℚ) / 1152921504606846976, (-2888500828666111 : ℚ) / 1152921504606846976⟩, ⟨(-3212454336456137 : ℚ) / 1152921504606846976, (-2854330410635643 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg4Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
