/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState125
import ABCFlow.N0ReturnData.Q3TangentState124
import ABCFlow.N0ReturnTrace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(207009760821701 : ℚ) / 576460752303423488, (489675853428619 : ℚ) / 1152921504606846976⟩, ⟨(278791035359075 : ℚ) / 1152921504606846976, (355320514953451 : ℚ) / 1152921504606846976⟩, ⟨(-569784038942255 : ℚ) / 1152921504606846976, (-123712807269129 : ℚ) / 288230376151711744⟩], ![⟨(1818035286114431 : ℚ) / 1152921504606846976, (543918518504825 : ℚ) / 288230376151711744⟩, ⟨(331007339171441 : ℚ) / 288230376151711744, (210024787279445 : ℚ) / 144115188075855872⟩, ⟨(-1263117581581475 : ℚ) / 576460752303423488, (-1077310820226353 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.N0ReturnTrace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
