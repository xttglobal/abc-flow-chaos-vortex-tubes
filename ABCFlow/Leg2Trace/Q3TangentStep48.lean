/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState49
import ABCFlow.Leg2Data.Q3TangentState48
import ABCFlow.Leg2Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(123147454467749 : ℚ) / 1152921504606846976, (36099222840257 : ℚ) / 288230376151711744⟩, ⟨(-53170255499115 : ℚ) / 576460752303423488, (-44285493971773 : ℚ) / 576460752303423488⟩, ⟨(87770461420609 : ℚ) / 1152921504606846976, (51962289843377 : ℚ) / 576460752303423488⟩], ![⟨(349680713218961 : ℚ) / 576460752303423488, (413588346471677 : ℚ) / 576460752303423488⟩, ⟨(-567286638631581 : ℚ) / 576460752303423488, (-1046737370051789 : ℚ) / 1152921504606846976⟩, ⟨(36437323318851 : ℚ) / 576460752303423488, (102643880710301 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg2Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
