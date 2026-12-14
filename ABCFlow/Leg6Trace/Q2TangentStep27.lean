/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState28
import ABCFlow.Leg6Data.Q2TangentState27
import ABCFlow.Leg6Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(-316644639475 : ℚ) / 72057594037927936, (-524880919901 : ℚ) / 288230376151711744⟩, ⟨(-41038664933603 : ℚ) / 1152921504606846976, (-9732273075959 : ℚ) / 288230376151711744⟩, ⟨(-4679535327811 : ℚ) / 288230376151711744, (-8336266651205 : ℚ) / 576460752303423488⟩], ![⟨(-311248675603133 : ℚ) / 1152921504606846976, (-75792021041913 : ℚ) / 288230376151711744⟩, ⟨(243824904048535 : ℚ) / 288230376151711744, (1067224846579739 : ℚ) / 1152921504606846976⟩, ⟨(1193858534839025 : ℚ) / 1152921504606846976, (161373655269433 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg6Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
