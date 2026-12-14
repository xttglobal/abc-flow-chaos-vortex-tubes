/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState140
import ABCFlow.Leg6Data.Q1TangentState139
import ABCFlow.Leg6Trace.Q1Step139

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step139 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step139
  inputBox := box139
  outputBox := box140
  tubeBox := ![![⟨(-253835731129957 : ℚ) / 1152921504606846976, (-14467151063043 : ℚ) / 72057594037927936⟩, ⟨(167996744599601 : ℚ) / 576460752303423488, (353780334222319 : ℚ) / 1152921504606846976⟩, ⟨(296191496127719 : ℚ) / 1152921504606846976, (87578698033259 : ℚ) / 288230376151711744⟩], ![⟨(253004304112607 : ℚ) / 576460752303423488, (19373585771471 : ℚ) / 36028797018963968⟩, ⟨(-625328507214233 : ℚ) / 576460752303423488, (-1195105966629747 : ℚ) / 1152921504606846976⟩, ⟨(-477657487219837 : ℚ) / 1152921504606846976, (-146287833134155 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step139_accepted : step139.check = true := by
  apply step139.check_of_parts ABCFlow.Leg6Trace.Q1.step139_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
