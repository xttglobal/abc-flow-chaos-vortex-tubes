/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState58
import ABCFlow.Leg7Data.Q0TangentState57
import ABCFlow.Leg7Trace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(496052224226157 : ℚ) / 1152921504606846976, (8804343926533 : ℚ) / 18014398509481984⟩, ⟨(-486407087179249 : ℚ) / 1152921504606846976, (-105173795516495 : ℚ) / 288230376151711744⟩, ⟨(378292892432371 : ℚ) / 1152921504606846976, (432216665884239 : ℚ) / 1152921504606846976⟩], ![⟨(1316833857566133 : ℚ) / 576460752303423488, (3006032349361221 : ℚ) / 1152921504606846976⟩, ⟨(-1538356240425725 : ℚ) / 576460752303423488, (-170001022694807 : ℚ) / 72057594037927936⟩, ⟨(474280693503911 : ℚ) / 288230376151711744, (2247097716378105 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg7Trace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
