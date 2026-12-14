/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState90
import ABCFlow.N0ReturnData.Q0TangentState89
import ABCFlow.N0ReturnTrace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-3699993189673 : ℚ) / 72057594037927936, (-6747801289531 : ℚ) / 288230376151711744⟩, ⟨(-179614982703279 : ℚ) / 288230376151711744, (-78956588669845 : ℚ) / 144115188075855872⟩, ⟨(-94978678603817 : ℚ) / 144115188075855872, (-677508398675371 : ℚ) / 1152921504606846976⟩], ![⟨(-271281829775201 : ℚ) / 1152921504606846976, (-81996704210291 : ℚ) / 576460752303423488⟩, ⟨(-1313004651414513 : ℚ) / 576460752303423488, (-2310822890915583 : ℚ) / 1152921504606846976⟩, ⟨(-645790758792353 : ℚ) / 288230376151711744, (-2271460594750783 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.N0ReturnTrace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
