/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState86
import ABCFlow.N0ReturnData.Q1TangentState85
import ABCFlow.N0ReturnTrace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(47925614039985 : ℚ) / 1152921504606846976, (16958816582951 : ℚ) / 288230376151711744⟩, ⟨(-429296145747323 : ℚ) / 1152921504606846976, (-378149901279117 : ℚ) / 1152921504606846976⟩, ⟨(-60163930318825 : ℚ) / 144115188075855872, (-214269809091587 : ℚ) / 576460752303423488⟩], ![⟨(93043227064327 : ℚ) / 1152921504606846976, (84175235932487 : ℚ) / 576460752303423488⟩, ⟨(-204388380362611 : ℚ) / 144115188075855872, (-1454609188680597 : ℚ) / 1152921504606846976⟩, ⟨(-1575924246254337 : ℚ) / 1152921504606846976, (-1370762837347623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.N0ReturnTrace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
