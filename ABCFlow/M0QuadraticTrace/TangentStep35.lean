/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState36
import ABCFlow.M0QuadraticData.TangentState35
import ABCFlow.M0QuadraticTrace.Step35

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step35 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(-18039635821155 : ℚ) / 1152921504606846976, (-15562384194511 : ℚ) / 1152921504606846976⟩, ⟨(857651143555 : ℚ) / 144115188075855872, (1052710175939 : ℚ) / 144115188075855872⟩, ⟨(-6431388318589 : ℚ) / 576460752303423488, (-11224448415177 : ℚ) / 1152921504606846976⟩], ![⟨(92445993691729 : ℚ) / 1152921504606846976, (105409479215907 : ℚ) / 1152921504606846976⟩, ⟨(684780809363633 : ℚ) / 1152921504606846976, (704270893638781 : ℚ) / 1152921504606846976⟩, ⟨(392131664224309 : ℚ) / 576460752303423488, (790639917922017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts M0QuadraticTrace.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
