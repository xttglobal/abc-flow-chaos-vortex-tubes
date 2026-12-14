/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState62
import ABCFlow.N0ReturnData.Q3TangentState61
import ABCFlow.N0ReturnTrace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(168357090616679 : ℚ) / 288230376151711744, (352129145969573 : ℚ) / 576460752303423488⟩, ⟨(-655139659755013 : ℚ) / 1152921504606846976, (-309203661171841 : ℚ) / 576460752303423488⟩, ⟨(129215839137085 : ℚ) / 288230376151711744, (134826187231209 : ℚ) / 288230376151711744⟩], ![⟨(926201667987749 : ℚ) / 288230376151711744, (484897572843927 : ℚ) / 144115188075855872⟩, ⟨(-1007432143227365 : ℚ) / 288230376151711744, (-3737196242131 : ℚ) / 1125899906842624⟩, ⟨(3005940531664481 : ℚ) / 1152921504606846976, (796533855251973 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.N0ReturnTrace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
