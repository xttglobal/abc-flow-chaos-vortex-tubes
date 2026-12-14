/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState72
import ABCFlow.Leg8Data.Q2TangentState71
import ABCFlow.Leg8Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(303240341520417 : ℚ) / 1152921504606846976, (87102510375243 : ℚ) / 288230376151711744⟩, ⟨(-340819047729099 : ℚ) / 1152921504606846976, (-4667571487445 : ℚ) / 18014398509481984⟩, ⟨(61364518391129 : ℚ) / 1152921504606846976, (58884029620141 : ℚ) / 576460752303423488⟩], ![⟨(1344383396238187 : ℚ) / 1152921504606846976, (800870370444085 : ℚ) / 576460752303423488⟩, ⟨(-1866568028062861 : ℚ) / 1152921504606846976, (-200967959248925 : ℚ) / 144115188075855872⟩, ⟨(183428597005891 : ℚ) / 288230376151711744, (1974838399901 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg8Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
