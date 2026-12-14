/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState3
import ABCFlow.N0ReturnTrace.Q0TangentStep1
import ABCFlow.N0ReturnTrace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-780520425385 : ℚ) / 1152921504606846976, (-746399256985 : ℚ) / 1152921504606846976⟩, ⟨(-996592034705 : ℚ) / 576460752303423488, (-950075740169 : ℚ) / 576460752303423488⟩, ⟨(224232856337 : ℚ) / 576460752303423488, (675858196695 : ℚ) / 1152921504606846976⟩], ![⟨(-378970863634295 : ℚ) / 1152921504606846976, (-188468702283867 : ℚ) / 576460752303423488⟩, ⟨(18738997658803 : ℚ) / 576460752303423488, (5379157392045 : ℚ) / 72057594037927936⟩, ⟨(-9795692438397 : ℚ) / 288230376151711744, (-25174275725211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.N0ReturnTrace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
