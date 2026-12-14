/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState13
import ABCFlow.Leg7Data.Q0TangentState12
import ABCFlow.Leg7Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(36731684713 : ℚ) / 72057594037927936, (796379259115 : ℚ) / 1152921504606846976⟩, ⟨(-1112949350731 : ℚ) / 1152921504606846976, (-236601895937 : ℚ) / 288230376151711744⟩, ⟨(1458585461631 : ℚ) / 1152921504606846976, (1530083401397 : ℚ) / 1152921504606846976⟩], ![⟨(-26118201547435 : ℚ) / 144115188075855872, (-184158996049403 : ℚ) / 1152921504606846976⟩, ⟨(-323836316794195 : ℚ) / 1152921504606846976, (-295378063434549 : ℚ) / 1152921504606846976⟩, ⟨(-74406725287691 : ℚ) / 288230376151711744, (-134417178168513 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg7Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
