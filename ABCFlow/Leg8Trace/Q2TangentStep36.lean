/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState37
import ABCFlow.Leg8Data.Q2TangentState36
import ABCFlow.Leg8Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(11053353039353 : ℚ) / 576460752303423488, (25612662728169 : ℚ) / 1152921504606846976⟩, ⟨(-12579272926299 : ℚ) / 1152921504606846976, (-10278156731377 : ℚ) / 1152921504606846976⟩, ⟨(15608492380665 : ℚ) / 1152921504606846976, (4466015045597 : ℚ) / 288230376151711744⟩], ![⟨(85229731969741 : ℚ) / 1152921504606846976, (104118959552193 : ℚ) / 1152921504606846976⟩, ⟨(-404164784351531 : ℚ) / 576460752303423488, (-100451130559813 : ℚ) / 144115188075855872⟩, ⟨(-165710351361269 : ℚ) / 288230376151711744, (-641186737835071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg8Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
