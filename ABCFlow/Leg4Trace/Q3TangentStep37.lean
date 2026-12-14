/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState38
import ABCFlow.Leg4Data.Q3TangentState37
import ABCFlow.Leg4Trace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(19734405906321 : ℚ) / 1152921504606846976, (22906891296445 : ℚ) / 1152921504606846976⟩, ⟨(-2962758670873 : ℚ) / 288230376151711744, (-9717841132525 : ℚ) / 1152921504606846976⟩, ⟨(215393604249 : ℚ) / 18014398509481984, (15860471443743 : ℚ) / 1152921504606846976⟩], ![⟨(81247858718035 : ℚ) / 1152921504606846976, (99303937894951 : ℚ) / 1152921504606846976⟩, ⟨(-393728808837335 : ℚ) / 576460752303423488, (-785676531857003 : ℚ) / 1152921504606846976⟩, ⟨(-81264478595581 : ℚ) / 144115188075855872, (-625439774308671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg4Trace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
