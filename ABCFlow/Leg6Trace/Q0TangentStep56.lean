/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState57
import ABCFlow.Leg6Data.Q0TangentState56
import ABCFlow.Leg6Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(-10484052227659 : ℚ) / 288230376151711744, (-33142489016951 : ℚ) / 1152921504606846976⟩, ⟨(-72159110264435 : ℚ) / 1152921504606846976, (-3933309041253 : ℚ) / 72057594037927936⟩, ⟨(25425880500671 : ℚ) / 576460752303423488, (58289379416409 : ℚ) / 1152921504606846976⟩], ![⟨(-292020892422907 : ℚ) / 1152921504606846976, (-207231643804095 : ℚ) / 1152921504606846976⟩, ⟨(-41712744483815 : ℚ) / 72057594037927936, (-565131841849531 : ℚ) / 1152921504606846976⟩, ⟨(657992048130273 : ℚ) / 1152921504606846976, (89584828072997 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg6Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
