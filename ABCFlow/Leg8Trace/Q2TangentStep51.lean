/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState52
import ABCFlow.Leg8Data.Q2TangentState51
import ABCFlow.Leg8Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(112411471040191 : ℚ) / 576460752303423488, (262876155466717 : ℚ) / 1152921504606846976⟩, ⟨(-206255159682181 : ℚ) / 1152921504606846976, (-172709431208673 : ℚ) / 1152921504606846976⟩, ⟨(164754247614729 : ℚ) / 1152921504606846976, (6077819248355 : ℚ) / 36028797018963968⟩], ![⟨(1135603148952841 : ℚ) / 1152921504606846976, (1336985822644361 : ℚ) / 1152921504606846976⟩, ⟨(-383306572254333 : ℚ) / 288230376151711744, (-171276687631703 : ℚ) / 144115188075855872⟩, ⟨(256260061013413 : ℚ) / 576460752303423488, (354555537343723 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg8Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
