/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState61
import ABCFlow.Leg4Data.Q0TangentState60
import ABCFlow.Leg4Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(594301211955939 : ℚ) / 1152921504606846976, (650526434488183 : ℚ) / 1152921504606846976⟩, ⟨(-37059528445739 : ℚ) / 72057594037927936, (-534926598024427 : ℚ) / 1152921504606846976⟩, ⟨(468466204952355 : ℚ) / 1152921504606846976, (514200641243919 : ℚ) / 1152921504606846976⟩], ![⟨(1602952882388745 : ℚ) / 576460752303423488, (880653769740921 : ℚ) / 288230376151711744⟩, ⟨(-451144530971347 : ℚ) / 144115188075855872, (-1643310372049435 : ℚ) / 576460752303423488⟩, ⟨(2580424200183501 : ℚ) / 1152921504606846976, (2885609574671229 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg4Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
