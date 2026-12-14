/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState53
import ABCFlow.M0QuadraticData.TangentState52
import ABCFlow.M0QuadraticTrace.Step52

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step52 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(-254102827358685 : ℚ) / 1152921504606846976, (-54245298516559 : ℚ) / 288230376151711744⟩, ⟨(159638068184865 : ℚ) / 1152921504606846976, (94765303133643 : ℚ) / 576460752303423488⟩, ⟨(-207777094901407 : ℚ) / 1152921504606846976, (-174464623141099 : ℚ) / 1152921504606846976⟩], ![⟨(1191449698859183 : ℚ) / 1152921504606846976, (1420095147292931 : ℚ) / 1152921504606846976⟩, ⟨(-50835417398839 : ℚ) / 72057594037927936, (-589662776996319 : ℚ) / 1152921504606846976⟩, ⟨(1405523249232667 : ℚ) / 1152921504606846976, (797823481841115 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts M0QuadraticTrace.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
