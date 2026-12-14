/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState107
import ABCFlow.Leg6Data.Q0TangentState106
import ABCFlow.Leg6Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-145000119240557 : ℚ) / 1152921504606846976, (-61832083758835 : ℚ) / 576460752303423488⟩, ⟨(32084671995377 : ℚ) / 1152921504606846976, (50925103472023 : ℚ) / 1152921504606846976⟩, ⟨(-142561876995633 : ℚ) / 1152921504606846976, (-129810247228533 : ℚ) / 1152921504606846976⟩], ![⟨(505543399429249 : ℚ) / 1152921504606846976, (300412870006677 : ℚ) / 576460752303423488⟩, ⟨(-150904074102949 : ℚ) / 144115188075855872, (-72458284215281 : ℚ) / 72057594037927936⟩, ⟨(-389701994004267 : ℚ) / 1152921504606846976, (-274620252566433 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg6Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
