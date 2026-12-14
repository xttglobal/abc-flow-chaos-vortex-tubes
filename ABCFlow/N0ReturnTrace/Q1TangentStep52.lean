/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState53
import ABCFlow.N0ReturnData.Q1TangentState52
import ABCFlow.N0ReturnTrace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(124253939944019 : ℚ) / 576460752303423488, (289722727711517 : ℚ) / 1152921504606846976⟩, ⟨(-116237687323671 : ℚ) / 576460752303423488, (-24423004715469 : ℚ) / 144115188075855872⟩, ⟨(92022783729663 : ℚ) / 576460752303423488, (108254748850169 : ℚ) / 576460752303423488⟩], ![⟨(669389677440611 : ℚ) / 576460752303423488, (1570695706751969 : ℚ) / 1152921504606846976⟩, ⟨(-1727163185499013 : ℚ) / 1152921504606846976, (-1530769594131819 : ℚ) / 1152921504606846976⟩, ⟨(719374566614457 : ℚ) / 1152921504606846976, (942533314945123 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.N0ReturnTrace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
