/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState101
import ABCFlow.Leg6Data.Q3TangentState100
import ABCFlow.Leg6Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-58021375672321 : ℚ) / 1152921504606846976, (-24993209872963 : ℚ) / 576460752303423488⟩, ⟨(-2117550007189 : ℚ) / 72057594037927936, (-13287935310769 : ℚ) / 576460752303423488⟩, ⟨(-95538998889801 : ℚ) / 1152921504606846976, (-45931551402265 : ℚ) / 576460752303423488⟩], ![⟨(188784463749251 : ℚ) / 1152921504606846976, (224642451555955 : ℚ) / 1152921504606846976⟩, ⟨(-1086995392252453 : ℚ) / 1152921504606846976, (-67592488336727 : ℚ) / 72057594037927936⟩, ⟨(-102334330161509 : ℚ) / 144115188075855872, (-768207895116721 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg6Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
