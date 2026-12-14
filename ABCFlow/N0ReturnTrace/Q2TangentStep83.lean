/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState84
import ABCFlow.N0ReturnData.Q2TangentState83
import ABCFlow.N0ReturnTrace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(84027589711397 : ℚ) / 1152921504606846976, (99391422986145 : ℚ) / 1152921504606846976⟩, ⟨(-336182464344871 : ℚ) / 1152921504606846976, (-150152403227409 : ℚ) / 576460752303423488⟩, ⟨(-95612959346691 : ℚ) / 288230376151711744, (-169794462606465 : ℚ) / 576460752303423488⟩], ![⟨(114877903191561 : ℚ) / 576460752303423488, (295029012093059 : ℚ) / 1152921504606846976⟩, ⟨(-1329636306511319 : ℚ) / 1152921504606846976, (-151018321492095 : ℚ) / 144115188075855872⟩, ⟨(-605619152476805 : ℚ) / 576460752303423488, (-130022527213327 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.N0ReturnTrace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
