/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState97
import ABCFlow.Leg8Data.Q2TangentState96
import ABCFlow.Leg8Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-17126099912533 : ℚ) / 72057594037927936, (-62601350719159 : ℚ) / 288230376151711744⟩, ⟨(-1315182204348085 : ℚ) / 1152921504606846976, (-1259513090874907 : ℚ) / 1152921504606846976⟩, ⟨(-683156925304659 : ℚ) / 576460752303423488, (-163099768202281 : ℚ) / 144115188075855872⟩], ![⟨(-443139228334825 : ℚ) / 576460752303423488, (-818029804703551 : ℚ) / 1152921504606846976⟩, ⟨(-2238664520885803 : ℚ) / 576460752303423488, (-4268523894827599 : ℚ) / 1152921504606846976⟩, ⟨(-4515971049768677 : ℚ) / 1152921504606846976, (-2139887118053693 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg8Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
