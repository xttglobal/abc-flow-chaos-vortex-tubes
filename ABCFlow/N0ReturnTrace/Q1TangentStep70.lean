/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState71
import ABCFlow.N0ReturnData.Q1TangentState70
import ABCFlow.N0ReturnTrace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(312807908261969 : ℚ) / 1152921504606846976, (179923867465965 : ℚ) / 576460752303423488⟩, ⟨(-87502152748661 : ℚ) / 288230376151711744, (-152739494877051 : ℚ) / 576460752303423488⟩, ⟨(98658131928077 : ℚ) / 1152921504606846976, (38705228423229 : ℚ) / 288230376151711744⟩], ![⟨(754922906638293 : ℚ) / 576460752303423488, (224200178387191 : ℚ) / 144115188075855872⟩, ⟨(-1028070240836043 : ℚ) / 576460752303423488, (-1769462588066845 : ℚ) / 1152921504606846976⟩, ⟨(58653019037145 : ℚ) / 72057594037927936, (617106484092817 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.N0ReturnTrace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
