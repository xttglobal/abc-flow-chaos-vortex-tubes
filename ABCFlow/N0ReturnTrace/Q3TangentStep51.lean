/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState52
import ABCFlow.N0ReturnData.Q3TangentState51
import ABCFlow.N0ReturnTrace.Q3Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(26566131106171 : ℚ) / 144115188075855872, (124225336251783 : ℚ) / 576460752303423488⟩, ⟨(-97647161572945 : ℚ) / 576460752303423488, (-81786204010807 : ℚ) / 576460752303423488⟩, ⟨(155909652502267 : ℚ) / 1152921504606846976, (183999841534593 : ℚ) / 1152921504606846976⟩], ![⟨(1145374031021455 : ℚ) / 1152921504606846976, (1348078845484595 : ℚ) / 1152921504606846976⟩, ⟨(-1538980166458419 : ℚ) / 1152921504606846976, (-1374222559708519 : ℚ) / 1152921504606846976⟩, ⟨(526852360314269 : ℚ) / 1152921504606846976, (362208976045163 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.N0ReturnTrace.Q3.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
