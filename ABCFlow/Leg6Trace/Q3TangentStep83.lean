/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState84
import ABCFlow.Leg6Data.Q3TangentState83
import ABCFlow.Leg6Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(-8919634161699 : ℚ) / 576460752303423488, (-16016626390847 : ℚ) / 1152921504606846976⟩, ⟨(-29646727947769 : ℚ) / 576460752303423488, (-29482847236797 : ℚ) / 576460752303423488⟩, ⟨(-23446865653549 : ℚ) / 576460752303423488, (-5242149737221 : ℚ) / 144115188075855872⟩], ![⟨(-42943636286713 : ℚ) / 576460752303423488, (-31443261483985 : ℚ) / 576460752303423488⟩, ⟨(-874752340306179 : ℚ) / 1152921504606846976, (-427972556326777 : ℚ) / 576460752303423488⟩, ⟨(-681393152835973 : ℚ) / 1152921504606846976, (-623164874752849 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg6Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
