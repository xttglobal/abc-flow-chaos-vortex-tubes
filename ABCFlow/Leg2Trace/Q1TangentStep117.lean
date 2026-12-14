/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState118
import ABCFlow.Leg2Data.Q1TangentState117
import ABCFlow.Leg2Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(16425747960467 : ℚ) / 144115188075855872, (78553429563457 : ℚ) / 576460752303423488⟩, ⟨(-3329379426455 : ℚ) / 72057594037927936, (-15221412167965 : ℚ) / 1152921504606846976⟩, ⟨(-263134592595 : ℚ) / 1125899906842624, (-256670371271679 : ℚ) / 1152921504606846976⟩], ![⟨(160063621856585 : ℚ) / 288230376151711744, (764133187762949 : ℚ) / 1152921504606846976⟩, ⟨(-62603135476217 : ℚ) / 576460752303423488, (52505255493115 : ℚ) / 1152921504606846976⟩, ⟨(-292972679809671 : ℚ) / 288230376151711744, (-135549837734221 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg2Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
