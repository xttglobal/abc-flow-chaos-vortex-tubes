/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState25
import ABCFlow.Leg3Data.Q1TangentState24
import ABCFlow.Leg3Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(3575366232731 : ℚ) / 1152921504606846976, (2027824376177 : ℚ) / 576460752303423488⟩, ⟨(-635291358521 : ℚ) / 1152921504606846976, (-492628366135 : ℚ) / 1152921504606846976⟩, ⟨(3373818848389 : ℚ) / 1152921504606846976, (1860935321983 : ℚ) / 576460752303423488⟩], ![⟨(-35662027886597 : ℚ) / 1152921504606846976, (-3402941614609 : ℚ) / 144115188075855872⟩, ⟨(-161624345973163 : ℚ) / 288230376151711744, (-620239429445343 : ℚ) / 1152921504606846976⟩, ⟨(-604295882741029 : ℚ) / 1152921504606846976, (-579977703603747 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg3Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
