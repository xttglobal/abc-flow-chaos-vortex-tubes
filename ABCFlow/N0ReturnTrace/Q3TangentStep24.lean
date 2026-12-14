/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState25
import ABCFlow.N0ReturnData.Q3TangentState24
import ABCFlow.N0ReturnTrace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1031462892323 : ℚ) / 288230376151711744, (1169960061401 : ℚ) / 288230376151711744⟩, ⟨(-91434976787 : ℚ) / 144115188075855872, (-567216357707 : ℚ) / 1152921504606846976⟩, ⟨(3894159288655 : ℚ) / 1152921504606846976, (4295717793171 : ℚ) / 1152921504606846976⟩], ![⟨(-17590451717539 : ℚ) / 576460752303423488, (-1667814921391 : ℚ) / 72057594037927936⟩, ⟨(-161797452340073 : ℚ) / 288230376151711744, (-310419155256761 : ℚ) / 576460752303423488⟩, ⟨(-37780546290237 : ℚ) / 72057594037927936, (-580144233322081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.N0ReturnTrace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
