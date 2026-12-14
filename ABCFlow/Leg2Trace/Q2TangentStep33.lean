/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState34
import ABCFlow.Leg2Data.Q2TangentState33
import ABCFlow.Leg2Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(12638834884947 : ℚ) / 1152921504606846976, (3642010929819 : ℚ) / 288230376151711744⟩, ⟨(-5995097531317 : ℚ) / 1152921504606846976, (-4832059733507 : ℚ) / 1152921504606846976⟩, ⟨(2351980345627 : ℚ) / 288230376151711744, (10627987779313 : ℚ) / 1152921504606846976⟩], ![⟨(42915000232439 : ℚ) / 1152921504606846976, (55573530061925 : ℚ) / 1152921504606846976⟩, ⟨(-98757288531517 : ℚ) / 144115188075855872, (-390081649437171 : ℚ) / 576460752303423488⟩, ⟨(-172240224745689 : ℚ) / 288230376151711744, (-341033751162647 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg2Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
