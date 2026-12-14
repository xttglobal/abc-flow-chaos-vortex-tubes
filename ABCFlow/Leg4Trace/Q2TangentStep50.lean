/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState51
import ABCFlow.Leg4Data.Q2TangentState50
import ABCFlow.Leg4Trace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(37275037882929 : ℚ) / 288230376151711744, (10933501846145 : ℚ) / 72057594037927936⟩, ⟨(-133979543816899 : ℚ) / 1152921504606846976, (-55886975463569 : ℚ) / 576460752303423488⟩, ⟨(109155980985843 : ℚ) / 1152921504606846976, (64712344352741 : ℚ) / 576460752303423488⟩], ![⟨(783326101557705 : ℚ) / 1152921504606846976, (926856091379759 : ℚ) / 1152921504606846976⟩, ⟨(-1186942028335441 : ℚ) / 1152921504606846976, (-1081152202306865 : ℚ) / 1152921504606846976⟩, ⟨(208617176343499 : ℚ) / 1152921504606846976, (44532669208665 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg4Trace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
