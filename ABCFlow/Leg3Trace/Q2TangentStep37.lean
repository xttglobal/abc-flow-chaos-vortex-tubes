/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState38
import ABCFlow.Leg3Data.Q2TangentState37
import ABCFlow.Leg3Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(5239891562385 : ℚ) / 288230376151711744, (6081861264325 : ℚ) / 288230376151711744⟩, ⟨(-3149128801251 : ℚ) / 288230376151711744, (-5163320601139 : ℚ) / 576460752303423488⟩, ⟨(7312365160681 : ℚ) / 576460752303423488, (16819890878695 : ℚ) / 1152921504606846976⟩], ![⟨(12750790577699 : ℚ) / 144115188075855872, (123607446798605 : ℚ) / 1152921504606846976⟩, ⟨(-400746400821933 : ℚ) / 576460752303423488, (-399137177325131 : ℚ) / 576460752303423488⟩, ⟨(-635059527320285 : ℚ) / 1152921504606846976, (-607848237144277 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg3Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
