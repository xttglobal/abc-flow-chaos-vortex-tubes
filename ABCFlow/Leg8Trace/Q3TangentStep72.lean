/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState73
import ABCFlow.Leg8Data.Q3TangentState72
import ABCFlow.Leg8Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(67955472785317 : ℚ) / 288230376151711744, (310990450303499 : ℚ) / 1152921504606846976⟩, ⟨(-153655549742991 : ℚ) / 576460752303423488, (-4249356278137 : ℚ) / 18014398509481984⟩, ⟨(15427959595899 : ℚ) / 1152921504606846976, (67361367902521 : ℚ) / 1152921504606846976⟩], ![⟨(1170154024469629 : ℚ) / 1152921504606846976, (1394678386915259 : ℚ) / 1152921504606846976⟩, ⟨(-830926212154461 : ℚ) / 576460752303423488, (-1438770734915209 : ℚ) / 1152921504606846976⟩, ⟨(516036225032379 : ℚ) / 1152921504606846976, (768781466144659 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg8Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
