/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState123
import ABCFlow.Leg3Data.Q2TangentState122
import ABCFlow.Leg3Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(132626936639401 : ℚ) / 576460752303423488, (78717453865391 : ℚ) / 288230376151711744⟩, ⟨(135625701728501 : ℚ) / 1152921504606846976, (190541311554009 : ℚ) / 1152921504606846976⟩, ⟨(-391421804882793 : ℚ) / 1152921504606846976, (-343795535522543 : ℚ) / 1152921504606846976⟩], ![⟨(655022862014959 : ℚ) / 576460752303423488, (1570341040930905 : ℚ) / 1152921504606846976⟩, ⟨(768880835909181 : ℚ) / 1152921504606846976, (1050270594921539 : ℚ) / 1152921504606846976⟩, ⟨(-958680937151263 : ℚ) / 576460752303423488, (-1647344592340739 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg3Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
