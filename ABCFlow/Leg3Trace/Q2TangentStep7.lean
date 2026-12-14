/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState8
import ABCFlow.Leg3Data.Q2TangentState7
import ABCFlow.Leg3Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-79351421837 : ℚ) / 288230376151711744, (-171416852163 : ℚ) / 1152921504606846976⟩, ⟨(-201142238139 : ℚ) / 144115188075855872, (-745774602009 : ℚ) / 576460752303423488⟩, ⟨(259112915929 : ℚ) / 288230376151711744, (556075198193 : ℚ) / 576460752303423488⟩], ![⟨(-83362773701913 : ℚ) / 288230376151711744, (-38865279473261 : ℚ) / 144115188075855872⟩, ⟨(-89277188953079 : ℚ) / 576460752303423488, (-138281510132347 : ℚ) / 1152921504606846976⟩, ⟨(-73261206049349 : ℚ) / 576460752303423488, (-119740321489829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg3Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
