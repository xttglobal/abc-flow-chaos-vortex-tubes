/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState18
import ABCFlow.Leg3Data.Q3TangentState17
import ABCFlow.Leg3Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(362733697473 : ℚ) / 288230376151711744, (834646326359 : ℚ) / 576460752303423488⟩, ⟨(-201419247875 : ℚ) / 576460752303423488, (-164022419805 : ℚ) / 576460752303423488⟩, ⟨(1766812898493 : ℚ) / 1152921504606846976, (1924773251459 : ℚ) / 1152921504606846976⟩], ![⟨(-112573248225781 : ℚ) / 1152921504606846976, (-48285380352787 : ℚ) / 576460752303423488⟩, ⟨(-458699048126167 : ℚ) / 1152921504606846976, (-431291126938921 : ℚ) / 1152921504606846976⟩, ⟨(-212815303596757 : ℚ) / 576460752303423488, (-24888555229735 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg3Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
