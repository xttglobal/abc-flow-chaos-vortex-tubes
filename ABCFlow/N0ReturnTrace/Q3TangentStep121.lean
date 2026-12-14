/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState122
import ABCFlow.N0ReturnData.Q3TangentState121
import ABCFlow.N0ReturnTrace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(130973724219101 : ℚ) / 576460752303423488, (311918383832761 : ℚ) / 1152921504606846976⟩, ⟨(108647659115457 : ℚ) / 1152921504606846976, (82968522318151 : ℚ) / 576460752303423488⟩, ⟨(-200667434189201 : ℚ) / 576460752303423488, (-177386603872497 : ℚ) / 576460752303423488⟩], ![⟨(72308303646145 : ℚ) / 72057594037927936, (695071473561037 : ℚ) / 576460752303423488⟩, ⟨(582101879530691 : ℚ) / 1152921504606846976, (210446308312889 : ℚ) / 288230376151711744⟩, ⟨(-434841978313409 : ℚ) / 288230376151711744, (-1500914301542589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.N0ReturnTrace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
