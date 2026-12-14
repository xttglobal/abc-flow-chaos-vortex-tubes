/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState10
import ABCFlow.Leg2Data.Q0TangentState9
import ABCFlow.Leg2Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-14033194925 : ℚ) / 1152921504606846976, (170748027385 : ℚ) / 1152921504606846976⟩, ⟨(-1460162942517 : ℚ) / 1152921504606846976, (-1299564638413 : ℚ) / 1152921504606846976⟩, ⟨(612563242483 : ℚ) / 576460752303423488, (1269233956607 : ℚ) / 1152921504606846976⟩], ![⟨(-17924112708151 : ℚ) / 72057594037927936, (-32561038168051 : ℚ) / 144115188075855872⟩, ⟨(-242434719140593 : ℚ) / 1152921504606846976, (-208978207862593 : ℚ) / 1152921504606846976⟩, ⟨(-202699008565119 : ℚ) / 1152921504606846976, (-173904623948513 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg2Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
