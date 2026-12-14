/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState103
import ABCFlow.Leg2Data.Q0TangentState102
import ABCFlow.Leg2Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-82452510500019 : ℚ) / 576460752303423488, (-8531337853043 : ℚ) / 72057594037927936⟩, ⟨(-819876816858435 : ℚ) / 1152921504606846976, (-181502318904449 : ℚ) / 288230376151711744⟩, ⟨(-881524532232321 : ℚ) / 1152921504606846976, (-785806862601465 : ℚ) / 1152921504606846976⟩], ![⟨(-530086602329675 : ℚ) / 1152921504606846976, (-411261458504515 : ℚ) / 1152921504606846976⟩, ⟨(-3165373807922245 : ℚ) / 1152921504606846976, (-2791041809182873 : ℚ) / 1152921504606846976⟩, ⟨(-824373868846251 : ℚ) / 288230376151711744, (-1460858466040749 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg2Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
