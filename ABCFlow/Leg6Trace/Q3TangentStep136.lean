/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState137
import ABCFlow.Leg6Data.Q3TangentState136
import ABCFlow.Leg6Trace.Q3Step136

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step136 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step136
  inputBox := box136
  outputBox := box137
  tubeBox := ![![⟨(-162593724075153 : ℚ) / 576460752303423488, (-292090756126751 : ℚ) / 1152921504606846976⟩, ⟨(324295363391615 : ℚ) / 1152921504606846976, (85656037974217 : ℚ) / 288230376151711744⟩, ⟨(135719383491609 : ℚ) / 1152921504606846976, (97281770286039 : ℚ) / 576460752303423488⟩], ![⟨(803506480316939 : ℚ) / 1152921504606846976, (978398678750533 : ℚ) / 1152921504606846976⟩, ⟨(-1459926059203547 : ℚ) / 1152921504606846976, (-654868287173305 : ℚ) / 576460752303423488⟩, ⟨(6703670805299 : ℚ) / 288230376151711744, (31087322796001 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step136_accepted : step136.check = true := by
  apply step136.check_of_parts ABCFlow.Leg6Trace.Q3.step136_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
