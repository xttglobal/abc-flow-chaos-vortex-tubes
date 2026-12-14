/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState7
import ABCFlow.Leg2Data.Q0TangentState6
import ABCFlow.Leg2Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-3677069585 : ℚ) / 9007199254740992, (-84724260425 : ℚ) / 288230376151711744⟩, ⟨(-454468328669 : ℚ) / 288230376151711744, (-862792171349 : ℚ) / 576460752303423488⟩, ⟨(1029433808417 : ℚ) / 1152921504606846976, (1140623611781 : ℚ) / 1152921504606846976⟩], ![⟨(-10989581105083 : ℚ) / 36028797018963968, (-333149114705287 : ℚ) / 1152921504606846976⟩, ⟨(-141982905712499 : ℚ) / 1152921504606846976, (-98213949512219 : ℚ) / 1152921504606846976⟩, ⟨(-14979103208939 : ℚ) / 144115188075855872, (-47646918654049 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg2Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
