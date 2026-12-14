/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState61
import ABCFlow.Leg7Data.Q3TangentState60
import ABCFlow.Leg7Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(683342965728059 : ℚ) / 1152921504606846976, (186925127474745 : ℚ) / 288230376151711744⟩, ⟨(-676205909638793 : ℚ) / 1152921504606846976, (-609789655128695 : ℚ) / 1152921504606846976⟩, ⟨(526702960310445 : ℚ) / 1152921504606846976, (577820655196939 : ℚ) / 1152921504606846976⟩], ![⟨(3674419970084335 : ℚ) / 1152921504606846976, (4034484086597397 : ℚ) / 1152921504606846976⟩, ⟨(-4121612649650735 : ℚ) / 1152921504606846976, (-938626249694915 : ℚ) / 288230376151711744⟩, ⟨(2886286282614053 : ℚ) / 1152921504606846976, (3228882989863751 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg7Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
