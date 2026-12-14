/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState29
import ABCFlow.N0ReturnData.Q0TangentState28
import ABCFlow.N0ReturnTrace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(1721770028183 : ℚ) / 288230376151711744, (3931237554233 : ℚ) / 576460752303423488⟩, ⟨(-1030921647229 : ℚ) / 576460752303423488, (-801750899331 : ℚ) / 576460752303423488⟩, ⟨(5814999537197 : ℚ) / 1152921504606846976, (807361476027 : ℚ) / 144115188075855872⟩], ![⟨(-60883362491 : ℚ) / 18014398509481984, (532528770839 : ℚ) / 144115188075855872⟩, ⟨(-731383426682777 : ℚ) / 1152921504606846976, (-710631298393697 : ℚ) / 1152921504606846976⟩, ⟨(-673345586187833 : ℚ) / 1152921504606846976, (-328415400737211 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.N0ReturnTrace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
