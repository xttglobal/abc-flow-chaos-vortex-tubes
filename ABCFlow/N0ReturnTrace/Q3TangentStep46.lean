/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState47
import ABCFlow.N0ReturnData.Q3TangentState46
import ABCFlow.N0ReturnTrace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(96385533113287 : ℚ) / 1152921504606846976, (112981653994541 : ℚ) / 1152921504606846976⟩, ⟨(-39647741550283 : ℚ) / 576460752303423488, (-32957466960417 : ℚ) / 576460752303423488⟩, ⟨(67468807462609 : ℚ) / 1152921504606846976, (79782477553669 : ℚ) / 1152921504606846976⟩], ![⟨(62796907953263 : ℚ) / 144115188075855872, (595129229800403 : ℚ) / 1152921504606846976⟩, ⟨(-982312333113719 : ℚ) / 1152921504606846976, (-928530998163643 : ℚ) / 1152921504606846976⟩, ⟨(-142833779921239 : ℚ) / 1152921504606846976, (-41266186450041 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.N0ReturnTrace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
