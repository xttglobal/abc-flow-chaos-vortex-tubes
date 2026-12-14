/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState128
import ABCFlow.Leg2Data.Q0TangentState127
import ABCFlow.Leg2Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(34929068899609 : ℚ) / 72057594037927936, (572359214233505 : ℚ) / 1152921504606846976⟩, ⟨(432958743637303 : ℚ) / 1152921504606846976, (444697199203185 : ℚ) / 1152921504606846976⟩, ⟨(-642045026386207 : ℚ) / 1152921504606846976, (-313880518122657 : ℚ) / 576460752303423488⟩], ![⟨(2606857794954537 : ℚ) / 1152921504606846976, (674953554297715 : ℚ) / 288230376151711744⟩, ⟨(1059876586804653 : ℚ) / 576460752303423488, (2199036220581271 : ℚ) / 1152921504606846976⟩, ⟨(-1522053272909953 : ℚ) / 576460752303423488, (-2944055360824583 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg2Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
