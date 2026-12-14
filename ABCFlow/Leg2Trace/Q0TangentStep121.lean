/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState122
import ABCFlow.Leg2Data.Q0TangentState121
import ABCFlow.Leg2Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(244399181577839 : ℚ) / 1152921504606846976, (290586368053637 : ℚ) / 1152921504606846976⟩, ⟨(102027208014165 : ℚ) / 1152921504606846976, (155037459989143 : ℚ) / 1152921504606846976⟩, ⟨(-186823889147921 : ℚ) / 576460752303423488, (-330721118069631 : ℚ) / 1152921504606846976⟩], ![⟨(573061535090199 : ℚ) / 576460752303423488, (687373304036431 : ℚ) / 576460752303423488⟩, ⟨(72563604044309 : ℚ) / 144115188075855872, (835442608675927 : ℚ) / 1152921504606846976⟩, ⟨(-859546889994235 : ℚ) / 576460752303423488, (-742794287025349 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg2Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
