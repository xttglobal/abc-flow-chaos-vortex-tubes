/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState7
import ABCFlow.N0ReturnData.Q3TangentState6
import ABCFlow.N0ReturnTrace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-505954581431 : ℚ) / 1152921504606846976, (-364290119387 : ℚ) / 1152921504606846976⟩, ⟨(-244259957483 : ℚ) / 144115188075855872, (-927452572275 : ℚ) / 576460752303423488⟩, ⟨(276557288731 : ℚ) / 288230376151711744, (612846489631 : ℚ) / 576460752303423488⟩], ![⟨(-43951266762137 : ℚ) / 144115188075855872, (-41635403064121 : ℚ) / 144115188075855872⟩, ⟨(-141953487126555 : ℚ) / 1152921504606846976, (-98192133648163 : ℚ) / 1152921504606846976⟩, ⟨(-119998942365427 : ℚ) / 1152921504606846976, (-46604705389 : ℚ) / 562949953421312⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.N0ReturnTrace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
