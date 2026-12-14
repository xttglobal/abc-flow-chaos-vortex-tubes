/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState84
import ABCFlow.Leg8Data.Q2TangentState83
import ABCFlow.Leg8Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(91886543242041 : ℚ) / 1152921504606846976, (108244457923117 : ℚ) / 1152921504606846976⟩, ⟨(-178575296448301 : ℚ) / 576460752303423488, (-159651987167267 : ℚ) / 576460752303423488⟩, ⟨(-406158425756139 : ℚ) / 1152921504606846976, (-360483558618239 : ℚ) / 1152921504606846976⟩], ![⟨(238081228778425 : ℚ) / 1152921504606846976, (303967712362639 : ℚ) / 1152921504606846976⟩, ⟨(-666033213378785 : ℚ) / 576460752303423488, (-1211655592788663 : ℚ) / 1152921504606846976⟩, ⟨(-1207999378987779 : ℚ) / 1152921504606846976, (-259020771894757 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg8Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
