/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState41
import ABCFlow.Leg7Data.Q2TangentState40
import ABCFlow.Leg7Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(9104082879201 : ℚ) / 288230376151711744, (42388994599023 : ℚ) / 1152921504606846976⟩, ⟨(-6024000461321 : ℚ) / 288230376151711744, (-19896862796461 : ℚ) / 1152921504606846976⟩, ⟨(24741396016745 : ℚ) / 1152921504606846976, (28728242142943 : ℚ) / 1152921504606846976⟩], ![⟨(167026679280075 : ℚ) / 1152921504606846976, (199478297636155 : ℚ) / 1152921504606846976⟩, ⟨(-222315668345931 : ℚ) / 288230376151711744, (-110474944594927 : ℚ) / 144115188075855872⟩, ⟨(-79382066998407 : ℚ) / 144115188075855872, (-592511058117423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg7Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
