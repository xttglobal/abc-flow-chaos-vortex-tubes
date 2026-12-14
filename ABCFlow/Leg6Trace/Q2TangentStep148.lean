/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState149
import ABCFlow.Leg6Data.Q2TangentState148
import ABCFlow.Leg6Trace.Q2Step148

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step148 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step148
  inputBox := box148
  outputBox := box149
  tubeBox := ![![⟨(-18759966489197 : ℚ) / 576460752303423488, (1531190053343 : ℚ) / 288230376151711744⟩, ⟨(102631145199271 : ℚ) / 144115188075855872, (117773345850477 : ℚ) / 144115188075855872⟩, ⟨(228630814216379 : ℚ) / 288230376151711744, (1031112336137321 : ℚ) / 1152921504606846976⟩], ![⟨(-183815603000125 : ℚ) / 1152921504606846976, (-39388124123723 : ℚ) / 576460752303423488⟩, ⟨(-1243930076168253 : ℚ) / 576460752303423488, (-2164617008140979 : ℚ) / 1152921504606846976⟩, ⟨(-2308495627653995 : ℚ) / 1152921504606846976, (-493475638187761 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step148_accepted : step148.check = true := by
  apply step148.check_of_parts ABCFlow.Leg6Trace.Q2.step148_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
