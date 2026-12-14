/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState69
import ABCFlow.N0ReturnData.Q2TangentState68
import ABCFlow.N0ReturnTrace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(99902375445117 : ℚ) / 288230376151711744, (227991686802091 : ℚ) / 576460752303423488⟩, ⟨(-440380221145921 : ℚ) / 1152921504606846976, (-48381242179321 : ℚ) / 144115188075855872⟩, ⟨(51361523309413 : ℚ) / 288230376151711744, (133789239284853 : ℚ) / 576460752303423488⟩], ![⟨(2031072122648591 : ℚ) / 1152921504606846976, (148207037336885 : ℚ) / 72057594037927936⟩, ⟨(-2635027197313557 : ℚ) / 1152921504606846976, (-574012561908809 : ℚ) / 288230376151711744⟩, ⟨(1497082171072843 : ℚ) / 1152921504606846976, (1827652060057959 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.N0ReturnTrace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
