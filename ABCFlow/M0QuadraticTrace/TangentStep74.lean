/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState75
import ABCFlow.M0QuadraticData.TangentState74
import ABCFlow.M0QuadraticTrace.Step74

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step74 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(-241463697735901 : ℚ) / 576460752303423488, (-118891050111389 : ℚ) / 288230376151711744⟩, ⟨(313418633488169 : ℚ) / 1152921504606846976, (160238422016751 : ℚ) / 576460752303423488⟩, ⟨(-474482676866609 : ℚ) / 1152921504606846976, (-233736668848497 : ℚ) / 576460752303423488⟩], ![⟨(159705901564443 : ℚ) / 72057594037927936, (323816908349707 : ℚ) / 144115188075855872⟩, ⟨(-527106247738575 : ℚ) / 288230376151711744, (-1041584331719239 : ℚ) / 576460752303423488⟩, ⟨(2846682256935859 : ℚ) / 1152921504606846976, (720066427156645 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts M0QuadraticTrace.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
