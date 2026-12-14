/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState86
import ABCFlow.N0ReturnData.Q0TangentState85
import ABCFlow.N0ReturnTrace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(47704672714839 : ℚ) / 1152921504606846976, (33809152887343 : ℚ) / 576460752303423488⟩, ⟨(-214690334753571 : ℚ) / 576460752303423488, (-47276354122753 : ℚ) / 144115188075855872⟩, ⟨(-481359989820637 : ℚ) / 1152921504606846976, (-214293659547583 : ℚ) / 576460752303423488⟩], ![⟨(45828340843083 : ℚ) / 576460752303423488, (41664787210613 : ℚ) / 288230376151711744⟩, ⟨(-101818394092349 : ℚ) / 72057594037927936, (-1449235675044385 : ℚ) / 1152921504606846976⟩, ⟨(-784696577800927 : ℚ) / 576460752303423488, (-42656552706743 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.N0ReturnTrace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
