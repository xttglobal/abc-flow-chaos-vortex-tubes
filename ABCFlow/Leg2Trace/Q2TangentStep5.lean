/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState6
import ABCFlow.Leg2Data.Q2TangentState5
import ABCFlow.Leg2Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-143099172467 : ℚ) / 288230376151711744, (-469839375915 : ℚ) / 1152921504606846976⟩, ⟨(-1866904558167 : ℚ) / 1152921504606846976, (-1816531641615 : ℚ) / 1152921504606846976⟩, ⟨(458755954671 : ℚ) / 576460752303423488, (265146528817 : ℚ) / 288230376151711744⟩], ![⟨(-365050714837913 : ℚ) / 1152921504606846976, (-351458293840227 : ℚ) / 1152921504606846976⟩, ⟨(-101487464821049 : ℚ) / 1152921504606846976, (-27456520589975 : ℚ) / 576460752303423488⟩, ⟨(-5970615238525 : ℚ) / 72057594037927936, (-36924228173049 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg2Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
