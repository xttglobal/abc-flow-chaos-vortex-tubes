/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState116
import ABCFlow.N0ReturnData.Q0TangentState115
import ABCFlow.N0ReturnTrace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(101291021342571 : ℚ) / 1152921504606846976, (123152969081675 : ℚ) / 1152921504606846976⟩, ⟨(-15853371399901 : ℚ) / 144115188075855872, (-22122845422983 : ℚ) / 288230376151711744⟩, ⟨(-279701811777145 : ℚ) / 1152921504606846976, (-268623800042389 : ℚ) / 1152921504606846976⟩], ![⟨(240510654485535 : ℚ) / 576460752303423488, (575604647336779 : ℚ) / 1152921504606846976⟩, ⟨(-51143424348665 : ℚ) / 144115188075855872, (-30737630856049 : ℚ) / 144115188075855872⟩, ⟨(-1068673335249901 : ℚ) / 1152921504606846976, (-517635322341663 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.N0ReturnTrace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
