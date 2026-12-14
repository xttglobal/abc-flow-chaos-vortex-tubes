/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState64
import ABCFlow.Leg8Data.Q2TangentState63
import ABCFlow.Leg8Trace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(176296337253889 : ℚ) / 288230376151711744, (368669862926191 : ℚ) / 576460752303423488⟩, ⟨(-692323430017093 : ℚ) / 1152921504606846976, (-668243675706087 : ℚ) / 1152921504606846976⟩, ⟨(130483120818131 : ℚ) / 288230376151711744, (278489357339319 : ℚ) / 576460752303423488⟩], ![⟨(3598160434351567 : ℚ) / 1152921504606846976, (3792593543249239 : ℚ) / 1152921504606846976⟩, ⟨(-3977304732051677 : ℚ) / 1152921504606846976, (-953973807779763 : ℚ) / 288230376151711744⟩, ⟨(1485819566972979 : ℚ) / 576460752303423488, (781595686469429 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg8Trace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
