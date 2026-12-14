/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState72
import ABCFlow.Leg6Data.Q3TangentState71
import ABCFlow.Leg6Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(-89536055977157 : ℚ) / 1152921504606846976, (-305150469641 : ℚ) / 4503599627370496⟩, ⟨(-14417752304651 : ℚ) / 144115188075855872, (-103927290484539 : ℚ) / 1152921504606846976⟩, ⟨(47687895676995 : ℚ) / 1152921504606846976, (61581694708495 : ℚ) / 1152921504606846976⟩], ![⟨(-389222253264935 : ℚ) / 576460752303423488, (-671319487963921 : ℚ) / 1152921504606846976⟩, ⟨(-619278357953453 : ℚ) / 576460752303423488, (-1137382191147639 : ℚ) / 1152921504606846976⟩, ⟨(95273623710073 : ℚ) / 288230376151711744, (33258128800677 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg6Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
