/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState12
import ABCFlow.Leg8Data.Q1TangentState11
import ABCFlow.Leg8Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(407552212369 : ℚ) / 1152921504606846976, (312968130229 : ℚ) / 576460752303423488⟩, ⟨(-1312255079141 : ℚ) / 1152921504606846976, (-70503390763 : ℚ) / 72057594037927936⟩, ⟨(1494885903077 : ℚ) / 1152921504606846976, (389170680815 : ℚ) / 288230376151711744⟩], ![⟨(-235277694248653 : ℚ) / 1152921504606846976, (-209197727989897 : ℚ) / 1152921504606846976⟩, ⟨(-148973951218917 : ℚ) / 576460752303423488, (-269045984203301 : ℚ) / 1152921504606846976⟩, ⟨(-260800138650989 : ℚ) / 1152921504606846976, (-231987385568697 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg8Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
