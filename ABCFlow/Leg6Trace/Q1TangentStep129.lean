/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState130
import ABCFlow.Leg6Data.Q1TangentState129
import ABCFlow.Leg6Trace.Q1Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(-680166563016339 : ℚ) / 1152921504606846976, (-597025744153505 : ℚ) / 1152921504606846976⟩, ⟨(139249371399757 : ℚ) / 288230376151711744, (79219074967925 : ℚ) / 144115188075855872⟩, ⟨(-361852183817243 : ℚ) / 1152921504606846976, (-267748356412547 : ℚ) / 1152921504606846976⟩], ![⟨(2332842651955491 : ℚ) / 1152921504606846976, (2756041439707603 : ℚ) / 1152921504606846976⟩, ⟨(-198454991971167 : ℚ) / 72057594037927936, (-344409441626091 : ℚ) / 144115188075855872⟩, ⟨(14218686461361 : ℚ) / 9007199254740992, (2216161394989599 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg6Trace.Q1.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
