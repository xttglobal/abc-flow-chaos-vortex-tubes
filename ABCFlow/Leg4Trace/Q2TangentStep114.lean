/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState115
import ABCFlow.Leg4Data.Q2TangentState114
import ABCFlow.Leg4Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(7288223420771 : ℚ) / 144115188075855872, (4819010679791 : ℚ) / 72057594037927936⟩, ⟨(-233962781210093 : ℚ) / 1152921504606846976, (-94949385885837 : ℚ) / 576460752303423488⟩, ⟨(-332565702433497 : ℚ) / 1152921504606846976, (-303634190759933 : ℚ) / 1152921504606846976⟩], ![⟨(74224829457107 : ℚ) / 288230376151711744, (369687469952087 : ℚ) / 1152921504606846976⟩, ⟨(-800268629972931 : ℚ) / 1152921504606846976, (-629206844383477 : ℚ) / 1152921504606846976⟩, ⟨(-586453921127389 : ℚ) / 576460752303423488, (-1072448210819991 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg4Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
