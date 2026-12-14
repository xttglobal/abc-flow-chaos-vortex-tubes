/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState64
import ABCFlow.Leg7Data.Q2TangentState63
import ABCFlow.Leg7Trace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(194021725737035 : ℚ) / 288230376151711744, (792115678862221 : ℚ) / 1152921504606846976⟩, ⟨(-46539149089949 : ℚ) / 72057594037927936, (-360293878320131 : ℚ) / 576460752303423488⟩, ⟨(587841700429097 : ℚ) / 1152921504606846976, (75507637252023 : ℚ) / 144115188075855872⟩], ![⟨(4144882121379795 : ℚ) / 1152921504606846976, (4233216035054125 : ℚ) / 1152921504606846976⟩, ⟨(-2216842517175303 : ℚ) / 576460752303423488, (-4308994927137841 : ℚ) / 1152921504606846976⟩, ⟨(3387291430804373 : ℚ) / 1152921504606846976, (1746095250694561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg7Trace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
