/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState169
import ABCFlow.Leg6Data.Q1TangentState168
import ABCFlow.Leg6Trace.Q1Step168

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step168 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step168
  inputBox := box168
  outputBox := box169
  tubeBox := ![![⟨(29918003348125 : ℚ) / 1152921504606846976, (4389268088429 : ℚ) / 72057594037927936⟩, ⟨(162432991144361 : ℚ) / 288230376151711744, (190936119597969 : ℚ) / 288230376151711744⟩, ⟨(720881927390749 : ℚ) / 1152921504606846976, (839450511292179 : ℚ) / 1152921504606846976⟩], ![⟨(48890527766685 : ℚ) / 1152921504606846976, (159832425745163 : ℚ) / 1152921504606846976⟩, ⟨(-990070253892709 : ℚ) / 576460752303423488, (-1662600238520915 : ℚ) / 1152921504606846976⟩, ⟨(-498273123423559 : ℚ) / 288230376151711744, (-1679427039917027 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step168_accepted : step168.check = true := by
  apply step168.check_of_parts ABCFlow.Leg6Trace.Q1.step168_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
