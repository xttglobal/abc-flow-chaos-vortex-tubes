/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState40
import ABCFlow.Leg3Data.Q2TangentState39
import ABCFlow.Leg3Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(28252278638589 : ℚ) / 1152921504606846976, (32889914479887 : ℚ) / 1152921504606846976⟩, ⟨(-18565176536307 : ℚ) / 1152921504606846976, (-7649174621683 : ℚ) / 576460752303423488⟩, ⟨(4852231170847 : ℚ) / 288230376151711744, (5628686970013 : ℚ) / 288230376151711744⟩], ![⟨(36965492470755 : ℚ) / 288230376151711744, (5537538930373 : ℚ) / 36028797018963968⟩, ⟨(-403372473439899 : ℚ) / 576460752303423488, (-802548991372055 : ℚ) / 1152921504606846976⟩, ⟨(-575920232276351 : ℚ) / 1152921504606846976, (-537027917424837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg3Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
