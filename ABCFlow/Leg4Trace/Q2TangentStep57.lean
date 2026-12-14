/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState58
import ABCFlow.Leg4Data.Q2TangentState57
import ABCFlow.Leg4Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(214957119452519 : ℚ) / 576460752303423488, (122233802038057 : ℚ) / 288230376151711744⟩, ⟨(-213123703346539 : ℚ) / 576460752303423488, (-46075039989407 : ℚ) / 144115188075855872⟩, ⟨(334998216093921 : ℚ) / 1152921504606846976, (383248840583919 : ℚ) / 1152921504606846976⟩], ![⟨(290526288822611 : ℚ) / 144115188075855872, (664185544715357 : ℚ) / 288230376151711744⟩, ⟨(-2724893206665055 : ℚ) / 1152921504606846976, (-300725004982007 : ℚ) / 144115188075855872⟩, ⟨(861319677880529 : ℚ) / 576460752303423488, (509672639802023 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg4Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
