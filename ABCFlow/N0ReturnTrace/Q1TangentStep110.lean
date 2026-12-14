/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState111
import ABCFlow.N0ReturnData.Q1TangentState110
import ABCFlow.N0ReturnTrace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(16946495963975 : ℚ) / 1152921504606846976, (18282579247665 : ℚ) / 576460752303423488⟩, ⟨(-318497388620663 : ℚ) / 1152921504606846976, (-67154349998319 : ℚ) / 288230376151711744⟩, ⟨(-383745426901991 : ℚ) / 1152921504606846976, (-339566429380607 : ℚ) / 1152921504606846976⟩], ![⟨(10806935203205 : ℚ) / 72057594037927936, (61259665116897 : ℚ) / 288230376151711744⟩, ⟨(-287657422346043 : ℚ) / 288230376151711744, (-957243856974109 : ℚ) / 1152921504606846976⟩, ⟨(-686579305190407 : ℚ) / 576460752303423488, (-1216345386537171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.N0ReturnTrace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
