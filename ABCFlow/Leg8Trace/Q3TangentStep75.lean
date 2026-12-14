/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState76
import ABCFlow.Leg8Data.Q3TangentState75
import ABCFlow.Leg8Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(25368163393641 : ℚ) / 144115188075855872, (14189352261483 : ℚ) / 72057594037927936⟩, ⟨(-3799099160943 : ℚ) / 18014398509481984, (-227227278853759 : ℚ) / 1152921504606846976⟩, ⟨(-52116015308945 : ℚ) / 576460752303423488, (-63463953943587 : ℚ) / 1152921504606846976⟩], ![⟨(778390236598413 : ℚ) / 1152921504606846976, (229507781292055 : ℚ) / 288230376151711744⟩, ⟨(-611707682903837 : ℚ) / 576460752303423488, (-551108746437145 : ℚ) / 576460752303423488⟩, ⟨(-30056414032815 : ℚ) / 1152921504606846976, (78091997308239 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg8Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
