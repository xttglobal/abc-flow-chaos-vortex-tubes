/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState30
import ABCFlow.N0ReturnData.Q2TangentState29
import ABCFlow.N0ReturnTrace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(1963886588395 : ℚ) / 288230376151711744, (8984950923231 : ℚ) / 1152921504606846976⟩, ⟨(-82008020597 : ℚ) / 36028797018963968, (-1028610582499 : ℚ) / 576460752303423488⟩, ⟨(6454071717119 : ℚ) / 1152921504606846976, (1796828496597 : ℚ) / 288230376151711744⟩], ![⟨(1085575413671 : ℚ) / 288230376151711744, (6488132919439 : ℚ) / 576460752303423488⟩, ⟨(-23388556210917 : ℚ) / 36028797018963968, (-729580842218017 : ℚ) / 1152921504606846976⟩, ⟨(-171020818920861 : ℚ) / 288230376151711744, (-167599617445993 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.N0ReturnTrace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
