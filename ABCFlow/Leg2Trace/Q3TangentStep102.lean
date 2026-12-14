/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState103
import ABCFlow.Leg2Data.Q3TangentState102
import ABCFlow.Leg2Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-166035240676531 : ℚ) / 1152921504606846976, (-1074661929551 : ℚ) / 9007199254740992⟩, ⟨(-412253935043347 : ℚ) / 576460752303423488, (-365184053467781 : ℚ) / 576460752303423488⟩, ⟨(-886403271042601 : ℚ) / 1152921504606846976, (-790304648394043 : ℚ) / 1152921504606846976⟩], ![⟨(-541990720700139 : ℚ) / 1152921504606846976, (-26339526126547 : ℚ) / 72057594037927936⟩, ⟨(-3221259998068253 : ℚ) / 1152921504606846976, (-2841380420704947 : ℚ) / 1152921504606846976⟩, ⟨(-3356639584802279 : ℚ) / 1152921504606846976, (-2974791738440831 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg2Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
