/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState114
import ABCFlow.Leg2Data.Q1TangentState113
import ABCFlow.Leg2Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(62719871804395 : ℚ) / 1152921504606846976, (19984819774735 : ℚ) / 288230376151711744⟩, ⟨(-184898058824737 : ℚ) / 1152921504606846976, (-18451963356879 : ℚ) / 144115188075855872⟩, ⟨(-281809170326615 : ℚ) / 1152921504606846976, (-130179908387671 : ℚ) / 576460752303423488⟩], ![⟨(353467035893379 : ℚ) / 1152921504606846976, (107157272036427 : ℚ) / 288230376151711744⟩, ⟨(-346316490647319 : ℚ) / 576460752303423488, (-265097520277373 : ℚ) / 576460752303423488⟩, ⟨(-1118897816091185 : ℚ) / 1152921504606846976, (-1041054084584983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg2Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
