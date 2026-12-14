/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState113
import ABCFlow.Leg7Data.Q0TangentState112
import ABCFlow.Leg7Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(1156348590275 : ℚ) / 36028797018963968, (29127499711877 : ℚ) / 576460752303423488⟩, ⟨(-318456665640139 : ℚ) / 1152921504606846976, (-16611244197057 : ℚ) / 72057594037927936⟩, ⟨(-199760951911385 : ℚ) / 576460752303423488, (-356458335667837 : ℚ) / 1152921504606846976⟩], ![⟨(127881496793831 : ℚ) / 576460752303423488, (334290356741115 : ℚ) / 1152921504606846976⟩, ⟨(-563523269795947 : ℚ) / 576460752303423488, (-230725686910089 : ℚ) / 288230376151711744⟩, ⟨(-1409187514807611 : ℚ) / 1152921504606846976, (-1258106037887481 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg7Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
