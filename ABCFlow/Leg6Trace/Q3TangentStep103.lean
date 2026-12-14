/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState104
import ABCFlow.Leg6Data.Q3TangentState103
import ABCFlow.Leg6Trace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-22735764464011 : ℚ) / 288230376151711744, (-77859374440109 : ℚ) / 1152921504606846976⟩, ⟨(-4392602263409 : ℚ) / 576460752303423488, (1462952820045 : ℚ) / 576460752303423488⟩, ⟨(-111808051849703 : ℚ) / 1152921504606846976, (-52528378385971 : ℚ) / 576460752303423488⟩], ![⟨(309419775628157 : ℚ) / 1152921504606846976, (367681698127887 : ℚ) / 1152921504606846976⟩, ⟨(-1114493421309269 : ℚ) / 1152921504606846976, (-548579279780207 : ℚ) / 576460752303423488⟩, ⟨(-324735557896905 : ℚ) / 576460752303423488, (-285572676163381 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg6Trace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
