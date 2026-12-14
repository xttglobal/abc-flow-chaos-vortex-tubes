/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState91
import ABCFlow.Leg7Data.Q1TangentState90
import ABCFlow.Leg7Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-15914139414433 : ℚ) / 288230376151711744, (-13651149660867 : ℚ) / 576460752303423488⟩, ⟨(-202055656613809 : ℚ) / 288230376151711744, (-355006897104265 : ℚ) / 576460752303423488⟩, ⟨(-855014448317687 : ℚ) / 1152921504606846976, (-190462136024275 : ℚ) / 288230376151711744⟩], ![⟨(-74012887409657 : ℚ) / 288230376151711744, (-21979017405689 : ℚ) / 144115188075855872⟩, ⟨(-2923666161279831 : ℚ) / 1152921504606846976, (-1284195027765269 : ℚ) / 576460752303423488⟩, ⟨(-1436259637674869 : ℚ) / 576460752303423488, (-39391333219551 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg7Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
