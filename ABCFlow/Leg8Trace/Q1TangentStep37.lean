/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState38
import ABCFlow.Leg8Data.Q1TangentState37
import ABCFlow.Leg8Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(25611110063793 : ℚ) / 1152921504606846976, (29721705915395 : ℚ) / 1152921504606846976⟩, ⟨(-15343232620341 : ℚ) / 1152921504606846976, (-12578168662077 : ℚ) / 1152921504606846976⟩, ⟨(2232837513961 : ℚ) / 144115188075855872, (2567136625239 : ℚ) / 144115188075855872⟩], ![⟨(103473501540605 : ℚ) / 1152921504606846976, (125317894636311 : ℚ) / 1152921504606846976⟩, ⟨(-809604186494679 : ℚ) / 1152921504606846976, (-805990664416073 : ℚ) / 1152921504606846976⟩, ⟨(-160315188345005 : ℚ) / 288230376151711744, (-307047390818185 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg8Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
