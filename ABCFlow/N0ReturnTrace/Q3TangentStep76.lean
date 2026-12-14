/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState77
import ABCFlow.N0ReturnData.Q3TangentState76
import ABCFlow.N0ReturnTrace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(172163777560197 : ℚ) / 1152921504606846976, (47730119308603 : ℚ) / 288230376151711744⟩, ⟨(-108408444786989 : ℚ) / 576460752303423488, (-208012869255655 : ℚ) / 1152921504606846976⟩, ⟨(-66781810840821 : ℚ) / 576460752303423488, (-98080630788431 : ℚ) / 1152921504606846976⟩], ![⟨(670085412597785 : ℚ) / 1152921504606846976, (196415207865641 : ℚ) / 288230376151711744⟩, ⟨(-559316634573415 : ℚ) / 576460752303423488, (-64406798476145 : ℚ) / 72057594037927936⟩, ⟨(-24620794144897 : ℚ) / 144115188075855872, (-3627697825961 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.N0ReturnTrace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
