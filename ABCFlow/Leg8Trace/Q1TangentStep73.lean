/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState74
import ABCFlow.Leg8Data.Q1TangentState73
import ABCFlow.Leg8Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(121983641995183 : ℚ) / 576460752303423488, (69317589681071 : ℚ) / 288230376151711744⟩, ⟨(-69674390017981 : ℚ) / 288230376151711744, (-250290677807105 : ℚ) / 1152921504606846976⟩, ⟨(-6990773911687 : ℚ) / 288230376151711744, (9752372007817 : ℚ) / 576460752303423488⟩], ![⟨(502992200273793 : ℚ) / 576460752303423488, (1196866639194993 : ℚ) / 1152921504606846976⟩, ⟨(-1470228354456335 : ℚ) / 1152921504606846976, (-1284993858193171 : ℚ) / 1152921504606846976⟩, ⟨(313592741845827 : ℚ) / 1152921504606846976, (134820633499579 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg8Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
