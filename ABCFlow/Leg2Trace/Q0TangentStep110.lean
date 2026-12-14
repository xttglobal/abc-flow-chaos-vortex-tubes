/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState111
import ABCFlow.Leg2Data.Q0TangentState110
import ABCFlow.Leg2Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(3943673873835 : ℚ) / 288230376151711744, (265525036401 : ℚ) / 9007199254740992⟩, ⟨(-296657443834235 : ℚ) / 1152921504606846976, (-15644800236451 : ℚ) / 72057594037927936⟩, ⟨(-357442941498785 : ℚ) / 1152921504606846976, (-316417098407531 : ℚ) / 1152921504606846976⟩], ![⟨(86129017685843 : ℚ) / 576460752303423488, (243670970637685 : ℚ) / 1152921504606846976⟩, ⟨(-143047746285995 : ℚ) / 144115188075855872, (-952582445253619 : ℚ) / 1152921504606846976⟩, ⟨(-682905878791533 : ℚ) / 576460752303423488, (-605222994872563 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg2Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
