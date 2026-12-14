/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState65
import ABCFlow.Leg7Data.Q3TangentState64
import ABCFlow.Leg7Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(374428566070873 : ℚ) / 576460752303423488, (782491852449359 : ℚ) / 1152921504606846976⟩, ⟨(-734911609071523 : ℚ) / 1152921504606846976, (-709904397615227 : ℚ) / 1152921504606846976⟩, ⟨(554734327810991 : ℚ) / 1152921504606846976, (147849887856621 : ℚ) / 288230376151711744⟩], ![⟨(3977658312020967 : ℚ) / 1152921504606846976, (4190903313721019 : ℚ) / 1152921504606846976⟩, ⟨(-4389892630327533 : ℚ) / 1152921504606846976, (-2106931251157943 : ℚ) / 576460752303423488⟩, ⟨(3280394332377479 : ℚ) / 1152921504606846976, (3449814440038803 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg7Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
