/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState47
import ABCFlow.Leg2Data.Q1TangentState46
import ABCFlow.Leg2Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(89793136143701 : ℚ) / 1152921504606846976, (13156939104035 : ℚ) / 144115188075855872⟩, ⟨(-73907912643329 : ℚ) / 1152921504606846976, (-15359217868595 : ℚ) / 288230376151711744⟩, ⟨(15718607415925 : ℚ) / 288230376151711744, (37175587550647 : ℚ) / 576460752303423488⟩], ![⟨(499335735767051 : ℚ) / 1152921504606846976, (295778532664509 : ℚ) / 576460752303423488⟩, ⟨(-978407431753203 : ℚ) / 1152921504606846976, (-231247732659381 : ℚ) / 288230376151711744⟩, ⟨(-143201237181365 : ℚ) / 1152921504606846976, (-42049453406467 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg2Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
