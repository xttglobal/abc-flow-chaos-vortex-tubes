/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState121
import ABCFlow.Leg8Data.Q1TangentState120
import ABCFlow.Leg8Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(14827403714995 : ℚ) / 72057594037927936, (70779752125301 : ℚ) / 288230376151711744⟩, ⟨(62058776100357 : ℚ) / 1152921504606846976, (58705545272089 : ℚ) / 576460752303423488⟩, ⟨(-384794536786305 : ℚ) / 1152921504606846976, (-43103834031559 : ℚ) / 144115188075855872⟩], ![⟨(983942300699219 : ℚ) / 1152921504606846976, (147953396030007 : ℚ) / 144115188075855872⟩, ⟨(363333747574605 : ℚ) / 1152921504606846976, (595860433478509 : ℚ) / 1152921504606846976⟩, ⟨(-1538717772692903 : ℚ) / 1152921504606846976, (-1342196144747699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg8Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
