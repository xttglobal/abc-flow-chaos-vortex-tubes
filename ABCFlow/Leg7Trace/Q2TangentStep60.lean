/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState61
import ABCFlow.Leg7Data.Q2TangentState60
import ABCFlow.Leg7Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(170796162265405 : ℚ) / 288230376151711744, (93425394733261 : ℚ) / 144115188075855872⟩, ⟨(-338016058588773 : ℚ) / 576460752303423488, (-152433441603015 : ℚ) / 288230376151711744⟩, ⟨(526581305375715 : ℚ) / 1152921504606846976, (577582310767065 : ℚ) / 1152921504606846976⟩], ![⟨(3662868012556305 : ℚ) / 1152921504606846976, (251321531460577 : ℚ) / 72057594037927936⟩, ⟨(-256854717230699 : ℚ) / 72057594037927936, (-234016541074495 : ℚ) / 72057594037927936⟩, ⟨(1438959684651015 : ℚ) / 576460752303423488, (1609519751304777 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg7Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
