/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState119
import ABCFlow.Leg6Data.Q1TangentState118
import ABCFlow.Leg6Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(-103348881456017 : ℚ) / 144115188075855872, (-736514682758523 : ℚ) / 1152921504606846976⟩, ⟨(75201495747279 : ℚ) / 144115188075855872, (345942429047149 : ℚ) / 576460752303423488⟩, ⟨(-317351336857313 : ℚ) / 576460752303423488, (-566689498983509 : ℚ) / 1152921504606846976⟩], ![⟨(3238109274477349 : ℚ) / 1152921504606846976, (3658288504087991 : ℚ) / 1152921504606846976⟩, ⟨(-3824515242188755 : ℚ) / 1152921504606846976, (-426600421874601 : ℚ) / 144115188075855872⟩, ⟨(1201348817327625 : ℚ) / 576460752303423488, (1402306997929683 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg6Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
