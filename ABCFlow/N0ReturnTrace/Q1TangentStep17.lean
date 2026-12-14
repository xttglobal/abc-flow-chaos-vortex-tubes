/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState18
import ABCFlow.N0ReturnData.Q1TangentState17
import ABCFlow.N0ReturnTrace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(837791096995 : ℚ) / 576460752303423488, (60242025683 : ℚ) / 36028797018963968⟩, ⟨(-29023032113 : ℚ) / 72057594037927936, (-377961399257 : ℚ) / 1152921504606846976⟩, ⟨(31891235729 : ℚ) / 18014398509481984, (277937535705 : ℚ) / 144115188075855872⟩], ![⟨(-112495319560405 : ℚ) / 1152921504606846976, (-48238806747525 : ℚ) / 576460752303423488⟩, ⟨(-458630078932155 : ℚ) / 1152921504606846976, (-215622270610163 : ℚ) / 576460752303423488⟩, ⟨(-212679853271885 : ℚ) / 576460752303423488, (-397967195767713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.N0ReturnTrace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
