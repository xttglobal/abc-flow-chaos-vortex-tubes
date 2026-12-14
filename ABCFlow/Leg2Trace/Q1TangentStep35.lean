/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState36
import ABCFlow.Leg2Data.Q1TangentState35
import ABCFlow.Leg2Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(16814861670671 : ℚ) / 1152921504606846976, (19452042208293 : ℚ) / 1152921504606846976⟩, ⟨(-9083247759757 : ℚ) / 1152921504606846976, (-7392785925285 : ℚ) / 1152921504606846976⟩, ⟨(12052830703497 : ℚ) / 1152921504606846976, (1717091493187 : ℚ) / 144115188075855872⟩], ![⟨(34619265026365 : ℚ) / 576460752303423488, (5354026929241 : ℚ) / 72057594037927936⟩, ⟨(-199518189430573 : ℚ) / 288230376151711744, (-396082096226283 : ℚ) / 576460752303423488⟩, ⟨(-670868182759621 : ℚ) / 1152921504606846976, (-654126043344575 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg2Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
