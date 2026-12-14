/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState52
import ABCFlow.Leg7Data.Q1TangentState51
import ABCFlow.Leg7Trace.Q1Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(202866428969307 : ℚ) / 1152921504606846976, (118798245194069 : ℚ) / 576460752303423488⟩, ⟨(-22842325708371 : ℚ) / 144115188075855872, (-152682051070619 : ℚ) / 1152921504606846976⟩, ⟨(146949355487663 : ℚ) / 1152921504606846976, (173859463775815 : ℚ) / 1152921504606846976⟩], ![⟨(263879840075305 : ℚ) / 288230376151711744, (622804315758851 : ℚ) / 576460752303423488⟩, ⟨(-1498880200023473 : ℚ) / 1152921504606846976, (-1351990108702665 : ℚ) / 1152921504606846976⟩, ⟨(373076228230315 : ℚ) / 1152921504606846976, (561501873859211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg7Trace.Q1.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
