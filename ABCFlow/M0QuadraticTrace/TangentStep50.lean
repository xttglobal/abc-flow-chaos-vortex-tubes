/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState51
import ABCFlow.M0QuadraticData.TangentState50
import ABCFlow.M0QuadraticTrace.Step50

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step50 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(-185806578988933 : ℚ) / 1152921504606846976, (-19768735596307 : ℚ) / 144115188075855872⟩, ⟨(56439834346197 : ℚ) / 576460752303423488, (134802808117173 : ℚ) / 1152921504606846976⟩, ⟨(-18385260390677 : ℚ) / 144115188075855872, (-15391974582787 : ℚ) / 144115188075855872⟩], ![⟨(3371501451263 : ℚ) / 4503599627370496, (1032377716363069 : ℚ) / 1152921504606846976⟩, ⟨(-426360589236061 : ℚ) / 1152921504606846976, (-254175128826765 : ℚ) / 1152921504606846976⟩, ⟨(574346017735829 : ℚ) / 576460752303423488, (1276832355075691 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts M0QuadraticTrace.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
