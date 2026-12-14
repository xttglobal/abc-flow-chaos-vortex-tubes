/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState64
import ABCFlow.Leg2Data.Q1TangentState63
import ABCFlow.Leg2Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(151857229180365 : ℚ) / 288230376151711744, (636857370720239 : ℚ) / 1152921504606846976⟩, ⟨(-598594237103773 : ℚ) / 1152921504606846976, (-576073627493163 : ℚ) / 1152921504606846976⟩, ⟨(112131302136451 : ℚ) / 288230376151711744, (480386584750483 : ℚ) / 1152921504606846976⟩], ![⟨(1762340670231565 : ℚ) / 576460752303423488, (1863100738490587 : ℚ) / 576460752303423488⟩, ⟨(-1956649847923081 : ℚ) / 576460752303423488, (-1871751174369097 : ℚ) / 576460752303423488⟩, ⟨(2912590090813471 : ℚ) / 1152921504606846976, (3074710323674153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg2Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
