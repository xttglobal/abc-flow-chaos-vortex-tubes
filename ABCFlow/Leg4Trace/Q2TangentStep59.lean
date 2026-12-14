/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState60
import ABCFlow.Leg4Data.Q2TangentState59
import ABCFlow.Leg4Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(543332157187305 : ℚ) / 1152921504606846976, (603271593321531 : ℚ) / 1152921504606846976⟩, ⟨(-541823641668313 : ℚ) / 1152921504606846976, (-30115255575633 : ℚ) / 72057594037927936⟩, ⟨(26709827893929 : ℚ) / 72057594037927936, (476348669308715 : ℚ) / 1152921504606846976⟩], ![⟨(2947352872529401 : ℚ) / 1152921504606846976, (1643357103324157 : ℚ) / 576460752303423488⟩, ⟨(-3353863350625847 : ℚ) / 1152921504606846976, (-3018993381725519 : ℚ) / 1152921504606846976⟩, ⟨(2322753608953527 : ℚ) / 1152921504606846976, (661541926865021 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg4Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
