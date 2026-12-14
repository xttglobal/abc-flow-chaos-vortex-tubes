/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState91
import ABCFlow.Leg3Data.Q1TangentState90
import ABCFlow.Leg3Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-76228977832421 : ℚ) / 1152921504606846976, (-46069149198689 : ℚ) / 1152921504606846976⟩, ⟨(-21938610060359 : ℚ) / 36028797018963968, (-309953672755997 : ℚ) / 576460752303423488⟩, ⟨(-367741955354767 : ℚ) / 576460752303423488, (-10270091968815 : ℚ) / 18014398509481984⟩], ![⟨(-44877155777071 : ℚ) / 144115188075855872, (-30779747457903 : ℚ) / 144115188075855872⟩, ⟨(-2892155100544327 : ℚ) / 1152921504606846976, (-2552944140332899 : ℚ) / 1152921504606846976⟩, ⟨(-2848014808604519 : ℚ) / 1152921504606846976, (-1256607316166683 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg3Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
