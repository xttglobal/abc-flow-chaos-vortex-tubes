/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState94
import ABCFlow.Leg8Data.Q2TangentState93
import ABCFlow.Leg8Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-103181371829035 : ℚ) / 576460752303423488, (-83753919925479 : ℚ) / 576460752303423488⟩, ⟨(-1162329977702277 : ℚ) / 1152921504606846976, (-65992513041653 : ℚ) / 72057594037927936⟩, ⟨(-18704954195453 : ℚ) / 18014398509481984, (-1092594210136519 : ℚ) / 1152921504606846976⟩], ![⟨(-88630693761873 : ℚ) / 144115188075855872, (-588624370433877 : ℚ) / 1152921504606846976⟩, ⟨(-3971432032918493 : ℚ) / 1152921504606846976, (-1798410905207251 : ℚ) / 576460752303423488⟩, ⟨(-3934063219152611 : ℚ) / 1152921504606846976, (-3556273469610607 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg8Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
