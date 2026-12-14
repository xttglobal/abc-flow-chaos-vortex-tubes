/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState113
import ABCFlow.N0ReturnData.Q2TangentState112
import ABCFlow.N0ReturnTrace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(25512036067573 : ℚ) / 576460752303423488, (34576978576755 : ℚ) / 576460752303423488⟩, ⟨(-117990195832909 : ℚ) / 576460752303423488, (-96768713360963 : ℚ) / 576460752303423488⟩, ⟨(-323093223888535 : ℚ) / 1152921504606846976, (-73356464115451 : ℚ) / 288230376151711744⟩], ![⟨(18478343132549 : ℚ) / 72057594037927936, (183145643728547 : ℚ) / 576460752303423488⟩, ⟨(-105238391408493 : ℚ) / 144115188075855872, (-671653138108797 : ℚ) / 1152921504606846976⟩, ⟨(-296167373486715 : ℚ) / 288230376151711744, (-540675084902847 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.N0ReturnTrace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
