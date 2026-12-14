/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState53
import ABCFlow.Leg8Data.Q1TangentState52
import ABCFlow.Leg8Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(262815488234717 : ℚ) / 1152921504606846976, (153254236950617 : ℚ) / 576460752303423488⟩, ⟨(-245465699431991 : ℚ) / 1152921504606846976, (-3222196284441 : ℚ) / 18014398509481984⟩, ⟨(48607901726137 : ℚ) / 288230376151711744, (114412761756447 : ℚ) / 576460752303423488⟩], ![⟨(1330381929858453 : ℚ) / 1152921504606846976, (1561507100428461 : ℚ) / 1152921504606846976⟩, ⟨(-215295703897495 : ℚ) / 144115188075855872, (-763686028705925 : ℚ) / 576460752303423488⟩, ⟨(22045104365323 : ℚ) / 36028797018963968, (464020680057333 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg8Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
