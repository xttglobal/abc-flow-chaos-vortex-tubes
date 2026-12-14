/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState38
import ABCFlow.Leg8Data.Q3TangentState37
import ABCFlow.Leg8Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(25590108004303 : ℚ) / 1152921504606846976, (928017148211 : ℚ) / 36028797018963968⟩, ⟨(-957596290781 : ℚ) / 72057594037927936, (-785019493075 : ℚ) / 72057594037927936⟩, ⟨(17847686404141 : ℚ) / 1152921504606846976, (10259366103523 : ℚ) / 576460752303423488⟩], ![⟨(26010348325789 : ℚ) / 288230376151711744, (125970899145149 : ℚ) / 1152921504606846976⟩, ⟨(-811134135456681 : ℚ) / 1152921504606846976, (-807433698239605 : ℚ) / 1152921504606846976⟩, ⟨(-160528737987797 : ℚ) / 288230376151711744, (-614932862957581 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg8Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
