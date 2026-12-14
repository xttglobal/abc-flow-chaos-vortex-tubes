/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState35
import ABCFlow.Leg8Data.Q1TangentState34
import ABCFlow.Leg8Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(8287814543881 : ℚ) / 576460752303423488, (19137628726935 : ℚ) / 1152921504606846976⟩, ⟨(-4192446536955 : ℚ) / 576460752303423488, (-3396893983343 : ℚ) / 576460752303423488⟩, ⟨(6046607743749 : ℚ) / 576460752303423488, (6858522495377 : ℚ) / 576460752303423488⟩], ![⟨(13729457173191 : ℚ) / 288230376151711744, (34603772629779 : ℚ) / 576460752303423488⟩, ⟨(-12520073026829 : ℚ) / 18014398509481984, (-198294345985545 : ℚ) / 288230376151711744⟩, ⟨(-689140321287867 : ℚ) / 1152921504606846976, (-338911894906195 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg8Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
