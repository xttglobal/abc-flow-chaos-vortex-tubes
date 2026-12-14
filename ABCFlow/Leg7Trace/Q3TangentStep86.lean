/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState87
import ABCFlow.Leg7Data.Q3TangentState86
import ABCFlow.Leg7Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(14205652743785 : ℚ) / 288230376151711744, (79280296202763 : ℚ) / 1152921504606846976⟩, ⟨(-60358781014621 : ℚ) / 144115188075855872, (-425448539127649 : ℚ) / 1152921504606846976⟩, ⟨(-270538507433581 : ℚ) / 576460752303423488, (-481431273522689 : ℚ) / 1152921504606846976⟩], ![⟨(110803553816875 : ℚ) / 1152921504606846976, (196084668150337 : ℚ) / 1152921504606846976⟩, ⟨(-1829643863654339 : ℚ) / 1152921504606846976, (-813265042869087 : ℚ) / 576460752303423488⟩, ⟨(-879767133985755 : ℚ) / 576460752303423488, (-1527515086356221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg7Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
