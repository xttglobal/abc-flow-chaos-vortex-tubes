/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState25
import ABCFlow.N0ReturnData.Q2TangentState24
import ABCFlow.N0ReturnTrace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4126665271907 : ℚ) / 1152921504606846976, (4680838787323 : ℚ) / 1152921504606846976⟩, ⟨(-731883194027 : ℚ) / 1152921504606846976, (-141866781189 : ℚ) / 288230376151711744⟩, ⟨(3894898065201 : ℚ) / 1152921504606846976, (2148279541521 : ℚ) / 576460752303423488⟩], ![⟨(-4404934354541 : ℚ) / 144115188075855872, (-13374620993587 : ℚ) / 576460752303423488⟩, ⟨(-646960327547685 : ℚ) / 1152921504606846976, (-77579694903741 : ℚ) / 144115188075855872⟩, ⟨(-604294969003135 : ℚ) / 1152921504606846976, (-289985339133547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.N0ReturnTrace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
