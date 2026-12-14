/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState39
import ABCFlow.Leg2Data.Q2TangentState38
import ABCFlow.Leg2Trace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(13057973100301 : ℚ) / 576460752303423488, (15179374141185 : ℚ) / 576460752303423488⟩, ⟨(-16445140235755 : ℚ) / 1152921504606846976, (-6759631993023 : ℚ) / 576460752303423488⟩, ⟨(18052940540625 : ℚ) / 1152921504606846976, (20853222993313 : ℚ) / 1152921504606846976⟩], ![⟨(125794520747939 : ℚ) / 1152921504606846976, (2365234910525 : ℚ) / 18014398509481984⟩, ⟨(-805400112391291 : ℚ) / 1152921504606846976, (-802039167605147 : ℚ) / 1152921504606846976⟩, ⟨(-37908352057213 : ℚ) / 72057594037927936, (-286654317494815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg2Trace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
