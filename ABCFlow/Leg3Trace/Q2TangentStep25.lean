/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState26
import ABCFlow.Leg3Data.Q2TangentState25
import ABCFlow.Leg3Trace.Q2Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2026896308489 : ℚ) / 576460752303423488, (1151057584619 : ℚ) / 288230376151711744⟩, ⟨(-825816663049 : ℚ) / 1152921504606846976, (-634500352801 : ℚ) / 1152921504606846976⟩, ⟨(3720333775773 : ℚ) / 1152921504606846976, (4109313036473 : ℚ) / 1152921504606846976⟩], ![⟨(-27554305710261 : ℚ) / 1152921504606846976, (-19502426392343 : ℚ) / 1152921504606846976⟩, ⟨(-670532785721099 : ℚ) / 1152921504606846976, (-645231918418295 : ℚ) / 1152921504606846976⟩, ⟨(-312755606051345 : ℚ) / 576460752303423488, (-301282017899561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg3Trace.Q2.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
