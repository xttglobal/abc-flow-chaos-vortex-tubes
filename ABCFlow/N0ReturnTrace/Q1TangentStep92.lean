/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState93
import ABCFlow.N0ReturnData.Q1TangentState92
import ABCFlow.N0ReturnTrace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-162310041953747 : ℚ) / 1152921504606846976, (-126030908938333 : ℚ) / 1152921504606846976⟩, ⟨(-1000842994563679 : ℚ) / 1152921504606846976, (-901792146045337 : ℚ) / 1152921504606846976⟩, ⟨(-1032982742424759 : ℚ) / 1152921504606846976, (-937103978532603 : ℚ) / 1152921504606846976⟩], ![⟨(-302840357749779 : ℚ) / 576460752303423488, (-485847054711779 : ℚ) / 1152921504606846976⟩, ⟨(-1813411282972741 : ℚ) / 576460752303423488, (-3260341629088235 : ℚ) / 1152921504606846976⟩, ⟨(-3581242116654507 : ℚ) / 1152921504606846976, (-3216087935162517 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.N0ReturnTrace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
