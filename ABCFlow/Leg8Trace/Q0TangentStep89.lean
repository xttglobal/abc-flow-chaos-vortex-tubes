/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState90
import ABCFlow.Leg8Data.Q0TangentState89
import ABCFlow.Leg8Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-15036338264357 : ℚ) / 288230376151711744, (-25818227858107 : ℚ) / 1152921504606846976⟩, ⟨(-381262711716355 : ℚ) / 576460752303423488, (-670060400562453 : ℚ) / 1152921504606846976⟩, ⟨(-807349530274471 : ℚ) / 1152921504606846976, (-179917715777063 : ℚ) / 288230376151711744⟩], ![⟨(-263898537268641 : ℚ) / 1152921504606846976, (-19502856631627 : ℚ) / 144115188075855872⟩, ⟨(-2624556811357219 : ℚ) / 1152921504606846976, (-1154197994855271 : ℚ) / 576460752303423488⟩, ⟨(-1290660148747863 : ℚ) / 576460752303423488, (-567120706156703 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg8Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
