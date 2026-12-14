/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState12
import ABCFlow.Leg8Data.Q3TangentState11
import ABCFlow.Leg8Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(101883419327 : ℚ) / 288230376151711744, (39118024591 : ℚ) / 72057594037927936⟩, ⟨(-1312435346641 : ℚ) / 1152921504606846976, (-1128274151065 : ℚ) / 1152921504606846976⟩, ⟨(1494551844567 : ℚ) / 1152921504606846976, (1556306020257 : ℚ) / 1152921504606846976⟩], ![⟨(-58807752150945 : ℚ) / 288230376151711744, (-104574707323473 : ℚ) / 576460752303423488⟩, ⟨(-297951447384637 : ℚ) / 1152921504606846976, (-269043165307019 : ℚ) / 1152921504606846976⟩, ⟨(-260904028320215 : ℚ) / 1152921504606846976, (-29011200578681 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg8Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
