/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState45
import ABCFlow.Leg8Data.Q0TangentState44
import ABCFlow.Leg8Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(74500599754149 : ℚ) / 1152921504606846976, (87212558580449 : ℚ) / 1152921504606846976⟩, ⟨(-28975635551887 : ℚ) / 576460752303423488, (-24044597757727 : ℚ) / 576460752303423488⟩, ⟨(6420687849745 : ℚ) / 144115188075855872, (7566272666413 : ℚ) / 144115188075855872⟩], ![⟨(177219018934153 : ℚ) / 576460752303423488, (13142638188425 : ℚ) / 36028797018963968⟩, ⟨(-445871289175937 : ℚ) / 576460752303423488, (-26942793569379 : ℚ) / 36028797018963968⟩, ⟨(-318939648557617 : ℚ) / 1152921504606846976, (-7538766925173 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg8Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
