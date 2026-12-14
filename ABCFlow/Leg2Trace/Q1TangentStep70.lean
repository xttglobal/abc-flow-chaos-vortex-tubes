/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState71
import ABCFlow.Leg2Data.Q1TangentState70
import ABCFlow.Leg2Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(145819262006581 : ℚ) / 576460752303423488, (167728352394439 : ℚ) / 576460752303423488⟩, ⟨(-40787378237821 : ℚ) / 144115188075855872, (-284817673902999 : ℚ) / 1152921504606846976⟩, ⟨(92330796071737 : ℚ) / 1152921504606846976, (36160165196769 : ℚ) / 288230376151711744⟩], ![⟨(1510139309336207 : ℚ) / 1152921504606846976, (1793687287556019 : ℚ) / 1152921504606846976⟩, ⟨(-2055931944777749 : ℚ) / 1152921504606846976, (-884724987158137 : ℚ) / 576460752303423488⟩, ⟨(939921262132377 : ℚ) / 1152921504606846976, (1235428561132983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg2Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
