/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState118
import ABCFlow.Leg3Data.Q1TangentState117
import ABCFlow.Leg3Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(61124553998181 : ℚ) / 576460752303423488, (73061931766181 : ℚ) / 576460752303423488⟩, ⟨(-27522344614785 : ℚ) / 576460752303423488, (-19178545507803 : ℚ) / 1152921504606846976⟩, ⟨(-254820140584407 : ℚ) / 1152921504606846976, (-243670905501485 : ℚ) / 1152921504606846976⟩], ![⟨(626107201826515 : ℚ) / 1152921504606846976, (746742055401859 : ℚ) / 1152921504606846976⟩, ⟨(-73420259499977 : ℚ) / 576460752303423488, (14437225615365 : ℚ) / 576460752303423488⟩, ⟨(-145091014823049 : ℚ) / 144115188075855872, (-539205000021645 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg3Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
