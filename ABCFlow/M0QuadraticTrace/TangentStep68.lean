/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState69
import ABCFlow.M0QuadraticData.TangentState68
import ABCFlow.M0QuadraticTrace.Step68

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step68 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(-127097406442357 : ℚ) / 288230376151711744, (-30651399687889 : ℚ) / 72057594037927936⟩, ⟨(329530228833507 : ℚ) / 1152921504606846976, (347973140525239 : ℚ) / 1152921504606846976⟩, ⟨(-498273285674813 : ℚ) / 1152921504606846976, (-481355044449305 : ℚ) / 1152921504606846976⟩], ![⟨(1322392764879677 : ℚ) / 576460752303423488, (2744329649485267 : ℚ) / 1152921504606846976⟩, ⟨(-2256213435139991 : ℚ) / 1152921504606846976, (-2169245775005209 : ℚ) / 1152921504606846976⟩, ⟨(1467250710538947 : ℚ) / 576460752303423488, (3031019650852227 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts M0QuadraticTrace.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
