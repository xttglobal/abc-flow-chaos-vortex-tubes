/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState34
import ABCFlow.N0ReturnData.Q2TangentState33
import ABCFlow.N0ReturnTrace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(424432069751 : ℚ) / 36028797018963968, (7827405557147 : ℚ) / 576460752303423488⟩, ⟨(-6440904241591 : ℚ) / 1152921504606846976, (-1297841327379 : ℚ) / 288230376151711744⟩, ⟨(1263742237093 : ℚ) / 144115188075855872, (1427605073375 : ℚ) / 144115188075855872⟩], ![⟨(43038522408863 : ℚ) / 1152921504606846976, (6964754431555 : ℚ) / 144115188075855872⟩, ⟨(-395238245012109 : ℚ) / 576460752303423488, (-780547421084177 : ℚ) / 1152921504606846976⟩, ⟨(-172303118263657 : ℚ) / 288230376151711744, (-42645337269249 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.N0ReturnTrace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
