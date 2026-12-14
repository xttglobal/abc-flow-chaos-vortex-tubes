/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState97
import ABCFlow.N0ReturnData.Q2TangentState96
import ABCFlow.N0ReturnTrace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-31973493060343 : ℚ) / 144115188075855872, (-234676476377441 : ℚ) / 1152921504606846976⟩, ⟨(-152962194887907 : ℚ) / 144115188075855872, (-1175028406771243 : ℚ) / 1152921504606846976⟩, ⟨(-636051189094299 : ℚ) / 576460752303423488, (-1217792118494635 : ℚ) / 1152921504606846976⟩], ![⟨(-877262919647279 : ℚ) / 1152921504606846976, (-406490637513249 : ℚ) / 576460752303423488⟩, ⟨(-4425778569540865 : ℚ) / 1152921504606846976, (-1057739503902769 : ℚ) / 288230376151711744⟩, ⟨(-4467700811558465 : ℚ) / 1152921504606846976, (-2122570803101737 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.N0ReturnTrace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
