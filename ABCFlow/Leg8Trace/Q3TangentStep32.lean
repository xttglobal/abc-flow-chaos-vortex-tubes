/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState33
import ABCFlow.Leg8Data.Q3TangentState32
import ABCFlow.Leg8Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(6253105911447 : ℚ) / 576460752303423488, (3596200948457 : ℚ) / 288230376151711744⟩, ⟨(-2738576095147 : ℚ) / 576460752303423488, (-548606812735 : ℚ) / 144115188075855872⟩, ⟨(595077890747 : ℚ) / 72057594037927936, (10709137041203 : ℚ) / 1152921504606846976⟩], ![⟨(31860587264031 : ℚ) / 1152921504606846976, (2693952812071 : ℚ) / 72057594037927936⟩, ⟨(-789594677115061 : ℚ) / 1152921504606846976, (-388506319413439 : ℚ) / 576460752303423488⟩, ⟨(-349065468367143 : ℚ) / 576460752303423488, (-347395776835087 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg8Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
