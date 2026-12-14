/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState3
import ABCFlow.Leg3Trace.Q0TangentStep1
import ABCFlow.Leg3Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-338177231357 : ℚ) / 576460752303423488, (-323394615915 : ℚ) / 576460752303423488⟩, ⟨(-863047014571 : ℚ) / 576460752303423488, (-822737002211 : ℚ) / 576460752303423488⟩, ⟨(48544774201 : ℚ) / 144115188075855872, (585273040199 : ℚ) / 1152921504606846976⟩], ![⟨(-47366203937315 : ℚ) / 144115188075855872, (-376892760825497 : ℚ) / 1152921504606846976⟩, ⟨(18801295135379 : ℚ) / 576460752303423488, (86187499681919 : ℚ) / 1152921504606846976⟩, ⟨(-19605739631157 : ℚ) / 576460752303423488, (-6298561262087 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg3Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
