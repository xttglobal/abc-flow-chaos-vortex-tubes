/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState41
import ABCFlow.Leg6Data.Q0TangentState40
import ABCFlow.Leg6Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(1937765271577 : ℚ) / 144115188075855872, (16017592551675 : ℚ) / 1152921504606846976⟩, ⟨(-6454205872087 : ℚ) / 288230376151711744, (-24344242586385 : ℚ) / 1152921504606846976⟩, ⟨(2980253258095 : ℚ) / 1152921504606846976, (5176869346113 : ℚ) / 1152921504606846976⟩], ![⟨(1967112455189 : ℚ) / 18014398509481984, (152627386035123 : ℚ) / 1152921504606846976⟩, ⟨(148802117826825 : ℚ) / 576460752303423488, (375985464217871 : ℚ) / 1152921504606846976⟩, ⟨(164694958917595 : ℚ) / 288230376151711744, (718026393274673 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg6Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
