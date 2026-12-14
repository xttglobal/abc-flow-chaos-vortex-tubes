/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState55
import ABCFlow.N0ReturnData.Q1TangentState54
import ABCFlow.N0ReturnTrace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(335826460670813 : ℚ) / 1152921504606846976, (387864497957883 : ℚ) / 1152921504606846976⟩, ⟨(-40427394939137 : ℚ) / 144115188075855872, (-137402827237179 : ℚ) / 576460752303423488⟩, ⟨(15811089444643 : ℚ) / 72057594037927936, (294399639487065 : ℚ) / 1152921504606846976⟩], ![⟨(227940412980631 : ℚ) / 144115188075855872, (2117446371189991 : ℚ) / 1152921504606846976⟩, ⟨(-2215243432027721 : ℚ) / 1152921504606846976, (-1949225352611401 : ℚ) / 1152921504606846976⟩, ⟨(1186415542437349 : ℚ) / 1152921504606846976, (732120272101869 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.N0ReturnTrace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
