/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState120
import ABCFlow.Leg7Data.Q0TangentState119
import ABCFlow.Leg7Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(5683574315499 : ℚ) / 36028797018963968, (54618370075041 : ℚ) / 288230376151711744⟩, ⟨(-29374711954301 : ℚ) / 1152921504606846976, (19980968576947 : ℚ) / 1152921504606846976⟩, ⟨(-342542317449863 : ℚ) / 1152921504606846976, (-79572339630971 : ℚ) / 288230376151711744⟩], ![⟨(797169679522539 : ℚ) / 1152921504606846976, (962399410195245 : ℚ) / 1152921504606846976⟩, ⟨(-1119577117671 : ℚ) / 576460752303423488, (105190830634367 : ℚ) / 576460752303423488⟩, ⟨(-688437319740633 : ℚ) / 576460752303423488, (-619601856236687 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg7Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
