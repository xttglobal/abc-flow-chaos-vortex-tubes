/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState22
import ABCFlow.Leg2Data.Q3TangentState21
import ABCFlow.Leg2Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(330156299181 : ℚ) / 144115188075855872, (2992593471837 : ℚ) / 1152921504606846976⟩, ⟨(-350126328223 : ℚ) / 1152921504606846976, (-156551576597 : ℚ) / 576460752303423488⟩, ⟨(1359296829571 : ℚ) / 576460752303423488, (2989111893589 : ℚ) / 1152921504606846976⟩], ![⟨(-31278464724415 : ℚ) / 576460752303423488, (-1622341257271 : ℚ) / 36028797018963968⟩, ⟨(-568848209687817 : ℚ) / 1152921504606846976, (-270548981746159 : ℚ) / 576460752303423488⟩, ⟨(-133036531474333 : ℚ) / 288230376151711744, (-505436423453055 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg2Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
