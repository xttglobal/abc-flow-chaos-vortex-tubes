/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState96
import ABCFlow.Leg4Data.Q1TangentState95
import ABCFlow.Leg4Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-96120638927395 : ℚ) / 576460752303423488, (-39406198569627 : ℚ) / 288230376151711744⟩, ⟨(-1118270658562189 : ℚ) / 1152921504606846976, (-1018147260281377 : ℚ) / 1152921504606846976⟩, ⟨(-1148635710880637 : ℚ) / 1152921504606846976, (-1050021686953659 : ℚ) / 1152921504606846976⟩], ![⟨(-667034945168417 : ℚ) / 1152921504606846976, (-139073169781023 : ℚ) / 288230376151711744⟩, ⟨(-3878387513788513 : ℚ) / 1152921504606846976, (-1757016639355015 : ℚ) / 576460752303423488⟩, ⟨(-3852019588297457 : ℚ) / 1152921504606846976, (-217770662703857 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg4Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
