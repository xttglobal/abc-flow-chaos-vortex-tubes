/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState82
import ABCFlow.Leg6Data.Q1TangentState81
import ABCFlow.Leg6Trace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(-5489947955969 : ℚ) / 288230376151711744, (-9525217299255 : ℚ) / 576460752303423488⟩, ⟨(-30152348417993 : ℚ) / 576460752303423488, (-3691112910545 : ℚ) / 72057594037927936⟩, ⟨(-37508209846789 : ℚ) / 1152921504606846976, (-1977913088903 : ℚ) / 72057594037927936⟩], ![⟨(-2099628827855 : ℚ) / 18014398509481984, (-103173376743047 : ℚ) / 1152921504606846976⟩, ⟨(-105248598110739 : ℚ) / 144115188075855872, (-415465077387643 : ℚ) / 576460752303423488⟩, ⟨(-142701517425257 : ℚ) / 288230376151711744, (-125654610501339 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg6Trace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
