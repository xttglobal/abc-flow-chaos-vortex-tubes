/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState3
import ABCFlow.Leg4Trace.Q1TangentStep1
import ABCFlow.Leg4Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-159934907751 : ℚ) / 288230376151711744, (-611830168685 : ℚ) / 1152921504606846976⟩, ⟨(-1622367699821 : ℚ) / 1152921504606846976, (-386519349027 : ℚ) / 288230376151711744⟩, ⟨(364743940729 : ℚ) / 1152921504606846976, (68711242043 : ℚ) / 144115188075855872⟩], ![⟨(-378477553027451 : ℚ) / 1152921504606846976, (-188211829423117 : ℚ) / 576460752303423488⟩, ⟨(19407631515979 : ℚ) / 576460752303423488, (43678721792591 : ℚ) / 576460752303423488⟩, ⟨(-39661043101153 : ℚ) / 1152921504606846976, (-12751367349179 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg4Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
