/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState120
import ABCFlow.Leg2Data.Q2TangentState119
import ABCFlow.Leg2Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(179311591713367 : ℚ) / 1152921504606846976, (3335999997497 : ℚ) / 18014398509481984⟩, ⟨(18038850337045 : ℚ) / 1152921504606846976, (7710935194467 : ℚ) / 144115188075855872⟩, ⟨(-38451222046241 : ℚ) / 144115188075855872, (-280767867070621 : ℚ) / 1152921504606846976⟩], ![⟨(427963391525673 : ℚ) / 576460752303423488, (512246471651061 : ℚ) / 576460752303423488⟩, ⟨(196942609559867 : ℚ) / 1152921504606846976, (12638780237941 : ℚ) / 36028797018963968⟩, ⟨(-694312462782511 : ℚ) / 576460752303423488, (-308235218971211 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg2Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
