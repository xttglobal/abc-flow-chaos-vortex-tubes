/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState72
import ABCFlow.M0QuadraticData.TangentState71
import ABCFlow.M0QuadraticTrace.Step71

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step71 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(-60761878415281 : ℚ) / 144115188075855872, (-119854336285603 : ℚ) / 288230376151711744⟩, ⟨(317608744202651 : ℚ) / 1152921504606846976, (161957600759375 : ℚ) / 576460752303423488⟩, ⟨(-477447422286745 : ℚ) / 1152921504606846976, (-471083025953371 : ℚ) / 1152921504606846976⟩], ![⟨(322314097294905 : ℚ) / 144115188075855872, (652418094749263 : ℚ) / 288230376151711744⟩, ⟨(-265867748680115 : ℚ) / 144115188075855872, (-2105600785483051 : ℚ) / 1152921504606846976⟩, ⟨(2869507686941315 : ℚ) / 1152921504606846976, (362385157237273 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts M0QuadraticTrace.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
