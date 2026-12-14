/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState72
import ABCFlow.N0ReturnData.Q1TangentState71
import ABCFlow.N0ReturnTrace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(278445455191917 : ℚ) / 1152921504606846976, (39967491823165 : ℚ) / 144115188075855872⟩, ⟨(-312973749923177 : ℚ) / 1152921504606846976, (-68650365741731 : ℚ) / 288230376151711744⟩, ⟨(52063877653269 : ℚ) / 1152921504606846976, (51989586909639 : ℚ) / 576460752303423488⟩], ![⟨(1304493245968995 : ℚ) / 1152921504606846976, (388581048223329 : ℚ) / 288230376151711744⟩, ⟨(-1816385412758241 : ℚ) / 1152921504606846976, (-782642253156351 : ℚ) / 576460752303423488⟩, ⟨(700368417174533 : ℚ) / 1152921504606846976, (970869992583061 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.N0ReturnTrace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
