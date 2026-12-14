/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState59
import ABCFlow.Leg7Data.Q0TangentState58
import ABCFlow.Leg7Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(280912473779125 : ℚ) / 576460752303423488, (157414178296583 : ℚ) / 288230376151711744⟩, ⟨(-552771146408151 : ℚ) / 1152921504606846976, (-484942529421753 : ℚ) / 1152921504606846976⟩, ⟨(430717827850935 : ℚ) / 1152921504606846976, (121250064059643 : ℚ) / 288230376151711744⟩], ![⟨(2988831337431309 : ℚ) / 1152921504606846976, (3364577975078689 : ℚ) / 1152921504606846976⟩, ⟨(-428955023717393 : ℚ) / 144115188075855872, (-765412925786257 : ℚ) / 288230376151711744⟩, ⟨(1117121027371231 : ℚ) / 576460752303423488, (2587934415264427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg7Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
