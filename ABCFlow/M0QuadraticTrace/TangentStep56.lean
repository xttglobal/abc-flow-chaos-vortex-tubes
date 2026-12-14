/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState57
import ABCFlow.M0QuadraticData.TangentState56
import ABCFlow.M0QuadraticTrace.Step56

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step56 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(-225581217294657 : ℚ) / 576460752303423488, (-196998501166899 : ℚ) / 576460752303423488⟩, ⟨(303254763721075 : ℚ) / 1152921504606846976, (87554393869967 : ℚ) / 288230376151711744⟩, ⟨(-196719240957437 : ℚ) / 576460752303423488, (-338067455048859 : ℚ) / 1152921504606846976⟩], ![⟨(2186906686156955 : ℚ) / 1152921504606846976, (636185888615417 : ℚ) / 288230376151711744⟩, ⟨(-1899131952145523 : ℚ) / 1152921504606846976, (-780211131680325 : ℚ) / 576460752303423488⟩, ⟨(286067481104069 : ℚ) / 144115188075855872, (1313049636070847 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts M0QuadraticTrace.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
