/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState45
import ABCFlow.Leg3Data.Q1TangentState44
import ABCFlow.Leg3Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(61029951406251 : ℚ) / 1152921504606846976, (35725468593599 : ℚ) / 576460752303423488⟩, ⟨(-11893839037175 : ℚ) / 288230376151711744, (-39479371921409 : ℚ) / 1152921504606846976⟩, ⟨(42142602218971 : ℚ) / 1152921504606846976, (49671958412653 : ℚ) / 1152921504606846976⟩], ![⟨(87550499375963 : ℚ) / 288230376151711744, (415568707174729 : ℚ) / 1152921504606846976⟩, ⟨(-440615062992463 : ℚ) / 576460752303423488, (-852116504918125 : ℚ) / 1152921504606846976⟩, ⟨(-78538189641639 : ℚ) / 288230376151711744, (-118556726072613 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg3Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
