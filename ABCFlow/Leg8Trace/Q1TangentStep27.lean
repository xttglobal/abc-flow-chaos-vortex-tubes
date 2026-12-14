/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState28
import ABCFlow.Leg8Data.Q1TangentState27
import ABCFlow.Leg8Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(3204405841625 : ℚ) / 576460752303423488, (7301451098589 : ℚ) / 1152921504606846976⟩, ⟨(-423519942135 : ℚ) / 288230376151711744, (-654472318701 : ℚ) / 576460752303423488⟩, ⟨(5563575270741 : ℚ) / 1152921504606846976, (6165233611459 : ℚ) / 1152921504606846976⟩], ![⟨(-11654439686061 : ℚ) / 1152921504606846976, (-3782196098147 : ℚ) / 1152921504606846976⟩, ⟨(-179270476344905 : ℚ) / 288230376151711744, (-694147045380539 : ℚ) / 1152921504606846976⟩, ⟨(-664421459228391 : ℚ) / 1152921504606846976, (-40312268886247 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg8Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
