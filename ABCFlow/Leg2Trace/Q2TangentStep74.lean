/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState75
import ABCFlow.Leg2Data.Q2TangentState74
import ABCFlow.Leg2Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(190595383741667 : ℚ) / 1152921504606846976, (53675406042743 : ℚ) / 288230376151711744⟩, ⟨(-13878872772767 : ℚ) / 72057594037927936, (-203573188272593 : ℚ) / 1152921504606846976⟩, ⟨(-61325630086919 : ℚ) / 1152921504606846976, (-2961454788513 : ℚ) / 144115188075855872⟩], ![⟨(862137833051523 : ℚ) / 1152921504606846976, (1020904313507661 : ℚ) / 1152921504606846976⟩, ⟨(-79627391567 : ℚ) / 70368744177664, (-1157553779526103 : ℚ) / 1152921504606846976⟩, ⟨(59366345530825 : ℚ) / 576460752303423488, (19918836804245 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg2Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
