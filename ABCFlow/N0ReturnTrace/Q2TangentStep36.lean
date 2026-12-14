/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState37
import ABCFlow.N0ReturnData.Q2TangentState36
import ABCFlow.N0ReturnTrace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(5221281090223 : ℚ) / 288230376151711744, (24201313502795 : ℚ) / 1152921504606846976⟩, ⟨(-11925810679727 : ℚ) / 1152921504606846976, (-9744120026831 : ℚ) / 1152921504606846976⟩, ⟨(14748329694335 : ℚ) / 1152921504606846976, (16884593758143 : ℚ) / 1152921504606846976⟩], ![⟨(85796219380953 : ℚ) / 1152921504606846976, (104799541011245 : ℚ) / 1152921504606846976⟩, ⟨(-200424063306981 : ℚ) / 288230376151711744, (-24912344531891 : ℚ) / 36028797018963968⟩, ⟨(-327644106356659 : ℚ) / 576460752303423488, (-633285591732357 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.N0ReturnTrace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
