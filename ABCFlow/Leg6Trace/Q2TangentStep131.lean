/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState132
import ABCFlow.Leg6Data.Q2TangentState131
import ABCFlow.Leg6Trace.Q2Step131

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step131 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step131
  inputBox := box131
  outputBox := box132
  tubeBox := ![![⟨(-543743876043209 : ℚ) / 1152921504606846976, (-237070724239221 : ℚ) / 576460752303423488⟩, ⟨(111496448015929 : ℚ) / 288230376151711744, (509714725613301 : ℚ) / 1152921504606846976⟩, ⟨(-97564985149881 : ℚ) / 576460752303423488, (-54962337057253 : ℚ) / 576460752303423488⟩], ![⟨(1724435824739329 : ℚ) / 1152921504606846976, (1040251195691641 : ℚ) / 576460752303423488⟩, ⟨(-2500849293833471 : ℚ) / 1152921504606846976, (-66984376979487 : ℚ) / 36028797018963968⟩, ⟨(294828925934819 : ℚ) / 288230376151711744, (767256913875679 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step131_accepted : step131.check = true := by
  apply step131.check_of_parts ABCFlow.Leg6Trace.Q2.step131_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
