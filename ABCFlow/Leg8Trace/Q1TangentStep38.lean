/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState39
import ABCFlow.Leg8Data.Q1TangentState38
import ABCFlow.Leg8Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(7426806785395 : ℚ) / 288230376151711744, (34528557830879 : ℚ) / 1152921504606846976⟩, ⟨(-18648957581551 : ℚ) / 1152921504606846976, (-15331064046397 : ℚ) / 1152921504606846976⟩, ⟨(10263117132679 : ℚ) / 576460752303423488, (11851757116279 : ℚ) / 576460752303423488⟩], ![⟨(15612378597467 : ℚ) / 144115188075855872, (150317448212287 : ℚ) / 1152921504606846976⟩, ⟨(-405934297431827 : ℚ) / 576460752303423488, (-808497209911315 : ℚ) / 1152921504606846976⟩, ⟨(-614599681848931 : ℚ) / 1152921504606846976, (-581665134359649 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg8Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
