/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState53
import ABCFlow.Leg7Data.Q0TangentState52
import ABCFlow.Leg7Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(237552355482791 : ℚ) / 1152921504606846976, (277777719789157 : ℚ) / 1152921504606846976⟩, ⟨(-218175640134289 : ℚ) / 1152921504606846976, (-182715227107043 : ℚ) / 1152921504606846976⟩, ⟨(10863540352989 : ℚ) / 72057594037927936, (205252547024501 : ℚ) / 1152921504606846976⟩], ![⟨(1238597325596925 : ℚ) / 1152921504606846976, (729306337755891 : ℚ) / 576460752303423488⟩, ⟨(-1670868547682489 : ℚ) / 1152921504606846976, (-1492586230440063 : ℚ) / 1152921504606846976⟩, ⟨(557841169089267 : ℚ) / 1152921504606846976, (772333516328003 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg7Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
