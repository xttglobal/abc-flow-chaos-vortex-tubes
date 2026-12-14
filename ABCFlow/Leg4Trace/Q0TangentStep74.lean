/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState75
import ABCFlow.Leg4Data.Q0TangentState74
import ABCFlow.Leg4Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(111192719890437 : ℚ) / 576460752303423488, (126812321612639 : ℚ) / 576460752303423488⟩, ⟨(-128245596928897 : ℚ) / 576460752303423488, (-229287333834215 : ℚ) / 1152921504606846976⟩, ⟨(-5701523880417 : ℚ) / 576460752303423488, (32438863705861 : ℚ) / 1152921504606846976⟩], ![⟨(970490300593731 : ℚ) / 1152921504606846976, (1158134541428333 : ℚ) / 1152921504606846976⟩, ⟨(-2749903190373 : ℚ) / 2251799813685248, (-76472535888617 : ℚ) / 72057594037927936⟩, ⟨(363405037267643 : ℚ) / 1152921504606846976, (145592509636721 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg4Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
