/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState73
import ABCFlow.M0QuadraticData.TangentState72
import ABCFlow.M0QuadraticTrace.Step72

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step72 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(-121126921792653 : ℚ) / 288230376151711744, (-29914562472859 : ℚ) / 72057594037927936⟩, ⟨(316756147369481 : ℚ) / 1152921504606846976, (20137047559089 : ℚ) / 72057594037927936⟩, ⟨(-475960564902611 : ℚ) / 1152921504606846976, (-235174836113757 : ℚ) / 576460752303423488⟩], ![⟨(2573786598042919 : ℚ) / 1152921504606846976, (2600090231274509 : ℚ) / 1152921504606846976⟩, ⟨(-2117678772565343 : ℚ) / 1152921504606846976, (-1050521527341605 : ℚ) / 576460752303423488⟩, ⟨(2864863196391353 : ℚ) / 1152921504606846976, (1444831993336259 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts M0QuadraticTrace.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
