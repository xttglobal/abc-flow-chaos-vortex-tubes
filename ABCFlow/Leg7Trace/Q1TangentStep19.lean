/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState20
import ABCFlow.Leg7Data.Q1TangentState19
import ABCFlow.Leg7Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2201241855489 : ℚ) / 1152921504606846976, (1250061266831 : ℚ) / 576460752303423488⟩, ⟨(-200131349903 : ℚ) / 576460752303423488, (-354428743639 : ℚ) / 1152921504606846976⟩, ⟨(1199994474323 : ℚ) / 576460752303423488, (2629535479497 : ℚ) / 1152921504606846976⟩], ![⟨(-84504066351361 : ℚ) / 1152921504606846976, (-71674609386965 : ℚ) / 1152921504606846976⟩, ⟨(-525729136254657 : ℚ) / 1152921504606846976, (-495518409432971 : ℚ) / 1152921504606846976⟩, ⟨(-124331106938975 : ℚ) / 288230376151711744, (-468335173763525 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg7Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
