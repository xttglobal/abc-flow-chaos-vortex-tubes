/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState86
import ABCFlow.Leg6Data.Q1TangentState85
import ABCFlow.Leg6Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(-15506080947541 : ℚ) / 1152921504606846976, (-14556629103347 : ℚ) / 1152921504606846976⟩, ⟨(-29848406745183 : ℚ) / 576460752303423488, (-59275004495275 : ℚ) / 1152921504606846976⟩, ⟨(-27495211493493 : ℚ) / 576460752303423488, (-50759403751355 : ℚ) / 1152921504606846976⟩], ![⟨(-379468859131 : ℚ) / 9007199254740992, (-31294732240125 : ℚ) / 1152921504606846976⟩, ⟨(-914642878829045 : ℚ) / 1152921504606846976, (-55742580173295 : ℚ) / 72057594037927936⟩, ⟨(-774052602414813 : ℚ) / 1152921504606846976, (-90602574298251 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg6Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
