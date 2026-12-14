/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState54
import ABCFlow.N0ReturnData.Q3TangentState53
import ABCFlow.N0ReturnTrace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(72315598235199 : ℚ) / 288230376151711744, (83977667992547 : ℚ) / 288230376151711744⟩, ⟨(-274782858161343 : ℚ) / 1152921504606846976, (-232004530381749 : ℚ) / 1152921504606846976⟩, ⟨(216096934255055 : ℚ) / 1152921504606846976, (253053977033345 : ℚ) / 1152921504606846976⟩], ![⟨(1572798969788947 : ℚ) / 1152921504606846976, (1794014194549 : ℚ) / 1125899906842624⟩, ⟨(-1960763711599643 : ℚ) / 1152921504606846976, (-864446447327155 : ℚ) / 576460752303423488⟩, ⟨(471682838210657 : ℚ) / 576460752303423488, (1194873885419923 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.N0ReturnTrace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
