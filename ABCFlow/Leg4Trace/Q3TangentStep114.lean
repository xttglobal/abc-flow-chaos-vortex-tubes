/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState115
import ABCFlow.Leg4Data.Q3TangentState114
import ABCFlow.Leg4Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(3637595859775 : ℚ) / 72057594037927936, (77022232677529 : ℚ) / 1152921504606846976⟩, ⟨(-58635891226751 : ℚ) / 288230376151711744, (-190403396691437 : ℚ) / 1152921504606846976⟩, ⟨(-333066771849793 : ℚ) / 1152921504606846976, (-152016837195805 : ℚ) / 576460752303423488⟩], ![⟨(74410711618807 : ℚ) / 288230376151711744, (92702556899675 : ℚ) / 288230376151711744⟩, ⟨(-403251633844211 : ℚ) / 576460752303423488, (-634377692759121 : ℚ) / 1152921504606846976⟩, ⟨(-1180356438827189 : ℚ) / 1152921504606846976, (-134874659874169 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg4Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
