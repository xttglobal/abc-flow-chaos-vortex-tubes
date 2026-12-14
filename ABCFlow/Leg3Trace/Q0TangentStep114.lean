/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState115
import ABCFlow.Leg3Data.Q0TangentState114
import ABCFlow.Leg3Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(9028066609265 : ℚ) / 144115188075855872, (89467304039103 : ℚ) / 1152921504606846976⟩, ⟨(-148088022575363 : ℚ) / 1152921504606846976, (-28452650195849 : ℚ) / 288230376151711744⟩, ⟨(-128386799681031 : ℚ) / 576460752303423488, (-120596417081141 : ℚ) / 576460752303423488⟩], ![⟨(403679056240853 : ℚ) / 1152921504606846976, (242417554353783 : ℚ) / 576460752303423488⟩, ⟨(-283980280119077 : ℚ) / 576460752303423488, (-102290483137335 : ℚ) / 288230376151711744⟩, ⟨(-1082411674882951 : ℚ) / 1152921504606846976, (-256250592295017 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg3Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
