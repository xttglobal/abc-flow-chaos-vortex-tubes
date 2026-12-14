/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState111
import ABCFlow.Leg2Data.Q2TangentState110
import ABCFlow.Leg2Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(15500912746905 : ℚ) / 1152921504606846976, (33775907763981 : ℚ) / 1152921504606846976⟩, ⟨(-148992358046657 : ℚ) / 576460752303423488, (-251457156829703 : ℚ) / 1152921504606846976⟩, ⟨(-358731149687707 : ℚ) / 1152921504606846976, (-158737759701577 : ℚ) / 576460752303423488⟩], ![⟨(171901029056227 : ℚ) / 1152921504606846976, (244102275993203 : ℚ) / 1152921504606846976⟩, ⟨(-1158848614106153 : ℚ) / 1152921504606846976, (-964858299708247 : ℚ) / 1152921504606846976⟩, ⟨(-690760127345251 : ℚ) / 576460752303423488, (-1223943582039439 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg2Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
