/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState36
import ABCFlow.N0ReturnData.Q1TangentState35
import ABCFlow.N0ReturnTrace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(18069027268571 : ℚ) / 1152921504606846976, (10451352399179 : ℚ) / 576460752303423488⟩, ⟨(-9758746376523 : ℚ) / 1152921504606846976, (-7942542151377 : ℚ) / 1152921504606846976⟩, ⟨(6475847974483 : ℚ) / 576460752303423488, (7380444139599 : ℚ) / 576460752303423488⟩], ![⟨(69403781149055 : ℚ) / 1152921504606846976, (42929386046531 : ℚ) / 576460752303423488⟩, ⟨(-798559820986625 : ℚ) / 1152921504606846976, (-198153739255453 : ℚ) / 288230376151711744⟩, ⟨(-671131181971245 : ℚ) / 1152921504606846976, (-327192978414231 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.N0ReturnTrace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
