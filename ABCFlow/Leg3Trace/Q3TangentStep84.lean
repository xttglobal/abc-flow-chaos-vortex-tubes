/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState85
import ABCFlow.Leg3Data.Q3TangentState84
import ABCFlow.Leg3Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(61960287060039 : ℚ) / 1152921504606846976, (9605183353993 : ℚ) / 144115188075855872⟩, ⟨(-327681881721521 : ℚ) / 1152921504606846976, (-145356574218549 : ℚ) / 576460752303423488⟩, ⟨(-371732335492177 : ℚ) / 1152921504606846976, (-330699854594959 : ℚ) / 1152921504606846976⟩], ![⟨(177261236374097 : ℚ) / 1152921504606846976, (245338715459597 : ℚ) / 1152921504606846976⟩, ⟨(-1443853241038363 : ℚ) / 1152921504606846976, (-1298567692953293 : ℚ) / 1152921504606846976⟩, ⟨(-679440923933091 : ℚ) / 576460752303423488, (-1175368122209809 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg3Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
