/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState70
import ABCFlow.Leg3Data.Q0TangentState69
import ABCFlow.Leg3Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(78640969946885 : ℚ) / 288230376151711744, (361104213138021 : ℚ) / 1152921504606846976⟩, ⟨(-174984581959615 : ℚ) / 576460752303423488, (-305710946030487 : ℚ) / 1152921504606846976⟩, ⟨(4296597573141 : ℚ) / 36028797018963968, (190452144176107 : ℚ) / 1152921504606846976⟩], ![⟨(1762611068456357 : ℚ) / 1152921504606846976, (519715018797989 : ℚ) / 288230376151711744⟩, ⟨(-2341061192330453 : ℚ) / 1152921504606846976, (-2022888782660875 : ℚ) / 1152921504606846976⟩, ⟨(76747934007839 : ℚ) / 72057594037927936, (386192024275507 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg3Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
