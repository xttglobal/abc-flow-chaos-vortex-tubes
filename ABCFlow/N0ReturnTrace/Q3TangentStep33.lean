/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState34
import ABCFlow.N0ReturnData.Q3TangentState33
import ABCFlow.N0ReturnTrace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(13577109691347 : ℚ) / 1152921504606846976, (3912282928279 : ℚ) / 288230376151711744⟩, ⟨(-3218157988729 : ℚ) / 576460752303423488, (-5187647428647 : ℚ) / 1152921504606846976⟩, ⟨(2526689360495 : ℚ) / 288230376151711744, (11416970394343 : ℚ) / 1152921504606846976⟩], ![⟨(43203135768355 : ℚ) / 1152921504606846976, (1747046148849 : ℚ) / 36028797018963968⟩, ⟨(-791062917496185 : ℚ) / 1152921504606846976, (-195272711486973 : ℚ) / 288230376151711744⟩, ⟨(-172399767854511 : ℚ) / 288230376151711744, (-341363925805865 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.N0ReturnTrace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
