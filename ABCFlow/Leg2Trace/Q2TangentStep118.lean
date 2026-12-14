/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState119
import ABCFlow.Leg2Data.Q2TangentState118
import ABCFlow.Leg2Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(153608422487763 : ℚ) / 1152921504606846976, (183142788889657 : ℚ) / 1152921504606846976⟩, ⟨(-18775329972407 : ℚ) / 1152921504606846976, (21388836026853 : ℚ) / 1152921504606846976⟩, ⟨(-285325940225553 : ℚ) / 1152921504606846976, (-8305183949701 : ℚ) / 36028797018963968⟩], ![⟨(740460356891463 : ℚ) / 1152921504606846976, (442447646476589 : ℚ) / 576460752303423488⟩, ⟨(29664303531399 : ℚ) / 1152921504606846976, (218667472180865 : ℚ) / 1152921504606846976⟩, ⟨(-1267541149212343 : ℚ) / 1152921504606846976, (-573652852144035 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg2Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
