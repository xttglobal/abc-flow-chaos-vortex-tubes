/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState69
import ABCFlow.Leg7Data.Q0TangentState68
import ABCFlow.Leg7Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(32410885969445 : ℚ) / 72057594037927936, (584161320019915 : ℚ) / 1152921504606846976⟩, ⟨(-563050505741235 : ℚ) / 1152921504606846976, (-501437787180683 : ℚ) / 1152921504606846976⟩, ⟨(19187351233281 : ℚ) / 72057594037927936, (5912886372133 : ℚ) / 18014398509481984⟩], ![⟨(652501222587745 : ℚ) / 288230376151711744, (1497999042560467 : ℚ) / 576460752303423488⟩, ⟨(-410722007199415 : ℚ) / 144115188075855872, (-1452479665777337 : ℚ) / 576460752303423488⟩, ⟨(252607889427213 : ℚ) / 144115188075855872, (1195594779877939 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg7Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
