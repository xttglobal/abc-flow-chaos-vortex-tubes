/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState49
import ABCFlow.Leg2Data.Q2TangentState48
import ABCFlow.Leg2Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(123208940380763 : ℚ) / 1152921504606846976, (144468648014737 : ℚ) / 1152921504606846976⟩, ⟨(-26603194799217 : ℚ) / 288230376151711744, (-44315932618571 : ℚ) / 576460752303423488⟩, ⟨(10977882837681 : ℚ) / 144115188075855872, (103986477130067 : ℚ) / 1152921504606846976⟩], ![⟨(697908407783219 : ℚ) / 1152921504606846976, (412737132215889 : ℚ) / 576460752303423488⟩, ⟨(-1132919342251945 : ℚ) / 1152921504606846976, (-261312836845449 : ℚ) / 288230376151711744⟩, ⟨(36253735118031 : ℚ) / 576460752303423488, (204726572795709 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg2Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
