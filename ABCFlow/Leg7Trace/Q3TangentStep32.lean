/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState33
import ABCFlow.Leg7Data.Q3TangentState32
import ABCFlow.Leg7Trace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(719159975469 : ℚ) / 72057594037927936, (1651194283853 : ℚ) / 144115188075855872⟩, ⟨(-4840659366961 : ℚ) / 1152921504606846976, (-3883648491963 : ℚ) / 1152921504606846976⟩, ⟨(8776693705101 : ℚ) / 1152921504606846976, (9849194116699 : ℚ) / 1152921504606846976⟩], ![⟨(29230416013135 : ℚ) / 1152921504606846976, (39866713580151 : ℚ) / 1152921504606846976⟩, ⟨(-846804559228487 : ℚ) / 1152921504606846976, (-830240723738781 : ℚ) / 1152921504606846976⟩, ⟨(-762022976125497 : ℚ) / 1152921504606846976, (-754040114647617 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg7Trace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
