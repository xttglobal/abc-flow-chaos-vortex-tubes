/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState92
import ABCFlow.Leg3Data.Q3TangentState91
import ABCFlow.Leg3Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-106504860471117 : ℚ) / 1152921504606846976, (-74831677738679 : ℚ) / 1152921504606846976⟩, ⟨(-786296136707249 : ℚ) / 1152921504606846976, (-349877559110275 : ℚ) / 576460752303423488⟩, ⟨(-816879442775317 : ℚ) / 1152921504606846976, (-733593923263435 : ℚ) / 1152921504606846976⟩], ![⟨(-473350627685227 : ℚ) / 1152921504606846976, (-354905517923309 : ℚ) / 1152921504606846976⟩, ⟨(-812954027190267 : ℚ) / 288230376151711744, (-2889625773814513 : ℚ) / 1152921504606846976⟩, ⟨(-1603276729367377 : ℚ) / 576460752303423488, (-711784677093145 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg3Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
