/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState13
import ABCFlow.Leg4Data.Q0TangentState12
import ABCFlow.Leg4Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(119569244435 : ℚ) / 288230376151711744, (323328052937 : ℚ) / 576460752303423488⟩, ⟨(-873386558883 : ℚ) / 1152921504606846976, (-368793724863 : ℚ) / 576460752303423488⟩, ⟨(1190994529263 : ℚ) / 1152921504606846976, (156414965251 : ℚ) / 144115188075855872⟩], ![⟨(-211311892607803 : ℚ) / 1152921504606846976, (-186385270783971 : ℚ) / 1152921504606846976⟩, ⟨(-81032578292675 : ℚ) / 288230376151711744, (-18527976160587 : ℚ) / 72057594037927936⟩, ⟨(-289180676243305 : ℚ) / 1152921504606846976, (-130291261881229 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg4Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
