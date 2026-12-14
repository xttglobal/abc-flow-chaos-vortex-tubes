/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState62
import ABCFlow.Leg6Data.Q1TangentState61
import ABCFlow.Leg6Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(-12522383344999 : ℚ) / 144115188075855872, (-21823118078141 : ℚ) / 288230376151711744⟩, ⟨(-33078748031007 : ℚ) / 288230376151711744, (-119106693185987 : ℚ) / 1152921504606846976⟩, ⟨(94411305430159 : ℚ) / 1152921504606846976, (13050574367393 : ℚ) / 144115188075855872⟩], ![⟨(-852286463689601 : ℚ) / 1152921504606846976, (-181726358532279 : ℚ) / 288230376151711744⟩, ⟨(-1304898282609615 : ℚ) / 1152921504606846976, (-291245048267619 : ℚ) / 288230376151711744⟩, ⟨(504858153084443 : ℚ) / 576460752303423488, (1093441991345225 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg6Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
