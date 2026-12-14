/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState87
import ABCFlow.Leg7Data.Q0TangentState86
import ABCFlow.Leg7Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(13995235822641 : ℚ) / 288230376151711744, (78451924746383 : ℚ) / 1152921504606846976⟩, ⟨(-241604365502951 : ℚ) / 576460752303423488, (-26605950630779 : ℚ) / 72057594037927936⟩, ⟨(-541287058988011 : ℚ) / 1152921504606846976, (-240819523187449 : ℚ) / 576460752303423488⟩], ![⟨(52691498593277 : ℚ) / 576460752303423488, (47371298450985 : ℚ) / 288230376151711744⟩, ⟨(-1806775502772095 : ℚ) / 1152921504606846976, (-803048956787649 : ℚ) / 576460752303423488⟩, ⟨(-867333234678547 : ℚ) / 576460752303423488, (-1505635627916363 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg7Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
