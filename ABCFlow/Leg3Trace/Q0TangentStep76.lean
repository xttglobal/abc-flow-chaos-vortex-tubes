/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState77
import ABCFlow.Leg3Data.Q0TangentState76
import ABCFlow.Leg3Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(4755820821239 : ℚ) / 36028797018963968, (168830917923905 : ℚ) / 1152921504606846976⟩, ⟨(-23844523000315 : ℚ) / 144115188075855872, (-45650458756443 : ℚ) / 288230376151711744⟩, ⟨(-57007697746231 : ℚ) / 576460752303423488, (-10342608282313 : ℚ) / 144115188075855872⟩], ![⟨(166402918811221 : ℚ) / 288230376151711744, (780983524291263 : ℚ) / 1152921504606846976⟩, ⟨(-1105985854985453 : ℚ) / 1152921504606846976, (-1016260377533145 : ℚ) / 1152921504606846976⟩, ⟨(-10798343710085 : ℚ) / 72057594037927936, (-1650870343659 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg3Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
