/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState41
import ABCFlow.Leg4Data.Q1TangentState40
import ABCFlow.Leg4Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(7746421211047 : ℚ) / 288230376151711744, (36124847114089 : ℚ) / 1152921504606846976⟩, ⟨(-2644428216941 : ℚ) / 144115188075855872, (-17470040365807 : ℚ) / 1152921504606846976⟩, ⟨(21256556466163 : ℚ) / 1152921504606846976, (3095874136459 : ℚ) / 144115188075855872⟩], ![⟨(142300565410681 : ℚ) / 1152921504606846976, (170691563280637 : ℚ) / 1152921504606846976⟩, ⟨(-98019635583803 : ℚ) / 144115188075855872, (-195542600730837 : ℚ) / 288230376151711744⟩, ⟨(-561016624375285 : ℚ) / 1152921504606846976, (-16256055159453 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg4Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
