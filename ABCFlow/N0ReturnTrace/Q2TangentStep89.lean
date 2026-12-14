/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState90
import ABCFlow.N0ReturnData.Q2TangentState89
import ABCFlow.N0ReturnTrace.Q2Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-58729017032379 : ℚ) / 1152921504606846976, (-13255110191161 : ℚ) / 576460752303423488⟩, ⟨(-179553227970519 : ℚ) / 288230376151711744, (-631381895256421 : ℚ) / 1152921504606846976⟩, ⟨(-759720069436393 : ℚ) / 1152921504606846976, (-677378996607753 : ℚ) / 1152921504606846976⟩], ![⟨(-271600893929537 : ℚ) / 1152921504606846976, (-81656357325005 : ℚ) / 576460752303423488⟩, ⟨(-2645945415094849 : ℚ) / 1152921504606846976, (-2328179540107221 : ℚ) / 1152921504606846976⟩, ⟨(-2604240988351661 : ℚ) / 1152921504606846976, (-572513254546647 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.N0ReturnTrace.Q2.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
