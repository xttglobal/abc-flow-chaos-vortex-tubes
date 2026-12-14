/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState59
import ABCFlow.Leg8Data.Q2TangentState58
import ABCFlow.Leg8Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(591480052464435 : ℚ) / 1152921504606846976, (10250105851205 : ℚ) / 18014398509481984⟩, ⟨(-36511694600311 : ℚ) / 72057594037927936, (-129917932639239 : ℚ) / 288230376151711744⟩, ⟨(227640731188963 : ℚ) / 576460752303423488, (506817201434577 : ℚ) / 1152921504606846976⟩], ![⟨(3054172409238019 : ℚ) / 1152921504606846976, (424986962478601 : ℚ) / 144115188075855872⟩, ⟨(-1732422554729591 : ℚ) / 576460752303423488, (-3123738568127985 : ℚ) / 1152921504606846976⟩, ⟨(1175301484594583 : ℚ) / 576460752303423488, (2676983207880625 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg8Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
