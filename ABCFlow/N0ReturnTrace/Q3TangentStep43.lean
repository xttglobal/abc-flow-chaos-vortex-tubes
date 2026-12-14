/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState44
import ABCFlow.N0ReturnData.Q3TangentState43
import ABCFlow.N0ReturnTrace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(60186165779999 : ℚ) / 1152921504606846976, (70397397622091 : ℚ) / 1152921504606846976⟩, ⟨(-45535089441009 : ℚ) / 1152921504606846976, (-9437363035239 : ℚ) / 288230376151711744⟩, ⟨(10330526054113 : ℚ) / 288230376151711744, (3036496085283 : ℚ) / 72057594037927936⟩], ![⟨(303363742958581 : ℚ) / 1152921504606846976, (180125259042393 : ℚ) / 576460752303423488⟩, ⟨(-861436455365971 : ℚ) / 1152921504606846976, (-26232025266657 : ℚ) / 36028797018963968⟩, ⟨(-377917988184733 : ℚ) / 1152921504606846976, (-154551854462719 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.N0ReturnTrace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
