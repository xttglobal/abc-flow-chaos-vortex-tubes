/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState68
import ABCFlow.Leg3Data.Q1TangentState67
import ABCFlow.Leg3Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(100549688980691 : ℚ) / 288230376151711744, (3537622756761 : ℚ) / 9007199254740992⟩, ⟨(-436274686135137 : ℚ) / 1152921504606846976, (-388725709807225 : ℚ) / 1152921504606846976⟩, ⟨(14937980308965 : ℚ) / 72057594037927936, (147091173871211 : ℚ) / 576460752303423488⟩], ![⟨(147162785536017 : ℚ) / 72057594037927936, (2700353826688005 : ℚ) / 1152921504606846976⟩, ⟨(-740101979918937 : ℚ) / 288230376151711744, (-2618933538686807 : ℚ) / 1152921504606846976⟩, ⟨(1830899677380485 : ℚ) / 1152921504606846976, (2163091962368349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg3Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
