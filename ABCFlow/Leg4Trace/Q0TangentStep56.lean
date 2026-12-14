/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState57
import ABCFlow.Leg4Data.Q0TangentState56
import ABCFlow.Leg4Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(375315513439837 : ℚ) / 1152921504606846976, (431059125445837 : ℚ) / 1152921504606846976⟩, ⟨(-369694339358187 : ℚ) / 1152921504606846976, (-316398100891409 : ℚ) / 1152921504606846976⟩, ⟨(145271300628101 : ℚ) / 576460752303423488, (168012857956623 : ℚ) / 576460752303423488⟩], ![⟨(2011026334488239 : ℚ) / 1152921504606846976, (2322614385464735 : ℚ) / 1152921504606846976⟩, ⟨(-300574561848095 : ℚ) / 144115188075855872, (-1056820358683025 : ℚ) / 576460752303423488⟩, ⟨(1425675815745563 : ℚ) / 1152921504606846976, (1722332346345685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg4Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
