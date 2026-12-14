/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState77
import ABCFlow.Leg2Data.Q0TangentState76
import ABCFlow.Leg2Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(159688435308263 : ℚ) / 1152921504606846976, (22128008757149 : ℚ) / 144115188075855872⟩, ⟨(-12579222961861 : ℚ) / 72057594037927936, (-24151267266129 : ℚ) / 144115188075855872⟩, ⟨(-124586312927387 : ℚ) / 1152921504606846976, (-45841502553153 : ℚ) / 576460752303423488⟩], ![⟨(658874312369285 : ℚ) / 1152921504606846976, (772699299154049 : ℚ) / 1152921504606846976⟩, ⟨(-1103769385081989 : ℚ) / 1152921504606846976, (-1016977576055107 : ℚ) / 1152921504606846976⟩, ⟨(-96380741590035 : ℚ) / 576460752303423488, (-27279238001457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg2Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
