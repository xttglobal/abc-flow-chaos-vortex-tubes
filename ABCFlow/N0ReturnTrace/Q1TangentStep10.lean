/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState11
import ABCFlow.N0ReturnData.Q1TangentState10
import ABCFlow.N0ReturnTrace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(181607740015 : ℚ) / 1152921504606846976, (385299068329 : ℚ) / 1152921504606846976⟩, ⟨(-700243122987 : ℚ) / 576460752303423488, (-1226330156861 : ℚ) / 1152921504606846976⟩, ⟨(170181621625 : ℚ) / 144115188075855872, (1408708554819 : ℚ) / 1152921504606846976⟩], ![⟨(-260901761356151 : ℚ) / 1152921504606846976, (-234665160527853 : ℚ) / 1152921504606846976⟩, ⟨(-270890694793565 : ℚ) / 1152921504606846976, (-240101983413411 : ℚ) / 1152921504606846976⟩, ⟨(-115699719771033 : ℚ) / 576460752303423488, (-101274756369115 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.N0ReturnTrace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
