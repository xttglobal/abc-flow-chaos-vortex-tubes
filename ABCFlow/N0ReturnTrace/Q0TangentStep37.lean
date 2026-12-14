/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState38
import ABCFlow.N0ReturnData.Q0TangentState37
import ABCFlow.N0ReturnTrace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(24209709528493 : ℚ) / 1152921504606846976, (28100106594701 : ℚ) / 1152921504606846976⟩, ⟨(-14556493910813 : ℚ) / 1152921504606846976, (-11933160277315 : ℚ) / 1152921504606846976⟩, ⟨(2111299752737 : ℚ) / 144115188075855872, (19425452359131 : ℚ) / 1152921504606846976⟩], ![⟨(12985202995641 : ℚ) / 144115188075855872, (62909624413189 : ℚ) / 576460752303423488⟩, ⟨(-802148158880553 : ℚ) / 1152921504606846976, (-798734253889543 : ℚ) / 1152921504606846976⟩, ⟨(-632937783982041 : ℚ) / 1152921504606846976, (-605458470465849 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.N0ReturnTrace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
