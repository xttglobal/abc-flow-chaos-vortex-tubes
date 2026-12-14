/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState54
import ABCFlow.N0ReturnData.Q0TangentState53
import ABCFlow.N0ReturnTrace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(72408817070735 : ℚ) / 288230376151711744, (336299768903937 : ℚ) / 1152921504606846976⟩, ⟨(-137616689837463 : ℚ) / 576460752303423488, (-14526150859491 : ℚ) / 72057594037927936⟩, ⟨(27053321008255 : ℚ) / 144115188075855872, (63350194371269 : ℚ) / 288230376151711744⟩], ![⟨(1562952904454223 : ℚ) / 1152921504606846976, (228175623905667 : ℚ) / 144115188075855872⟩, ⟨(-487697268536203 : ℚ) / 288230376151711744, (-430097710249203 : ℚ) / 288230376151711744⟩, ⟨(937912393711479 : ℚ) / 1152921504606846976, (1187966037828993 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.N0ReturnTrace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
