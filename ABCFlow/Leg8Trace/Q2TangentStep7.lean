/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState8
import ABCFlow.Leg8Data.Q2TangentState7
import ABCFlow.Leg8Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-390680575475 : ℚ) / 1152921504606846976, (-211293992343 : ℚ) / 1152921504606846976⟩, ⟨(-988393928251 : ℚ) / 576460752303423488, (-1832608538473 : ℚ) / 1152921504606846976⟩, ⟨(1271279412055 : ℚ) / 1152921504606846976, (1363991730729 : ℚ) / 1152921504606846976⟩], ![⟨(-333187275351569 : ℚ) / 1152921504606846976, (-310650272889183 : ℚ) / 1152921504606846976⟩, ⟨(-22283177254541 : ℚ) / 144115188075855872, (-17250233314497 : ℚ) / 144115188075855872⟩, ⟨(-147248989303897 : ℚ) / 1152921504606846976, (-30107857236283 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg8Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
