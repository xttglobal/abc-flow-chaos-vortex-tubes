/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState26
import ABCFlow.Leg4Data.Q0TangentState25
import ABCFlow.Leg4Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(954155872405 : ℚ) / 288230376151711744, (4335350494281 : ℚ) / 1152921504606846976⟩, ⟨(-785756552433 : ℚ) / 1152921504606846976, (-151270266239 : ℚ) / 288230376151711744⟩, ⟨(874013513257 : ℚ) / 288230376151711744, (3862565325251 : ℚ) / 1152921504606846976⟩], ![⟨(-31238595800705 : ℚ) / 1152921504606846976, (-23655311481429 : ℚ) / 1152921504606846976⟩, ⟨(-669006675801373 : ℚ) / 1152921504606846976, (-321984391954337 : ℚ) / 576460752303423488⟩, ⟨(-314253492350001 : ℚ) / 576460752303423488, (-302651698161713 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg4Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
