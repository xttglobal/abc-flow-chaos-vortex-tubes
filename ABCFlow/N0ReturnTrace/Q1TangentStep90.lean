/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState91
import ABCFlow.N0ReturnData.Q1TangentState90
import ABCFlow.N0ReturnTrace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-92661976678737 : ℚ) / 1152921504606846976, (-57930676121661 : ℚ) / 1152921504606846976⟩, ⟨(-810423933544411 : ℚ) / 1152921504606846976, (-11193511713937 : ℚ) / 18014398509481984⟩, ⟨(-847852619159485 : ℚ) / 1152921504606846976, (-94768958871975 : ℚ) / 144115188075855872⟩], ![⟨(-190931565195673 : ℚ) / 576460752303423488, (-66733769977439 : ℚ) / 288230376151711744⟩, ⟨(-2958555869005839 : ℚ) / 1152921504606846976, (-2613918215093803 : ℚ) / 1152921504606846976⟩, ⟨(-2912591133502581 : ℚ) / 1152921504606846976, (-2572202422861877 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.N0ReturnTrace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
