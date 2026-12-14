/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep9
import ABCFlow.M0QuadraticTrace.Step10

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-2099413 : ℚ) / 1152921504606846976, (524853 : ℚ) / 288230376151711744⟩, ⟨(-827645 : ℚ) / 576460752303423488, (827645 : ℚ) / 576460752303423488⟩, ⟨(-1194103 : ℚ) / 1152921504606846976, (597051 : ℚ) / 576460752303423488⟩], ![⟨(-72032927 : ℚ) / 144115188075855872, (576263413 : ℚ) / 1152921504606846976⟩, ⟨(-227940133 : ℚ) / 576460752303423488, (113970067 : ℚ) / 288230376151711744⟩, ⟨(-41209409 : ℚ) / 144115188075855872, (82418817 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨M0QuadraticTrace.state11, box11⟩

def step10 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(-77350097947 : ℚ) / 288230376151711744, (-33454844743 : ℚ) / 288230376151711744⟩, ⟨(133208459251 : ℚ) / 144115188075855872, (1209596139303 : ℚ) / 1152921504606846976⟩, ⟨(-1163150590759 : ℚ) / 1152921504606846976, (-562652959599 : ℚ) / 576460752303423488⟩], ![⟨(14819042042733 : ℚ) / 72057594037927936, (131065621844979 : ℚ) / 576460752303423488⟩, ⟨(231743564621039 : ℚ) / 1152921504606846976, (65927277400995 : ℚ) / 288230376151711744⟩, ⟨(211688182718215 : ℚ) / 1152921504606846976, (120539934073483 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts M0QuadraticTrace.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
