/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState116
import ABCFlow.Leg3Data.Q1TangentState115
import ABCFlow.Leg3Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(43698310641031 : ℚ) / 576460752303423488, (106259555954505 : ℚ) / 1152921504606846976⟩, ⟨(-117350910999075 : ℚ) / 1152921504606846976, (-10449494800899 : ℚ) / 144115188075855872⟩, ⟨(-124571306029183 : ℚ) / 576460752303423488, (-238717080289613 : ℚ) / 1152921504606846976⟩], ![⟨(470243611589465 : ℚ) / 1152921504606846976, (280959632756489 : ℚ) / 576460752303423488⟩, ⟨(-433475678616481 : ℚ) / 1152921504606846976, (-271848334721425 : ℚ) / 1152921504606846976⟩, ⟨(-536427503998475 : ℚ) / 576460752303423488, (-32408370600711 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg3Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
