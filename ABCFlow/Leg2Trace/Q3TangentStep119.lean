/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState120
import ABCFlow.Leg2Data.Q3TangentState119
import ABCFlow.Leg2Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(22400318405809 : ℚ) / 144115188075855872, (106698649269259 : ℚ) / 576460752303423488⟩, ⟨(8842471521071 : ℚ) / 576460752303423488, (61352054878175 : ℚ) / 1152921504606846976⟩, ⟨(-153824409353685 : ℚ) / 576460752303423488, (-70207374154647 : ℚ) / 288230376151711744⟩], ![⟨(53635641355633 : ℚ) / 72057594037927936, (256818703062289 : ℚ) / 288230376151711744⟩, ⟨(97803125401245 : ℚ) / 576460752303423488, (403854040701445 : ℚ) / 1152921504606846976⟩, ⟨(-1393251254077605 : ℚ) / 1152921504606846976, (-309307216239087 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg2Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
