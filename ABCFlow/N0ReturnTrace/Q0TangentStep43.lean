/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState44
import ABCFlow.N0ReturnData.Q0TangentState43
import ABCFlow.N0ReturnTrace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(15067968932515 : ℚ) / 288230376151711744, (35249633792769 : ℚ) / 576460752303423488⟩, ⟨(-22815087301859 : ℚ) / 576460752303423488, (-9457098954413 : ℚ) / 288230376151711744⟩, ⟨(41391085960625 : ℚ) / 1152921504606846976, (48667221683593 : ℚ) / 1152921504606846976⟩], ![⟨(37668599859159 : ℚ) / 144115188075855872, (357907299711027 : ℚ) / 1152921504606846976⟩, ⟨(-858241570574185 : ℚ) / 1152921504606846976, (-836430590098141 : ℚ) / 1152921504606846976⟩, ⟨(-94312448975865 : ℚ) / 288230376151711744, (-308672103972063 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.N0ReturnTrace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
