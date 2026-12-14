/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState127
import ABCFlow.Leg4Data.Q0TangentState126
import ABCFlow.Leg4Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(456402620747089 : ℚ) / 1152921504606846976, (538597493515101 : ℚ) / 1152921504606846976⟩, ⟨(320050721494275 : ℚ) / 1152921504606846976, (100570316118961 : ℚ) / 288230376151711744⟩, ⟨(-624764022497439 : ℚ) / 1152921504606846976, (-543196284134855 : ℚ) / 1152921504606846976⟩], ![⟨(115288680762771 : ℚ) / 72057594037927936, (1106576269847849 : ℚ) / 576460752303423488⟩, ⟨(1377979979072585 : ℚ) / 1152921504606846976, (869923409923215 : ℚ) / 576460752303423488⟩, ⟨(-2565825072787817 : ℚ) / 1152921504606846976, (-545842757421989 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg4Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
