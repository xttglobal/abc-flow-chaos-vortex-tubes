/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState26
import ABCFlow.Leg3Data.Q3TangentState25
import ABCFlow.Leg3Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(1013231836081 : ℚ) / 288230376151711744, (2301585888343 : ℚ) / 576460752303423488⟩, ⟨(-825302748669 : ℚ) / 1152921504606846976, (-634151125709 : ℚ) / 1152921504606846976⟩, ⟨(3719604496825 : ℚ) / 1152921504606846976, (1027119120947 : ℚ) / 288230376151711744⟩], ![⟨(-3436148976179 : ℚ) / 144115188075855872, (-19430874415463 : ℚ) / 1152921504606846976⟩, ⟨(-670795753669097 : ℚ) / 1152921504606846976, (-645463666777305 : ℚ) / 1152921504606846976⟩, ⟨(-312864183318351 : ℚ) / 576460752303423488, (-602759160465009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg3Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
