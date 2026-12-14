/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState3
import ABCFlow.Leg3Trace.Q2TangentStep1
import ABCFlow.Leg3Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-338196388549 : ℚ) / 576460752303423488, (-646831420517 : ℚ) / 1152921504606846976⟩, ⟨(-1726111604783 : ℚ) / 1152921504606846976, (-1645485672657 : ℚ) / 1152921504606846976⟩, ⟨(388313083813 : ℚ) / 1152921504606846976, (292603427345 : ℚ) / 576460752303423488⟩], ![⟨(-94729311203307 : ℚ) / 288230376151711744, (-376884532305249 : ℚ) / 1152921504606846976⟩, ⟨(37602260940285 : ℚ) / 1152921504606846976, (43092640103741 : ℚ) / 576460752303423488⟩, ⟨(-39257580853551 : ℚ) / 1152921504606846976, (-12612607464543 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg3Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
