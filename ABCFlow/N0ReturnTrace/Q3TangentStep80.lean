/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState81
import ABCFlow.N0ReturnData.Q3TangentState80
import ABCFlow.N0ReturnTrace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(124103277082537 : ℚ) / 1152921504606846976, (68255991165747 : ℚ) / 576460752303423488⟩, ⟨(-62317951307805 : ℚ) / 288230376151711744, (-231535893925127 : ℚ) / 1152921504606846976⟩, ⟨(-265188846801117 : ℚ) / 1152921504606846976, (-115245438248965 : ℚ) / 576460752303423488⟩], ![⟨(404527180478963 : ℚ) / 1152921504606846976, (236799795679699 : ℚ) / 576460752303423488⟩, ⟨(-1070509481285655 : ℚ) / 1152921504606846976, (-1023916146963789 : ℚ) / 1152921504606846976⟩, ⟨(-757144798689901 : ℚ) / 1152921504606846976, (-611054603186577 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.N0ReturnTrace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
