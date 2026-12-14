/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState77
import ABCFlow.Leg7Data.Q2TangentState76
import ABCFlow.Leg7Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(107242141055229 : ℚ) / 576460752303423488, (240169282775395 : ℚ) / 1152921504606846976⟩, ⟨(-258069967816761 : ℚ) / 1152921504606846976, (-120546063026753 : ℚ) / 576460752303423488⟩, ⟨(-54919878888709 : ℚ) / 576460752303423488, (-66556342003819 : ℚ) / 1152921504606846976⟩], ![⟨(106553855574923 : ℚ) / 144115188075855872, (1007039311987001 : ℚ) / 1152921504606846976⟩, ⟨(-673313086059911 : ℚ) / 576460752303423488, (-151609753049181 : ℚ) / 144115188075855872⟩, ⟨(-17728882757761 : ℚ) / 576460752303423488, (21192904219433 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg7Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
